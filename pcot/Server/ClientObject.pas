unit ClientObject;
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
 *  Implementa el corazón del sistema. Un objeto que representa un cliente de la red.
 *  Se usa el protocolo Rexec para enviar y recibir comando de y hacia los clientes.
 *
 *)

{ $Id: ClientObject.pas,v 1.61 2008/01/10 18:45:09 ranametal Exp $ }

interface

{$I config.inc}

uses
  Windows, SysUtils, Classes, {$IFNDEF CONSOLE}Graphics, Jpeg, PNGImage, ExtCtrls,{$ENDIF}
  IdRexec, IdAssignedNumbers, IdStack, IdCoderMIME, IdIOHandlerStack, IdGlobal,
  Labs, Types;

const
  caNone = -1;
  caLockSecreenPowerOfMonitor = 0;
  caLockSecreen = 1;
  caRestart = 2;
  caSuspend = 3;
  caPowerOff = 4;
  caCount = 5;

type
  EPCOTAbort = class(EAbort);
  EPCOTAbortDontRespond = class(EPCOTAbort);

  TUseCommandThread = (ctDefault, ctDontUse, ctUse);

  TClientStatus = (csUnknow, csCommunicating, csDisabled, csFreeTime,
    csCountDown, csVacant);

  TClientNotifyPrintParams = record
    JobId: Cardinal;
    PrinterName: string;
    DocName: string;
    Copies: ShortInt;
    Color: Boolean;
    PagesPrinted: Cardinal;
    TotalPages: Cardinal;
  end;

  TNotifyInputStage = (nisStart, nisPar, nisNon, nisStop);
  TNotifyInputEvent = procedure(Sender: TObject; NotifyInputStage: TNotifyInputStage) of object;
  TPrintNotifyEvent = procedure(Sender: TObject; const Params: TClientNotifyPrintParams) of object;

  TClient = class;

  THMPCOTThread = class(TThread)
  private
  protected
    FException: Exception;
    FRexecClient: TIdRexec;
    FClient: TClient;
    FCommandResult: string;
    procedure HandleException;
    procedure ThreadTerminate; virtual;
    procedure DoTerminate; override;
    function InternalSendCommand(const Command: string;
      const USerName: string = ''; const Password: string = '';
        Host: string = ''; Port: Integer = 0): string; virtual;
  public
    property CommandResult: string read FCommandResult;
    property Terminated;
    property Client: TClient read FClient;
    constructor Create(CreateSuspended: Boolean);
    destructor Destroy; override;
  end;

  TExecuteCommandThread = class(THMPCOTThread)
  private
    FCommand: string;
  protected
    procedure Execute; override;
    procedure ThreadTerminate; override;
  public
    property Command: string read FCommand;
    constructor Create(AClient: TClient; const Command: string);
    destructor Destroy; override;
  end;

  TServerNotifyThread = class(THMPCOTThread)
  private
    FHost: string;
    FPort: Integer;
    FCommand: string;
  protected
    function InternalSendCommand(const Command: string;
      const USerName: string = ''; const Password: string = '';
       Host: string = ''; Port: Integer = 0): string; override;
    procedure Execute; override;
  public
    constructor Create(AClient: TClient;
      const ACommand, AHost: string; APort: Integer);
  end;

  TClientArray = array of TClient;
  TSendMultyClientFile = class(THMPCOTThread)
  private
    FFileName: string;
    FSaveLocation: string;
    FAutoExec: Boolean;
    FClients: TClientArray;
    FCurrClient: TClient;
    FCommandResponse: string;
    procedure StartSendFile;
    procedure EndSendFile;
    procedure ProsesCommandResponse;
    //procedure LogEvent;
  protected
    procedure Execute; override;
  public
    constructor Create(Clients: TClientArray; const FileName: string;
      SaveLocation: string; AutExec: Boolean);
  end;

  TUndoInfo = record
    Valid: Boolean;
    Description: string;
    Time: Cardinal;
    FreeTime: Boolean;
    AllowedTime: Cardinal;
    AllowedTimeClient: Cardinal;
    StartTime: TDateTime;
    //Paused: Boolean;
    FactId, TimeEntrieId: Integer;
    CancelId: Integer;
    TransId: Integer;
    //
    PrintTransIds: TIntegerDynArray;
    VentasTransIds: TIntegerDynArray;
  end;

   { Represanta un cliente de la red. Contiene metodos para controlar y obtener
    información sobre el cliente }
  TClient = class(TObject)
  private
    FHostName: string;
    FPort: Cardinal;
    FRexecClient: TIdRexec;
    FStartTickCount: Cardinal;
    FTime: Cardinal;
    FAllowedTime: Cardinal;
    FAllowedTimeClient: Cardinal;
    FFreeTime: Boolean;
    FLastScreenShootFileName: string;
    FClientId: Integer;
    FLab: TLab;
    FOnStartTimer: TNotifyEvent;
    FOnUpdateTimer: TNotifyEvent;
    FOnStopTimer: TNotifyEvent;
    FOnPrintNotify: TPrintNotifyEvent;
    FOnNotifyInput: TNotifyInputEvent;
    FStatus: TClientStatus;
    FIPAddress: string;
    FMustCobrar: Boolean;
    FThread: THMPCOTThread;
    FPreConfigIPAddress: string;
    FStartTime: TDateTime;
    FDisableCommandsToClient: Boolean;
    FRemotePrintNotifyDisabled: Boolean;
    FData: Pointer;
    FTimerPaused: Boolean;
    FPausedTickCount: Cardinal;
    FVNCViewerProcessHandle: THandle;
    FCmdThreadNoError: Boolean;
    FUseThreadCommand: Boolean;
    FOnCommandThreadFinish: TNotifyEvent;
    FOnCommandThreadStart: TNotifyEvent;
    FOnCommandThreadCanceled: TNotifyEvent;
    FCommandThreadData: Pointer;
    FCommandThreadDataStr: string;
    FSilentCommandError: Boolean;
    FUndoInfo: TUndoInfo;
    FTarifaIndex: Integer;
    FShowIPInFullName: Boolean;
    // Para actualizar el estado del icono del cliente si un comando tarda
    // mucho en responder
    FCommandTimeoutTimer: TTimer;
    FOnCommandTimeout: TNotifyEvent;
    procedure CommandTimeoutTimerTimer(Sender: TObject);
    procedure CreateCommandTimeoutTimer;
    //procedure NotifyInputTimerTimer(Sender: TObject);
    function GetElapsedTime: Cardinal;
    function GetAllowedTime: Cardinal;
    function GetStatusProp: TClientStatus;
    function GetTime: Cardinal;
    procedure SetAllowedTimeClient(const AAllowed: Cardinal);
    function GetIsCommunicating: Boolean;
    procedure DoOnCommandThreadStart;
    procedure DoOnCommandThreadFinish;
    procedure DoOnCommandThreadCanceled;
    function GetIsCommandTimeOut: Boolean;
    function GetTarifaIndex: Integer;
  public
    // Eventos
    property OnStartTimer: TNotifyEvent read FOnStartTimer write FOnStartTimer;
    property OnUpdateTimer: TNotifyEvent read FOnUpdateTimer write FOnUpdateTimer;
    property OnStopTimer: TNotifyEvent read FOnStopTimer write FOnStopTimer;
    property OnNotifyInput: TNotifyInputEvent read FOnNotifyInput write FOnNotifyInput;
    property OnPrintNotify: TPrintNotifyEvent read FOnPrintNotify write FOnPrintNotify;
    property OnCommandThreadStart: TNotifyEvent read FOnCommandThreadStart write FOnCommandThreadStart;
    property OnCommandThreadFinish: TNotifyEvent read FOnCommandThreadFinish write FOnCommandThreadFinish;
    property OnCommandThreadCanceled: TNotifyEvent read FOnCommandThreadCanceled write FOnCommandThreadCanceled;
    property OnCommandTimeout: TNotifyEvent read FOnCommandTimeout write FOnCommandTimeout;
    // Propiedades
    property LastScreenShootFileName: string read FLastScreenShootFileName write FLastScreenShootFileName;
    property HostName: string read FHostName;
    property Port: Cardinal read FPort write FPort;
    property Status: TClientStatus read GetStatusProp;
    property Time: Cardinal read GetTime;
    property ElapsedTime: Cardinal read GetElapsedTime;
    property AllowedTime: Cardinal read GetAllowedTime;
    property MustCobrar: Boolean read FMustCobrar write FMustCobrar;
    property Thread: THMPCOTThread read FThread write FThread;
    property ClientId: Integer read FClientId write FClientId;
    property PreConfigIPAddress: string read FPreConfigIPAddress write FPreConfigIPAddress;
    property Lab: TLab read FLab;
    property StartTime: TDateTime read FStartTime write FStartTime;
    property DisableCommandsToClient: Boolean read FDisableCommandsToClient write FDisableCommandsToClient;
    property RemotePrintNotifyDisabled: Boolean read FRemotePrintNotifyDisabled write FRemotePrintNotifyDisabled;
    property Data: Pointer read FData write FData;
    property TimerPaused: Boolean read FTimerPaused;
    property VNCViewerProcessHandle: THandle read FVNCViewerProcessHandle write FVNCViewerProcessHandle;
    property UseThreadCommand: Boolean read FUseThreadCommand write FUseThreadCommand;
    property IsCommunicating: Boolean read GetIsCommunicating;
    property IsCommandTimeOut: Boolean read GetIsCommandTimeOut;
    property SilentCommandError: Boolean read FSilentCommandError write FSilentCommandError;
    property TarifaIndex: Integer read GetTarifaIndex write FTarifaIndex;
    property UndoInfo: TUndoInfo read FUndoInfo;

    // Datos extra que pueden ser usados por un commando cuando se ejecuta
    // en modo multy-thread
    property CommandThreadData: Pointer read FCommandThreadData write FCommandThreadData;
    property CommandThreadDataStr: string read FCommandThreadDataStr write FCommandThreadDataStr;
    // Metodos
    constructor Create(const AHostName: string; aLab: TLab);
    destructor Destroy; override;
    procedure UpdateStartTickCount(const Secs: Cardinal);
    procedure SetWithoutResponse;
    procedure CheckResponse(const CommandResult: string; Abort: Boolean = True);
    procedure CancelCommandThread;
    // Control del cliente
    procedure NotifyInput;
    procedure NotifyPrint(const Params: TClientNotifyPrintParams);
    procedure FreezyScreen(const Freezy: Boolean);
    function SendCommand(const Command: string; UseThread: Boolean = False): string;
    function GetScreenShotStream: string;
    function GetScreenShot(Picture: TBitmap;
      const SaveFileName: string = ''): Boolean;
    function PowerOffClient: Boolean;
    function RestartClient: Boolean;
    function LoggoutUserClient: Boolean;
    function SendMessage(const AMessage: string): string;
    function GetStatus(var Status: Integer; var Paused: Boolean;
      AutoStartTimer: Boolean = True): Boolean;
    function GetStatusFromStr(const StatusStr: string;
      var Status: Integer; var Paused: Boolean;
        AutoStartTimer: Boolean = True): Boolean;
    function GetIPAddress: string;
    function GetFullName: string;
    procedure SetDesktopWallpaper(const FileName: string);
    procedure SetBackGrount(const FileName: string);
    function GetOSInfo: string;
    procedure HideTimerForm;
    procedure ShowTimerForm;
    function GetVersion: string;
    // Control de tiempo en el cliente
    procedure StartTimer(const ATime: Cardinal = 0; DontSendCommand: Boolean = False;
      ForceFreeTime: Boolean = False; AInternalStartTimer: Boolean = True);
    procedure UpdateTimer(CallEvent: Boolean = True);
    procedure StopTimer(ClientAction: Integer = caLockSecreen);
    procedure ClearAllowedTimeClient;
    //  Similar a TPersistent.Assign
    procedure TranslateData(SourceCliente: TClient);
    function GetFullNameLab(const Delim: string = '.'): string;
    function GetKeylog(Strings: TStrings): Boolean;
    function DeleteKeyLog: Boolean;
    procedure SyncClientWithServer(OldStatus: TClientStatus);
    procedure PauseClient(LockScreen: Boolean;
      DisableDontRespondAlert: Boolean = False);
    procedure ReanudeClient;
    function GetMACAddress(Update: Boolean = False): string;
    procedure UpdateMACAddress(const MACAddr: string);
    procedure PowerOnOffScreen(PowerOn: Boolean);
    procedure SetVNCOption(const OptionName: string; OptionValue: Integer);
    procedure DeleteVNCOption(const OptionName: string);
    procedure SetVNCOptions(OptionNames: string;
      OptionValues: array of Integer);
    function SendFile(const FileName, SaveLocation: string;
      AutoExec: Boolean; const FileData: string = '';
        AUseCommandThread: TUseCommandThread = ctDefault): string;
    procedure NotifyUpdateServers;
    procedure SetSuspendState(Himbernate: Boolean);
    procedure FillUndoInfo;
    function CanPerformUndo: Boolean;
    procedure UndoLastStopTime;
    procedure SetUndoCancelId(const Desc: string; CancelId: Integer);
    procedure SetUndoFactId(const Desc: string; FactId, TimeEntrieId: Integer);
    procedure SetUndoTransIds(const Desc: string; TransId: Integer;
      const PrintIds, VentasIds: TIntegerDynArray);
    procedure WaitForThread;
    procedure SendChatMessage(const Msg: string);
    procedure InvalidateUndoInfo;
  end;

