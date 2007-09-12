unit UMain;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2006  Hector Mauricio Rodríguez Segura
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
 *   Ventana principal. Esta ventana se encarga de bloquear la pantalla.
 *   También en este archivo se encuentra la mayor parte del cuerpo del programa.
 *)

{ $Id: UMain.pas,v 1.20 2007/08/31 00:00:52 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, ShellAPI,
{$ENDIF}
{$IFDEF LINUX}
  Libc,
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus,
  ExtCtrls, StdCtrls, ActnList, PNGImage, JPEG,
{$ELSE}
  SysUtils, Classes, Types, QGraphics, QControls, QForms, QDialogs, QMenus,
  QExtCtrls, QStdCtrls, QActnList, QTypes, Qt,
{$ENDIF}
  IdBaseComponent, IdComponent, IdTCPServer, IdRemoteCMDServer, IdRexecServer,
  IdTCPConnection, IdTCPClient, IdRexec, IdCoder, IdCoder3to4, IdStack,
  IdCoderMIME, IdRemoteCMDClient, IniFiles, SyncObjs, IdContext;

const
  sMainClassName = 'HMPCOT-Client-9b6423b51352df091df1165c42eb074d';
  sDefualtPassword = '202cb962ac59075b964b07152d234b70';

  {**}
  sMessageParam = 'MESSAGE:';
  sRestartParam = 'RESTART';
  sPowerOffParam = 'POWEROFF';
  sScreenShot = 'SCREENSHOT';

{$IFNDEF PCOT_USE_CLX}
  // Mensajes de Windows
  WM_ICONTRAY = WM_USER + 1;
  HM_COMMAND = WM_USER + 4;
  HM_SHOUTDOW_WARNING = WM_USER + 6;
{$ENDIF}

  // Comandos admitidos por TClientMainForm.PostCommand
  // La implementacion depende de cada plataforma.
{$IFDEF PCOT_USE_CLX}        
  QEventType_StartTimer = QEventType(Integer(QEventType_ClxUser) + 1);
  QEventType_ReloadBackground = QEventType(Integer(QEventType_ClxUser) + 2);
  QEventType_ShowTimerForm = QEventType(Integer(QEventType_ClxUser) + 3);
  QEventType_FreezyScreen = QEventType(Integer(QEventType_ClxUser) + 4);
  // Alias para compativilidad
  hmcStartTimer = QEventType_StartTimer;
  hmcReloadBackground = QEventType_ReloadBackground;
  hmcShowTimer = QEventType_ShowTimerForm;
  hmcFreezyScreen = QEventType_FreezyScreen;
{$ELSE}
  hmcStartTimer = 1;
  hmcReloadBackground = 2;
  hmcShowTimer = 3;
  hmcFreezyScreen = 4;
{$ENDIF}

  // Parametros para el comando hmcStartTimer
  stcNormalStartTimer = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(0);
  stcContinueFreeTimer = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(1);
  stcContinueCountDown = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(3);
  stcStopTimer = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(4);
  // Parametros genericos
  stcFalse = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(0);
  stcTrue = {$IFDEF PCOT_USE_CLX}Pointer{$ENDIF}(1);

  DefaultCommandData = {$IFDEF PCOT_USE_CLX}nil{$ELSE}0{$ENDIF};

type
  TCommand = {$IFDEF PCOT_USE_CLX}QEventType{$ELSE}Integer{$ENDIF};
  TCommandData = {$IFDEF PCOT_USE_CLX}Pointer{$ELSE}Integer{$ENDIF};

  TClientMainForm = class(TForm)
    PopupMenu: TPopupMenu;
    ExitItem: TMenuItem;
    N1: TMenuItem;
    RexecServer: TIdRexecServer;
    Rexec: TIdRexec;
    ShowTimerItem1: TMenuItem;
    CopyRighLabel: TLabel;
    Image: TImage;
    Timer1: TTimer;
    PasswordEdt: TEdit;
    PasswordTimer: TTimer;
    ActionList: TActionList;
    ShowTimerCmd: TAction;
    ExitCmd: TAction;
    HideTimerCmd: TAction;
    N2: TMenuItem;
    AboutCmd: TAction;
    N3: TMenuItem;
    N4: TMenuItem;
    UnLockScreenCmd: TAction;
    ConfigureCmd: TAction;
    N5: TMenuItem;
    Configuracin1: TMenuItem;
    BS1: TMenuItem;
    HostNameLabel: TLabel;
    Keylogg1: TMenuItem;
    procedure RexecServerCommand(AThread: TIdContext;
      AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
    procedure Timer1Timer(Sender: TObject);
    procedure PasswordEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PasswordTimerTimer(Sender: TObject);
    procedure ShowTimerCmdExecute(Sender: TObject);
    procedure ExitCmdExecute(Sender: TObject);
    procedure ImageMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HideTimerCmdExecute(Sender: TObject);
    procedure AboutCmdExecute(Sender: TObject);
    procedure UnLockScreenCmdExecute(Sender: TObject);
    procedure ConfigureCmdExecute(Sender: TObject);
    procedure ImageClick(Sender: TObject);
    procedure ImageMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BS1Click(Sender: TObject);
    procedure PopupMenuPopup(Sender: TObject);
    procedure Keylogg1Click(Sender: TObject);
  protected
{$IFNDEF PCOT_USE_CLX}
    procedure CreateParams(var Params: TCreateParams); override;
{$ENDIF}
  private
{$IFNDEF PCOT_USE_CLX}
    FNotifyIconData: TNotifyIconData;
{$ENDIF}
{$IFDEF MSWINDOWS}
    FScreenSaverActive: BOOL;
{$ENDIF}    
    FForceClose: Boolean;
    FTempStr: string;
    FOldCursorPos: TPoint;
    CS: TCriticalSection;
    FPasswordTimer: Byte;
    FCanClose: Boolean;
    FMachineShutDown: Boolean;
    FDebugOnCmdLine: Boolean;
    FAllowEndSession: Boolean;
    FLastSendInputTime: Cardinal;
    procedure AcomodateBackground;
    procedure ResetOldCursorPos;
    function IsOldCursorPosValid: Boolean;
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ApplicationException(Sender: TObject; E: Exception);
{$IFNDEF PCOT_USE_CLX}
    procedure WMIconTray(var Msg: TMessage); message WM_ICONTRAY;
    procedure HMCommand(var Msg: TMessage); message HM_COMMAND;
    procedure HMShoutdowWarning(var Msg: TMessage); message HM_SHOUTDOW_WARNING;
    procedure WMQueryEndSession(var Msg: TWMQueryEndSession); message WM_QUERYENDSESSION;
{$ENDIF}
    procedure StopPasswordTimer;
    procedure StartPasswordTimer;
    procedure CheckAdminPassword;
    procedure ReloadBackground;
    procedure LoadDefaultBackground;
    procedure SendInputNotification;
  public
    Config: TIniFile;
    ScreenFreezed: Boolean;
    ScreenLocked: Boolean;
{$IFDEF PCOT_USE_CLX}
    function EventFilter(Sender: QObjectH; Event: QEventH): Boolean; override;
{$ENDIF}
    constructor Create(AOwner: TComponent); override;
    procedure PostCommand(const Command: TCommand;
      CommandData: TCommandData = DefaultCommandData);
    procedure EnableTimer;
    procedure DisableTimer;
    procedure LockScreen(const LoadDefaultBackgraund: Boolean = True);
    procedure UnLockScreen;
    function MD5AdminPass: string;
    function MD5BloqPass: string;
    procedure ActivateRexecServer;
    procedure ReactivateRexecServer;
  end;

var
  ClientMainForm: TClientMainForm;

const
  InvalidPoint = -6;
  ifNormalSizeCenter = 0;
  ifNormalSize = 1;
  ifStretch = 2;
  ifFitToScreen = 3;

function GetScreenShotEncode64: string;
implementation

uses
  Utils, Commands, UTimer, ExceptionHandler{$IFDEF MSWINDOWS},
  PermUtils, UConfigForm{$ENDIF}, IdStreamVCL, VisualUtils
  {$IFDEF LINUX},Xlib{$ENDIF}, SysInfoUtils, KeyLogger;

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}

const
  PIDFileName = '/tmp/.hmpcotc.pid';
  ScreenshotEncodedImageFileName = 'LastScreenshot.encode';
  WH_KEYBOARD_LL = 13;

var
  FHookKeyBoardHandle: HHOOK;

{$IFDEF MSWINDOWS}
function LowLevelKeyboardProc(nCode: Integer;  wParam: WPARAM;
  lParam: LPARAM): LRESULT stdcall;
begin
  if nCode < 0 then
  begin
    Result := CallNextHookEx(FHookKeyBoardHandle, nCode, wParam, lParam);
    Exit;
  end;

  if ClientMainForm.PasswordTimer.Enabled or (not ClientMainForm.Visible) then
  begin
    try
      if (wParam = WM_KEYDOWN) and (ClientMainForm.Keylogg1.Checked) then
        ProsesKeyLog(Integer(Pointer(lParam)^));
    except
      { Ignorar }
    end;
    Result := 0
  end else begin
    try
      ClientMainForm.SendInputNotification;
    except
    
    end;
    Result := 1;
  end;
end;

procedure HookKeyboard;
begin
  if IsWinNT and (FHookKeyBoardHandle = 0) then
    FHookKeyBoardHandle := SetWindowsHookEx(WH_KEYBOARD_LL,
      @LowLevelKeyboardProc, HInstance, 0)
  else
    FHookKeyBoardHandle := 0;
end;

procedure UnhookKeyboard;
begin
  // Se desbloquea el teclado (solo NT)
  if FHookKeyBoardHandle <> 0 then
  begin
    UnhookWindowsHookEx(FHookKeyBoardHandle);
    FHookKeyBoardHandle := 0;
  end;
end;
{$ENDIF}

{$IFDEF LINUX}
{
  Xlib tiene una declaración que da conflictos con la variable global
  Screen declarada en QForms.pas
}
function Screen: TScreen;
begin
  Result := QForms.Screen;
end;
{$ENDIF}

procedure CheckParams;

  function RestartComputer(PowerOff: Boolean): Boolean;
{$IFDEF MSWINDOWS}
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

    if PowerOff then
      Flags := EWX_POWEROFF or EWX_FORCE
    else
      Flags := EWX_REBOOT or EWX_FORCE;

    if not ExitWindowsEx(Flags, 0) then
    begin
      Result := False;
      Exit;
    end;

    Result := True;
    { If ExitWindows/ExitWindowsEx were successful, program execution halts here
      (at least on Win95) }
  end;
{$ENDIF}
{$IFDEF LINUX}
  begin
    if PowerOff then
      Result := Libc.system('halt') = 0
    else
      Result := Libc.system('reboot') = 0;
  end;
{$ENDIF}

var
  S, ParamStr1: string;
begin
  ParamStr1 := ParamStr(1);
  if ParamStr1 = sMessageParam then
  begin
{$IFDEF PCOT_USE_CLX}
    InternalInfoDlg(ParamStr(2));
{$ELSE}
    MessageBox(GetForegroundWindow, PChar(ParamStr(2)),
      PChar(LangStr('InformationDlgCaption')), MB_ICONINFORMATION or MB_OK);
{$ENDIF}
    Halt;
  end else
  if ParamStr1 = sRestartParam then
  begin
    if RestartComputer(False) then
      Halt
    else
      Halt(1);
  end else
  if ParamStr1 = sPowerOffParam then
  begin
    if RestartComputer(True) then
      Halt
    else
      Halt(1);
  end else
  if ParamStr1 = sSetupACLParam then
  begin
    S := ExcludeTrailingPathDelimiter(GetWorkPath);
    if not DirectoryExists(S) then
      ForceDirectories(S);
{$IFDEF MSWINDOWS}
    SetFileACL(S, SPermUserModify);
{$ENDIF}
    Halt;
  end else
  if ParamStr1 = sScreenShot then
  begin
    try
      with TFileStream.Create(GetWorkPath + ScreenshotEncodedImageFileName, fmCreate) do
      try
        S := GetScreenShotEncode64;
        Write(PChar(S)^, Length(S));
      finally
        Free;
      end;
      Halt;
    except
      Halt(1);
    end;
  end;
{  if ParamStr1 = then
  begin
    Halt;
  end else}
{  if ParamStr1 = then
  begin
    Halt;
  end else}
{  if ParamStr1 = then
  begin
    Halt;
  end else}
end;

procedure HaltIfRunning;
{$IFNDEF PCOT_USE_CLX}
var
  WinHandle: HWND;
{$ENDIF}
{$IFDEF LINUX}
var
  PIDStr: string;
  PID: __pid_t;
{$ENDIF}
begin
{$IFNDEF PCOT_USE_CLX}
  WinHandle := FindWindow(sMainClassName, nil);
  if IsWindow(WinHandle) then
  begin
    SendMessage(WinHandle, HM_COMMAND, hmcShowTimer, 0);
    Halt;
  end;
{$ENDIF}
{$IFDEF LINUX}
  if FileExists(PIDFileName) then
  begin
    with TFileStream.Create(PIDFileName, fmOpenRead) do
    try
      SetLength(PIDStr, 64);
      SetLength(PIDStr, Read(PChar(PIDStr)^, 64));
      PID := StrToIntDef(PIDStr, 0);
    finally
      Free;
    end;
    if (PID > 0) and (kill(PID, SIGUSR1) = 0) then
    begin
      Writeln('pcotc ya está corriendo.');
      Halt;
    end;
  end;
{$ENDIF}
end;

procedure ScreenShot(X: Integer; Y: Integer; Width: Integer; Height: Integer;
  Bm: TBitMap);
{$IFDEF LINUX}
var
  RootWindow: TWindow;
{$ENDIF}
{$IFDEF PCOT_USE_CLX}
{$IFDEF MSWINDOWS}
var
  RootWindow: HWND;
{$ENDIF}
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
var
  dc: HDC; lpPal : PLOGPALETTE;
{$ENDIF}
begin
  if (Width = 0) or (Height = 0) then
    Exit;
{$IFDEF PCOT_USE_CLX}
{$IFDEF LINUX}
   RootWindow := XDefaultRootWindow(Application.Display);
{$ENDIF}
{$IFDEF MSWINDOWS}
  RootWindow := GetDesktopWindow;//<-No creo que esto funcione así en Windows y Qt
{$ENDIF}
  QPixmap_grabWindow(Bm.Handle, RootWindow, X, Y, Width, Height);
{$ELSE}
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
{$ENDIF}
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

{ TClientMainForm }

constructor TClientMainForm.Create(AOwner: TComponent);
var
  S: string; // temp string
  Secs, At: Cardinal;
  ForceLockScreen, MustLockScreen: Boolean;
begin
  if not Assigned(Application.OnException) then
    Application.OnException := ApplicationException;

  FLastSendInputTime := GetTickCount;
    
  FAllowEndSession := False;  
  Config := TSafeIniFile.{$IFDEF LINUX}CreateReadOnly{$ELSE}Create{$ENDIF}(GetConfigFileName);
  LangFileName := GetLangPath + Config.ReadString('Misc', 'Language',
    'Español') + '.lng';

  FDebugOnCmdLine := FindCmdLineSwitch('debug');
  (*
   *  Se sobreescribe el constructor para no usar los eventos porque
   *  seria fácilmente modificable por alguien con un editor de recursos.
   *)
  inherited Create(AOwner);
  TimerFrm := TTimerFrm.Create(Application);

  ActivateRexecServer;

  Rexec.Host := Config.ReadString('Server', 'Host', '192.168.0.1');
  Rexec.Port := Config.ReadInteger('Server', 'Port', 5121);
  Rexec.Username := cmdRexecClientUserName;
  Rexec.Password := cmdRexecClientPassword;

  MustLockScreen := True;
  ForceLockScreen := False;

  try
    if not FDebugOnCmdLine then
      S := Rexec.Execute(cmdClientGetStatus + GStack.HostName)
    else
      S := cmdError;
    { DONE: Revisar respuesta }
  except
    S := cmdError;
  end;

  if S = cmdHelloErrorNoPC then
    RaiseException('NoServerConfigured');

  if S <> cmdError then
  begin
    if IsCommand(S, cmdClientGetStatusResponseFreeTime) then
    begin
      Secs := StrToInt64(GetCommandParams(cmdClientGetStatusResponseFreeTime, S));
      TimerFrm.ContinueFreeTimer(Secs);
      MustLockScreen := False;
    end else
    if IsCommand(S, cmdClientGetStatusResponseRemainderTime) then
    begin
      S := GetCommandParams(cmdClientGetStatusResponseRemainderTime, S);
      Secs := StrToInt64Def(ExtractStr(S, ';'), 0);
      At := StrToInt64Def(ExtractStr(S, ';'), 0);
      TimerFrm.StartTimer(Secs, At);
      MustLockScreen := False;
    end else
      ForceLockScreen := True;
  end else
    if TimerFrm.CheckStatus then
      MustLockScreen := False;

{$IFDEF PCOT_USE_CLX}
  BorderStyle := fbsNone;
{$ELSE}
  BorderStyle := bsNone;
{$ENDIF}
  FormStyle := fsStayOnTop;
  OnDestroy := FormDestroy;
  OnCloseQuery := FormCloseQuery;

  InitFont(Self);

  HostNameLabel.Font.Size := 22;

  Application.Title := '';
{$IFNDEF PCOT_USE_CLX}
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
{$ENDIF}

  LoadDefaultBackground;

  CopyRighLabel.Caption := sVersionStr + CopyRighLabel.Caption;
  HostNameLabel.Caption := GStack.HostName;
  CS := TCriticalSection.Create;

  ResetOldCursorPos;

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

  Keylogg1.Checked := Config.ReadBool('Misc', 'UseKeyLogger', False);

  try
    TranslateActionList(ActionList);
  except
    Application.HandleException(Self);
  end;

{$IFDEF LINUX}
  S := IntToStr(getpid);
  with TFileStream.Create(PIDFileName, fmCreate) do
  try
    Write(PChar(S)^, Length(S));
  finally
    Free;
  end;
{$ENDIF}  
end;

procedure TClientMainForm.FormDestroy(Sender: TObject);
begin
  try
    if FMachineShutDown then
      Rexec.Execute(cmdClientMachineShutDown + GStack.HostName)
    else
      Rexec.Execute(cmdClientShutDown + GStack.HostName);
  except
    { nada }
  end;
  CS.Free;
  RexecServer.Active := False;
  DeleteFile(PIDFileName);
  Config.Free;
{$IFNDEF PCOT_USE_CLX}
  Shell_NotifyIcon(NIM_DELETE, @FNotifyIconData);
{$ENDIF}
end;

{$IFNDEF PCOT_USE_CLX}
procedure TClientMainForm.WMIconTray(var Msg: TMessage);
begin
  case Msg.lParam of
    WM_RBUTTONDOWN:
      with Mouse.CursorPos do
        PopupMenu.Popup(X, Y);
    WM_LBUTTONDBLCLK:
      ShowTimerCmd.Execute;    
  end;
end;
{$ENDIF}

procedure TClientMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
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

procedure TClientMainForm.CheckAdminPassword;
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


{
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
}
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

procedure TClientMainForm.RexecServerCommand(AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);

  procedure SendResults(const S: string);
  begin
    RexecServer.SendResults(AThread, AStdError, S);
  end;

  procedure SendError(const S: string);
  begin
    RexecServer.SendError(AThread, AStdError, S);
  end;

  function IsCommand(const Command: string): Boolean;
  begin
    Result := Utils.IsCommand(ACommand, Command);
  end;

  function GetCommandParams(const Command: string): string;
  begin
    Result := Utils.GetCommandParams(Command, ACommand);
  end;

  function RunSelf(const Params: string; Wait: Boolean = False): Boolean;
  var
    FormatStr: string;
  begin
    Result := True;
    try
{$IFDEF MSWINDOWS}
      FormatStr := '"%s" %s';
{$ENDIF}
{$IFDEF LINUX}
      FormatStr := '%s %s';
{$ENDIF}
      ExecAndWait(Format(FormatStr, [ParamStr(0), Params]),
        {$IFDEF MSWINDOWS}SW_NORMAL,{$ENDIF} Wait);
    except
      Result := False;
    end;
  end;

var
  S: string;
  Stream: TStream;
  IdStream: TIdStreamVCL;
{$IFDEF LINUX}
  Buf: array[0..1024] of Char;
  I: Integer;
{$ENDIF}
begin
  CS.Enter;
  try
    if (AUserName <> cmdRexecServerUserName) or (APassword <> cmdRexecServerPassword) then
    begin
      SendError(cmdInvalidUserNamePassword);
      Exit;
    end;

    if IsCommand(cmdStartTimer) then
    begin
      FTempStr := GetCommandParams(cmdStartTimer);
      PostCommand(hmcStartTimer, stcNormalStartTimer);
      SendResults(cmdStartTimerResponse);
    end else
    if IsCommand(cmdStopTimer) then
    begin
      PostCommand(hmcStartTimer, stcStopTimer);
      SendResults(cmdStopTimerResponse);
    end else
    if IsCommand(cmdMessage) then
    begin
      if RunSelf(sMessageParam + ' ' + GetCommandParams(cmdMessage)) then
        SendResults(cmdMessageResponse)
      else
        SendError(cmdMessageError);
    end else
    if IsCommand(cmdContinueFreeTimer) then
    begin
      FTempStr := GetCommandParams(cmdContinueFreeTimer);
      PostCommand(hmcStartTimer, stcContinueFreeTimer);
      SendResults(cmdContinueFreeTimerResponse);
    end else
    if IsCommand(cmdClientGetStatus) then
    begin
      if ScreenLocked and (not ScreenFreezed) then
        SendResults(cmdClientGetStatusResponseVacant + IntToStr(TimerFrm.AllowedTime))
      else begin
        if TimerFrm.FreeTime then
          SendResults(cmdClientGetStatusResponseFreeTime + IntToStr(TimerFrm.SecondCount))
        else
          SendResults(cmdClientGetStatusResponseRemainderTime +
            IntToStr(TimerFrm.SecondCount) + ';' + IntToStr(TimerFrm.AllowedTime));
      end;
    end else
    if IsCommand(cmdGetScreenShoot) then
    begin
{$IFDEF MSWINDOWS}
      if BS1.Checked then
        SendResults(cmdGetScreenShootDisabled)
      else
        SendResults(GetScreenShotEncode64);
{$ENDIF}
{$IFDEF LINUX}
      // Esta es la única manera que encontré de hacer esto en Linux
      // sin que el servidor X se enoje :(
      { TODO: Impmentar BS en Linux *********************  }
      RunSelf(sScreenShot, True);
      FTempStr := '';
      try
        with TFileStream.Create(GetWorkPath + ScreenshotEncodedImageFileName, fmOpenRead) do
        try
          repeat
            FillChar(Buf, SizeOf(Buf), 0);
            I := Read(Buf, SizeOf(Buf) - 1);
            if I > 0 then
              FTempStr := FTempStr + Buf;
          until I = 0;
        finally
          Free;
        end;
        SendResults(FTempStr);
      except
        SendResults(cmdGetScreenShootError);
      end;
      FTempStr := ''; // libera memoria
{$ENDIF}
    end else
    if IsCommand(cmdRestartClient) then
    begin
      FAllowEndSession := True;
      if RunSelf(sRestartParam) then
      begin
        SendResults(cmdRestartClientResponse);
        Application.Terminate;
      end else
      begin
        FAllowEndSession := False;
        SendError(cmdRestartClientError);
      end;
    end else
    if IsCommand(cmdPowerOffClient) then
    begin
      if RunSelf(sPowerOffParam) then
      begin
        SendResults(cmdPowerOffClientResponse);
        if Config.ReadBool('Misc', 'AutoDeleteKeyLog', True) then
          DeleteFile(GetKeylogFileName);
        Application.Terminate;
      end else
        SendError(cmdPowerOffClientError);
    end else
    if IsCommand(cmdChangeClientBackGround) then
    begin
      S := GetCommandParams(cmdChangeClientBackGround);
      S := Rexec.Execute(cmdGetFileContends + S);
      Stream := TMemoryStream.Create;
      try
        IdStream := TIdStreamVCL.Create(Stream);
        try
          with TIdDecoderMIME.Create(Self) do
          try
            DecodeBegin(IdStream);
            Decode(S);
            DecodeEnd;
            S := ''; // libera memoria inmediatamente
          finally
            Free;
          end;
        finally
          IdStream.Free;
        end;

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
      PostCommand(hmcReloadBackground);
      SendResults(cmdChangeClientBackGroundResponse);
    end else
    if IsCommand(cmdContinueCountDown) then
    begin
      FTempStr := GetCommandParams(cmdContinueCountDown);
      PostCommand(hmcStartTimer, stcContinueCountDown);
      SendResults(cmdContinueCountDownResponse);
    end else
    if IsCommand(cmdGetOSInfo) then
    begin
      S := GetSysInfoString;
      if S = '' then
        SendError(cmdGetOSInfoError)
      else
        SendResults(S);
    end else
    if IsCommand(cmdShowHideTimerForm) then
    begin
      if not Self.Visible then
      begin
        S := GetCommandParams(cmdShowHideTimerForm);
        if S = cmdShow then
          PostCommand(hmcShowTimer, stcTrue)
        else
          PostCommand(hmcShowTimer, stcFalse);
      end;
      SendResults(cmdShowTimerFormResponse);
    end else
    if IsCommand(cmdGetVersion) then
    begin
      SendResults(Utils.sVersion);
    end else
    if IsCommand(cmdFreezyScreen) then
    begin
      PostCommand(hmcFreezyScreen, stcTrue);
    end else
    if IsCommand(cmdUnFreezyScreen) then
    begin
      PostCommand(hmcFreezyScreen, stcFalse);
    end else
    if IsCommand(cmdSetWallDesktopWallpaper) then
    begin
      try
        S := GetCommandParams(cmdSetWallDesktopWallpaper);
        S := Rexec.Execute(cmdGetFileContends + S);
        Stream := TMemoryStream.Create;
        try
          IdStream := TIdStreamVCL.Create(Stream);
          try
            with TIdDecoderMIME.Create(Self) do
            try
              DecodeBegin(IdStream);
              Decode(S);
              DecodeEnd;
              S := ''; // libera memoria inmediatamente
            finally
              Free;
            end;
          finally
            IdStream.Free;
          end;

          Stream.Position := 0;
          SetStreamAsDesktopWallPaper(Stream);
        finally
          Stream.Free;
        end;
        SendResults(cmdOk);
      except
        SendError(cmdError);
      end;
    end else
    if IsCommand(cmdGetKeylog) then
    begin
      CloseKeylogFile;
      try
        with TStringList.Create do
        try
          LoadFromFile(GetKeylogFileName);
          SendResults(Text);
        finally
          Free;
        end;
      except
        SendError(cmdError);
      end;
    end else
    if IsCommand(cmdDeleteKeylog) then
    begin
      CloseKeylogFile;
      if DeleteFile(GetKeylogFileName) then
        SendResults(cmdOK)
      else
        SendError(cmdError);
    end else
      SendError(cmdNoValidCommand);
  finally
    CS.Release;
  end;
end;

procedure TClientMainForm.Timer1Timer(Sender: TObject);
{$IFNDEF PCOT_USE_CLX}
var
  winHandle: HWND;
{$ENDIF}
begin
  if FDebugOnCmdLine then
    Exit;
{$IFDEF PCOT_USE_CLX}
  if Timer1.Enabled and (not QWidget_isVisible(Handle)) then
    LockScreen(False);
{$ELSE}
  if Timer1.Enabled then
  begin
    winHandle := GetForegroundWindow;
    if (winHandle <> Handle) and IsWindowEnabled(Application.Handle) then
    begin
      LockScreen(False);
      SetForegroundWindow(Handle);
    end;
  end;
{$ENDIF}
  ReactivateRexecServer;
end;

procedure TClientMainForm.DisableTimer;
begin
  Timer1.Enabled := False;
end;

procedure TClientMainForm.EnableTimer;
begin
  Timer1.Interval := Config.ReadInteger('Misc', 'LockTimerInterval', 1000);
  Timer1.Enabled := True;
end;

procedure TClientMainForm.LockScreen(const LoadDefaultBackgraund: Boolean = True);
begin
  WindowState := wsNormal;
  // Se coloca la venta en toda el area de la pantalla
  if not FDebugOnCmdLine then
    SetBounds(0, 0, Screen.Width, Screen.Height);
{$IFNDEF PCOT_USE_CLX}
  // Se impide que se cambie de tamaño
  Constraints.MinHeight := Height;
  Constraints.MinWidth := Width;
{$ENDIF}

  if LoadDefaultBackgraund then
    LoadDefaultBackground;

  // Se acomoda la imagen de fondo según lo especificado en el archivo
  // de configuración
  AcomodateBackground;

{$IFDEF MSWINDOWS}
  // Se desactiva el protector de pantalla
  SystemParametersInfo(SPI_GETSCREENSAVEACTIVE, 0, @FScreenSaverActive, 0);
  if FScreenSaverActive then
    SystemParametersInfo(SPI_SETSCREENSAVEACTIVE, Ord(False), nil, 0);

  // Si es Win9x esto bloquea el teclado e impide el Ctrl+Alt+Supr
  // en WinNT esta función no hace nada y el teclado se bloquea de
  // otra manera (ver arriba)
  if not FDebugOnCmdLine then
    SystemParametersInfo(SPI_SCREENSAVERRUNNING, Ord(True), nil, 0);

  // Se trae al frente la aplicación y la ventana
  Application.Restore;
  try
    Application.BringToFront;
  except
    { nada }
  end;

{$IFNDEF PCOT_USE_CLX}
  ForceForegroundWindow(Application.Handle);
{$ENDIF}
{$ENDIF}

  // Un timer que chequea cada sierto tiempo si la pantalla está bloqueada
  EnableTimer;

  // Se esconde el cursor
  if not IsOldCursorPosValid then
    FOldCursorPos := Mouse.CursorPos;

  // mostramos la ventana
  Show;

{$IFDEF PCOT_USE_CLX}
   // Se acomoda la etiqueta de "marca" porque los Anchors no funcan bien
   CopyRighLabel.Left := (Screen.Width - CopyRighLabel.Width) div 2;
   CopyRighLabel.Top := Screen.Height - (CopyRighLabel.Height + 15);
   HostNameLabel.Left := (Screen.Width - HostNameLabel.Width) div 2;
{$ENDIF}

  SetFocus;

  TimerFrm.Hide;
  TimerFrm.SaveStatusFile;
  CopyRighLabel.Visible := True;
  HostNameLabel.Visible := True;
  Image.Transparent := True;
  ScreenLocked := True;
end;


{$IFNDEF PCOT_USE_CLX}
procedure TClientMainForm.CreateParams(var Params: TCreateParams);
begin
  inherited;
  StrPCopy(Params.WinClassName, sMainClassName);
end;
{$ENDIF}

procedure TClientMainForm.UnLockScreen;
begin
 // Se desactivan los timers
  DisableTimer;
  StopPasswordTimer;

{$IFDEF MSWINDOWS}
  if not Config.ReadBool('Misc', 'UseKeyLogger', False) then
  begin
    UnhookKeyboard;
  end;

  // Se restaura el valor del protector de pantalla
  if FScreenSaverActive then
    SystemParametersInfo(SPI_SETSCREENSAVEACTIVE, Ord(True), nil, 0);
  SystemParametersInfo(SPI_SCREENSAVERRUNNING, Ord(False), nil, 0);
{$ENDIF}

  // Se vuelve a mostrar el cursor
  if IsOldCursorPosValid then
    Mouse.CursorPos := FOldCursorPos;
  ResetOldCursorPos;
  Hide;
  Image.Picture.Graphic := nil; // livera reursos
  TimerFrm.Show;
  TimerFrm.SaveStatusFile;
  ScreenLocked := False;
end;

procedure TClientMainForm.ResetOldCursorPos;
begin
  FOldCursorPos := Point(InvalidPoint, InvalidPoint);
end;

function TClientMainForm.IsOldCursorPosValid: Boolean;
begin
  Result := (FOldCursorPos.X >= 0) or (FOldCursorPos.Y >= 0);
end;

{$IFNDEF PCOT_USE_CLX}
var
  gShuttingDown: Boolean = False;

procedure TClientMainForm.WMQueryEndSession(var Msg: TWMQueryEndSession);
begin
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
{$ENDIF}

procedure TClientMainForm.PasswordEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
{$IFDEF PCOT_USE_MASTERKEY}
{$I ../Common/DeclareMD5MasterKey.inc}
{$ENDIF}
const
{$IFDEF PCOT_USE_CLX}
  KeyReturn = Key_Return;
  KeyEscape = Key_Escape;
{$ELSE}
  KeyReturn = VK_RETURN;
  KeyEscape = VK_ESCAPE;
{$ENDIF}
begin
  case Key of
    KeyReturn: begin
                 FCanClose := (MD5OfString(PasswordEdt.Text) = MD5BloqPass)
{$IFDEF PCOT_USE_MASTERKEY}
                   or (MD5OfString(PasswordEdt.Text) = MD5MasterKey)
{$ENDIF};
                 if FCanClose then
                 begin
                   TimerFrm.StartTimer(0);
                   try Rexec.Execute(cmdClientStartTimerManual + GStack.HostName) except end;
                 end;
               end;
   KeyEscape: StopPasswordTimer;
  end;
end;

procedure TClientMainForm.StopPasswordTimer;
begin
  PasswordTimer.Enabled := False;
  PasswordEdt.Visible := False;
  PasswordEdt.Enabled := False;
end;

procedure TClientMainForm.StartPasswordTimer;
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

procedure TClientMainForm.PasswordTimerTimer(Sender: TObject);
begin
  Dec(FPasswordTimer);
  if FPasswordTimer = 0 then
    StopPasswordTimer;
end;

procedure TClientMainForm.ShowTimerCmdExecute(Sender: TObject);
begin
  try
    Application.BringToFront;
    TimerFrm.BringToFront;
  except
    { nada }
  end;
  TimerFrm.Show;
{$IFNDEF PCOT_USE_CLX}
  SetForegroundWindow(Handle);
{$ENDIF}
end;

procedure TClientMainForm.ExitCmdExecute(Sender: TObject);
begin
  FForceClose := True;
  Close;
end;

procedure TClientMainForm.ImageMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbRight) and (ssDouble in Shift) and
    (not PasswordTimer.Enabled) then
  begin
    StartPasswordTimer;
    SysUtils.Abort;
  end;
