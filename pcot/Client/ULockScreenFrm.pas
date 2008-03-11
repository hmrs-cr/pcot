unit ULockScreenFrm;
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
 *)

{ $Id: ULockScreenFrm.pas,v 1.54 2008/01/21 19:15:27 ranametal Exp $ }
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, IdTCPConnection, IdTCPClient, IdRemoteCMDClient,
  IdRexec, IdBaseComponent, IdComponent, IdTCPServer, IdRemoteCMDServer,
  IdRexecServer, IdContext, IniFiles, ActnList, Menus, ShellAPI, SyncObjs,
  WinSpool, PrintMonitor, InternalChat;

const
  WM_ICONTRAY = WM_USER + 1;
  HM_SHOW_WINDOW = WM_USER + 2;
  HM_PCOT_CTRL_COMMAND = WM_USER + 4;
  HM_SHOUTDOW_WARNING = WM_USER + 6;
  HM_SEND_PRINTNOTIFY = WM_USER + 8;
  HM_HALT_APP  = WM_USER + 10;

  WH_KEYBOARD_LL = 13;
  LLKHF_ALTDOWN = $20;
  PBT_APMRESUMEAUTOMATIC = $12;

  MONITOR_ON = -1;
  MONITOR_OFF = 2;
  MONITOR_STANBY = 1;

  sMainClassName = 'HMPCOT-Client-9b6423b51352df091df1165c42eb074d';
  sDefualtPassword = '202cb962ac59075b964b07152d234b70';

  sFilesSendDir = 'FilesSend';