const
  csInUse = [csFreeTime, csCountDown];
  CommandTimeoutTimerInterval = 1000;

var
  // Lista de clientes. Cada vez que se crea un nuevo cliente este es agregado a la lista.
  ClientList: TList;

// Busca un cliente con el respectivo nombre en la lista de clientes.
function FindHostName(const Host: string): TClient;

//***
function ReadStatusFile(Client: TClient): Integer;
function SaveStatusFile(Client: TClient): Boolean;
function SaveBase64StreamToImageFile(const Stream: string; Picture: TBitmap;
  const FileName: string): string;
procedure SendServerNotifyCommand(const AClient: TClient;
  const Command: string); overload;  
implementation

uses
  IniFiles, Commands, IdBaseComponent, IdStreamVCL,
  Utils {$IFNDEF CONSOLE}, VisualUtils{$ENDIF}, IdException, Math, DateUtils,
  Threads, Forms, ExceptionHandler, ServerUtils, ServerMain;


{ Utils }

procedure SendServerNotifyCommand(const AClient: TClient;
  const Command: string); overload;
var
  ServStr: string;
  Host: string;
  Port: Integer;
  ServList: TStrings;
  C: Integer;
begin
  ServList := ServerMainForm.GetRegisteredServers;
  for C := 0 to ServList.Count - 1 do
  begin
    ServStr := ServList[C];
    Host := ExtractStr(ServStr, ':');
    Port := StrToIntDef(ServStr, 0);
    if (Host <> '') and (not SameText(Host, MyGetHostName)) and (Port > 0) then
      TServerNotifyThread.Create(AClient, Command, Host, Port);
  end;
