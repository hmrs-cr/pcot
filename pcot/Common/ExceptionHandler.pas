unit ExceptionHandler;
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
 *  Manejador de errores y excepciones
 *)

{ $Id: ExceptionHandler.pas,v 1.1 2005/12/15 20:26:13 ranametal Exp $ }

interface

{$I config.inc}

uses
  SysUtils, Classes,
{$IFDEF PCOT_USE_CLX}
  QForms;
{$ELSE}
  Forms;
{$ENDIF}

type
  EPCOTSilentException = class(Exception);

  TExceptionHandler = class(TObject)
  private
    FSaveOnException: TExceptionEvent;
    procedure ApplicationException(Sender: TObject; E: Exception);
  public
    constructor Create;
    destructor Destroy; override;
  end;

var
  ExceptionHandlerObject: TExceptionHandler = nil;

const
  SLogDateFormat = 'dd/MM/yyyy hh:mm:ss AMPM';

procedure HandleException(Sender: TObject; E: Exception;
  const OnlyLog: Boolean = False);
function ExceptionLogFileName: string;
procedure CreateExceptionLogFile;
procedure LogToFile(const S, FileName: string);
procedure RaiseSilentException(E: Exception = nil);
implementation
uses
  Utils;

procedure RaiseSilentException(E: Exception = nil);
begin
  if E <> nil then
    raise EPCOTSilentException.Create(E.ClassName + ': ' + E.Message)
  else
    Abort;
end;

procedure LogToFile(const S, FileName: string);
var
  FileMode: Word;
  LogLine: string;
begin
  if FileExists(FileName) then
    FileMode := fmOpenWrite or fmShareDenyWrite
  else
    FileMode := fmCreate;
  with TFileStream.Create(FileName, FileMode) do
  try
    Seek(0, soFromEnd);
    LogLine := S + sLineBreak;
    Write(PChar(LogLine)^, Length(LogLine));
  finally
    Free;
  end;
end;

procedure HandleException(Sender: TObject; E: Exception;
  const OnlyLog: Boolean = False);
var
  CurrentDateTime: TDateTime;

  procedure LogException;
  const
    SExceptionLogFormat = '%s %s %s "%s"';

    function GetMessage: string;
    begin
      Result := StringReplace(E.Message, #13, '#13', [rfReplaceAll]);
      Result := StringReplace(Result, #10, '#10', [rfReplaceAll]);
    end;

    function GetSenderName: string;
    begin
      if Sender <> nil then
      begin
        Result := Sender.ClassName;
        if Sender is TComponent then
          Result := TComponent(Sender).Name + ':' + Result;
      end else
        Result := 'NULL';
    end;

  var
    S: String;
  begin
    S := Format(SExceptionLogFormat, [FormatDateTime(SLogDateFormat, CurrentDateTime),
      GetSenderName, E.ClassName, GetMessage]);
    LogToFile(S, ExceptionLogFileName);
  end;

var
  ShowException: Boolean;
begin
  try
    CurrentDateTime := Now;
    ShowException := not OnlyLog;

{   Se usa EPCOTSilentException para ignorar el mensaje de error y solo
    loggear el mensaje al registro. Esto es para errores comunes que lo único
    que hacen es incomodar al usuario con el mensaje de error.                 }
    if ShowException and (E is EPCOTSilentException) then
      ShowException := False;

    if ShowException then
      Application.ShowException(E);

    LogException;
  except
    Application.ShowException(E);
  end;
end;

var
  FExceptionLogFileName: string = '';

function ExceptionLogFileName: string;
const
  SExceptionLogFileName = 'exception.log';
begin
  if FExceptionLogFileName = '' then
    FExceptionLogFileName := GetWorkPath + SExceptionLogFileName;
  Result := FExceptionLogFileName;
end;

procedure CreateExceptionLogFile;
begin
  with TFileStream.Create(FExceptionLogFileName, fmCreate) do
    Free;
end;

{ TExeptionHandler }

procedure TExceptionHandler.ApplicationException(Sender: TObject;
  E: Exception);
begin
  HandleException(Sender, E);
end;

constructor TExceptionHandler.Create;
begin
  FSaveOnException := Application.OnException;
  Application.OnException := ApplicationException;
end;

destructor TExceptionHandler.Destroy;
begin
  Application.OnException := FSaveOnException;
  inherited Destroy;
end;

initialization
  try
    ExceptionHandlerObject := TExceptionHandler.Create;
  except
    // Imposible que ocurran excepciones aqui pero por si las moscas...
    FreeAndNil(ExceptionHandlerObject);
  end;
finalization
  try FreeAndNil(ExceptionHandlerObject); except end;
end.