type
  TServerConfig = class(TObject)
  private
    FHost: String;
    FPort: Integer;
  end;

  TCtrlCommand = (hmcStartTimer, hmcReloadBackground, hmcShowTimer,
     hmcFreezyScreen, hmcShowMessage, hmcClientGetStatus, hmcGetScreenShoot,
     hmcRestartComputer, hmcPowerOffClient, hmcChangeClientBackGround,
     hmcGetOSInfo, hmcGetVersion, hmcSetWallDesktopWallpaper, hmcPauseClient,
     hmcGetMACAddress, hmcMonitorPower, hmcSetVNCOption, hmcSendFile,
     hmcSetSuspendState, hmcCloseSession, hmcLockScreen, hmcChat);

  TLockScreenFrm = class(TForm)
    HostNameLabel: TLabel;
    Image: TImage;
    CopyRighLabel: TLabel;
    RelockTimer: TTimer;
    PasswordEdt: TEdit;
    PasswordTimer: TTimer;
    ActionList: TActionList;
    ShowTimerCmd: TAction;
    ExitCmd: TAction;
    AboutCmd: TAction;
    UnLockScreenCmd: TAction;
    ConfigureCmd: TAction;
    PopupMenu: TPopupMenu;
    ShowTimerItem1: TMenuItem;
    N5: TMenuItem;
    Configuracin1: TMenuItem;
    N1: TMenuItem;
    N4: TMenuItem;
    N3: TMenuItem;
    ExitItem: TMenuItem;
    Configurarescritorioremoto1: TMenuItem;
    ConfigureVNCCmd: TAction;
    Chatconadministrador1: TMenuItem;
    Reiciarcliente1: TMenuItem;
    RestartClientCmd: TAction;
    ChatCmd: TAction;
    procedure RelockTimerTimer(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PasswordTimerTimer(Sender: TObject);
    procedure PasswordEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ShowTimerCmdExecute(Sender: TObject);
    procedure ExitCmdExecute(Sender: TObject);
    procedure HideTimerCmdExecute(Sender: TObject);
    procedure AboutCmdExecute(Sender: TObject);
    procedure UnLockScreenCmdExecute(Sender: TObject);
    procedure ConfigureCmdExecute(Sender: TObject);
    procedure ConfigureVNCCmdExecute(Sender: TObject);
    procedure ConfigureVNCCmdUpdate(Sender: TObject);
    procedure ConfigureCmdUpdate(Sender: TObject);
    procedure RestartClientCmdExecute(Sender: TObject);
    procedure ShowTimerCmdUpdate(Sender: TObject);
    procedure ChatCmdExecute(Sender: TObject);
    procedure ChatCmdUpdate(Sender: TObject);
    procedure ExitCmdUpdate(Sender: TObject);
    procedure AboutCmdUpdate(Sender: TObject);
    procedure PopupMenuPopup(Sender: TObject);
  private
    FGetingStatusFromServer: Boolean;
    FCancelGetStatusFromServer: Boolean;
    FScreenSaverActive: BOOL;
    FScreenFreezed: Boolean;
    FScreenLocked: Boolean;
    FPasswordTimer: Integer;
    FCanClose: Boolean;
    FCtrlCmdStr: string;
    FLastPostCtrlCmdResult: string;
    FRexecServer: TIdRexecServer;
    FRexec: TIdRexec;
    FConfig: TIniFile;
    FForceClose: Boolean;
    FNotifyIconData: TNotifyIconData;
    FAllowEndSession: Boolean;
    FMachineShutDown: Boolean;
    FCriticalSection: TCriticalSection;
    FOldCursorPos: TPoint;
    FHookKeyBoardHandle: HHOOK;
    FDebugMode: Boolean;
    FPrintersMonitor: TPrintersMonitor;
    FExplisitClose: Boolean;
    FServerConfigList: TList;
    FLastRexecError: string;
    FEnableCommandLog: Boolean;

    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);

    procedure HMShoutdowWarning(var Msg: TMessage); message HM_SHOUTDOW_WARNING;
    procedure WMQueryEndSession(var Msg: TWMQueryEndSession); message WM_QUERYENDSESSION;
    procedure HMShowWindow(var Msg: TMessage); message HM_SHOW_WINDOW;
    procedure HMSendPrintNotify(var Msg: TMessage); message HM_SEND_PRINTNOTIFY;
    procedure HMHaltApp(var Msg: TMessage); message HM_HALT_APP;
    procedure WMPowerBroadCast(var Msg: TMessage); message WM_POWERBROADCAST;

    procedure AcomodateBackground;
    procedure LoadDefaultBackground;

    procedure StopPasswordTimer;
    procedure StartPasswordTimer;

    procedure HMPCORCtrlCommand(var Msg: TMessage); message HM_PCOT_CTRL_COMMAND;
    procedure WMIconTray(var Msg: TMessage); message WM_ICONTRAY;

    procedure AddRemoveNotifyIcon(const Add: Boolean);
    procedure UpdateTrayIconHint(const Hint: string);

    procedure RexecServerCommand(AThread: TIdContext;
      AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
    procedure RexecServerConnect(Athread: TIdContext);

    procedure ResetOldCursorPos;
    function IsOldCursorPosValid: Boolean;
    procedure ApplicationException(Sender: TObject; E: Exception);

    procedure HookKeyBoard;
    procedure UnHookKeyboard;

    procedure PrintNotify(Sender: TOBject; const Params: TPrintNotifyParams);

    function GetServerConfig(Index: Integer): TServerConfig;
    function GetServerConfigListCount: Integer;
    function AddServerConfig(const AHost: string; APort: Integer): TServerConfig;
    procedure RemoveServerConfig(ServerConfig: TServerConfig);
    function GetChatForm(const HostName: string): TInternalChatForm;
    procedure LogCommand(const Host: string; const Port: Integer;
       const Command, Result: string);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    property ScreenFreezed: Boolean read FScreenFreezed write FScreenFreezed;
    property ScreenLocked: Boolean read FScreenLocked write FScreenLocked;
    property LastPostCtrlCmdResult: string read FLastPostCtrlCmdResult;
    property Config: TIniFile read FConfig;
    property PrintersMonitor: TPrintersMonitor read FPrintersMonitor;
    property LastRexecError: string read FLastRexecError;

    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure LockScreen(const LoadDefaultBackgraund: Boolean = True);
    procedure UnLockScreen;
    procedure FreezyUnFreezyScreeen(const Freezy: Boolean);
    procedure ReloadBackground;

    procedure ShowHideTimer(const Show: Boolean);


    // Prosesa un comando en formato de cadena de caracteres y ejecuta su
    // equivalente en PostCtrlCommand o ExecCtrlCommand
    function ProcessCtrlStrCommand(const CommandLine: string): string;

    // Ejecuta ExecCtrlCommand y retorna de inmediato el resultado de
    // ExecCtrlCommand se guarda en FCtrlCmdStr.
    // Esto es util si se va ejecutar comandos que interactuen con la GUI
    // y que sean ejecutos desde un hilo de ejecucion diferente al de la GUI
    procedure PostCtrlCommand(const Command: TCtrlCommand;
      CommandData: Integer = 0; const CommandStr: string = '');

    // Ejecuta el comando especificado por el parametro command
    function ExecCtrlCommand(const Command: TCtrlCommand;
      const CommandData: Integer = 0; const CommandStr: string = ''): string;

    // Envia al servidor el comando especificado y retorna la respuesta del
    // servidor
    function InternalExecCommand(const Host: string; Port: Integer;
      const Command: string): string;
    function ExecRexecCommand(const Command: string): string;

    procedure CheckAdminPassword;

    function MD5AdminPass: string;
    function MD5BloqPass: string;

    function GetStatusFromServer: string;

    procedure ActivateRexecServer;

    procedure HideTaskBarWindow;
    procedure StartMonitoringPrinters;
  end;

var
  LockScreenFrm: TLockScreenFrm;

const
  InvalidPoint = -6;
  ifNormalSizeCenter = 0;
  ifNormalSize = 1;
  ifStretch = 2;
  ifFitToScreen = 3;


  // Parametros para el comando hmcStartTimer
  stcNormalStartTimer = 0;
  stcContinueFreeTimer = 1;
  stcContinueCountDown = 3;
  stcStopTimer = 4;
  // Parametros genericos
  stcFalse = 0;
  stcTrue = 1;

  DefaultCommandData = 0;

  sErr = '!ERR:';
  ErrL = Length(sErr);

  sDefaultBindigs = '*';

  DefaultEnableCommandLog = True;

var
  SecondInstanceFound: Boolean = False;

function CannotRun: Boolean;
implementation

uses
  Utils, VisualUtils, IdStack, UTimer, Commands, PNGImage, Jpeg, IdCoderMIME,
  IdStreamVCL, IdSocketHandle, SysInfoUtils, ExceptionHandler, UConfigForm,
  PermUtils, IdException, Math, Registry, ShlObj, SHFolder, UClientChatFrm,
  USelectListFrm, VNCUtils;

{$R *.dfm}

{ Utils }

type
  TShellFolderID = (sfDesktop, sfStartMenu, sfPrograms, sfStartup, sfSendTo,
    sfFonts, sfAppData, sfDocs, sfTemplates, sfFavorites, sfLocalAppData);
var
  ShellFoldersRead: array[Boolean, TShellFolderID] of Boolean;
  ShellFolders: array[Boolean, TShellFolderID] of String;

var
  _SetSuspendState: function (Hibernate, ForceCritical, DisableWakeEvent: BOOL): BOOL
  stdcall = nil;

function LinkAPI(const module, functionname: string): Pointer;
var
  hLib: HMODULE;
begin
  hLib := GetModulehandle(PChar(module));
  if hLib = 0 then
    hLib := LoadLibrary(PChar(module));
  if hLib <> 0 then
    Result := GetProcAddress(hLib, PChar(functionname))
  else
    Result := nil;
end;

function SetSuspendState(Hibernate, ForceCritical,
  DisableWakeEvent: Boolean): Boolean;
begin
  if not Assigned(_SetSuspendState) then
    @_SetSuspendState := LinkAPI('POWRPROF.dll', 'SetSuspendState');
  if Assigned(_SetSuspendState) then
    Result := _SetSuspendState(Hibernate, ForceCritical,
      DisableWakeEvent)
  else
    Result := False;
end;

function GetRealShellFolder(const Common: Boolean; const ID: TShellFolderID): String;

  function GetShellFolderByCSIDL(Folder: Integer): String;
  const
    CSIDL_FLAG_CREATE = $8000;
    SHGFP_TYPE_CURRENT = 0;
  var
    Res: HRESULT;
    Buf: array[0..MAX_PATH-1] of Char;
  begin
    Res := SHGetFolderPath(0, Folder, 0, SHGFP_TYPE_CURRENT, Buf);
    if Res = S_OK then
      Result := ExpandFileName(Buf)
    else begin
      Result := GetWorkPath + sFilesSendDir;
    end;
  end;

  procedure GetFolder(const Common: Boolean);
  const
    CSIDL_COMMON_STARTMENU = $0016;
    CSIDL_COMMON_PROGRAMS = $0017;
    CSIDL_COMMON_STARTUP = $0018;
    CSIDL_COMMON_DESKTOPDIRECTORY = $0019;
    CSIDL_APPDATA = $001A;
    CSIDL_LOCAL_APPDATA = $001C;
    CSIDL_COMMON_FAVORITES = $001F;
    CSIDL_COMMON_APPDATA = $0023;
    CSIDL_COMMON_TEMPLATES = $002D;
    CSIDL_COMMON_DOCUMENTS = $002E;
    FolderIDs: array[Boolean, TShellFolderID] of Integer = (
      { User }
      (CSIDL_DESKTOPDIRECTORY, CSIDL_STARTMENU, CSIDL_PROGRAMS, CSIDL_STARTUP,
       CSIDL_SENDTO, CSIDL_FONTS, CSIDL_APPDATA, CSIDL_PERSONAL,
       CSIDL_TEMPLATES, CSIDL_FAVORITES, CSIDL_LOCAL_APPDATA),
      { Common }
      (CSIDL_COMMON_DESKTOPDIRECTORY, CSIDL_COMMON_STARTMENU, CSIDL_COMMON_PROGRAMS, CSIDL_COMMON_STARTUP,
       CSIDL_SENDTO, CSIDL_FONTS, CSIDL_COMMON_APPDATA, CSIDL_COMMON_DOCUMENTS,
       CSIDL_COMMON_TEMPLATES, CSIDL_COMMON_FAVORITES, CSIDL_LOCAL_APPDATA));
  var
    Z: String;
  begin
    if not ShellFoldersRead[Common, ID] then begin
      Z := GetShellFolderByCSIDL(FolderIDs[Common, ID]);
      ShellFolders[Common, ID] := Z;
      if (Z <> '') then
        ShellFoldersRead[Common, ID] := True;
    end;
    Result := ShellFolders[Common, ID];
  end;

begin
  Result := '';
  GetFolder(Common);
  if (Result = '') and Common then
    { If it failed to get the path of a Common CSIDL, try getting the
      User version of the CSIDL instead. (Many of the Common CSIDLS are
      unsupported by Win9x.) }
    GetFolder(False);

  if Result = '' then
    Result := GetWorkPath + sFilesSendDir;

  Result := ExcludeTrailingPathDelimiter(Result);
end;

function CannotRun: Boolean;

  { Chekea paramatros de la la linea de comando y retorna TRUE si procesa alguno }
  function CheckParams: Boolean;
  var
    S: string;
    Rexec: TIdRexec;
    Config: TIniFile;
  begin
    Result := FindCmdLineSwitch('setupacls');
    if Result then
    begin
      S := ExcludeTrailingPathDelimiter(GetWorkPath);
      if not DirectoryExists(S) then
        ForceDirectories(S);
      SetFileACL(S, SPermUserModify);
      Exit;
    end;
    Result := FindCmdLineSwitch('TestServerConn');
    if Result then
    begin
      Rexec := TIdRexec.Create(Application);
      Config := TIniFile.Create(GetConfigFileName);
      try
        Config.WriteString('Install', 'ServerTestError', '');
        Rexec.Host := Config.ReadString('Server', 'Host', '192.168.1.1');
        Rexec.Port := Config.ReadInteger('Server', 'Port', 5121);
        Rexec.UseStdError := False;
        Rexec.Username := cmdRexecClientUserName;
        Rexec.Password := cmdRexecClientPassword;
        try
          S := Trim(Rexec.Execute(cmdTestConnection + GStack.HostName));
          if Rexec.ErrorReply then
            S := Trim(Rexec.ErrorMessage);
          if IsCommand(S, cmdTestConnectionOK) then
          begin
            if FindCmdLineSwitch('TestServerConnShowOkMsg') then
              MessageBox(0, PChar(GetCommandParams(cmdTestConnectionOK, S)),
                'Server test', MB_OK or MB_ICONINFORMATION);
            Exit;
          end else
          begin
            if FindCmdLineSwitch('TestServerConnShowErrorMsg') then
            begin
              if S = '' then
                S := 'Ocurrió un error al comunicarse con el servidor especificado';
              MessageBox(0, PChar(S), 'Server test', MB_OK or MB_ICONERROR);
            end;
            Halt(1);
          end;
        except
          on E: Exception do
          begin
            if FindCmdLineSwitch('TestServerConnShowErrorMsg') then
              MessageBox(0, PChar('Ocurrió un error al ' +
                'comunicarse con el servidor especificado:' + sLineBreak + sLineBreak + E.Message),
                  'Server test', MB_OK or MB_ICONERROR);
            Config.WriteString('Install', 'ServerTestError', StringReplace(E.Message, sLineBreak, '  ', [rfReplaceAll]));
            Config.UpdateFile;
            Halt(1);
          end;
        end;
      finally
        Config.Free;
        Rexec.Free;
      end;
      Exit;
    end;
  end;

  function IsRunning: Boolean;
  var
    WinHandle: HWND;
    C: Integer;
  begin
    if  FindCmdLineSwitch('mi') then
    begin
      Result := False;
      Exit;
    end;
    C := 100;
    repeat
      WinHandle := FindWindow(sMainClassName, nil);
      Result := IsWindow(WinHandle);
      if Result then
      begin
        SecondInstanceFound := True;
        PostMessage(WinHandle, HM_HALT_APP, 0, 0);
        Sleep(15);
      end;
      Dec(C);
    until (not Result) or (C = 0);
    //InfoDlg(IntToStr(C));
  end;

begin
  Result := CheckParams or IsRunning;
end;

type
  tagKBDLLHOOKSTRUCT = packed record
  vkCode: DWORD;
  scanCode: DWORD;
  flags: DWORD;
  time: DWORD;
  dwExtraInfo: DWORD;
  end;
  KBDLLHOOKSTRUCT = tagKBDLLHOOKSTRUCT;
  PKBDLLHOOKSTRUCT = ^KBDLLHOOKSTRUCT;


function LowLevelKeyboardProc(nCode: Integer;  wParam: WPARAM;
  lParam: LPARAM): LRESULT stdcall;
var
  P: PKBDLLHOOKSTRUCT;
  AltF4Pressed: Boolean;
begin
  if nCode < 0 then
  begin
    Result := CallNextHookEx(LockScreenFrm.FHookKeyBoardHandle, nCode, wParam, lParam);
    Exit;
  end;

  AltF4Pressed := False;
  P := PKBDLLHOOKSTRUCT(lParam);
  case wParam of
    WM_KEYDOWN,
    WM_SYSKEYDOWN,
    WM_KEYUP,
    WM_SYSKEYUP:
      AltF4Pressed := (p.vkCode = VK_F4) and ((p.flags and LLKHF_ALTDOWN) <> 0);
  end;

  if (AltF4Pressed) or (LockScreenFrm <> nil) and
    (LockScreenFrm.PasswordTimer.Enabled) or (not LockScreenFrm.Visible) then
  begin
    Result := 0
  end else
  begin
    Result := 1;
  end;
end;

procedure SetStreamAsDesktopWallPaper(Stream: TStream);
var
  Graphic: TGraphic;
  Bitmap: TBitmap;
  X, Y: Integer;
begin
  if StreamIsPNGImage(Stream) then
    Graphic := TPNGObject.Create
  else
    Graphic := TJPEGImage.Create;
  try
    Graphic.LoadFromStream(Stream);
    Bitmap := TBitmap.Create;
    try
      X := Screen.Width;
      Y := Screen.Height;
      if Graphic.Width > Graphic.Height then
        Y := MulDiv(Graphic.Height, X, Graphic.Width)
      else
        X := MulDiv(Graphic.Width, Y, Graphic.Height);

      Bitmap.Height := Screen.Height;
      Bitmap.Width := Screen.Width;
      Bitmap.Canvas.StretchDraw(Rect((Screen.Width - X) div 2, (Screen.Height - Y) div 2, X, Y), Graphic);
      Bitmap.SaveToFile(GetWorkPath + 'wallpaper.bmp');
    finally
      Bitmap.Free;
    end;
  finally
    Graphic.Free;
  end;
  SystemParametersInfo(SPI_SETDESKWALLPAPER, 0, PChar(GetWorkPath + 'wallpaper.bmp'),
    SPIF_UPDATEINIFILE or SPIF_SENDCHANGE);
end;

type
  TExitWindowsAction = (ewaLoggout, ewaRestart, ewaPowerOff);

function RestartComputer(Action: TExitWindowsAction): Boolean;
{ Restarts the computer. The function will NOT return if it is successful,
  since Windows kills the process immediately after sending it a WM_ENDSESSION
  message. }
var
  Token: THandle;
  TokenPriv: TTokenPrivileges;
  Flags, Rl: Cardinal;
const
  SE_SHUTDOWN_NAME = 'SeShutdownPrivilege';  { don't localize }
begin
  if Win32Platform = VER_PLATFORM_WIN32_NT then
  begin
    if not OpenProcessToken(GetCurrentProcess, TOKEN_ADJUST_PRIVILEGES or
      TOKEN_QUERY, Token ) then
    begin
      Result := False;
      Exit;
    end;

    LookupPrivilegeValue(nil, SE_SHUTDOWN_NAME, TokenPriv.Privileges[0].Luid);

    TokenPriv.PrivilegeCount := 1;
    TokenPriv.Privileges[0].Attributes := SE_PRIVILEGE_ENABLED;

    Rl := 0;
    AdjustTokenPrivileges(Token, False, TokenPriv, 0, nil, Rl);

    { Cannot test the return value of AdjustTokenPrivileges. }
    if GetLastError <> ERROR_SUCCESS then
    begin
      Result := False;
      Exit;
    end;
  end;

  Flags := EWX_LOGOFF;
  case Action of
    ewaLoggout: Flags := EWX_LOGOFF;
    ewaRestart: Flags := EWX_REBOOT;
    ewaPowerOff: Flags := EWX_POWEROFF;
  end;
  Flags := Flags or EWX_FORCE;

  if not ExitWindowsEx(Flags, 0) then
  begin
    Result := False;
    Exit;
  end;

  Result := True;
  { If ExitWindows/ExitWindowsEx were successful, program execution halts here
    (at least on Win95) }
end;

procedure ScreenShot(X: Integer; Y: Integer; Width: Integer; Height: Integer;
  Bm: TBitMap);
var
  dc: HDC; lpPal : PLOGPALETTE;
begin
  if (Width = 0) or (Height = 0) then
    Exit;
// This ScrenShot code taken from the frequent usenet postings of
// Joe C. Hecht <joehecht@gte.net>  http://home1.gte.net/joehecht/index.htm
{test width and height}
  bm.Width := Width;
  bm.Height := Height;
{get the screen dc}
  dc := GetDc(0);
  if (dc = 0) then exit;
{do we have a palette device?}
  if (GetDeviceCaps(dc, RASTERCAPS) AND
      RC_PALETTE = RC_PALETTE) then
      begin
      {allocate memory for a logical palette}
        GetMem(lpPal, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)));
      {zero it out to be neat}
        FillChar(lpPal^, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)), #0);
      {fill in the palette version}
        lpPal^.palVersion := $300;
      {grab the system palette entries}
        lpPal^.palNumEntries :=
          GetSystemPaletteEntries(dc,0,256,lpPal^.palPalEntry);
        if (lpPal^.PalNumEntries <> 0) then
            begin
            {create the palette}
            bm.Palette := CreatePalette(lpPal^);
            end;
        FreeMem(lpPal, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)));
      end;
{copy from the screen to the bitmap}
BitBlt(bm.Canvas.Handle,0,0,Width,Height,Dc,x,y,SRCCOPY);
{release the screen dc}
ReleaseDc(0, dc);
end;