end;

const
  sStatus = 'Status';
  sStartTime = 'StartTime';
  sAllowedTime = 'AllowedTime';
  sTarIndex = 'TarIndex';
  sWasInCountDown = 'WasInCountDown';
  sPaused = 'Paused';
  sMACAddress = 'MAC';

var
  GStatusFile: TIniFile = nil;

function SaveBase64StreamToImageFile(const Stream: string; Picture: TBitmap;
  const FileName: string): string;
var
  Graphic: TGraphic;
  Decode: TIdDecoderMIME;
  MemStream: TMemoryStream;
  IdStream: TIdStreamVCL;
  IsPNGImage: Boolean;
  FileExt: string;
begin
  MemStream := TMemoryStream.Create;
  try
    // Se decodifica de Base64 a binario
    Decode := TIdDecoderMIME.Create(nil);
    IdStream := TIdStreamVCL.Create(MemStream);
    try
       Decode.DecodeBegin(IdStream);
       Decode.Decode(Stream);
       Decode.DecodeEnd;
       //Stream := ''; // Para liberar memoria
    finally
      IdStream.Free;
      Decode.Free;
    end;

    IsPNGImage := StreamIsPNGImage(MemStream);

    if Picture <> nil then
    begin
      if IsPNGImage then
        Graphic := TPNGObject.Create
      else
        Graphic := TJPEGImage.Create;
      try
        MemStream.Position := 0;
        Graphic.LoadFromStream(MemStream);
        Picture.Assign(Graphic);
      finally
        Graphic.Free;
      end;
    end;

    if FileName <> '' then
    begin
      if IsPNGImage then
        FileExt := '.png'
      else
        FileExt := '.jpg';
      Result := ChangeFileExt(FileName, FileExt);
      if not DirectoryExists(ExtractFileDir(REsult)) then
        ForceDirectories(ExtractFileDir(Result));
      MemStream.SaveToFile(Result);
    end;
  finally
    MemStream.Free;
  end;
end;

procedure CreateStatusFile;
begin
  if GStatusFile = nil then
    GStatusFile := TIniFile.Create(GetWorkPath + 'pcots.status');
end;

function SaveStatusFile(Client: TClient): Boolean;
begin
  Result := True;
  try
    CreateStatusFile;
    GStatusFile.WriteInteger(Client.HostName, sTarIndex, Client.TarifaIndex);
    GStatusFile.WriteDateTime(Client.HostName, sStartTime, Client.StartTime);
    GStatusFile.WriteBool(Client.HostName, sPaused, Client.TimerPaused);
    if Client.Status = csFreeTime then
      GStatusFile.WriteInteger(Client.HostName, sStatus, Client.GetElapsedTime)
    else if Client.Status = csCountDown then
    begin
      GStatusFile.WriteInteger(Client.HostName, sStatus, 0 - Client.GetTime);
      GStatusFile.WriteInteger(Client.HostName, sAllowedTime, Client.AllowedTime);
    end else
    begin
      GStatusFile.WriteInteger(Client.HostName, sStatus, 0);
      GStatusFile.WriteDateTime(Client.HostName, sStartTime, -1);
    end;
  except
    Result := False;
  end;
end;

function ReadStatusFile(Client: TClient): Integer;
var
  AllowedTime: Cardinal;
begin
  CreateStatusFile;
  Client.StartTime := GStatusFile.ReadDateTime(Client.HostName, sStartTime, Now);
  AllowedTime := GStatusFile.ReadInteger(Client.HostName, sAllowedTime, Client.AllowedTime);
  Client.SetAllowedTimeClient(AllowedTime);
  Result := GStatusFile.ReadInteger(Client.HostName, sStatus, 0);
  if Client.DisableCommandsToClient then
  begin
    if Result < 0 then
      Result := 0 - (Client.AllowedTime - SecondsBetween(Now, Client.StartTime))
    else if Result > 0 then
      Result := SecondsBetween(Now, Client.StartTime);
  end;
  if GStatusFile.ReadBool(Client.HostName, sPaused, False) then
    Client.PauseClient(False, True);
end;

function FindHostName(const Host: string): TClient;
var
  C: Integer;
begin
  for C := 0 to ClientList.Count - 1 do
  begin
    Result := TClient(ClientList[C]);
    if SameText(Result.HostName, Host) or
      (GStack.IsIP(Host) and SameText(Result.FIPAddress, Host))then
        Exit;
  end;
  Result := nil;
end;

{ THMPCOTThread }

constructor THMPCOTThread.Create(CreateSuspended: Boolean);
begin
  inherited Create(CreateSuspended);
  FreeOnTerminate := True;
  if FClient <> nil then
  begin
    FClient.CreateCommandTimeoutTimer;
    FClient.DoOnCommandThreadStart;
  end;
end;

procedure THMPCOTThread.HandleException;
begin
  if FException <> nil then
    Application.HandleException(FException);
end;


procedure THMPCOTThread.ThreadTerminate;
begin
  Terminate;                            
  if FClient <> nil then
  begin
    FreeAndnil(FClient.FCommandTimeoutTimer);
    FClient.DoOnCommandThreadFinish;
    FClient.Thread := nil;
  end;
end;

procedure THMPCOTThread.DoTerminate;
begin
  Synchronize(ThreadTerminate);
  // Se resetea el valor
  if FClient <> nil then
    FClient.FSilentCommandError := False;
end;

function THMPCOTThread.InternalSendCommand(const Command: string;
  const USerName: string = ''; const Password: string = '';
   Host: string = ''; Port: Integer = 0): string;
