unit ServerUtils;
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
 *  Utilidades comunes al servidor GUI y al de Linea de comandos
 *
 *)

{ $Id: ServerUtils.pas,v 1.10 2007/10/19 01:32:46 ranametal Exp $ }

interface

{$I config.inc}

uses
  SysUtils, Classes, IdRexecServer, IdContext, IdTCPClient, SyncObjs;

function GetScreenShotFileName(const HostName: string): string;
procedure RexecServerProcessCommand(RexecServer: TIdRexecServer; AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
function GetFileContends64(const FileName: string): string;
procedure SendServerNotifyCommand(const Host: string; Port: Integer;
  const Command: string); overload;
procedure SendServerNotifyCommand(const Command: string); overload;
implementation
uses
  IdcoderMIME, IdStreamVCL, IdRexec, IdException, Utils, ClientObject, Commands,
  ServerMain;

var
  CS: TCriticalSection;

type
  TServerNotifyThread = class(THMPCOTThread)
  private
    FHost: string;
    FPort: Integer;
    FCommand: string;
  protected
     function InternalSendCommand(const Command: string): string; override;
     procedure Execute; override;
  public
     constructor Create(const ACommand, AHost: string; APort: Integer);
  end;

{ TServerNotifyThread }

constructor TServerNotifyThread.Create(const ACommand, AHost: string;
  APort: Integer);
begin
  FHost := AHost;
  FPort := APort;
  FCommand := ACommand;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TServerNotifyThread.Execute;
begin
  if Terminated then
    Exit;
  try
    //Sleep(5000); { <-- test purposes }
    FCommandResult := InternalSendCommand(FCommand);
  except
    on E: Exception do
      FCommandResult := cmdError + E.Message;
  end;
end;

function TServerNotifyThread.InternalSendCommand(
  const Command: string): string;
begin
  if FRexecClient = nil then
    FRexecClient := TIdRexec.Create(nil);
  try
    FRexecClient.Username := cmdRexecClientUserName;
    FRexecClient.Password := cmdRexecClientPassword;
    FRexecClient.Host := FHost;
    FRexecClient.Port := FPort;
    Result := '';
    try
      Result := FRexecClient.Execute(Command);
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

{ Utils }

procedure SendServerNotifyCommand(const Host: string; Port: Integer;
  const Command: string);
begin
  TServerNotifyThread.Create(Command, Host, Port);
end;

procedure SendServerNotifyCommand(const Command: string);
var
  ServersStr: string;
  ServStr: string;
  Host: string;
  Port: Integer;
begin
  ServersStr := ServerMainForm.Config.ReadString('Config', 'NotifyServers', '');
  while ServersStr <> '' do
  begin
    ServStr := ExtractStr(ServersStr, ';');
    Host := ExtractStr(ServStr, ':');
    Port := StrToIntDef(ServStr, 0);
    if (Host <> '') and (Port > 0) then
      SendServerNotifyCommand(Host, Port, Command);
  end;
end;

function GetFileContends64(const FileName: string): string;
var
  Stream: TFileStream;
  IdStream: TIdStreamVCL;
begin
  with TIdEncoderMIME.Create(nil) do
  try
    Stream := TFileStream.Create(FileName, fmOpenRead);
    IdStream := TIdStreamVCL.Create(Stream);
    try
      Result := Encode(IdStream);
    finally
      IdStream.Free;
      Stream.Free;
    end;
  finally
    Free;
  end;
end;

function GetScreenShotFileName(const HostName: string): string;
const
  sFormatScreeenshotFileName = '"%s-"dd"-"mm"-"yyyy"-"hh"-"nn"-"ss".jpg"';
begin
  Result := GetWorkPath + Format('screenshots%s%s%s', [PathDelim, HostName, PathDelim]) +
    FormatDateTime('dd"-"mm"-"yyyy', Date);
  if not DirectoryExists(Result) then
    ForceDirectories(Result);
  Result := IncludeTrailingPathDelimiter(Result) +
    Format(FormatDateTime(sFormatScreeenshotFileName, Now), [ExtractFileName(HostName)]);
end;

procedure RexecServerProcessCommand(RexecServer: TIdRexecServer; AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);

  procedure SendResults(const S: string);
  begin
    RexecServer.SendResults(AThread, AStdError, S);
  end;

  procedure SendError(const S: string);
  begin
    RexecServer.SendError(Athread, AStdError, S);
  end;

  function IsCommand(const Command: string): Boolean;
  begin
    Result := Utils.IsCommand(ACommand, Command);
  end;

  function GetCommandParams(const Command: string): string;
  begin
    Result := Utils.GetCommandParams(Command, ACommand);
  end;

var
  Client: TClient;
  PrintNotifyParams: TClientNotifyPrintParams;
  Status: Integer;
  OldStatus: TClientStatus;
  Paused: Boolean;
begin
  CS.Enter;
  try
    if (AUserName <> cmdRexecClientUserName) or (APassword <> cmdRexecClientPassword) then
    begin
      SendError(cmdInvalidUserNamePassword);
      Exit;
    end;

    if IsCommand(cmdClientGetStatus) then
    begin
      Client := FindHostName(GetCommandParams(cmdClientGetStatus));
      if Client = nil then
        SendError(cmdHelloErrorNoPC)
      else if Client.Status = csFreeTime then
      begin
        if Client.TimerPaused then
          SendResults(cmdClientGetStatusResponsePausedFreeTime + IntToStr(Client.Time))
        else
          SendResults(cmdClientGetStatusResponseFreeTime + IntToStr(Client.Time));
      end else
      if Client.Status = csCountDown then
      begin
        if Client.TimerPaused then
          SendResults(cmdClientGetStatusResponsePausedRemainderTime +
            IntToStr(Client.Time) + ';' + IntToStr(Client.AllowedTime))
        else
          SendResults(cmdClientGetStatusResponseRemainderTime +
            IntToStr(Client.Time) + ';' + IntToStr(Client.AllowedTime));
      end else
      begin
        Client.StopTimer(False);
        SendResults(cmdClientGetStatusResponseVacant);
      end;
    end else
    if IsCommand(cmdClientShutDown) then
    begin
      Client := FindHostName(GetCommandParams(cmdClientShutDown));
      if Client = nil then
        SendError(cmdHelloErrorNoPC)
      else if Client.Status <> csUnknow then
      { TODO: Fix this }
        SendError(cmdHelloErrorAlreadyRunning)
      else begin
        //PCPanel.Shutdown; { TODO: Fix this }
        SendResults(cmdClientShutDownResponse);
      end;
    end else
    if IsCommand(cmdClientMachineShutDown) then
    begin
      // Por el momento no se hace nada.
      SendResults(cmdClientMachineShutDownResponse);
      {Client := FindHostName(GetCommandParams(sClientShutDown));
      if Client = nil then
        SendError(sHelloErrorNoPC)
      else begin
        Client.SetWithoutResponse;
        ListView.Repaint;
        SendResults(sClientMachineShutDownResponse);
      end;}
    end else
    if IsCommand(cmdGetFileContends) then
    begin
      SendResults(GetFileContends64(GetCommandParams(cmdGetFileContends)));
    end else
    if IsCommand(cmdInputOnClient) then
    begin
       Client := FindHostName(GetCommandParams(cmdInputOnClient));
       if Client = nil then
         SendError(cmdError)
       else
         Client.NotifyInput;
    end else
    if IsCommand(cmdClientStartTimerManual) then
    begin
      Client := FindHostName(GetCommandParams(cmdClientStartTimerManual));
       if Client = nil then
         SendError(cmdError)
       else begin
         Client.StartTimer(0, True, False, False);
         SendServerNotifyCommand(cmdServNotifyUpdateClientStatus + Client.HostName);
       end;
    end else
    if IsCommand(cmdPrintNotification) then
    begin
      with TStringList.Create do
      try
        CommaText := GetCommandParams(cmdPrintNotification);
        Client := FindHostName(Strings[0]);
         if (Client = nil) or (Client.RemotePrintNotifyDisabled) then
           SendError(cmdError)
         else begin
           FillChar(PrintNotifyParams, SizeOF(PrintNotifyParams), 0);
           PrintNotifyParams.JobId := StrToIntDef(Strings[1], 0);
           PrintNotifyParams.PrinterName := Strings[2];
           PrintNotifyParams.DocName := Strings[3];
           PrintNotifyParams.Copies := StrToIntDef(Strings[4], 1);
           PrintNotifyParams.PagesPrinted := StrToIntDef(Strings[5], 0);
           PrintNotifyParams.TotalPages := StrToIntDef(Strings[6], 0);
           Client.NotifyPrint(PrintNotifyParams);
         end;
      finally
        Free;
      end;
    end else
    if IsCommand(cmdServNotifyUpdateClientStatus) then
    begin
       Client := FindHostName(GetCommandParams(cmdServNotifyUpdateClientStatus));
       if Client <> nil then
       begin
         OldStatus := Client.Status;
         Client.GetStatus(Status, Paused);
         if (Client.Status = csVacant) and (OldStatus in csInUse) then
           Client.SyncClientWithServer(OldStatus);
       end;
    end;
      SendError(cmdNoValidCommand);
  finally
    CS.Leave;
  end;
end;

initialization
  CS := TCriticalSection.Create;
finalization
  CS.Free;
end.
