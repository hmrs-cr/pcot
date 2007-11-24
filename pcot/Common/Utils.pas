unit Utils;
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
 *  Utilidades que no tengan que ver nada con VCL/CLX     
 *
 *)

{ $Id: Utils.pas,v 1.54 2007/11/22 02:47:12 ranametal Exp $ }

interface
uses
{$IFDEF MSWINDOWS}
  Windows, Messages, SysUtils, Classes,
{$ENDIF}
{$IFDEF LINUX}
  SysUtils, Classes,
{$ENDIF}
  IniFiles, Types;

const
  sComsysBuild = 'Comsys Build 2';
  sConitecBuild = 'Cntc Build 3';
  sServinetBuild = 'Servinet Build 1';
  sSpecialBuild = {sComsysBuild} {sServinetBuild} sConitecBuild;
  
  sProdName = 'HM-PCOT';
  sVerMayor = '0';
  sVerMinor = '1';
  sVerRevision = '49';
  sContactEMail = 'hmrod.riguez+pcot@gmail.com';
  sContactURL = 'mailto:' + sContactEMail;
  sCopyRightStr = '(c) 2004-2007 HM Software';
  sVersion = sVerMayor + '.' + sVerMinor + '.' + sVerRevision;
  sVerPrerelease = '0';
  sCustomBuildID = 'OB';
  sVersionStr = sProdName + ' v' + sVersion
    {$IF Declared(sSpecialBuild)}+ ' ' + sSpecialBuild{$IFEND};
  sAcercade = sVersionStr + ' ' +  sCopyRightStr +
    ' - Costa Rica' +  sLineBreak + 'E-Mail: ' + sContactEMail +
    sLineBreak + sLineBreak + 'Construido usando: ' + sLineBreak +
    #9'ZeosDBO - http://zeoslib.sf.net/' + sLineBreak +
    #9'Indy Sockets - http://indyproject.org/' + sLineBreak +
    #9'MySQL - http://mysql.com/' + sLineBreak +
    #9'TightVNC - http://www.tightvnc.com/' + sLineBreak;

  sSetupACLParam = '-setupacls';

  DefaultWinSizePos: TRect = (Left: -1; Top: -1; Right: -1; Bottom: -1);

  PauseWhileCobrandoDefault = True;
  //PauseWhileCobrandoDefault = False;

var
  LangIni: TCustomIniFile = nil;
  LangFileName: String;

  IsWinNT: Boolean;
  IsWinXP: Boolean;

type
  TSafeIniFile = class(TIniFile)
  private
    FReadOnly: Boolean;
  public
    property ReadOnly: Boolean read FReadOnly write FReadOnly;
    constructor CreateReadOnly(const FileName: string);
    procedure UpdateFile; override;
  end;

function LangStr(const S: String; const DefaultText: String = ''): String;
function LangStrFormat(const S: String; const Args: array of const;
  const DefaultStr: string = ''): String;
procedure CreateLangIfNil;
function ChangeVar(const S, VarName, NewValue: String): String;

function IsCommand(const Command, S: string): Boolean;
function GetCommandParams(const Command, CommandLine: string): string;
function MiliToStr(const Milli: Cardinal; const Ceros: Boolean = True) : String;
function SecToStr(Segundos: Cardinal; const Ceros: Boolean = True) : String;
function HorasEsactas(Segundos: Cardinal): Cardinal;
function SecToMinutos(Segundos: Cardinal): Cardinal;
{$IFDEF MSWINDOWS}
function ForceForegroundWindow(WindowHandle: HWND): Boolean;
{$ENDIF}
function ExtractStr(var S: String; Delim: String): String;
procedure RaiseException(const LangID: string);
function ExecAndWait(const CommandLine: string;
  const ShowCmd: Integer; const WinSizePos: TRect;
   WaitTruly: Boolean = True ): Cardinal;
function MD5OfString(const Str: string): string;

function CopyFile(const Src, Dest: string; const FailIfExists: Boolean): Boolean; overload;
function GetTempPath: string;
function GetTempDir: string;

function GetUIConfigFileName: string;
function GetConfigFileName: string;
function GetWorkPath: string;
function GetLangPath: string;

function FormatCurr(const Valor: Extended): String;
function AddPeriod(const S: string): string;

function StreamIsPNGImage(Stream: TStream): Boolean;
procedure ShowURL(const URL: string);

procedure CreateEmptyFile(const FileName: string);
function GetFileText(const FileName: string): string;
function GetMacAddress(const AServerName : string) : string;
function GetFirstStr(const S: string; Sep: Char): string;
//procedure EjectCDTray(Close: Boolean = False);
function MyFormatCurr(const F: Double; const CurrSymb: string): string;
implementation