begin
  if (FClient <> nil) and FClient.DisableCommandsToClient then
  begin
    Result := cmdOk;
    Exit;
  end;

  if FRexecClient = nil then
    FRexecClient := TIdRexec.Create(nil);
  try
    if USerName <> '' then
      FRexecClient.Username := USerName
    else
      FRexecClient.Username := cmdRexecServerUserName;
    if Password <> '' then
      FRexecClient.Password := Password
    else
      FRexecClient.Password := cmdRexecServerPassword;

    if Host = '' then
      FRexecClient.Host := Trim(FClient.HostName)
    else
      FRexecClient.Host := Host;
    if Port = 0 then
      FRexecClient.Port := FClient.Port
    else
      FRexecClient.Port := Port;

    FRexecClient.UseStdError := False;


    Result := '';
    try
      Result := Trim(FRexecClient.Execute(Command));
    except
        on E: EIdSilentException do
          { NADA }
        else
          Result := cmdNoResponce;
    end;
  finally
    FreeAndNil(FRexecClient);
  end;
end;

destructor THMPCOTThread.Destroy;
begin
  FRexecClient.Free;
  inherited Destroy;
end;

{ TExecuteCommandThread }

constructor TExecuteCommandThread.Create(AClient: TClient;
  const Command: string);
begin
  FClient := AClient;
  FClient.Thread := Self;
  FCommand := Command;
  inherited Create(False);
end;

destructor TExecuteCommandThread.Destroy;
begin
  Terminate;
  inherited Destroy;
end;

procedure TExecuteCommandThread.Execute;
begin
  if Terminated then
    Exit;
  try
    //Sleep(60000); { <-- test purposes }
    FCommandResult := InternalSendCommand(FCommand);
  except
    on E: Exception do
      FCommandResult := cmdError + E.Message;
  end;
end;

procedure TExecuteCommandThread.ThreadTerminate;
begin
  { nada }
  inherited ThreadTerminate;
end;

{ TServerNotifyThread }

constructor TServerNotifyThread.Create(AClient: TClient; const ACommand,
  AHost: string; APort: Integer);
begin
  FHost := AHost;
  FPort := APort;
  FCommand := ACommand;
  FClient := AClient;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TServerNotifyThread.Execute;
begin
  if Terminated then
    Exit;
  try
    //Sleep(5000); { <-- test purposes }
    if (FClient = nil) or (FClient.FUseThreadCommand) then
      Sleep(1500);
    FCommandResult := InternalSendCommand(FCommand);
  except
    on E: Exception do
      FCommandResult := cmdError + E.Message;
  end;
end;

function TServerNotifyThread.InternalSendCommand(
  const Command: string; const USerName: string = '';
    const Password: string = ''; Host: string = ''; Port: Integer = 0): string;
begin
  if FRexecClient = nil then
    FRexecClient := TIdRexec.Create(nil);
  try
    FRexecClient.Username := cmdRexecClientUserName;
    FRexecClient.Password := cmdRexecClientPassword;
    FRexecClient.Host := FHost;
    FRexecClient.Port := FPort;
    FRexecClient.UseStdError := False;
    Result := '';
    try
      Result := Trim(FRexecClient.Execute(Command));
    except
        on E: EIdSilentException do
          { NADA }
        else
          Result := cmdNoResponce;
    end;
  finally
    FreeAndNil(FRexecClient);
  end;
end;

{ TSendMultyClientFile }

constructor TSendMultyClientFile.Create(Clients: TClientArray;
  const FileName: string; SaveLocation: string; AutExec: Boolean);
begin
  FFileName := FileName;
  FSaveLocation := SaveLocation;
  FAutoExec := AutExec;
  FClients := Clients;
  inherited Create(False);
end;

procedure TSendMultyClientFile.EndSendFile;
begin
  FreeAndNil(FCurrClient.FCommandTimeoutTimer);
  FCurrClient.DoOnCommandThreadFinish;
  FCurrClient.Thread := nil;
  with ServerMainForm do
  begin
    HideCommunicatingPanel;
    if CurrentClient = FCurrClient then
      ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);
  end;
end;

procedure TSendMultyClientFile.Execute;
var
  FileData: string;
  C: Integer;
begin
  FileData := GetFileContends64(FFileName);
  for C := 0 to Length(FClients) - 1 do
  begin
    FCurrClient := FClients[C];
    Synchronize(StartSendFile);
    FCommandResponse := cmdNoResponce;
    try
      try
        FCommandResponse := FCurrClient.SendFile(FFileName, FSaveLocation,
          FAutoExec, FileData, ctDontUse);
      except
        Application.HandleException(Self);
      end;
      Synchronize(ProsesCommandResponse);
    finally
      Synchronize(EndSendFile);
    end;
  end;
end;

{procedure TSendMultyClientFile.LogEvent;
begin
  ServerMainForm.LogEvent(Format('Archivo %s enviado a %s',
    [FFileName, FCurrClient.HostName]));
end;}

procedure TSendMultyClientFile.ProsesCommandResponse;
begin
  ServerMainForm.ProsessThreadCommandResponse(FCurrClient, cmdSendFile,
    FCommandResponse);
end;

procedure TSendMultyClientFile.StartSendFile;
begin
  FCurrClient.Thread := Self;
  FCurrClient.CreateCommandTimeoutTimer;
  FCurrClient.DoOnCommandThreadStart;
end;

{ TClient }

procedure TClient.CheckResponse(const CommandResult: string; Abort: Boolean = True);
begin
  if CommandResult = cmdNoResponce then
  begin
{$IFDEF CONSOLE}
    WriteLn(FHostName + ' don''t respond.');
{$ELSE}
    if FThread = nil then
      ErrorDlg('DontRespondFmt', [FHostName]);
{$ENDIF}
    if Abort then
      SysUtils.Abort;
  end;
end;

constructor TClient.Create(const AHostName: string; aLab: TLab);
(*
 *   Crea e inicializa el componenete
 *)
begin
  FHostName := AHostName;
  FPort := Id_PORT_exec;
  FRexecClient := nil;
  FStatus := csUnknow;
  FLab := aLab;
  FStartTime := -1;
  FAllowedTimeClient := 0;
  FUseThreadCommand := True;
  FTarifaIndex := -1;
  if ClientList = nil then
    ClientList := TList.Create;
  ClientList.Add(Self);
end;

destructor TClient.Destroy;
(*
 *  Destruye el componente y finaliza los objetos relacionados
 *)
begin
  ClientList.Remove(Self);
  if ClientList.Count = 0 then
    FreeAndNil(ClientList);
  FRexecClient.Free;
  SaveStatusFile(Self);

  {if FThread <> nil then
  begin
    FThread.Terminate;
    TerminateThread(FThread.Handle, 0);
    FThread.Free;
  end;}

  inherited Destroy;
end;

function TClient.GetAllowedTime: Cardinal;
(*
 *  Retorna la cantidad de tiempo permitido para uso del cliente.
 *  Solo en caso de que se este usando la cuenta regresiva.
 *)
begin
  if FAllowedTimeClient = 0 then
    Result := FAllowedTime
  else
    Result := FAllowedTimeClient;
end;

procedure TClient.SetAllowedTimeClient(const AAllowed: Cardinal);
begin
  FAllowedTimeClient := AAllowed;
end;

function TClient.GetTime: Cardinal;
begin
  if FStatus in csInUse then
    UpdateTimer(False);
  Result := FTime;
end;