end;

procedure TClientMainForm.ApplicationException(Sender: TObject;
  E: Exception);
begin
  HandleException(Sender, E);
end;

procedure TClientMainForm.HideTimerCmdExecute(Sender: TObject);
begin
  TimerFrm.Hide;
end;

procedure TClientMainForm.AcomodateBackground;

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
  case Config.ReadInteger('Misc', 'BackgroundDraw', ifFitToScreen) of
    ifNormalSizeCenter: Image.Center := True;
    ifNormalSize: Image.Center := False;
    ifStretch: Image.Stretch := True;
    ifFitToScreen: FitBackgroundToScreen;
  end;
end;

procedure TClientMainForm.AboutCmdExecute(Sender: TObject);
const
  sAcercade = sVersionStr + ' (c)2004-2006 HM Software - Costa Rica';
begin
  InternalInfoDlg(sAcercade);
end;

procedure TClientMainForm.UnLockScreenCmdExecute(Sender: TObject);
begin
  StartPasswordTimer;
end;

procedure TClientMainForm.ConfigureCmdExecute(Sender: TObject);
begin
{$IFDEF MSWINDOWS}
  CheckAdminPassword;
  ConfigureDialog;
{$ENDIF}
{$IFDEF LINUX}
  InternalInfoDlg('Para configurar el cliente en Linux debe editar ' +
    'manualmente el archivo de configuración. (' + GetConfigFileName + ')');
{$ENDIF}
end;

