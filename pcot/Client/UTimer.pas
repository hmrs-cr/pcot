unit UTimer;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2007  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   This software is provided 'as-is', without any express or implied warranty.
 *   In no event will the authors be held liable for any damages arising from the
 *   use of this software.
 *
 *   Permission is granted to anyone to use this software for any purpose,
 *   including commercial applications, and to alter it and redistribute it
 *   freely, subject to the following restrictions:
 *
 *   1. The origin of this software must not be misrepresented; you must not claim
 *      that you wrote the original software. If you use this software in a product,
 *      an acknowledgment in the product documentation would be appreciated but
 *      is not required.
 *
 *   2. Altered source versions must be plainly marked as such, and must not be
 *      misrepresented as being the original software.
 *
 *  3. This notice may not be removed or altered from any source distribution.
 *
 ********************************************************************************
 *
 *   Ventana del reloj. Muestra el tiempo de uso de la PC.
 *)

{ $Id: UTimer.pas,v 1.21 2007/10/17 19:30:58 ranametal Exp $ }

interface

{$I config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, IniFiles, IdGlobal;

type
  TTimerFrm = class(TForm)
    Timer: TTimer;
    TimerPanel: TPanel;
    Shape1: TShape;
    TimerLbl: TLabel;
    procedure TimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure TimerPanelDblClick(Sender: TObject);
  private
    FFreeTime: Boolean;
    FSecondCount: Cardinal;
    FStartTickCount: Cardinal;
    FAllowedTime: Cardinal;
    FAllowedTimeServer: Cardinal;
    FStartStatusRunning: Boolean;
    FStatusCount: Byte;
    FStatusFile: TIniFile;
    FStartStatusFreeTime: Boolean;
    FStartStatusTime: Cardinal;
    FStartStatusAllowedTime: Cardinal;
    FStartStatusPaused: Boolean;
    FTimerPaused: Boolean;
    FPausedTickCount: Cardinal;
    FStartTime: TDateTime;
    procedure UpdateTimer;
    function GetAllowedTime: Cardinal;
  public
    procedure StartTimer(const Seconds: Cardinal;
      const AllowedTimeServer: Cardinal = 0; const StartDateTime: TDateTime = 0);
    procedure ContinueFreeTimer(const  Seconds: Cardinal;
      const StartDateTime: TDateTime = 0);
    procedure StopTimer;
    function CheckStatus: Boolean;
    procedure SaveStatusFile;

    procedure PauseTimer;
    procedure UnPauseTimer;

    property FreeTime: Boolean read FFreeTime;
    property SecondCount: Cardinal read FSecondCount;
    property AllowedTime: Cardinal read GetAllowedTime;
    property TimerPaused: Boolean read FTimerPaused;
    property StartTime: TDateTime read FstartTime write FStartTime;
  end;

var
  TimerFrm: TTimerFrm;

const
  sStatusStatus = 'Status';
  sStatusRunning = 'Running';
  sStatusFreeTime = 'FreeTime';
  sStatusAllowedTime = 'AllowedTime';
  sStatusPaused = 'Paused';
  sStatusTime = 'Time';

  SaveStatusCount = 60;

implementation

uses
  Utils, VisualUtils,  ULockScreenFrm;

{$R *.dfm}

procedure TTimerFrm.TimerTimer(Sender: TObject);
begin
  if not Timer.Enabled  then
    Exit;
  UpdateTimer;
  if (LockScreenFrm.Visible and (not LockScreenFrm.ScreenFreezed) and (not FTimerPaused)) and
     Timer.Enabled  then
        LockScreenFrm.UnLockScreen;

  // Se acomoda para que quede en la parete de arriba de la pantalla
  Top := 6;
  Left := (Screen.Width - Width) div 2;
  LockScreenFrm.ReactivateRexecServer; 
end;

procedure TTimerFrm.StartTimer(const Seconds: Cardinal;
  const AllowedTimeServer: Cardinal = 0; const StartDateTime: TDateTime = 0);
begin
  Timer.Enabled := True;
  FSecondCount := Seconds;
  FStartTickCount := IdGlobal.Ticks;
  FAllowedTime := FSecondCount;
  FAllowedTimeServer := AllowedTimeServer;
  FFreeTime := Seconds = 0;
  FStartTime := StartDateTime;
  TimerPanel.Caption := SecToStr(FSecondCount);
  if LockScreenFrm.Visible then
    LockScreenFrm.UnLockScreen;
  Show;
  SetForegroundWindow(Handle);
  FormShow(Self);
  LockScreenFrm.HideTaskBarWindow;
  FTimerPaused := False;
  LockScreenFrm.ExecCtrlCommand(hmcMonitorPower, MONITOR_ON);
end;

procedure TTimerFrm.StopTimer;
begin
  Timer.Enabled := False;
  FSecondCount := 0;
  TimerPanel.Caption := SecToStr(FSecondCount);
  LockScreenFrm.LockScreen;
  LockScreenFrm.HideTaskBarWindow;
  if LockScreenFrm.Config.ReadBool('Misc', 'AutoPowerOffScreen', True) then
    LockScreenFrm.ExecCtrlCommand(hmcMonitorPower, MONITOR_OFF);
end;

procedure TTimerFrm.ContinueFreeTimer(const Seconds: Cardinal;
  const StartDateTime: TDateTime = 0);
begin
  FSecondCount := 0;
  FStartTickCount := IdGlobal.Ticks - Seconds * 1000;
  FFreeTime := True;
  FStartTime := StartDateTime;
  if LockScreenFrm.Visible then
    LockScreenFrm.UnLockScreen;
  Show;
  SetForegroundWindow(Handle);
  UpdateTimer;
  TimerPanel.Caption := SecToStr(FSecondCount);
  FormShow(Self);
  Timer.Enabled := True;
  LockScreenFrm.HideTaskBarWindow;
  FTimerPaused := False;
end;

procedure TTimerFrm.UpdateTimer;
begin
  if FTimerPaused then
    Exit;
  if FFreeTime then
    FSecondCount := (IdGlobal.Ticks - FStartTickCount) div 1000
  else begin
    FSecondCount := FAllowedTime - ((IdGlobal.Ticks - FStartTickCount) div 1000);
    if FSecondCount = (FAllowedTime div 1000) * 10 then
    begin
      Hide;
      Show;
    end else
    if (FSecondCount = 0) or (Integer(FSecondCount) < 0) then
    begin
      StopTimer;
      FSecondCount := 0;
    end;
  end;