function TClient.GetStatusProp: TClientStatus;
begin
  if FStatus in csInUse then
    UpdateTimer(False);
  if (FThread <> nil) and (not FThread.Terminated) then
    Result := csCommunicating
  else
    Result := FStatus;
end;

function TClient.GetFullNameLab(const Delim: string = '.'): string;
begin
  Result := Lab.LabName + Delim + HostName;
end;

function TClient.GetKeylog(Strings: TStrings): Boolean;
var
  ResultText: string;
begin
  ResultText := SendCommand(cmdGetKeylog);
  Result := cmdError <> ResultText;
  Strings.Text := ResultText;
end;

function TClient.DeleteKeyLog: Boolean;
begin
  Result := SendCommand(cmdDeleteKeylog) = cmdOk;
end;

function TClient.GetElapsedTime: Cardinal;
begin
  if GetStatusProp = csFreeTime then
    Result := FTime
  else if GetStatusProp = csCountDown then
    Result := GetAllowedTime - FTime
  else
    Result := 0;
end;

function TClient.GetFullName: string;
var
  IPAddress: string;
begin
  Result := HostName;
  if FShowIPInFullName then
  begin
    IPAddress := GetIPAddress;
    if (IPAddress <> '') then
    Result := Format('%s (%s)', [Result, IPAddress])
  end;
end;

function TClient.GetIPAddress: string;
begin
  if FDisableCommandsToClient then
  begin
    Result := '';
    Exit;
  end;

  if FPreConfigIPAddress <> '' then
  begin
    Result := FPreConfigIPAddress;
    FIPAddress := FPreConfigIPAddress;
    Exit;
  end;

  if FIPAddress = 'NOIP' then
  begin
    Result := '';
    Exit;
  end;

  if FIPAddress = '' then
  try
    FIPAddress := GStack.ResolveHost(FHostName);
  except
    FIPAddress := 'NOIP';
  end;
  Result := FIPAddress;
  if Result = cmdNoResponce then
    Result := '';
end;

function TClient.GetOSInfo: string;
begin
  Result := SendCommand(cmdGetOSInfo, FUseThreadCommand);
  CheckResponse(Result);
end;

function TClient.GetScreenShotStream: string;
begin
  Result := SendCommand(cmdGetScreenShoot, FUseThreadCommand);
  CheckResponse(Result);
end;

function TClient.GetScreenShot(Picture: TBitmap;
  const SaveFileName: string = ''): Boolean;
(*
 * Obtiene una imagen de la pantalla del cliente.
 *
 * Si tiene éxito el objeto Picture contendrá un mapa de bits de la pantalla y
 * retorna True, de lo contrario retorna False y el contenido de Picture es
 * indefinido. Si  SaveFileName es especificado la imagen se guardará en el archivo
 * indicado por SaveFileName
 *
 *)
var
  ResultStream: string;
begin
  Result := True;
  ResultStream := GetScreenShotStream;

  if (ResultStream <> cmdCmdThreadExecuted) or (ResultStream <> cmdCmdThreadRunning) then
  begin
    Exit;
  end;

  if (ResultStream = cmdGetScreenShootError) or
    (ResultStream = cmdGetScreenShootDisabled) or (ResultStream = '') then
  begin
    Result := False;
    Exit;
  end;

  FLastScreenShootFileName := SaveBase64StreamToImageFile(ResultStream,
    Picture, SaveFileName);
end;

(*procedure TClient.NotifyInputTimerTimer(Sender: TObject);
const
  MaxNotifyInputTimerCounter = 8;
begin
  if NotifyInputTimerCounter = MaxNotifyInputTimerCounter then
  begin
    NotifyInputTimerCounter := 0;
    FreeAndNil(FNotifyInputTimer);
    Exit;
  end;
  Inc(NotifyInputTimerCounter);
  if Assigned(FOnNotifyInput) then
    case NotifyInputTimerCounter of
      1: FOnNotifyInput(Self, nisStart);
      MaxNotifyInputTimerCounter - 1: FOnNotifyInput(Self, nisStop);
    else
      if (NotifyInputTimerCounter mod 2) = 0 then
        FOnNotifyInput(Self, nisPar)
      else
        FOnNotifyInput(Self, nisNon)
    end;
end;*)

procedure TClient.NotifyPrint(const Params: TClientNotifyPrintParams);
begin
  if Assigned(FOnPrintNotify) then
    FOnPrintNotify(Self, Params);
end;

procedure TClient.NotifyInput;
begin
(*  if FNotifyInputTimer <> nil then
    Exit;
  FNotifyInputTimer := TTimer.Create(nil);
  FNotifyInputTimer.Interval := 1000;
  FNotifyInputTimer.OnTimer := NotifyInputTimerTimer;
  FNotifyInputTimer.Enabled := True;*)
end;

procedure TClient.FreezyScreen(const Freezy: Boolean);
begin
  if FStatus = csVacant then
    Exit;
  if Freezy then
    SendCommand(cmdFreezyScreen, FUseThreadCommand)
  else
    SendCommand(cmdUnFreezyScreen, FUseThreadCommand);
end;

function TClient.GetStatusFromStr(const StatusStr: string;
  var Status: Integer; var Paused: Boolean;
  AutoStartTimer: Boolean): Boolean;
var
  S: string;
  Secs: Cardinal;
begin
  if DisableCommandsToClient and (StatusStr = cmdOk) then
  begin
    Result := True;
    FStatus := csDisabled;
    Status := ReadStatusFile(Self);
    Exit;
  end;

  Result := StatusStr <> cmdClientGetStatusResponseError;
  if not Result then
    Exit;
  try
    Paused := IsCommand(StatusStr, cmdClientGetStatusResponsePausedRemainderTime) or
      IsCommand(StatusStr, cmdClientGetStatusResponsePausedFreeTime);
    if IsCommand(StatusStr, cmdClientGetStatusResponseVacant) then
    begin
      FAllowedTimeClient := StrToInt64(GetCommandParams(cmdClientGetStatusResponseVacant, StatusStr));
      Status := 0;
      FStatus := csVacant;
    end else
    if IsCommand(StatusStr, cmdClientGetStatusResponseRemainderTime) or
      IsCommand(StatusStr, cmdClientGetStatusResponsePausedRemainderTime) then
    begin
      if Paused then
        S := GetCommandParams(cmdClientGetStatusResponsePausedRemainderTime, StatusStr)
      else
        S := GetCommandParams(cmdClientGetStatusResponseRemainderTime, StatusStr);
      Secs := StrToInt64(ExtractStr(S, ';'));
      FAllowedTimeClient := StrToInt64(ExtractStr(S, ';'));
      if (FAllowedTimeClient > 0) and (Secs > 0) then
      begin
        if AutoStartTimer then
        begin
          StartTimer(Secs, True, False);
          if Paused then
            PauseClient(False);
        end;
        Status := 0 - Secs;
        FStatus := csCountDown;
      end else
      begin
        Status := 0;
        FStatus := csVacant;
      end;
    end else
    if IsCommand(StatusStr, cmdClientGetStatusResponseFreeTime) or
      IsCommand(StatusStr, cmdClientGetStatusResponsePausedFreeTime) then
    begin
      if Paused then
        Secs := StrToInt64(GetCommandParams(cmdClientGetStatusResponsePausedFreeTime, StatusStr))
      else
        Secs := StrToInt64(GetCommandParams(cmdClientGetStatusResponseFreeTime, StatusStr));
      if AutoStartTimer then
      begin
        StartTimer(Secs, True, True);
        UpdateStartTickCount(Secs);
        if Paused then
          PauseClient(False);
      end;
      Status := Secs;
      FStatus := csFreeTime;
    end else
      SysUtils.Abort;
  except
    Result := False;
  end;