function GetScreenShotEncode64: string;
var
  Bmp: TBitmap;
  Encoder: TIdEncoderMIME;
  Stream: TMemoryStream;
  IdStream: TIdStreamVCL;
begin
  Bmp := TBitmap.Create;
  try
    ScreenShot(0, 0, Screen.Width, Screen.Height, Bmp);
    Encoder := TIdEncoderMIME.Create(nil);
    try
      Stream := TMemoryStream.Create;
      IdStream := TIdStreamVCL.Create(Stream);
      try
        SaveBitmapAsPNG(Bmp, Stream);
        Stream.Position := 0;
        Result := Encoder.Encode(IdStream);
      finally
        IdStream.Free;
        Stream.Free;
      end;
    finally
      Encoder.Free;
    end;
  finally
    Bmp.Free;
  end;
end;

procedure DecodeBase64Data(const Data: string; Stream: TStream);
var
  IdStream: TIdStreamVCL;
begin
  IdStream := TIdStreamVCL.Create(Stream);
  try
    with TIdDecoderMIME.Create(nil) do
    try
      DecodeBegin(IdStream);
      Decode(Data);
      DecodeEnd;
    finally
      Free;
    end;
  finally
    IdStream.Free;
  end;
end;

{ TLockScreenFrm }

constructor TLockScreenFrm.Create(AOwner: TComponent);
var
  ServStr, ServersStr: string;

begin
  if not Assigned(Application.OnException) then
    Application.OnException := ApplicationException;

  FDebugMode := FindCmdLineSwitch('debug');

  inherited Create(AOwner);

  FConfig := TIniFile.Create(GetConfigFileName);
  FAllowEndSession := False;


  BorderStyle := bsNone;
  if not FDebugMode then
    FormStyle := fsStayOnTop;
  OnDestroy := FormDestroy;
  OnCloseQuery := FormCloseQuery;
  Color := clBlack;
  InitFont(Self);

  FCriticalSection := TCriticalSection.Create;

  FEnableCommandLog := FConfig.ReadBool('Misc', 'EnableCommandLog',
    DefaultEnableCommandLog);

  //if not SecondInstanceFound then
    //Sleep(2500);
  ActivateRexecServer;

  ServersStr := FConfig.ReadString('Server', 'Servers', '');
  while ServersStr <> '' do
  begin
    ServStr := ExtractStr(ServersStr, ';');
    AddServerConfig(ExtractStr(ServStr, ':'),
      StrTointDef(Servstr, 0));
  end;

  ResetOldCursorPos;

  TimerFrm := TTimerFrm.Create(Application);
  GetStatusFromServer;

  HostNameLabel.Font.Size := 22;

  CopyRighLabel.Caption := sVersionStr + CopyRighLabel.Caption;
  HostNameLabel.Caption := GStack.HostName;
  Application.Title := '';


 AddRemoveNotifyIcon(True);
 if FRexecServer.Bindings.Count > 0 then
   with FRexecServer.Bindings[0] do
      UpdateTrayIconHint(sVersionStr + ' (client)' + sLineBreak + IP + ':'
        + IntToStr(Port));

 try
    TranslateActionList(ActionList);
  except
    Application.HandleException(Self);
  end;

  StartMonitoringPrinters;

  InitVNCUserHelper;
end;

procedure TLockScreenFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if FExplisitClose then
    Exit;
    
  if Visible then
  begin
    if not PasswordTimer.Enabled then
    begin
      StartPasswordTimer;
      SysUtils.Abort;
    end else
      if not FCanClose then
        SysUtils.Abort;
  end else
    CheckAdminPassword;

  UnLockScreen;
  if not FForceClose then
    SysUtils.Abort;
end;

procedure TLockScreenFrm.FormDestroy(Sender: TObject);
begin
  try
     FPrintersMonitor.Free;
  except
    Application.HandleException(Self);
  end;

  while GetServerConfigListCount > 0 do
    RemoveServerConfig(GetServerConfig(0));

  FConfig.Free;
  FCriticalSection.Free;
  AddRemoveNotifyIcon(False);
  UnHookKeyboard;
end;

procedure TLockScreenFrm.HMShoutdowWarning(var Msg: TMessage);
begin
  WarningDlg('Por favor no apague la computadora.');
end;