uses
  md5
{$IFDEF LINUX}
  , Libc
{$ENDIF}
{$IFDEF MSWINDOWS}
  , Registry, ShellAPI//, MMSystem
{$ENDIF};

function MyFormatCurr(const F: Double; const CurrSymb: string): string;
var
  SaveCurrStr: string;
begin
  SaveCurrStr := CurrencyString;
  try
    CurrencyString := CurrSymb;
    Result := Utils.FormatCurr(F);
  finally
    CurrencyString := SaveCurrStr;
  end;
end;

function GetFirstStr(const S: string; Sep: Char): string;
var
  I: Integer;
begin
  I := AnsiPos(Sep, S);
  if I = 0 then
    Result := S
  else
    Result := Copy(S, 1, I - 1);
end;

function GetMacAddress(const AServerName : string) : string;
type            
     TNetTransportEnum = function(pszServer : PWideChar;
                                  Level : DWORD;
                                  var pbBuffer : pointer;
                                  PrefMaxLen : LongInt;
                                  var EntriesRead : DWORD;
                                  var TotalEntries : DWORD;
                                  var ResumeHandle : DWORD) : DWORD; stdcall;

     TNetApiBufferFree = function(Buffer : pointer) : DWORD; stdcall;

     PTransportInfo = ^TTransportInfo;
     TTransportInfo = record
                       quality_of_service : DWORD;
                       number_of_vcs : DWORD;
                       transport_name : PWChar;
                       transport_address : PWChar;
                       wan_ish : boolean;
                     end;

var E,ResumeHandle,
    EntriesRead,
    TotalEntries : DWORD;
    FLibHandle : THandle;
    sMachineName,
    sMacAddr: string;
    pBuffer : pointer;
    pInfo : PTransportInfo;
    FNetTransportEnum : TNetTransportEnum;
    FNetApiBufferFree : TNetApiBufferFree;
    pszServer : array[0..128] of WideChar;
    i,ii,iIdx : integer;
begin
  sMachineName := trim(AServerName);
  Result := '000000000000';

  // Add leading \\ if missing
  if (sMachineName <> '') and (Length(sMachineName) >= 2) and
    (Copy(sMachineName,1,2) <> '\\') then
        sMachineName := '\\' + sMachineName;

  // Setup and load from DLL
  pBuffer := nil;
  ResumeHandle := 0;
  FLibHandle := LoadLibrary('NETAPI32.DLL');
  try
    // Execute the external function
    if FLibHandle <> 0 then
    begin
      @FNetTransportEnum := GetProcAddress(FLibHandle,'NetWkstaTransportEnum');
      @FNetApiBufferFree := GetProcAddress(FLibHandle,'NetApiBufferFree');
      E := FNetTransportEnum(StringToWideChar(sMachineName,pszServer,129),0,
                             pBuffer,-1,EntriesRead,TotalEntries,Resumehandle);

      if E = 0 then
      begin
        pInfo := pBuffer;

        // Enumerate all protocols - look for TCPIP
        for i := 1 to EntriesRead do
        begin
          if Pos('TCPIP', UpperCase(pInfo^.transport_name)) <> 0 then
          begin
            // Got It - now format result 'xx-xx-xx-xx-xx-xx'
            iIdx := 1;
            sMacAddr := pInfo^.transport_address;

            for ii := 1 to 12 do
            begin
              Result[iIdx] := sMacAddr[ii];
              inc(iIdx);
              //if iIdx in [3,6,9,12,15] then inc(iIdx);
            end;
          end;
          inc(pInfo);
        end;
        if pBuffer <> nil then FNetApiBufferFree(pBuffer);
      end;
    end;
  finally
    FreeLibrary(FLibHandle);
  end;
end;

function GetFileText(const FileName: string): string;
begin
  Result := '';
  if FileExists(FileName) then
  try
     with TStringList.Create do
     try
       LoadFromFile(FileName);
       Result := Text;
     finally
       Free;
     end;
  except
    { nada }
  end;
end;

procedure CreateEmptyFile(const FileName: string);
begin
  with TFileStream.Create(FileName, fmCreate) do Free;
end;

{ TSafeIniFile }

constructor TSafeIniFile.CreateReadOnly(const FileName: string);
begin
  inherited Create(FileName);
  FReadOnly := True;
end;

procedure TSafeIniFile.UpdateFile;
begin
  try
    if not FReadOnly then
      inherited UpdateFile;
  except
    { nada }
  end;
end;