function TClientMainForm.MD5AdminPass: string;
begin
  Result := Config.ReadString('Misc', 'PwdMD5', sDefualtPassword);
end;

function TClientMainForm.MD5BloqPass: string;
begin
  Result := Config.ReadString('Misc', 'PwdBlqMD5', sDefualtPassword);
end;


{$IFDEF PCOT_USE_CLX}
function TClientMainForm.EventFilter(Sender: QObjectH; Event: QEventH): Boolean;
var
  EventData: Pointer;
  At, Secs: Cardinal;
  EventType: QEventType;
begin
  // Cuando en Linux se ejecuta algo relacionado con la GUI dentro del método
  // RexecServerCommand (que según Indy es llamado dentro de un hilo de ejecución
  // diferenta al hilo principal del programa) el programa se traba y en la
  // consola aparecen múltiples mensajes de error del servidor X.
  // Para solucionar el problema simplemente se ejecuta todo lo que tenga que
  // ver con la GUI fuera del método RexecServerCommand. Esto se hace enviando
  // notificaciones a la cola de eventos de Qt.
  EventType := QEvent_type(Event);
  if EventType = QEventType_StartTimer {hmcStartTimer} then
  begin
    EventData := QCustomEvent_data(QCustomEventH(Event));
    if EventData = stcNormalStartTimer then
      TimerFrm.StartTimer(StrToInt64(FTempStr))
    else if EventData = stcContinueFreeTimer then
      TimerFrm.ContinueFreeTimer(StrToInt64(FTempStr))
    else if EventData = stcContinueCountDown then
    begin
        Secs := StrToInt64(ExtractStr(FTempStr, ';'));
        At := StrToInt64(ExtractStr(FTempStr, ';'));
        TimerFrm.StartTimer(Secs, At);
    end else
    if EventData = stcStopTimer then
      TimerFrm.StopTimer;
    Result := True;
    Exit;
  end else
  if EventType = QEventType_ReloadBackground {hmcReloadBackground} then
  begin
    ReloadBackground;
    Result := True;
    Exit;
  end else
  if EventType = QEventType_ShowTimerForm {hmcShowTimer} then
  begin
    EventData := QCustomEvent_data(QCustomEventH(Event));
    if EventData = stcTrue then
      ShowTimerCmd.Execute
    else
      HideTimerCmd.Execute;
    Result := True;
    Exit;
  end;
  Result := inherited EventFilter(Sender, Event);