procedure TLockScreenFrm.LockScreen(const LoadDefaultBackgraund: Boolean);
begin
  WindowState := wsNormal;
  // Se coloca la venta en toda el area de la pantalla
  if not FDebugMode then
    SetBounds(0, 0, Screen.Width, Screen.Height);

  if LoadDefaultBackgraund then
  begin
    LoadDefaultBackground;
    AcomodateBackground;
  end;

  // Se desactiva el protector de pantalla
  SystemParametersInfo(SPI_GETSCREENSAVEACTIVE, 0, @FScreenSaverActive, 0);
  if FScreenSaverActive then
    SystemParametersInfo(SPI_SETSCREENSAVEACTIVE, Ord(False), nil, 0);

  RelockTimer.Interval := FConfig.ReadInteger('Misc', 'LockTimerInterval', 1000);
  RelockTimer.Enabled := True;

  TimerFrm.Hide;
  TimerFrm.SaveStatusFile;

  HookKeyboard;
  
  if not IsOldCursorPosValid then
    FOldCursorPos := Mouse.CursorPos;

  CopyRighLabel.Visible := not FScreenFreezed;
  HostNameLabel.Visible := not FScreenFreezed;
  Image.Transparent := not FScreenFreezed;

  FScreenLocked := True;
  Show;
  BringToFront;
  SetFocus;
end;

procedure TLockScreenFrm.UnLockScreen;
begin
  RelockTimer.Enabled := False;
  StopPasswordTimer;
  if FScreenSaverActive then
    SystemParametersInfo(SPI_SETSCREENSAVEACTIVE, Ord(True), nil, 0);
  Hide;
  Image.Picture.Graphic := nil; // livera reursos
  TimerFrm.Show;
  TimerFrm.SaveStatusFile;
  FScreenFreezed := False;
  FScreenLocked := False;

  UnHookKeyboard;

  if IsOldCursorPosValid then
    Mouse.CursorPos := FOldCursorPos;
  ResetOldCursorPos;
end;

procedure TLockScreenFrm.WMIconTray(var Msg: TMessage);
begin
  case Msg.lParam of
    WM_RBUTTONDOWN:
      with Mouse.CursorPos do
        PopupMenu.Popup(X, Y);
    WM_LBUTTONDBLCLK:
      ShowTimerCmd.Execute;    
  end;
end;

var
  gShuttingDown: Boolean = False;

procedure TLockScreenFrm.WMQueryEndSession(var Msg: TWMQueryEndSession);
begin
  Msg.Result := Ord(True);
  if FAllowEndSession then
  begin
    FMachineShutDown := True;
    Application.Terminate;
    Msg.Result := Ord(True);
  end else
  if (not gShuttingDown) and (Msg.Source = 0) and
    Config.ReadBool('Misc', 'BlockManualHalt', True) then
  begin
    gShuttingDown := True;
    PostMessage(Handle, HM_SHOUTDOW_WARNING, 0, 0);
    Msg.Result := Ord(False);
  end;
  gShuttingDown := False;
end;

procedure TLockScreenFrm.RelockTimerTimer(Sender: TObject);
var
  WinHandle: HWND;
begin
  if RelockTimer.Enabled then
  begin
    WinHandle := GetForegroundWindow;
    if (WinHandle <> Handle) and IsWindowEnabled(Handle) then
    begin
      LockScreen(False);
      SetForegroundWindow(Handle);
    end;
  end;
end;

procedure TLockScreenFrm.LoadDefaultBackground;
var
  S: string;
begin
  try
    S := FConfig.ReadString('Misc', 'Background', '*');
    if (S <> '*') and FileExists(S) then
      Image.Picture.LoadFromFile(S)
    else begin
      if (not FileExists(GetWorkPath + 'image.jpg')) and (not FileExists(GetWorkPath + 'image.png'))
        and (ExtractFilePath(ParamStr(0)) + 'Work' + PathDelim <> GetWorkPath) then
          CopyFile(ExtractFilePath(ParamStr(0)) + 'Work' + PathDelim + 'image.jpg',
            GetWorkPath + 'image.jpg', False);
      ReloadBackground;
    end;
  except
    on E: Exception do
     ApplicationException(Self, E);
  end;
end;

procedure TLockScreenFrm.ReloadBackground;
begin
  if FileExists(GetWorkPath + 'image.jpg') then
    Image.Picture.LoadFromFile(GetWorkPath + 'image.jpg')
  else if FileExists(GetWorkPath + 'image.png') then
    Image.Picture.LoadFromFile(GetWorkPath + 'image.png');
  if Visible then
  begin
    AcomodateBackground;
    Image.Repaint;
  end;
end;

procedure TLockScreenFrm.AcomodateBackground;

  procedure FitBackgroundToScreen;
  var
    X, Y: Integer;
  begin
    X := Screen.Width;
    Y := Screen.Height;
    Image.Align := alNone;
    Image.Stretch := True;
    if Image.Picture.Width > Image.Picture.Height then
      Y := MulDiv(Image.Picture.Height, X, Image.Picture.Width)
    else
      X := MulDiv(Image.Picture.Width, Y, Image.Picture.Height);
    Image.SetBounds((Screen.Width - X) div 2, (Screen.Height - Y) div 2, X, Y);
  end;

begin
  case FConfig.ReadInteger('Misc', 'BackgroundDraw', ifFitToScreen) of
    ifNormalSizeCenter: Image.Center := True;
    ifNormalSize: Image.Center := False;
    ifStretch: Image.Stretch := True;
    ifFitToScreen: FitBackgroundToScreen;
  end;
end;

procedure TLockScreenFrm.ShowHideTimer(const Show: Boolean);
begin
  if Show then
  begin
    ShowTimerCmd.Execute;
  end else
  begin
    TimerFrm.Hide;
  end;
end;

procedure TLockScreenFrm.FormMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbRight) and (ssDouble in Shift) and
    (not PasswordTimer.Enabled) then
  begin
    StartPasswordTimer;
    SysUtils.Abort;
  end;
end;

procedure TLockScreenFrm.PasswordTimerTimer(Sender: TObject);
begin
  Dec(FPasswordTimer);
  if FPasswordTimer = 0 then
    StopPasswordTimer;
end;

procedure TLockScreenFrm.StartPasswordTimer;
begin
  FCanClose := False;
  PasswordEdt.Left := (ClientWidth - PasswordEdt.Width) div 2;
  PasswordEdt.Text := '';
  PasswordEdt.Enabled := True;
  PasswordEdt.Visible := True;
  FPasswordTimer := 10;
  PasswordTimer.Enabled := True;
  PasswordEdt.SetFocus;
end;

procedure TLockScreenFrm.StopPasswordTimer;
begin
  PasswordTimer.Enabled := False;
  PasswordEdt.Visible := False;
  PasswordEdt.Enabled := False;
end;

procedure TLockScreenFrm.PasswordEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: begin
                 FCanClose := (MD5OfString(PasswordEdt.Text) = MD5BloqPass);
                 if FCanClose then
                 begin
                   if FScreenFreezed then
                   begin
                     LockScreenFrm.UnLockScreen;
                     SetForegroundWindow(TimerFrm.Handle);
                   end else begin
                     TimerFrm.StartTimer(0);
                     { TODO: Enviar esto a todos los servidores configurados }
                     try ExecRexecCommand(cmdClientStartTimerManual + GStack.HostName) except end;
                   end;
                 end;
               end;
   VK_ESCAPE: StopPasswordTimer;
  end;
end;

procedure TLockScreenFrm.HMPCORCtrlCommand(var Msg: TMessage);
begin
  FLastPostCtrlCmdResult :=
     ExecCtrlCommand(TCtrlCommand(Msg.WParam), Msg.LParam, FCtrlCmdStr);
end;

procedure TLockScreenFrm.PostCtrlCommand(const Command: TCtrlCommand;
  CommandData: Integer = 0; const CommandStr: string = '');
begin
  FCtrlCmdStr := CommandStr;
  PostMessage(Handle, HM_PCOT_CTRL_COMMAND, Integer(Command), CommandData);
end;


// Esto es para que la madre de tiempo de que si hay algun otro servidor que
// puedapidiendo status lo logre obtener antes de que el equipo se apague
type
  TPowerEventThread = class(TThread)
  private
    FActionStr: string;
    FForm: TLockScreenFrm;
  protected
    procedure Execute; override;
    procedure ExecuteCtrlCommand;
  public
    constructor Create(Form: TLockScreenFrm;
      const ActionStr: string);
  end;


function TLockScreenFrm.GetChatForm(const HostName: string): TInternalChatForm;

  function FindServConfig(const HostName: string): TServerConfig;
  var
    C: Integer;
  begin
     for C := 0 to GetServerConfigListCount - 1 do
    begin
      Result := GetServerConfig(C);
      if SameText(Result.FHost, HostName) then
        Exit;
    end;
    Result := nil;
  end;

var
  ServConfig: TServerConfig;
begin
  Result := FindChatForm(HostName);
  if Result = nil then
  begin
    ServConfig := FindServConfig(HostName);
    if ServConfig <> nil then
      Result := CreateChatForm(ServConfig.FHost, ServConfig.FPort)
    else
      Result := CreateChatForm(FConfig.ReadString('Server', 'Host', '192.168.1.1'),
        FConfig.ReadInteger('Server', 'Port', 5121));
  end;

end;

procedure TLockScreenFrm.LogCommand(const Host: string; const Port: Integer;
       const Command, Result: string);
begin
  if FEnableCommandLog then
  begin
    LogToFile(Format('%s HOST: "%s", PORT: "%d", CMD: "%s", RES: "%s"', [FormatDateTime(SLogDateFormat, Now),
      Host, Port, Command, Result]), GetWorkPath + 'commands.log');
  end;
end;

procedure TLockScreenFrm.WMPowerBroadCast(var Msg: TMessage);
begin
  if Msg.WParam = PBT_APMRESUMEAUTOMATIC then
    GetStatusFromServer;
