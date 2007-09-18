unit TimerCount;

interface
uses
  SysUtils, Classes, IniFiles;

type
  TTimerCount = class(TObject)
  private
    FFreeTime: Boolean;
    FSecondCount: Cardinal;
    FAllowedTimeServer: Cardinal;
    FStartTickCount: Cardinal;
    FAllowedTime: Cardinal;
    FStatusFile: TIniFile;
    FTimerActive: Boolean;

    FStartStatusFreeTime: Boolean;
    FStartStatusTime: Cardinal;
    FStartStatusAllowedTime: Cardinal;
    FStartStatusRunning: Boolean;

    function GetAllowedTime: Cardinal;
    function GetTimerStoped: Boolean;
  public
    property FreeTime: Boolean read FFreeTime;
    property SecondCount: Cardinal read FSecondCount;
    property AllowedTime: Cardinal read GetAllowedTime;
    property StartTickCount: Cardinal read FStartTickCount;
    property TimerStoped: Boolean read GetTimerStoped;

    constructor Create;
    destructor Destroy; override;

    procedure StartTimer(const Seconds: Cardinal;
      const AllowedTimeServer: Cardinal = 0);
    procedure ContinueFreeTimer(const  Seconds: Cardinal);
    procedure StopTimer;
    procedure UpdateTimer;

    function CheckStatus: Boolean;
    procedure UpdateStatusRunning(const Running: Boolean);
    procedure SaveStatus;
  end;

implementation
uses
  IdGlobal, Utils;

const
  sStatusStatus = 'Status';
  sStatusRunning = 'Running';
  sStatusFreeTime = 'FreeTime';
  sStatusAllowedTime = 'AllowedTime';
  sStatusTime = 'Time';

{ TTimerCount }

function TTimerCount.CheckStatus: Boolean;
begin
  // Si StartStatusRunning = True esto quiere decir que el programa no se cerró
  // correctamente entonces intentamos recuperar donde nos quedamos.
  Result := False;
  if FStartStatusRunning and (FStartStatusTime > 0) then
  begin
    Result := True;
    if FStartStatusFreeTime then
      ContinueFreeTimer(FStartStatusTime)
    else
      StartTimer(FStartStatusTime, FStartStatusAllowedTime);
  end;
end;

procedure TTimerCount.ContinueFreeTimer(const Seconds: Cardinal);
begin
  FSecondCount := 0;
  FStartTickCount := IdGlobal.Ticks - Seconds * 1000;
  FFreeTime := True;
  FTimerActive := True;
  UpdateTimer;
end;

constructor TTimerCount.Create;
var
  StatusTimerFileName: string;
begin
  StatusTimerFileName := ChangeFileExt(ExtractFileName(ParamStr(0)), '') + '.status';
  FStatusFile := TIniFile.Create(GetWorkPath + StatusTimerFileName);
  FStartStatusRunning := FStatusFile.ReadBool(sStatusStatus, sStatusRunning, False);
  FStartStatusFreeTime := FStatusFile.ReadBool(sStatusStatus, sStatusFreeTime, False);
  FStartStatusTime := FStatusFile.ReadInteger(sStatusStatus, sStatusTime, 0);
  FStartStatusAllowedTime := FStatusFile.ReadInteger(sStatusStatus, sStatusAllowedTime, 0);
end;

destructor TTimerCount.Destroy;
begin
  FStatusFile.Free;
  inherited Destroy;
end;

function TTimerCount.GetAllowedTime: Cardinal;
begin
  if FAllowedTimeServer = 0 then
    Result := FAllowedTime
  else
    Result := FAllowedTimeServer;
end;

function TTimerCount.GetTimerStoped: Boolean;
begin
  Result := not FTimerActive;
end;

procedure TTimerCount.SaveStatus;
begin
  UpdateTimer;
  FStatusFile.WriteBool(sStatusStatus, sStatusFreeTime, FreeTime);
  FStatusFile.WriteInteger(sStatusStatus, sStatusTime, SecondCount);
  FStatusFile.WriteInteger(sStatusStatus, sStatusAllowedTime, AllowedTime);
  FStatusFile.WriteBool(sStatusStatus, sStatusRunning, not TimerStoped);
  FStatusFile.UpdateFile;
end;

procedure TTimerCount.StartTimer(const Seconds,
  AllowedTimeServer: Cardinal);
begin
  FSecondCount := Seconds;
  FStartTickCount := IdGlobal.Ticks;
  FAllowedTime := FSecondCount;
  FAllowedTimeServer := AllowedTimeServer;
  FFreeTime := Seconds = 0;
  FTimerActive := True;
end;

procedure TTimerCount.StopTimer;
begin
  FTimerActive := False;
  FSecondCount := 0;
end;

procedure TTimerCount.UpdateStatusRunning(const Running: Boolean);
begin
  FStatusFile.WriteBool(sStatusStatus, sStatusRunning, Running);
  FStatusFile.UpdateFile;
end;

procedure TTimerCount.UpdateTimer;
begin
  if not FTimerActive then
    Exit;
    
  if FFreeTime then
    FSecondCount := (IdGlobal.Ticks - FStartTickCount) div 1000
  else begin
    FSecondCount := FAllowedTime - ((IdGlobal.Ticks - FStartTickCount) div 1000);
    if FSecondCount = (FAllowedTime div 1000) * 10 then
    begin
      { TODO: Agregar un evento que se ejecute aqui }
    end else
    if (FSecondCount = 0) or (Integer(FSecondCount) < 0) then
      StopTimer;  
  end;
end;

end.