end;

function TClient.GetStatus(var Status: Integer; var Paused: Boolean;
  AutoStartTimer: Boolean = True): Boolean;
(*
 *  Obtiene el estado del cliente.
 *
 *  Status = 0 cuando el cliente está disponible.
 *  Cuando el cliente esta en modo de tiempo ilimitados status es un numero
 *  positivo con la cantidad de segundos transcurridos desde el inicio,
 *  cuando el cliente esta en modo de cuenta regresiva Status es igual a
 *  la cantidad negativa de segundos restante.
 *)
begin
  Result := GetStatusFromStr(SendCommand(cmdClientGetStatus),
    Status, Paused, AutoStartTimer);
end;

function TClient.GetVersion: string;
begin
  Result := SendCommand(cmdGetVersion, FUseThreadCommand);
  CheckResponse(Result);
end;

function TClient.PowerOffClient: Boolean;
(*
 *  Apaga la maquina cliente.
 *
 *  Devuelve True si se apaga correctamente y False si no se puede apagar.
 *)
var
  S: string;
begin
  S := SendCommand(cmdPowerOffClient, FUseThreadCommand);
  CheckResponse(S);
  Result := S <> cmdNoResponce;
  if Result then
    FStatus := csUnknow;
end;

(*
 *  Reinicia la maquina cliente
 *
 *  Devuelve True se reinicia correctamente y False si no se puede reiniciar.
 *)
function TClient.RestartClient: Boolean;
var
  S: string;
begin
  S := SendCommand(cmdRestartClient, FUseThreadCommand);
  CheckResponse(S);
  Result := S <> cmdNoResponce;
end;

function TClient.SendCommand(const Command: string; UseThread: Boolean = False): string;
(*
 * Envia comandos al cliente.
 *
 * Si el cliente recibio el comando devuelve el resultado de este de lo contrario
 * devuelve sNoResponce
 *)
begin
  if FDisableCommandsToClient then
  begin
    Result := cmdOk;
    Exit;
  end;

  // Asegura que no se intente ejecutar mas de un comando al mismo tiempo
  if (FThread <> nil) and (Thread is TExecuteCommandThread) then
  begin
    Result := cmdCmdThreadRunning;
    Exit;
  end;

  if UseThread then
  begin
    FThread := TExecuteCommandThread.Create(Self, Command);
    Result := cmdCmdThreadExecuted;
    Exit;
  end;

  if FRexecClient = nil then
    FRexecClient := TIdRexec.Create(nil);
  try

    FRexecClient.Username := cmdRexecServerUserName;
    FRexecClient.Password := cmdRexecServerPassword;

    FRexecClient.Host := Trim(Self.FHostName);
    FRexecClient.Port := Self.FPort;
    FRexecClient.UseStdError := False;

    try
      Result := Trim(FRexecClient.Execute(Command));
    except
        on E: EIdSilentException do
          { NADA }
        else
          Result := cmdNoResponce;
    end;
    // Fuerza a que se cree el cliente en cada commando
    // Util cuando los clientes no responden
  finally
    FreeAndNil(FRexecClient);
  end;
end;

function TClient.SendMessage(const AMessage: string): string;
(*
 * Muestra un mensaje de texto en la pantalla del cliente
 *
 * Si el mensaje no fue recibido devuelve cadena 'ERROR!'
 *)
begin
  Result := SendCommand(Format('%s "%s"', [cmdMessage, AMessage]), FUseThreadCommand);
end;

procedure TClient.SetDesktopWallpaper(const FileName: string);
begin
  CheckResponse(SendCommand(cmdSetWallDesktopWallpaper +
    GetFileContends64(FileName), FUseThreadCommand));
end;

procedure TClient.SetBackGrount(const FileName: string);
(*
 * Cambia la imagen de fondo de la pantalla bloqueadora del cliente.
 *)
begin
  CheckResponse(SendCommand(cmdChangeClientBackGround +
    GetFileContends64(FileName), FUseThreadCommand));
end;

procedure TClient.SetWithoutResponse;
begin
  StopTimer(caNone);
  FStatus := csUnknow;
end;

procedure TClient.HideTimerForm;
begin
  CheckResponse(SendCommand(cmdHideTimerForm, FUseThreadCommand));
end;

procedure TClient.ShowTimerForm;
begin
  CheckResponse(SendCommand(cmdShowTimerForm, FUseThreadCommand));
end;

procedure TClient.StartTimer(const ATime: Cardinal = 0; DontSendCommand: Boolean = False;
   ForceFreeTime: Boolean = False; AInternalStartTimer: Boolean = True);
(*
 *  Desbloquea la pantalla del cliente e inicia la cuenta del tiempo de uso.
 *
 *  ATime es la cantidad de segundos que el cliente debe estar desbloqueado.
 *  Si se desea mantener el cliente desbloqueado por tiempo indefinido ATime debe
 *  ser igual acero.
 *)
begin
  if GetStatusProp in csInUse then
    FillUndoInfo
  else
    FUndoInfo.Valid := False;

  if not DontSendCommand then
    try CheckResponse(SendCommand(cmdStartTimer + IntToStr(ATime), FUseThreadCommand)); except end;
  FStartTickCount := IdGlobal.Ticks;
  FTime := ATime;
  FAllowedTime := FTime;
  FFreeTime := (FTime = 0) or ForceFreeTime;
  if FFreeTime and (FTime = 0) then
    FTime := 1;
  if FFreeTime then
    FStatus := csFreeTime
  else
    FStatus := csCountDown;
  UpdateTimer;
  if Assigned(FOnStartTimer) then
    FOnStartTimer(Self);
end;

procedure TClient.StopTimer(ClientAction: Integer = caLockSecreen);
(*
 *  Detiene la cuenta del tiempo de uso del cliente y bloquea la pantalla de
 *  de este.
 *)
const
  ActionStrs: array[0..4] of string = (cmdStopTimerPowerOffMon, cmdStopTimerLockScr,
    cmdStopTimerRestart, cmdStopTimerSuspend, cmdStopTimerPowerOff);
begin
  if not ((FTime = 0) or (Integer(FTime) < 0) and (FStatus = csCountDown)) then
    FillUndoInfo;
  FTimerPaused := False;
  if FDisableCommandsToClient then
    FStatus := csDisabled
  else
    FStatus := csVacant;
  if ClientAction > caNone then
    try CheckResponse(SendCommand(cmdStopTimer +
      ActionStrs[ClientAction], FUseThreadCommand)); except { nada } end;
  if Assigned(FOnStopTimer) then
    FOnStopTimer(Self);
  SaveStatusFile(Self);