end;

{ TPowerEventThread }

constructor TPowerEventThread.Create(Form: TLockScreenFrm;
  const ActionStr: string);
begin
  FActionStr := ActionStr;
  FForm := Form;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TPowerEventThread.Execute;
begin
  Sleep(3500);
  Synchronize(ExecuteCtrlCommand);
end;

procedure TPowerEventThread.ExecuteCtrlCommand;
begin
  if FActionStr = cmdStopTimerRestart then
  begin
    FForm.PostCtrlCommand(hmcRestartComputer);
  end else
  if FActionStr = cmdStopTimerSuspend then
  begin
    FForm.PostCtrlCommand(hmcSetSuspendState);
  end else
  if FActionStr = cmdStopTimerPowerOff then
  begin
    FForm.PostCtrlCommand(hmcPowerOffClient);
  end;
end;                  

function TLockScreenFrm.ExecCtrlCommand(const Command: TCtrlCommand;
  const CommandData: Integer = 0; const CommandStr: string = ''): string;
var
  Secs, At: Cardinal;
  ExitAction: TExitWindowsAction;

  S, TmpStr: string;
  Stream: TStream;
  P, P2: PChar;
  I: Integer;
  DateTime: TDateTime;
begin
  Result := '';
  case Command of
    hmcShowTimer:
      if not FGetingStatusFromServer then
        ShowHideTimer(CommandData = stcTrue);
    hmcReloadBackground:
      ReloadBackground;
    hmcStartTimer:
      begin
        FCancelGetStatusFromServer := True;
        case CommandData of
          stcStopTimer:
            begin
              TimerFrm.StopTimer;
              if CommandStr = cmdStopTimerPowerOffMon then
                ExecCtrlCommand(hmcMonitorPower, MONITOR_OFF)
              else if CommandStr = cmdStopTimerLockScr then
                { nada }
              else
                TPowerEventThread.Create(Self, CommandStr);
            end;
          stcNormalStartTimer:
            begin
              Secs := StrToInt64(ExtractStr(FCtrlCmdStr, ';'));
              DateTime := StrToFloatDef(FCtrlCmdStr, 0);
              TimerFrm.StartTimer(Secs, 0, DateTime);
            end;
          stcContinueFreeTimer:
            begin
              Secs := StrToInt64(ExtractStr(FCtrlCmdStr, ';'));
              DateTime := StrToFloatDef(FCtrlCmdStr, 0);
              TimerFrm.ContinueFreeTimer(Secs, DateTime);
            end;
          stcContinueCountDown:
            begin
              Secs := StrToInt64(ExtractStr(FCtrlCmdStr, ';'));
              At := StrToInt64(ExtractStr(FCtrlCmdStr, ';'));
              TimerFrm.StartTimer(Secs, At);
            end;
        end;
      end;
    hmcFreezyScreen:
      if not FGetingStatusFromServer then
        FreezyUnFreezyScreeen(CommandData = stcTrue);
    hmcShowMessage:
      begin
        FCtrlCmdStr := Trim(FCtrlCmdStr);
        if AnsiLastChar(FCtrlCmdStr)^ = '"' then
          SetLength(FCtrlCmdStr, Length(FCtrlCmdStr) - 1);
        P := PChar(FCtrlCmdStr);
        if P^ = '"' then
          Inc(P);
        MessageBox(GetForegroundWindow, P, PChar(LangStr('InformationDlgCaption')),
          MB_ICONINFORMATION or MB_OK);
      end;
    hmcClientGetStatus:
      begin
        if FGetingStatusFromServer then
          Result := cmdClientGetStatusResponseVacant + IntToStr(TimerFrm.AllowedTime)
        else begin
          if ScreenLocked and (not ScreenFreezed) and (not TimerFrm.TimerPaused) then
            Result := cmdClientGetStatusResponseVacant + IntToStr(TimerFrm.AllowedTime)
          else begin
            if TimerFrm.FreeTime then
            begin
              if TimerFrm.TimerPaused then
                Result := cmdClientGetStatusResponsePausedFreeTime + IntToStr(TimerFrm.SecondCount)
              else
                Result := cmdClientGetStatusResponseFreeTime + IntToStr(TimerFrm.SecondCount);
            end else
            begin
              if TimerFrm.TimerPaused then
                Result := cmdClientGetStatusResponsePausedRemainderTime +
                  IntToStr(TimerFrm.SecondCount) + ';' + IntToStr(TimerFrm.AllowedTime)
              else
                Result := cmdClientGetStatusResponseRemainderTime +
                  IntToStr(TimerFrm.SecondCount) + ';' + IntToStr(TimerFrm.AllowedTime);
            end;
          end;
        end;
      end;
    hmcGetScreenShoot:
      begin
         // TODO: Revisar y agregar opcion para bloquear pantallazos
         Result := GetScreenShotEncode64;
      end;
    hmcRestartComputer, hmcPowerOffClient, hmcCloseSession:
      begin
        ExitAction := ewaLoggout;
        case Command of
          hmcRestartComputer: ExitAction := ewaRestart;
          hmcPowerOffClient: ExitAction := ewaPowerOff;
          hmcCloseSession: ExitAction := ewaLoggout;
        end;
        FAllowEndSession := RestartComputer(ExitAction);
        if FAllowEndSession then
        begin
          Result := cmdOk;
          FCancelGetStatusFromServer := True;
          Application.Terminate;
        end else
          Result := cmdError;
      end;
    hmcChangeClientBackGround:
      begin
        Stream := TMemoryStream.Create;
        try
          DecodeBase64Data(CommandStr, Stream);
          Stream.Position := 0;
          if StreamIsPNGImage(Stream) then
          begin
            S := GetWorkPath + 'image.png';
            DeleteFile(GetWorkPath + 'image.jpg');
          end else
          begin
            S := GetWorkPath + 'image.jpg';
            DeleteFile(GetWorkPath + 'image.png');
          end;
          with TFileStream.Create(S, fmCreate) do
          try
            CopyFrom(Stream, 0);
          finally
            Free;
          end;
        finally
          Stream.Free;
        end;
        ReloadBackground;
      end;
    hmcGetOSInfo:
      begin
        Result := GetSysInfoString;
      end;
    hmcGetVersion:
      begin
        Result := Utils.sVersion;
      end;
    hmcSetWallDesktopWallpaper:
      begin
        Stream := TMemoryStream.Create;
        try
          DecodeBase64Data(CommandStr, Stream);
          Stream.Position := 0;
          SetStreamAsDesktopWallPaper(Stream);
        finally
          Stream.Free;
        end;
      end;
    hmcPauseClient:
      if not FGetingStatusFromServer then
      begin
        TimerFrm.PauseTimer;
        if Boolean(CommandData) then
          LockScreen;
      end;
    hmcGetMACAddress:
      begin
        Result := GetMacAddress('');
      end;
    hmcMonitorPower:
      begin
        // Solo funciona en XP
        SendMessage(Handle, WM_SYSCOMMAND, SC_MONITORPOWER, CommandData);
      end;
    hmcSetVNCOption:
      begin
        with TRegistry.Create do
        try
          RootKey := HKEY_CURRENT_USER;
          if OpenKey(sVNCRegistryKey, True) then
          begin
            if CommandData = -1 then
              DeleteValue(CommandStr)
            else
              WriteInteger(CommandStr, CommandData);
          end else
            Result := sErr;
        finally
          Free;
        end;
      end;
    hmcSendFile:
      begin
        P := PChar(CommandStr);
        P2 := AnsiStrPos(P, '|');
        I := Pos('|', CommandStr);

        if (P = nil) or (P2 = nil) then
        begin
          Result := sErr;
          Exit;
        end;

        S := StringReplace(Copy(CommandStr, 1, I - 1), cmdSFSLMyDocs, GetRealShellFolder(False, sfDocs), []);
        S := StringReplace(S, cmdSFSLTemp, GetWorkPath + sFilesSendDir, []);
        S := StringReplace(S, cmdSFSLSharedDocs, GetRealShellFolder(True, sfDocs), []);
        S := StringReplace(S, cmdSFSLDesktop, GetRealShellFolder(True, sfDesktop), []);

        Inc(P2);
        I := Pos('|', P2);
        TmpStr := Copy(P2, 1, I - 1); // <-- Opciones

        ForceDirectories(ExtractFileDir(S));
        Stream := TFileStream.Create(S, fmCreate);
        try
          P2 := AnsiStrPos(P2, '|');
          Inc(P2);
          DecodeBase64Data(P2, Stream);
        finally
          Stream.Free;
        end;
        if (TmpStr <> '') and (TmpStr[1] = '1') then
          ShellExecute(Handle, nil, PChar(S), nil, nil, 0);
        Result := cmdOk;
      end;
    hmcSetSuspendState:
      begin
        if SetSuspendState(Boolean(CommandData), False, True) then
          Result := cmdOk
        else
          Result := cmdError;
      end;
    hmcLockScreen:
      if not FGetingStatusFromServer then
      begin
        if CommandData = stcTrue then
          LockScreen
        else
          UnLockScreen;
      end;
    hmcChat:
      begin
        S := CommandStr;
        TmpStr := Trim(ExtractStr(S, '|'));
        with GetChatForm(TmpStr) do
        begin
          AddChatLine(TmpStr, S, clNavy);
          NotyfyChat;
        end;
        Result := cmdOk;
      end;
  end;
end;

function TLockScreenFrm.InternalExecCommand(const Host: string; Port: Integer;
  const Command: string): string;
var
  ConnClosedGracefullyCount: Integer;
  S: string;