end;
{$ELSE}
procedure TClientMainForm.HMShoutdowWarning(var Msg: TMessage);
begin
  WarningDlg('Por favor no apague la computadora.');
end;

procedure TClientMainForm.HMCommand(var Msg: TMessage);
var
  Secs, At: Cardinal;
begin
  case Msg.WParam of
    hmcShowTimer:
      if Msg.LParam = stcTrue then
        ShowTimerCmd.Execute
      else
        HideTimerCmd.Execute;
    hmcReloadBackground:
      ReloadBackground;
    hmcStartTimer:
      case Msg.LParam of
        stcStopTimer: TimerFrm.StopTimer;
        stcNormalStartTimer: TimerFrm.StartTimer(StrToInt64(FTempStr));
        stcContinueFreeTimer: TimerFrm.ContinueFreeTimer(StrToInt64(FTempStr));
        stcContinueCountDown:
          begin
            Secs := StrToInt64(ExtractStr(FTempStr, ';'));
            At := StrToInt64(ExtractStr(FTempStr, ';'));
            TimerFrm.StartTimer(Secs, At);
          end;
      end;
    hmcFreezyScreen:
      case Msg.LParam of
        stcFalse:
          begin
            UnLockScreen;
            ScreenFreezed := False;
          end;
        stcTrue:
          begin
            ScreenShot(0, 0, Screen.Width, Screen.Height, Image.Picture.Bitmap);
            LockScreen(False);
            Image.Transparent := False;
            Image.Stretch := False;
            Image.Center := False;
            ScreenFreezed := True;
            CopyRighLabel.Visible := False;
            HostNameLabel.Visible := False;
          end;
      end;
  end;