end;

procedure TClient.SyncClientWithServer(OldStatus: TClientStatus);
var
  S: string;
begin
  if FFreeTime then
    S := SendCommand(cmdContinueFreeTimer + IntToStr(FTime), FUseThreadCommand)
  else
    S := SendCommand(cmdContinueCountDown + IntToStr(FTime) + ';' + IntToStr(GetAllowedTime), FUseThreadCommand);
  CheckResponse(S);
  FStatus := OldStatus;
end;

procedure TClient.ClearAllowedTimeClient;
begin
  FAllowedTimeClient := 0;
end;

procedure TClient.TranslateData(SourceCliente: TClient);
(*
 *  Asigna los datos de conteo de tiempo de SourceCliente al cliente que llama
 *  el método.
 *)
var
  S: string;
begin
  if SourceCliente.FFreeTime then
    S := SendCommand(cmdContinueFreeTimer + IntToStr(SourceCliente.FTime), FUseThreadCommand)
  else
    S := SendCommand(cmdContinueCountDown + IntToStr(SourceCliente.FTime) + ';' +
      IntToStr(SourceCliente.GetAllowedTime), FUseThreadCommand);
  CheckResponse(S, False);
  if SourceCliente <> Self then
  begin
    StartTimer(SourceCliente.FTime, True, SourceCliente.FFreeTime);
    FStartTickCount := SourceCliente.FStartTickCount;
    FAllowedTime := SourceCliente.FAllowedTime;
    FAllowedTimeClient := SourceCliente.FAllowedTimeClient;
    FStartTime := SourceCliente.StartTime;
    SourceCliente.StopTimer;
  end;
end;

procedure TClient.UpdateStartTickCount(const Secs: Cardinal);
begin
  FStartTickCount := IdGlobal.Ticks - Secs * 1000;
end;

procedure TClient.UpdateTimer(CallEvent: Boolean = True);
(*
 *  Actualiza el contador del tiempo de uso del cliente y si el tiempo se acabo
 *  detiene el contador y bloquea la pantalla del cliente.
 *)
var
  TimerStoped: Boolean;
  Error: Boolean;
begin
  if FTimerPaused then
    Exit;
  TimerStoped := False;
  if FFreeTime then
    FTime := (IdGlobal.Ticks - FStartTickCount) div 1000
  else begin
    Error := (FAllowedTime = 0) or (FStartTickCount = 0);
    if not Error then
      FTime := FAllowedTime - ((IdGlobal.Ticks - FStartTickCount) div 1000);
    if ((FTime = 0) or (Integer(FTime) < 0) and (FStatus = csCountDown)) and
      not Error then
    begin
      MustCobrar := True;
      StopTimer(caLockSecreenPowerOfMonitor);
      TimerStoped := True;
    end;
  end;
  if CallEvent and (not TimerStoped) and Assigned(FOnUpdateTimer) then
    FOnUpdateTimer(Self);
end;


procedure TClient.PauseClient(LockScreen: Boolean;
  DisableDontRespondAlert: Boolean = False);
var
  SaveCmdThreadNoError: Boolean;
  S: string;
begin
  if FTimerPaused = True then
    Exit;
  FPausedTickCount := IdGlobal.Ticks;
  FTimerPaused := True;
  SaveCmdThreadNoError := FCmdThreadNoError;
  FCmdThreadNoError := DisableDontRespondAlert;
  if LockScreen then
    S := SendCommand(cmdPauseclientLockScreen, FUseThreadCommand)
  else
    S := SendCommand(cmdPauseClient, FUseThreadCommand);
  FCmdThreadNoError := SaveCmdThreadNoError;

  if not DisableDontRespondAlert then
    CheckResponse(S);
end;

procedure TClient.ReanudeClient;
begin
  if FTimerPaused = False then
    Exit;
  FSilentCommandError := True;  
  FStartTickCount := FStartTickCount + (IdGlobal.Ticks - FPausedTickCount);
  FTimerPaused := False;
  TranslateData(Self);
end;

function TClient.GetMACAddress(Update: Boolean): string;
begin
  CreateStatusFile;
  Result := GStatusFile.ReadString(HostName, sMACAddress, '');
  if ((Result = '') or Update) and not FDisableCommandsToClient then
  begin
    Result := Utils.GetMACAddress(HostName);
    if ((Result = '') or (Result = '000000000000')) and (FStatus <> csUnknow) then
      Result := SendCommand(cmdGetMACAddress);
    if (Result <> '') and (Result <> '000000000000') and (Result <> cmdError)
      and (Result <> cmdOk) and (Result <> cmdNoResponce) then
        UpdateMACAddress(Result)
    else
       Result := '';
  end;
end;

function TClient.GetIsCommunicating: Boolean;
begin
  Result := FThread <> nil;
end;

procedure TClient.CancelCommandThread;
begin
  if FThread = nil then
    Exit;
  FThread.Terminate;
  FreeAndNil(FCommandTimeoutTimer);
  DoOnCommandThreadCanceled;
  TerminateThread(FThread.Handle, 0);
  FreeAndNil(FThread);
end;

procedure TClient.DoOnCommandThreadFinish;
begin
  if Assigned(FOnCommandThreadFinish) then
    FOnCommandThreadFinish(Self);
end;

procedure TClient.DoOnCommandThreadStart;
begin
  if Assigned(FOnCommandThreadStart) then
    FOnCommandThreadStart(Self);
end;

procedure TClient.DoOnCommandThreadCanceled;
begin
  if Assigned(FOnCommandThreadCanceled) then
    FOnCommandThreadCanceled(Self);
end;

procedure TClient.CommandTimeoutTimerTimer(Sender: TObject);
begin
  FreeAndNil(FCommandTimeoutTimer);
  if Assigned(FOnCommandTimeout) then
    FOnCommandTimeout(Self);
end;

procedure TClient.CreateCommandTimeoutTimer;
begin
  if FCommandTimeoutTimer = nil then
  begin
    FCommandTimeoutTimer := TTimer.Create(Application);
    FCommandTimeoutTimer.Interval := CommandTimeoutTimerInterval;
    FCommandTimeoutTimer.OnTimer := CommandTimeoutTimerTimer;
  end;
end;

function TClient.GetIsCommandTimeOut: Boolean;
begin
  Result := (FThread <> nil) and (FCommandTimeoutTimer = nil);
end;

procedure TClient.UpdateMACAddress(const MACAddr: string);
begin
  CreateStatusFile;
  GStatusFile.WriteString(HostName, sMACAddress,
    StringReplace(Trim(MACAddr), '-', '', [rfReplaceAll]));
end;

procedure TClient.PowerOnOffScreen(PowerOn: Boolean);
begin
  if PowerOn then
    CheckResponse(SendCommand(cmdMonitorPowerOn, FUseThreadCommand))
  else
    CheckResponse(SendCommand(cmdMonitorPowerOff, FUseThreadCommand));