begin
  try
    if FRexec = nil then
    begin
      FRexec := TIdRexec.Create(Self);
      if Host = '' then
        FRexec.Host := FConfig.ReadString('Server', 'Host', '192.168.1.1')
      else
        FRexec.Host := Host;
      if Port = 0 then
        FRexec.Port := FConfig.ReadInteger('Server', 'Port', 5121)
      else
        FRexec.Port := Port;
      FRexec.UseStdError := False;  
      FRexec.Username := cmdRexecClientUserName;
      FRexec.Password := cmdRexecClientPassword;
    end;

    // Se repite el comando una cantidad de veces limitada en caso de que la
    // conexion se corte sin motivo aparente (no se por que se corta)
    ConnClosedGracefullyCount :=
      Config.ReadInteger('Misc', 'ConnClosedGracefullyCount', 90);
    if ConnClosedGracefullyCount < 1 then
      ConnClosedGracefullyCount := 1;
    repeat
      try
        Result := Trim(FRexec.Execute(Command));
        Break;
      except
        on EIdConnClosedGracefully do
        begin
          Dec(ConnClosedGracefullyCount);
          LogCommand(FRexec.Host, FRexec.Port, Command, Format('EIdConnClosedGracefully (%d)',
            [ConnClosedGracefullyCount]));
          if ConnClosedGracefullyCount = 0 then
            raise;          
          Sleep(1000);  
        end;
        on E: Exception do
        begin
          S := StringReplace(E.Message, #13, '#13', [rfReplaceAll]);
          S := StringReplace(S, #10, '#10', [rfReplaceAll]);
          LogCommand(FRexec.Host, FRexec.Port, Command, E.ClassName + ': ' + S);
          raise;
        end;
      end;
    until False;

    if FRexec.ErrorReply then
    begin
      FLastRexecError := FRexec.ErrorMessage;
      LogCommand(FRexec.Host, FRexec.Port, Command, FLastRexecError);
    end else
      LogCommand(FRexec.Host, FRexec.Port, Command, Result);
  finally
    {LogToFile(Format('%s %s %d %s', [DateTimeToStr(Now), FRexec.Host, FRexec.Port, Command]),
      GetWorkPath + 'rexec-comands.log');}
    FreeAndNil(FRexec);
  end;
end;

function TLockScreenFrm.ExecRexecCommand(const Command: string): string;
var
  C: Integer;
begin
  { Si hay mas de un servidor configurado el comando es enviado al primer
    servidor que responda, si un servidor no responde se continúa con el
    siguiente hasta que alguno de los servidores configurados responda o se
    llegue al final de la lista.

    El servidor que responde se encarga de enviar la notificación a los demás
    servidores para que actualicen su estado. }

   Result := '';
   try
     Result := InternalExecCommand('', 0, Command);
     if Result = '' then
        Result := cmdError;
   except
    if Result = '' then
      Result := cmdError;
   end;
   
   if (Result = cmdError) and (GetServerConfigListCount > 0) then
   begin
     for C := 0 to GetServerConfigListCount - 1 do
     begin
       Application.ProcessMessages;
       Result := '';
       try
         with GetServerConfig(C) do
         begin
           Result := InternalExecCommand(FHost, FPort, Command);
           if Result = '' then
             Result := cmdError;
         end;
       except
         if Result = '' then
           Result := cmdError;
       end;
       if Result <> cmdError then
         Exit;
     end;
   end;
end;

destructor TLockScreenFrm.Destroy;
begin
  inherited Destroy;
end;

procedure TLockScreenFrm.CheckAdminPassword;
{$IFDEF PCOT_USE_MASTERKEY}
{$I ../Common/DeclareMD5MasterKey.inc} 
{$ENDIF}
var
  Password: string;
begin
  Password := '';
  if not InputQuery('AdminPasswordCaption', 'AdminPasswordCaptionPrompt',
     Password, '*') then SysUtils.Abort;

  if (MD5OfString(Password) <> MD5AdminPass){$IFDEF PCOT_USE_MASTERKEY}and
    (MD5OfString(Password) <> MD5MasterKey){$ENDIF} then
  begin
    ErrorDlg('InvalidPassword');
    SysUtils.Abort;
  end;
end;

function TLockScreenFrm.MD5AdminPass: string;
begin
  Result := Config.ReadString('Misc', 'PwdMD5', sDefualtPassword);
end;

function TLockScreenFrm.MD5BloqPass: string;
begin
  Result := Config.ReadString('Misc', 'PwdBlqMD5', MD5AdminPass);
end;

procedure TLockScreenFrm.ShowTimerCmdExecute(Sender: TObject);
begin
  if TimerFrm.Visible then
    TimerFrm.Hide
  else begin
    try
      Application.BringToFront;
      TimerFrm.BringToFront;
    except
      { nada }
    end;
    TimerFrm.Show;
    ForceForegroundWindow(Application.Handle);
  end;
end;

procedure TLockScreenFrm.ExitCmdExecute(Sender: TObject);
begin
  FForceClose := True;
  Close;
end;

procedure TLockScreenFrm.HideTimerCmdExecute(Sender: TObject);
begin
  TimerFrm.Hide;
end;

procedure TLockScreenFrm.AboutCmdExecute(Sender: TObject);
begin
  InternalInfoDlg(sAcercade);
end;

procedure TLockScreenFrm.UnLockScreenCmdExecute(Sender: TObject);
begin
  StartPasswordTimer;
end;

procedure TLockScreenFrm.ConfigureCmdExecute(Sender: TObject);
begin
  CheckAdminPassword;
  ConfigureDialog;
end;

function TLockScreenFrm.GetStatusFromServer: string;
var
  S: string;
  Secs, At: Cardinal;
  IsPaused, ForceLockScreen, MustLockScreen: Boolean;
  TimeOutCount: Integer;
begin
  FGetingStatusFromServer := True;
  try
    MustLockScreen := True;
    ForceLockScreen := False;
    FCancelGetStatusFromServer := False;

    TimeOutCount := Config.ReadInteger('Misc', 'GetStatusRetryTimeOut', 4);
    Result := '';
    repeat
      Application.ProcessMessages;    
      if FCancelGetStatusFromServer then
        Exit;

      try
        Result := ExecRexecCommand(cmdClientGetStatus + GStack.HostName);
        if Result = '' then
          Result := cmdError;
      except
        on E: Exception do
        begin
          if Result = '' then
            Result := cmdError;
          if not (E is EIdSilentException) then
            HandleException(Self, E, True);
        end;
      end;
      { Por un motivo que desconozco en algunas ocasiones la comunicación con el
        servidor falla al iniciar el sistema operativo, para solucionar esto se
        hacen varios intentos para comunicarse con el servidor. }
      if Result = cmdError then
      begin
        Dec(TimeOutCount);
        Sleep(1000);
      end;
    until (Result <> cmdError) or (TimeOutCount = 0);

    if Result = cmdHelloErrorNoPC then
      RaiseException('NoServerConfigured');

    if Result <> cmdError then
    begin
      IsPaused := IsCommand(Result, cmdClientGetStatusResponsePausedFreeTime) or
        IsCommand(Result, cmdClientGetStatusResponsePausedRemainderTime);
      if IsCommand(Result, cmdClientGetStatusResponseFreeTime) or
        IsCommand(Result, cmdClientGetStatusResponsePausedFreeTime) then
      begin
        if IsPaused then
          Secs := StrToInt64(GetCommandParams(cmdClientGetStatusResponsePausedFreeTime, Result))
        else
          Secs := StrToInt64(GetCommandParams(cmdClientGetStatusResponseFreeTime, Result));
        TimerFrm.ContinueFreeTimer(Secs);
        MustLockScreen := False;
        if IsPaused then
          TimerFrm.PauseTimer;
      end else
      if IsCommand(Result, cmdClientGetStatusResponseRemainderTime) or
        IsCommand(Result, cmdClientGetStatusResponsePausedRemainderTime) then
      begin
        if IsPaused then
          S := GetCommandParams(cmdClientGetStatusResponsePausedRemainderTime, Result)
        else
          S := GetCommandParams(cmdClientGetStatusResponseRemainderTime, Result);
        Secs := StrToInt64Def(ExtractStr(S, ';'), 0);
        At := StrToInt64Def(ExtractStr(S, ';'), 0);
        TimerFrm.StartTimer(Secs, At);
        MustLockScreen := False;
        if IsPaused then
          TimerFrm.PauseTimer;
       end else
        ForceLockScreen := True;
    end else
      if TimerFrm.CheckStatus then
        MustLockScreen := False;

    if IsShiftPressed then
    begin
      MustLockScreen := False;
      ForceLockScreen := False;
    end;

    if ForceLockScreen then
      LockScreen
    else if MustLockScreen and Config.ReadBool('Misc', 'StartBloqued', True) then
    begin
      if FindCmdLineSwitch('nl') then
        TimerFrm.StartTimer(0)
      else
        LockScreen;
    end;
  finally
    FGetingStatusFromServer := False;
  end;
end;

function TLockScreenFrm.ProcessCtrlStrCommand(const CommandLine: string): string;

  function IsCommand(const Command: string): Boolean;
  begin
    Result := Utils.IsCommand(CommandLine, Command);
  end;

  function GetCommandParams(const Command: string): string;
  begin
    Result := Utils.GetCommandParams(Command, CommandLine);
  end;

var
  Params, S: string;
  I: Integer;
begin
  Result := sErr + cmdNoValidCommand;
  if IsCommand(cmdStartTimer) then
  begin
    Params := GetCommandParams(cmdStartTimer);
    PostCtrlCommand(hmcStartTimer, stcNormalStartTimer, Params);
    Result := cmdStartTimerResponse;
  end else
  if IsCommand(cmdStopTimer) then
  begin
    Params := GetCommandParams(cmdStopTimer);
    PostCtrlCommand(hmcStartTimer, stcStopTimer, Params);
    Result := cmdStopTimerResponse;
  end else
  if IsCommand(cmdMessage) then
  begin
    Params := GetCommandParams(cmdMessage);
    PostCtrlCommand(hmcShowMessage, 0, Params);
    Result := cmdMessageResponse;
  end else
  if IsCommand(cmdContinueFreeTimer) then
  begin
    Params := GetCommandParams(cmdContinueFreeTimer);
    PostCtrlCommand(hmcStartTimer, stcContinueFreeTimer, Params);
    Result := cmdContinueFreeTimerResponse;
  end else
  if IsCommand(cmdClientGetStatus) then
  begin
     Result := ExecCtrlCommand(hmcClientGetStatus);
  end else
  if IsCommand(cmdGetScreenShoot) then
  begin
    Result := ExecCtrlCommand(hmcGetScreenShoot);
  end else
  if IsCommand(cmdRestartClient) then
  begin
     if ExecCtrlCommand(hmcRestartComputer) = cmdOk then
       Result := cmdRestartClientResponse
     else
       Result := sErr + cmdError;
  end else
  if IsCommand(cmdPowerOffClient) then
  begin
     if ExecCtrlCommand(hmcPowerOffClient) = cmdOk then
       Result := cmdPowerOffClientResponse
     else
       Result := sErr + cmdError;
  end else
  if IsCommand(cmdChangeClientBackGround) then
  begin
    ExecCtrlCommand(hmcChangeClientBackGround, 0,
      GetCommandParams(cmdChangeClientBackGround));
    Result := cmdChangeClientBackGroundResponse;
  end else
  if IsCommand(cmdContinueCountDown) then
  begin
    Params := GetCommandParams(cmdContinueCountDown);
    PostCtrlCommand(hmcStartTimer, stcContinueCountDown, Params);
    Result := cmdContinueCountDownResponse;
  end else
  if IsCommand(cmdGetOSInfo) then
  begin
    S := ExecCtrlCommand(hmcGetOSInfo) ;
    if S = '' then
      Result := sErr + cmdGetOSInfoError
    else
      Result := S;
  end else
  if IsCommand(cmdShowHideTimerForm) then
  begin
    if not Visible then
    begin
      Params := GetCommandParams(cmdShowHideTimerForm);
      PostCtrlCommand(hmcShowTimer, Ord(Params = cmdShow));
    end;
    Result := cmdShowTimerFormResponse;
  end else
  if IsCommand(cmdGetVersion) then
  begin
    Result := ExecCtrlCommand(hmcGetVersion);
  end else
  if IsCommand(cmdFreezyScreen) then
  begin
    PostCtrlCommand(hmcFreezyScreen, stcTrue);
    Result := cmdOK;
  end else
  if IsCommand(cmdUnFreezyScreen) then
  begin
    PostCtrlCommand(hmcFreezyScreen, stcFalse);
    Result := cmdOK;
  end else
  if IsCommand(cmdSetWallDesktopWallpaper) then
  begin
    ExecCtrlCommand(hmcSetWallDesktopWallpaper, 0,
      GetCommandParams(cmdSetWallDesktopWallpaper));
    Result := cmdOk;
  end else
  if IsCommand(cmdPauseClient) or IsCommand(cmdPauseclientLockScreen) then
  begin
    ExecCtrlCommand(hmcPauseClient, Integer(IsCommand(cmdPauseclientLockScreen)));
    Result := cmdOk;
  end else
  if IsCommand(cmdGetMACAddress) then
  begin
    Result := ExecCtrlCommand(hmcGetMACAddress);
  end else
  if IsCommand(cmdMonitorPower) then
  begin
    if GetCommandParams(cmdMonitorPower) = cmdOn then
      Result := ExecCtrlCommand(hmcMonitorPower, MONITOR_ON)
    else
      Result := ExecCtrlCommand(hmcMonitorPower, MONITOR_OFF);
  end else
  if IsCommand(cmdSetVNCOption) then
  begin
    InitVNCUserHelper;
    Params := GetCommandParams(cmdSetVNCOption);
    repeat
      S := ExtractStr(Params, ':');
      I := StrToIntDef(ExtractStr(Params, ';'), -1);
      Result := ExecCtrlCommand(hmcSetVNCOption, I, S);
    until Params = '';
    // Le envia un mensaje al VNC Server para que recargue las opciones que
    // acaban de ser cambiadas
    PostVNCReloadMessage;
  end else
  if IsCommand(cmdSendFile) then
  begin
    Result := ExecCtrlCommand(hmcSendFile, 0,
      GetCommandParams(cmdSendFile));
  end else
  if IsCommand(cmdSetSuspendState) then
  begin
    Params := GetCommandParams(cmdSetSuspendState);
    PostCtrlCommand(hmcSetSuspendState, Integer(SameText(Params, 'True')
      or SameText(Params, cmdSerSuspenStateHimbernate)));
    Result := cmdOk;  
  end else
  if IsCommand(cmdLoggoutUserClient) then
  begin
    Result := ExecCtrlCommand(hmcCloseSession);
  end else
  if IsCommand(cmdChat) then
  begin
    PostCtrlCommand(hmcChat, 0, GetCommandParams(cmdChat));
    Result := cmdOk;
  end;
end;

procedure TLockScreenFrm.ActivateRexecServer;
var
  BindigsStr: string;
  BindStr: string;
  C: Integer;
begin
  FreeAndNil(FRexecServer);
  FRexecServer := TIdRexecServer.Create(Self);

  with FConfig do
  begin
    BindigsStr := Trim(ReadString('Bind', 'Bindigs', sDefaultBindigs));
    if BindigsStr = '' then
      BindigsStr := sDefaultBindigs;

    FRexecServer.DefaultPort := ReadInteger('Bind', 'DefaultPort', 5120);
  end;

  FRexecServer.Bindings.Clear;
  if BindigsStr = sDefaultBindigs then
  begin
    with FRexecServer.Bindings.Add do
    begin
      IP := sIPAddressAny;
      Port := FRexecServer.DefaultPort;
    end
  end else
  begin
    while BindigsStr <> '' do
    begin
      with FRexecServer.Bindings.Add do
      begin
        BindStr := ExtractStr(BindigsStr, ';');

        IP :=  ExtractStr(BindStr, ':');
        if IP = '' then
          IP := GStack.LocalAddress;
        Port := StrToIntDef(BindStr, FRexecServer.DefaultPort);
      end;
    end;
  end;

  FRexecServer.OnCommand := RexecServerCommand;
  FRexecServer.OnConnect := RexecServerConnect;
  FRexecServer.Active := True;

  BindigsStr := '';
  for C := 0 to FRexecServer.Bindings.Count - 1 do
    with FRexecServer.Bindings[C] do
      BindigsStr := BindigsStr + Format('%s:%d', [IP, Port]) + sLineBreak;

  UpdateTrayIconHint(sVersionStr + ' (client)' + sLineBreak + Trim(BindigsStr));
end;

procedure TLockScreenFrm.AddRemoveNotifyIcon(const Add: Boolean);
begin
  if Add then
  begin
    with FNotifyIconData do
    begin
      cbSize := SizeOf(TNotifyIconData);
      hIcon := Application.Icon.Handle;
      StrPCopy(szTip, sVersionStr + ' (client)');
      Wnd := Handle;
      uCallbackMessage := WM_ICONTRAY;
      uID := 1;
      uFlags := NIF_MESSAGE + NIF_ICON + NIF_TIP;
    end;
    Shell_NotifyIcon(NIM_ADD, @FNotifyIconData);
  end else
    Shell_NotifyIcon(NIM_DELETE, @FNotifyIconData);
end;

procedure TLockScreenFrm.RexecServerCommand(AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);

  procedure SendResults(const S: string);
  begin
    FRexecServer.SendResults(AThread, AStdError, S);
  end;

  procedure SendError(const S: string);
  begin
    FRexecServer.SendError(AThread, AStdError, S);
  end;

var
  Resp: string;
begin
  FCriticalSection.Enter;
  try
    if (AUserName <> cmdRexecServerUserName) or (APassword <> cmdRexecServerPassword) then
    begin
      SendError(cmdInvalidUserNamePassword);
      Exit;
    end;

     Resp := ProcessCtrlStrCommand(ACommand);
     if Pos(sErr, Resp) = 1 then
       SendError(Copy(Resp, ErrL + 1, MAXINT))
     else
       SendResults(Resp);
  finally
    FCriticalSection.Leave;
  end;
end;

function TLockScreenFrm.IsOldCursorPosValid: Boolean;
begin
  Result := (FOldCursorPos.X >= 0) or (FOldCursorPos.Y >= 0);
end;

procedure TLockScreenFrm.ResetOldCursorPos;
begin
  FOldCursorPos := Point(InvalidPoint, InvalidPoint);
end;

procedure TLockScreenFrm.ApplicationException(Sender: TObject;
  E: Exception);
begin
  HandleException(Sender, E);
end;

procedure TLockScreenFrm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  StrPCopy(Params.WinClassName, sMainClassName);
end;

procedure TLockScreenFrm.HookKeyBoard;
begin
  if (not FDebugMode) and IsWinNT and (FHookKeyBoardHandle = 0) then
    FHookKeyBoardHandle := SetWindowsHookEx(WH_KEYBOARD_LL,
      @LowLevelKeyboardProc, HInstance, 0)
  else
    FHookKeyBoardHandle := 0;
end;

procedure TLockScreenFrm.UnHookKeyboard;
begin
  if FHookKeyBoardHandle <> 0 then
  begin
    UnhookWindowsHookEx(FHookKeyBoardHandle);
    FHookKeyBoardHandle := 0;
  end;
end;

procedure TLockScreenFrm.FreezyUnFreezyScreeen(const Freezy: Boolean);
begin
  FScreenFreezed := Freezy;
  if FScreenFreezed then
  begin
    Image.Stretch := False;
    Image.Center := False;
    Image.SetBounds(0, 0, Screen.Width, Screen.Height);
    ScreenShot(0, 0, Screen.Width, Screen.Height, Image.Picture.Bitmap);
    LockScreen(False);
  end else
    UnLockScreen;
end;

procedure TLockScreenFrm.HideTaskBarWindow;
begin
  ShowWindow(Application.Handle, SW_HIDE);
  SetWindowLong(Application.Handle, GWL_EXSTYLE,
    GetWindowLong(Application.Handle, GWL_EXSTYLE) or
     WS_EX_TOOLWINDOW and not WS_EX_APPWINDOW);
  ShowWindow(Application.Handle, SW_SHOW);
end;

procedure TLockScreenFrm.HMShowWindow(var Msg: TMessage);
begin
  if not Visible then
    ShowTimerCmd.Execute;
end;

procedure TLockScreenFrm.StartMonitoringPrinters;
var
  C: Integer;
begin
  try
    FreeAndNil(FPrintersMonitor);
  except
    Application.HandleException(Self);
  end;

  try
    with TStringList.Create do
    try
      CommaText := Config.ReadString('Misc', 'PrintersMonitored', GetDefaultPrinter);
      if Count > 0 then
      begin
        FPrintersMonitor := TPrintersMonitor.Create;
        FPrintersMonitor.OnPrintNotify := PrintNotify;
        for C := 0 to Count - 1 do
          if PrinterExists(Strings[C]) then
            FPrintersMonitor.StartMonitorPrinter(Strings[C]);
      end;
    finally
      Free;
    end;
  except
    Application.HandleException(Self);
  end;
end;

function UNCToHostName(const UNC: string): string;
var
  PMachineName: PChar;
begin
  PMachineName := PChar(UNC);
  while PMachineName^ = '\' do
    Inc(PMachineName);
  Result := PMachineName;
  if GStack.IsIP(Result) then
    Result := GStack.HostByAddress(Result);
end;

procedure TLockScreenFrm.PrintNotify(Sender: TObject; const Params: TPrintNotifyParams);
var
  ParamsStr: TStringList;
  SourceHost: string;
begin
  if (Params.PagesPrinted = 0) and (Params.TotalPages = 0) then
    Exit;

  SourceHost := UNCToHostName(Params.MachineName);
  if SameText(SourceHost, GStack.HostName) or  (GStack.IsIP(SourceHost) and
      (SameText(SourceHost, GStack.LocalAddress))) then
  begin
    ParamsStr := TStringList.Create;
    try
      {0}ParamsStr.Add(GStack.HostName);
      {1}ParamsStr.Add(IntToStr(Params.JobId));
      {2}ParamsStr.Add(Params.PrinterName);
      {3}ParamsStr.Add(Params.Document);
      {4}ParamsStr.Add(IntToStr(Params.Copies));
      {5}ParamsStr.Add(IntToStr(Params.PagesPrinted));
      {6}ParamsStr.Add(IntToStr(Params.TotalPages));
      {7}ParamsStr.Add(intToStr(Ord(Params.Color)));
      PostMessage(Handle, HM_SEND_PRINTNOTIFY, Integer(ParamsStr), 0);
    except
      ParamsStr.Free;
      raise;
    end;
  end;
end;

procedure TLockScreenFrm.HMSendPrintNotify(var Msg: TMessage);
var
  Params: TStringList;
begin
  Params := TStringList(Msg.WParam);
  try
    try
      ExecRexecCommand(cmdPrintNotification + Params.CommaText);
    except
      on E: Exception do
       if not (E is EIdSilentException) then
        HandleException(Self, E, True);
    end;
  finally
    Params.Free;
  end;
end;

procedure TLockScreenFrm.ConfigureVNCCmdExecute(Sender: TObject);
begin
  CheckAdminPassword;
  ExecAndWait(Format('"%s" -defaultsettings', [WinVNCFileName]), SW_SHOWNORMAL,
    DefaultWinSizePos);
end;

procedure TLockScreenFrm.ConfigureVNCCmdUpdate(Sender: TObject);
begin
  ConfigureVNCCmd.Visible := FileExists(WinVNCFileName) and IsShiftPressed;
  //ConfigureVNCCmd.Visible := IsShiftPressed;
  N5.Visible := ConfigureVNCCmd.Visible or ConfigureCmd.Visible ;
end;

procedure TLockScreenFrm.HMHaltApp(var Msg: TMessage);
begin
  FExplisitClose := True;
  Close;
end;

procedure TLockScreenFrm.RexecServerConnect(Athread: TIdContext);
begin
  Athread.Connection.IOHandler.MaxLineLength := 0;
end;

procedure TLockScreenFrm.ConfigureCmdUpdate(Sender: TObject);
begin
  TAction(Sender).Visible := IsShiftPressed;
  //TAction(Sender).Visible := TAction(Sender).Enabled;
  N5.Visible := TAction(Sender).Visible;
end;

procedure TLockScreenFrm.UpdateTrayIconHint(const Hint: string);
begin
  with FNotifyIconData do
  if cbSize > 0 then
  begin
    StrPCopy(szTip, Hint);
    Shell_NotifyIcon(NIM_MODIFY, @FNotifyIconData);
  end;
end;

function TLockScreenFrm.AddServerConfig(const AHost: string;
  APort: Integer): TServerConfig;

  function HostExists: Boolean;
  var
    C: Integer;
  begin
    for C := 0 to GetServerConfigListCount - 1 do
    begin
      Result := SameText(GetServerConfig(C).FHost, Trim(AHost));
      if Result then
        Exit;
    end;
    Result := False;
  end;

begin
  Result := nil;
  if (Trim(AHost) <> '') and (APort > 0) and
    not HostExists then
  begin
    Result := TServerConfig.Create;
    Result.FHost := Trim(AHost);
    Result.FPort := APort;
    if FServerConfigList = nil then
      FServerConfigList := TList.Create;
    FServerConfigList.Add(Result);
  end;
end;

function TLockScreenFrm.GetServerConfigListCount: Integer;
begin
  Result := 0;
  if FServerConfigList <> nil then
    Result := FServerConfigList.Count;
end;

procedure TLockScreenFrm.RemoveServerConfig(ServerConfig: TServerConfig);
begin
  FServerConfigList.Remove(ServerConfig);
  ServerConfig.Free;
  if FServerConfigList.Count = 0 then
    FreeAndNil(FServerConfigList);
end;

function TLockScreenFrm.GetServerConfig(Index: Integer): TServerConfig;
begin
  Result := nil;
  if FServerConfigList <> nil then
    Result := FServerConfigList[Index];
end;

procedure TLockScreenFrm.RestartClientCmdExecute(Sender: TObject);
begin
  ShellExecute(0, nil, PChar(ParamStr(0)), nil, nil, SW_NORMAL);
end;

procedure TLockScreenFrm.ShowTimerCmdUpdate(Sender: TObject);
begin
  ShowTimerCmd.Enabled := not Visible;
  if TimerFrm.Visible then
    ShowTimerCmd.Caption := 'Ocultar reloj'
  else
    ShowTimerCmd.Caption := 'Mostrar reloj'
end;

procedure TLockScreenFrm.ChatCmdExecute(Sender: TObject);
var
  AdminList: TStrings;
  AdminSelection: string;
  C: Integer;
begin
  if GetServerConfigListCount = 0 then
    with GetChatForm(Trim(FConfig.ReadString('Server', 'Host', '192.168.1.1'))) do
      ShowChat
  else begin
    AdminList := TStringList.Create;
    try
      AdminSelection := FConfig.ReadString('Server', 'Host', '192.168.1.1');
      AdminList.Add(AdminSelection);
      for C := 0 to GetServerConfigListCount - 1 do
        AdminList.Add(GetServerConfig(C).FHost);

      if SelectFromList('Seleccione el administrador', 'Seleccione el ' +
        'administrador con el cual desea iniciar sesión de chat:', AdminList,
          AdminSelection) then
      begin
         with GetChatForm(Trim(AdminSelection)) do
           ShowChat
      end;
    finally
      AdminList.Free;
    end;
  end;
end;

procedure TLockScreenFrm.ChatCmdUpdate(Sender: TObject);
begin
  ChatCmd.Enabled := not Visible and
    Config.ReadBool('Misc', 'UserCanStartChat', True);
  //ChatCmd.Enabled := ChatCmd.Visible;
end;

procedure TLockScreenFrm.ExitCmdUpdate(Sender: TObject);
begin
  if Visible then
    ExitCmd.Caption := 'Desbloquear'
  else
    ExitCmd.Caption := 'Salir';
end;

procedure TLockScreenFrm.AboutCmdUpdate(Sender: TObject);
begin
  AboutCmd.Enabled := not Visible;
  //N1.Visible := AboutCmd.Visible;
end;

procedure TLockScreenFrm.PopupMenuPopup(Sender: TObject);
begin
  if ScreenFreezed then
    Abort;
end;

initialization
  try
    if DirectoryExists(GetWorkPath + sFilesSendDir) then
      FileOperation(GetWorkPath + sFilesSendDir, '', FO_DELETE,
        FOF_SILENT or FOF_NOCONFIRMATION or FOF_NOERRORUI);
  except
    { nada }
  end;
finalization
end.