(*
type
   TVolumeRec = record
     case Integer of
       0: (LongVolume: Longint) ;
       1: (LeftVolume, RightVolume : Word) ;
     end;

const DeviceIndex=5
       {0:Wave
        1:MIDI
        2:CDAudio
        3:Line-In
        4:Microphone
        5:Master
        6:PC-loudspeaker}

procedure SetVolume(aVolume:Byte) ;
var Vol: TVolumeRec;
begin
   Vol.LeftVolume := aVolume shl 8;
   Vol.RightVolume:= Vol.LeftVolume;
   auxSetVolume(UINT(DeviceIndex), Vol.LongVolume) ;
end;

function GetVolume:Cardinal;
var Vol: TVolumeRec;
begin
   AuxGetVolume(UINT(DeviceIndex),@Vol.LongVolume) ;
   Result:=(Vol.LeftVolume + Vol.RightVolume) shr 9;
end;

procedure EjectCDTray(Close: Boolean = False);
begin
{$IFDEF MSWINDOWS}
  if Close then
    mciSendString('Set cdaudio door closed wait', nil, 0, GetForegroundWindow)
  else
    mciSendString('Set cdaudio door open wait', nil, 0, GetForegroundWindow);
{$ENDIF}
{$IFDEF LINUX}
  { TODO: Implementar }
{$ENDIF}
end; *)

// Muestra la URL especificada en el explorador web (Mozilla, Konqueror o Galeon)
procedure ShowURL(const URL: string);
{$IFDEF LINUX}
  procedure NoBrowser;
  begin
    Writeln('No se pudo determinar el navegador web a usar.');
  end;

const
  BrowserCount = 4;
  Browsers: array[1..BrowserCount] of string = ('mozilla', 'firefox',
    'konqueror', 'galeon');

var
  PID, I: Integer;
  Args: array of PChar;
  C: Integer;
{$ENDIF}
begin
{$IFDEF LINUX}
  PID := fork(); // Primero clonamos el proceso

  if PID = 0 then
  // Si ya somos el hijo probamos varios navegadores:
  // primero Mozilla por ser el "estandar" de Linux,
  begin
    for C := 1 to BrowserCount do
    begin
      SetLength(Args, 3);
      Args[0] := PChar(Browsers[C]);
      Args[1] := PChar(URL);
      Args[2] := nil;
      I := execvp(PChar(Args[0]), @Args[0]);
      if I = 0 then
        Break;
    end;
    _exit(1); // <- Esto es tonto?
  end else
    if PID <> -1 then
    begin
      Writeln(PID); // <- Pa' testear
      waitpid(PID, nil, WNOHANG or WUNTRACED);
    end
    else
      // Si PID = -1 quiere decir que se nos despichó compu.
      raise Exception.Create('Error fatal!!! (fatalisimo), falló la llamada a fork()');
{$ENDIF}
{$IFDEF MSWINDOWS}
  ShellExecute(0, nil, PChar(URL), nil, nil, SW_NORMAL);
{$ENDIF}
end;

function StreamIsPNGImage(Stream: TStream): Boolean;
type
  TPNGHeader = array[0..7] of Char;