end;


procedure TClient.SetVNCOption(const OptionName: string;
  OptionValue: Integer);
begin
  CheckResponse(SendCommand(cmdSetVNCOption + OptionName +
    Format(':%d', [OptionValue]), FUseThreadCommand))
end;

procedure TClient.DeleteVNCOption(const OptionName: string);
begin
  SetVNCOption(OptionName, -1);
end;

procedure TClient.SetVNCOptions(OptionNames: string;
  OptionValues: array of Integer);
var
  S: string;
  I, Val: Integer;
begin
  S := '';
  I := 0;
  repeat
    S := S + ExtractStr(OptionNames, ',');
    if I < Length(OptionValues) then
      Val := OptionValues[I]
    else
      Val := -1;
    S := S + Format(':%d;', [Val]);
    Inc(I);
  until (OptionNames = '');
  SetLength(S, Length(S) - 1);

  CheckResponse(SendCommand(cmdSetVNCOption + S, FUseThreadCommand))
end;

function TClient.SendFile(const FileName, SaveLocation: string;
  AutoExec: Boolean; const FileData: string = '';
        AUseCommandThread: TUseCommandThread = ctDefault): string;
var
  UseCommdnThread: Boolean;
begin
 UseCommdnThread := False;
 case AUseCommandThread of
   ctDefault: UseCommdnThread := FUseThreadCommand;
   ctUse: UseCommdnThread := True;
 end;

  if FileData = '' then
    Result := SendCommand(cmdSendFile + SaveLocation + '\' +
      ExtractFileName(FileName) + '|' + IntToStr(Ord(AutoExec)) + '|' +
        GetFileContends64(FileName), UseCommdnThread)
  else
    Result := SendCommand(cmdSendFile + SaveLocation + '\' +
      ExtractFileName(FileName) + '|' + IntToStr(Ord(AutoExec)) + '|' +
        FileData, UseCommdnThread);
        
  CheckResponse(Result);
end;

procedure TClient.NotifyUpdateServers;
begin
  SendServerNotifyCommand(Self, cmdServNotifyUpdateClientStatus + FHostName);
end;

procedure TClient.SetSuspendState(Himbernate: Boolean);
const
  SuspendModes: array[Boolean] of string =
    (cmdSerSuspenStateSuspend, cmdSerSuspenStateHimbernate);
begin
  CheckResponse(SendCommand(cmdSetSuspendState +
    SuspendModes[Himbernate], FUseThreadCommand));
end;

function TClient.LoggoutUserClient: Boolean;
var
  S: string;
begin
  S := SendCommand(cmdLoggoutUserClient, FUseThreadCommand);
  CheckResponse(S);
  Result := S <> cmdNoResponce;
end;

function TClient.CanPerformUndo: Boolean;
begin
  Result := FUndoInfo.Valid;
end;

procedure TClient.UndoLastStopTime;

  function GetAllowedTime: Cardinal;
  begin
    if FUndoInfo.AllowedTimeClient = 0 then
      Result := FUndoInfo.AllowedTime
    else
      Result := FUndoInfo.AllowedTimeClient;
  end;

var
  S: string;
begin
  if FUndoInfo.Valid then
  begin
    if FUndoInfo.FreeTime then
      S := SendCommand(cmdContinueFreeTimer + IntToStr(FUndoInfo.Time), FUseThreadCommand)
    else
      S := SendCommand(cmdContinueCountDown + IntToStr(FUndoInfo.Time) + ';' +
        IntToStr(GetAllowedTime), FUseThreadCommand);
    CheckResponse(S, False);

    FAllowedTime := FUndoInfo.AllowedTime;
    FAllowedTimeClient := FUndoInfo.AllowedTimeClient;
    StartTimer(FUndoInfo.Time, True, FUndoInfo.FreeTime);
    if FUndoInfo.FreeTime then
      UpdateStartTickCount(FUndoInfo.Time);
    FStartTime := FUndoInfo.StartTime;
    //FTimerPaused := FUndoInfo.Paused;
    FUndoInfo.Valid := False;
  end;
end;

procedure TClient.FillUndoInfo;
begin
  if not FUndoInfo.Valid then
  begin
    UpdateTimer(False);
    FUndoInfo.Valid := True;
    FUndoInfo.Time := FTime;
    FUndoInfo.FreeTime := FFreeTime;
    FUndoInfo.AllowedTime := FAllowedTime;
    FUndoInfo.AllowedTimeClient := FAllowedTimeClient;
    FUndoInfo.StartTime := FStartTime;
    FUndoInfo.CancelId := 0;
    FUndoInfo.FactId := 0;
    FUndoInfo.Description := 'Reiniciar tiempo';
    //FUndoInfo.Paused := FTimerPaused;
  end;
end;

procedure TClient.WaitForThread;
begin
  while FThread <> nil do
    Application.ProcessMessages;
end;

procedure TClient.SendChatMessage(const Msg: string);
begin
  CheckResponse(SendCommand(cmdChat + MyGetHostName + '|' + Msg,
    FUseThreadCommand));
end;

procedure TClient.InvalidateUndoInfo;
begin
  FUndoInfo.Valid := False;
  FUndoInfo.Description := '';
  SetLength(FUndoInfo.PrintTransIds, 0);
  SetLength(FUndoInfo.VentasTransIds, 0);
end;

procedure TClient.SetUndoTransIds(const Desc: string; TransId: Integer; const PrintIds,
  VentasIds: TIntegerDynArray);
begin
  FUndoInfo.TransId := TransId;
  FUndoInfo.Description := Desc;
  SetLength(FUndoInfo.PrintTransIds, Length(PrintIds));
  FUndoInfo.PrintTransIds := Copy(PrintIds);
  SetLength(FUndoInfo.VentasTransIds, Length(VentasIds));
  FUndoInfo.VentasTransIds := Copy(VentasIds);

  FUndoInfo.FactId := 0;
  FUndoInfo.CancelId := 0;
end;

procedure TClient.SetUndoCancelId(const Desc: string; CancelId: Integer);
begin
  FUndoInfo.CancelId := CancelId;
  FUndoInfo.Description := Desc;
  FUndoInfo.FactId := 0;
  FUndoInfo.TransId := 0;
end;

procedure TClient.SetUndoFactId(const Desc: string; FactId, TimeEntrieId: Integer);
begin
  FUndoInfo.FactId := FactId;
  FUndoInfo.Description := Desc;
  FUndoInfo.TimeEntrieId := TimeEntrieId;
  FUndoInfo.CancelId := 0;
  FUndoInfo.TransId := 0;
end;

function TClient.GetTarifaIndex: Integer;
begin
  if FTarifaIndex = -1 then
  begin
    CreateStatusFile;
    FTarifaIndex := GStatusFile.ReadInteger(Self.HostName, sTarIndex, 0);
  end;
  Result := FTarifaIndex;
end;

initialization
finalization
  while ClientList <> nil do
    try TClient(ClientList[0]).Free; except end;
  GStatusFile.Free;
end.