  TimerPanel.Caption := SecToStr(FSecondCount);

  if FStatusCount = 0 then
  begin
    SaveStatusFile;
    FStatusCount := SaveStatusCount;
  end else
    Dec(FStatusCount);
end;

procedure TTimerFrm.FormShow(Sender: TObject);
begin
  Top := 6;
  Left := (Screen.Width - Width) div 2;
end;

procedure TTimerFrm.FormCreate(Sender: TObject);
begin
//  InitFont(Self);
  FStatusCount := 10;
  TimerLbl.Caption := LangStr('TimerLabel');
  FStatusFile := TIniFile.Create(GetWorkPath + 'pcotc.status');
  FStartStatusRunning := FStatusFile.ReadBool(sStatusStatus, sStatusRunning, False);
  FStartStatusFreeTime := FStatusFile.ReadBool(sStatusStatus, sStatusFreeTime, False);
  FStartStatusTime := FStatusFile.ReadInteger(sStatusStatus, sStatusTime, 0);
  FStartStatusAllowedTime := FStatusFile.ReadInteger(sStatusStatus, sStatusAllowedTime, 0);
  FStartStatusPaused := FStatusFile.ReadBool(sStatusStatus, sStatusPaused, False);

  PopupMenu := LockScreenFrm.PopupMenu;
end;

procedure TTimerFrm.FormDestroy(Sender: TObject);
begin
  SaveStatusFile;
  FStatusFile.Free;
end;

function TTimerFrm.CheckStatus: Boolean;
begin                        
  Result := FStartStatusRunning;
  if Result then
  begin
    if FStartStatusFreeTime then
      ContinueFreeTimer(FStartStatusTime)
    else
      StartTimer(FStartStatusTime, FStartStatusAllowedTime);
    if FStartStatusPaused then
      PauseTimer;
  end;
end;

function TTimerFrm.GetAllowedTime: Cardinal;
begin
  if FAllowedTimeServer = 0 then
    Result := FAllowedTime
  else
    Result := FAllowedTimeServer;
end;

procedure TTimerFrm.SaveStatusFile;
begin
  FStatusFile.WriteBool(sStatusStatus, sStatusRunning, Timer.Enabled);
  if Timer.Enabled then
  begin
    FStatusFile.WriteBool(sStatusStatus, sStatusFreeTime, FFreeTime);
    FStatusFile.WriteBool(sStatusStatus, sStatusFreeTime, FFreeTime);
    FStatusFile.WriteInteger(sStatusStatus, sStatusTime, FSecondCount);
    FStatusFile.WriteInteger(sStatusStatus, sStatusAllowedTime, GetAllowedTime);
    FStatusFile.WriteBool(sStatusStatus, sStatusPaused, FTimerPaused);
  end else
  begin
    FStatusFile.DeleteKey(sStatusStatus, sStatusFreeTime);
    FStatusFile.DeleteKey(sStatusStatus, sStatusFreeTime);
    FStatusFile.DeleteKey(sStatusStatus, sStatusTime);
    FStatusFile.DeleteKey(sStatusStatus, sStatusAllowedTime);
    FStatusFile.DeleteKey(sStatusStatus, sStatusPaused);
  end;
  FStatusFile.UpdateFile;
end;

procedure TTimerFrm.TimerPanelDblClick(Sender: TObject);
begin
  Hide;
end;

procedure TTimerFrm.PauseTimer;
begin
  if FTimerPaused then
    Exit;
  FTimerPaused := True;
  FPausedTickCount := Ticks;
end;

procedure TTimerFrm.UnPauseTimer;
begin
  if not FTimerPaused then
    Exit;
  FTimerPaused := False;
  FStartTickCount := FStartTickCount + (IdGlobal.Ticks - FPausedTickCount);
end;

end.