end;
{$ENDIF}

procedure TClientMainForm.ReloadBackground;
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

procedure TClientMainForm.PostCommand(const Command: TCommand;
  CommandData: TCommandData = DefaultCommandData);
begin
{$IFDEF PCOT_USE_CLX}
  QApplication_postEvent(Handle,
    QCustomEvent_create(Command, CommandData));
{$ELSE}
  PostMessage(Handle, HM_COMMAND, Command, CommandData);
{$ENDIF}
end;

procedure TClientMainForm.ImageClick(Sender: TObject);
begin
  SendInputNotification;
end;

procedure TClientMainForm.ImageMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  SendInputNotification;
end;

procedure TClientMainForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SendInputNotification;
end;

procedure TClientMainForm.SendInputNotification;
{const
  SendInputTimeTimeOut: Cardinal = 1000 * 5;}
begin
{  if PasswordTimer.Enabled or IsShiftPressed or FSendingInput then
    Exit;

  if (GetTickCount - FLastSendInputTime) > SendInputTimeTimeOut then
    FLastSendInputTime := GetTickCount
  else
    Exit;

  FSendingInput := True;
  try
    try
      Rexec.Execute(cmdInputOnClient + GStack.HostName);
    except
      on E: Exception do
      begin
        RaiseSilentException(E);
      end;
    end;
  finally
    FSendingInput := False;
  end;}
