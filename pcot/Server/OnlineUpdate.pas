unit OnlineUpdate;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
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
 *
 *  AutoUpdate code
 *
 *)

{ $Id: OnlineUpdate.pas,v 1.3 2007/09/13 19:15:16 ranametal Exp $ }

interface

{$I config.inc}

uses
  Classes, SysUtils;


function CheckForUpdate: Boolean;
procedure CheckForUpdateNewProc;
implementation
uses
{$IFDEF VCLUB_USE_INDY}
  IdHTTP,
{$ELSE}
  WinInet,
{$ENDIF}
{$IFDEF MSWINDOWS}
  Windows, ShellAPI, Registry,
{$ENDIF}
{$IFDEF PCOT_USE_KASSANDRA}
  kassandra,
{$ENDIF}
  Utils, ServerMain;


procedure CheckForUpdateNewProc;

  Function DifDias(Const F1, F2: TDateTime): Integer;
  Begin
    Result := DateTimeToTimeStamp(F1).Date - DateTimeToTimeStamp(F2).Date;
  end;

var
  LastCheck: TDateTime;
  DaysCount: Integer;
begin
  DaysCount := ServerMainForm.UIConfig.ReadInteger('AU', 'AUDC', 30);
  if DaysCount = 0 then Exit;
  LastCheck := ServerMainForm.UIConfig.ReadDateTime('AU', 'AULC', 0);
  if (LastCheck = 0) or (DifDias(Date, LastCheck) >= DaysCount) then
  begin
    ServerMainForm.UIConfig.WriteDateTime('AU', 'AULC', Date);
    ExecAndWait(Format('"%s" /CheckUpdate', [ParamStr(0)]), SW_NORMAL,
      DefaultWinSizePos, False);
  end;
end;

{$IFNDEF PCOT_USE_KASSANDRA}
const  
  DebugID = 'NoDebugID';
{$ENDIF}

{$IFDEF MSWINDOWS}
function GetCurrentVersionInfo(const KeyName: string): string;
var
 SubKey: string;
begin
 with TRegistry.Create do
 try
   RootKey := HKEY_LOCAL_MACHINE;
   if Win32Platform = VER_PLATFORM_WIN32_NT then
     SubKey := 'SOFTWARE\Microsoft\Windows NT\CurrentVersion'
   else
     SubKey := 'SOFTWARE\Microsoft\Windows\CurrentVersion';
   try
     if OpenKeyReadOnly(SubKey) then
       Result := ReadString(KeyName)
     else
       Result := '';
   except
     Result := '';
   end;
 finally
   Free;
 end;
end;
{$ENDIF}
function DownloadFileToStream(const sURL: string; Stream: TStream): DWord;

  function GetAgentName: string;
  const
    sMacroShit = 'Microsoft';
  begin
    Result := '(Mozilla compatible)' + Trim(StringReplace(GetCurrentVersionInfo('ProductName'),
     sMacroShit, '',  [rfReplaceAll, rfIgnoreCase])) + ' - ' + GetCurrentVersionInfo('RegisteredOrganization') +
      ' - ' + GetCurrentVersionInfo('RegisteredOwner') + ' - ' + ServerMainForm.Caption;
  end;


{$IFDEF VCLUB_USE_INDY}
begin
  with TIdHTTP.Create(nil) do
  try
    Result := 0;

    IsConnected := Connected;
    case ConnectionType of
      ctDontConnect: if not IsConnected then
                     Exit;
      ctAutoConnect: { NADA };
      ctAsk4Connection: if not CheckIfConnectedAndAskIfNot then
                         Exit;
    end;

    Result := Stream.Size;
    Request.UserAgent := GetAgentName;
    Get(sURL, Stream);
    Result := Stream.Size - Result;
  finally
    Free;
  end;
end;
{$ELSE}

  procedure CheckValidHandle(const InternetHandle: HINTERNET);
  begin
    if not Assigned(InternetHandle) then
      Abort;
  end;

  procedure CloseHandle(const InternetHandle: HINTERNET);
  begin
    if Assigned(InternetHandle) then
      InternetCloseHandle(InternetHandle);
  end;

const
  BuffSize = 512;
var
  InternetHandle, UrlHandle: HINTERNET;
  Buffer: array[0..BuffSize] of Byte;
  BytesRead: DWord;
begin
  Result := 0;

  InternetHandle := nil;
  UrlHandle := nil;
  try
    InternetHandle := InternetOpen(PChar(GetAgentName), INTERNET_OPEN_TYPE_PRECONFIG,
      nil, nil, 0);
    CheckValidHandle(InternetHandle);

    UrlHandle := InternetOpenUrl(InternetHandle, PChar(sURL), nil, 0,
      INTERNET_FLAG_RELOAD, 0);
    CheckValidHandle(UrlHandle);

    repeat
      FillChar(Buffer, BuffSize, 0);
      InternetReadFile(UrlHandle, @Buffer, BuffSize, BytesRead);
      if BytesRead > 0 then
      begin
        Stream.Write(Buffer, BytesRead);
        Result := Result + BytesRead;
      end;
    until BytesRead = 0;
  finally
    CloseHandle(UrlHandle);
    CloseHandle(InternetHandle);
  end;
end;
{$ENDIF}

procedure DownloadFileToStringList(const sURL: string; Strings: TStrings);
var
  MemStream: TMemoryStream;
  I: Integer;
begin
  MemStream := TMemoryStream.Create;
  try
    I := DownloadFileToStream(sURL, MemStream);
    if I = 0 then
      Abort;
    MemStream.Position := 0;
    Strings.LoadFromStream(MemStream);
  finally
    MemStream.Free;
  end;
end;

function CheckForUpdate: Boolean;

  function GetURL: string;
  const
    sURL = '?vermay=%s&vermin=%s&verrev=%s&prerelease=%s&custombuild=%s&debugid=%s&locald=%s';
  begin
    Result := 'http://pcot.sourceforge.net/update.php' + Format(sURL, [sVerMayor, sVerMinor, sVerRevision,
      sVerPrerelease, SCustomBuildID, DebugID, FormatDateTime('mm"-"dd"-"yyyy"-"hh"-"nn', Now)]);
  end;

const
{$IFDEF VCLUB_DEBUG}
  DebugDownloadURL = 'http://localhost/download.php';
{$ENDIF}

  sMustUpdate = 'MustUpdate';
    sMustUpdateNo = 'No';
    sMustUpdateYes = 'Yes';

  sVerMay = 'VerMay';
  sVerMin = 'VerMin';
  sVerRev = 'VerRev';
  sVersion = 'Version';
  sDownloadURL = 'DownloadURL';
var
  Strings: TStrings;
  S: string;
begin
  Result := True;
  try
    Strings := TStringList.Create;
    try
      DownloadFileToStringList(GetURL, Strings);
      if Strings.Text = '' then
        Abort;

      S := Strings.Values[sMustUpdate];
      if S = '' then
        Abort;
    finally
      Strings.Free;
    end;
  except
    Result := False;
  end;
end;

end.