const
  PNGHeader: TPNGHeader = (#137, #80, #78, #71, #13, #10, #26, #10);
var
  SavePos: Int64;
  Header: TPNGHeader;
begin
  SavePos := Stream.Position;
  Stream.Position := 0;
  Stream.Read(Header, SizeOf(TPNGHeader));
  Result := Header = PNGHeader;
  Stream.Position := SavePos;
end;

{$IFDEF LINUX}
function GetHomePath: string;
begin
  Result := GetEnvironmentVariable('HOME');
  if not DirectoryExists(Result) then
  begin
    Result := ExpandFileName('~');
    if not DirectoryExists(Result) then
      Result := '/tmp';
  end;
  Result := IncludeTrailingPathDelimiter(Result);
end;
{$ENDIF}

function FormatCurr(const Valor: Extended): String;
begin
  Result := FloatToStrF(Valor, ffCurrency, 15, CurrencyDecimals);
end;

var
  GLangPath: string;
function GetLangPath: string;
begin
  if GLangPath = '' then
    with TSafeIniFile.CreateReadOnly(GetConfigFileName) do
    try
      GLangPath := IncludeTrailingPathDelimiter(ReadString('Paths',
        'LangPath', ExtractFilePath(ParamStr(0)) + 'Lang'));
    finally
      Free;
    end;
  Result := GLangPath;
end;

function GetUIConfigFileName: string;
begin
  Result := GetWorkPath + 'pcot-ui.ini';
end;

function GetConfigFileName: string;
begin
{$IFDEF MSWINDOWS}
  Result := ExtractFilePath(ParamStr(0)) + 'pcot.ini';
{$ENDIF}
{$IFDEF LINUX}
  if FileExists(GetHomePath + '.hmpcot.conf') then
    Result := GetHomePath + '.hmpcot.conf'
  else if FileExists(ExtractFilePath(ParamStr(0)) + 'hmpcot.conf') then
    Result:= ExtractFilePath(ParamStr(0)) + 'hmpcot.conf'
  else
    Result := '/etc/hmpcot.conf';
{$ENDIF}
end;

var
  GWorkPath: string = '';
function GetWorkPath: string;
begin
  if GWorkPath = '' then
    with TSafeIniFile.CreateReadOnly(GetConfigFileName) do
    try
      GWorkPath := IncludeTrailingPathDelimiter(ReadString('Paths',
        'WorkPath',
{$IFDEF MSWINDOWS}
     ExtractFilePath(ParamStr(0)) + 'Work\'
{$ENDIF}
{$IFDEF LINUX}
     GetHomePath + '.hmpcot/'
{$ENDIF}  ));
    finally
      Free;
    end;
  Result := GWorkPath;
  if not DirectoryExists(Result) then
    ForceDirectories(Result);
end;

function GetTempPath: string;
begin
{$IFDEF MSWINDOWS}
  SetLength(Result, MAX_PATH);
  SetLength(Result, Windows.GetTempPath(MAX_PATH, PChar(Result)));
{$ENDIF}
{$IFDEF LINUX}
  Result := GetEnvironmentVariable('TEMP');
  if (Result = '') or (not DirectoryExists(Result)) then
    Result := GetEnvironmentVariable('TMP');
  if (Result = '') or (not DirectoryExists(Result)) then
    Result := '/tmp';
{$ENDIF}
  Result := IncludeTrailingPathDelimiter(Result);
end;

function GetTempDir: string;
{$IFDEF MSWINDOWS}
var
  Buf: Array[0..MAX_PATH] of Char;
begin
  SetLength(Result, MAX_PATH);
  SetLength(Result, Windows.GetTempPath(MAX_PATH, PChar(Result)));

  GetTempFileName(PChar(Result), 'pot', 0, Buf);
  DeleteFile(Buf);
  Result := ChangeFileExt(Buf, '');
end;
{$ENDIF}
{$IFDEF LINUX}
begin
  Result := tmpnam(nil);
end;
{$ENDIF}

{$IFDEF MSWINDOWS}
function CopyFile(const Src, Dest: string; const FailIfExists: Boolean): Boolean; overload;
begin
  Result := Windows.CopyFile(PChar(Src), PChar(Dest), FailIfExists);
end;
{$ENDIF}

{$IFDEF LINUX}
function CopyFile(Src, Dest: string; const FailIfExists: Boolean): Boolean;
var
  SrcStream, DestStream: TFileStream;
begin
  if FailIfExists and FileExists(Dest) then
  begin
    Result := False;
    Exit;
  end;

  Result := True;
  try
    SrcStream := TFileStream.Create(Src, fmOpenRead or fmShareDenyWrite);
    try
      DestStream := TFileStream.Create(Dest, fmCreate);
      try
        DestStream.CopyFrom(SrcStream, SrcStream.Size)
      finally
        DestStream.Free;
      end;
    finally
      SrcStream.Free;
    end;
  except
    Result := False;
  end;
end;
{$ENDIF}

function MD5OfString(const Str: string): string;
begin
  Result := MD5DigestToString(MD5Buf(PChar(Str)^, Length(Str)));
end;
                             
function ExecAndWait(const CommandLine: string;
  const ShowCmd: Integer; const WinSizePos: TRect;
   WaitTruly: Boolean = True ): Cardinal;
const
  BufferSize = 1024; 
var
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
begin
  FillChar(StartupInfo, SizeOf(TStartupInfo), 0);
  StartupInfo.cb := SizeOf(TStartupInfo);
  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  if (WinSizePos.Left > -1) and (WinSizePos.Top > -1) and
    (WinSizePos.Right > -1) and (WinSizePos.Bottom > -1) then
  begin
    StartupInfo.dwFlags := StartupInfo.dwFlags or STARTF_USEPOSITION or STARTF_USESIZE;
    StartupInfo.dwX := WinSizePos.Left;
    StartupInfo.dwY := WinSizePos.Top;
    StartupInfo.dwXSize := WinSizePos.Right;
    StartupInfo.dwYSize := WinSizePos.Bottom;
  end;
  StartupInfo.wShowWindow := ShowCmd;
  if not CreateProcess(nil, PChar(CommandLine), nil, nil, False, 0, nil, nil,
    StartupInfo, ProcessInfo) then RaiseLastOSError;
  CloseHandle(ProcessInfo.hThread);
  if WaitTruly then
  begin
    repeat
       GetExitCodeProcess(ProcessInfo.hProcess, Result);
       Sleep(128);
    until Result <> STILL_ACTIVE;
    CloseHandle(ProcessInfo.hProcess);
  end else
    Result := ProcessInfo.hProcess;
end;

procedure RaiseException(const LangID: string);
begin
  raise Exception.Create(LangStr(LangID));
end;

function ExtractStr(var S: String; Delim: String): String;
var
  I: Integer;
begin
  I := AnsiPos(Delim, S);
  if I = 0 then I := Length(S)+1;
  Result := Copy(S, 1, I-1);
  S := Copy(S, I+1, Maxint);
end;

{$IFDEF MSWINDOWS}
function ForceForegroundWindow(WindowHandle: HWND): Boolean;
var
  CurWnd: HWND;
begin
  CurWnd := GetForegroundWindow;
//  Result := False;
  AttachThreadInput(GetWindowThreadProcessId(CurWnd, nil),
    GetCurrentThreadId, True);
  Result := SetForegroundWindow(WindowHandle);
  AttachThreadInput(GetWindowThreadProcessId(CurWnd, nil),
    GetCurrentThreadId, False);
end;
{$ENDIF}


function SecToMinutos(Segundos: Cardinal): Cardinal;
begin
  Result := Segundos div 60;
  Result := Result mod 60;
end;

function HorasEsactas(Segundos: Cardinal): Cardinal;
var
  {Horas,} Minutos : Cardinal;
begin
  Minutos :=  Segundos div 60;
  Result := Minutos div 60;
end;

function SecToStr(Segundos: Cardinal; const Ceros: Boolean = True) : String;
var
  Horas, Minutos : Cardinal;
begin
  Minutos :=  Segundos div 60;
  Horas := Minutos div 60;
  Minutos := Minutos mod 60;
  Segundos := Segundos mod 60;
  if Ceros then
    Result := Format('%.2d:%.2d:%.2d', [Horas, Minutos, Segundos])
  else
    Result := Format('%.2d:%.2d', [Horas, Minutos]);
end;

function MiliToStr(const Milli: Cardinal; const Ceros: Boolean = True) : String;
begin
  Result := SecToStr(Milli div 1000);
end;

function IsCommand(const Command, S: string): Boolean;
begin
  Result := Pos(S, Command) = 1;
end;

function GetCommandParams(const Command, CommandLine: string): string;
begin
  Result := Copy(CommandLine, Length(Command) + 1, MAXINT);
end;


procedure CreateLangIfNil;
begin
  if LangIni = nil then
    LangIni := TSafeIniFile.CreateReadOnly(LangFileName);
end;

function AddPeriod(const S: string): string;
var
  LastChar: PChar;
begin
  Result := S;
  LastChar := AnsiLastChar(S);
  if (LastChar <> nil) and (not (LastChar^ in ['.','!','?'])) then
    Result := Result + '.';
end;

function ChangeVar(const S, VarName, NewValue: String): String;
begin
  Result := StringReplace(S, VarName, NewValue, [rfReplaceAll]);
end;

function LangStr(const S: String; const DefaultText: String = ''): String;
var
  S1: String;
begin
  Result := DefaultText;
  if S <> '' then
  begin
    CreateLangIfNil;
    S1 := LangIni.ReadString('Strings', S, '');
    if S1 = '' then
      S1 := LangIni.ReadString('Strings', 'n_' + S, S);
    Result := ChangeVar(S1, '$nl', sLineBreak);
    if (DefaultText <> '') and (Result = S) then
      Result := DefaultText;
  end;
end;

procedure ResetLang(const NewLangFile: String);
begin
  FreeAndNil(LangIni);
  LangFileName := NewLangFile;
end;

function LangStrFormat(const S: String; const Args: array of const;
  const DefaultStr: string = ''): String;
begin
  Result := Format(LangStr(S, DefaultStr), Args);
end;


initialization
  { TODO : HAcer configurable }
  ResetLang(ExtractFilePath(ParamStr(0)) + 'Lang\Español.lng');
  IsWinNT := (Win32Platform = VER_PLATFORM_WIN32_NT);
  IsWinXP := IsWinNT and ((Win32MajorVersion > 5) or ((Win32MajorVersion = 5)
    and (Win32MinorVersion >= 1)));
end.