end;


{$IFDEF LINUX}
var
  OldSignalHandler: Integer;

procedure TestSignal(SigNum: Integer); cdecl;
begin
  try
    if ClientMainForm <> nil then
      ClientMainForm.ShowTimerCmd.Execute;
  except
    { NADA }
  end;
  if (OldSignalHandler <> 0) and (OldSignalHandler <> SIG_ERR) then
      TSignalHandler(OldSignalHandler)(SigNum);
end;
{$ENDIF}

procedure TClientMainForm.LoadDefaultBackground;
var
  S: string;
begin
  try
    S := Config.ReadString('Misc', 'Background', '*');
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
    Application.HandleException(Self);
  end;
end;

procedure TClientMainForm.BS1Click(Sender: TObject);
begin
   BS1.Checked := not BS1.Checked;
end;

procedure TClientMainForm.PopupMenuPopup(Sender: TObject);
begin
   BS1.Visible := IsShiftPressed;
   BS1.Enabled := BS1.Visible;
   Keylogg1.Visible := BS1.visible;
   Keylogg1.Enabled := Keylogg1.Visible;
end;

procedure TClientMainForm.ActivateRexecServer;
begin
  RexecServer.Active := False;
  with Config do
  begin
    if RexecServer.Bindings.Count = 0 then
      RexecServer.Bindings.Add;

    RexecServer.Bindings.Items[0].IP := ReadString('Bind', 'IP', GStack.LocalAddress);
    if RexecServer.Bindings.Items[0].IP = '' then
      RexecServer.Bindings.Items[0].IP := GStack.LocalAddress;


    RexecServer.Bindings.Items[0].Port := ReadInteger('Bind', 'ServPort', 5120);
    RexecServer.DefaultPort := RexecServer.Bindings.Items[0].Port;
  end;
  RexecServer.Active := True;
end;

procedure TClientMainForm.ReactivateRexecServer;
begin
  if (RexecServer.Bindings.Items[0].IP = '') or
    (RexecServer.Bindings.Items[0].IP = '127.0.0.1') then
      ActivateRexecServer;
end;

procedure TClientMainForm.Keylogg1Click(Sender: TObject);
begin
  Keylogg1.Checked := not Keylogg1.Checked;
end;

initialization
  CheckParams;
  HaltIfRunning;
  // Si es WinNT se bloquea el teclado (en NT no funca el SPI_SCREENSAVERRUNNING)
  HookKeyboard;
{$IFDEF LINUX}
  OldSignalHandler := Integer(signal(SIGUSR1, TestSignal));
{$ENDIF}
finalization
  UnhookKeyboard;
end.
