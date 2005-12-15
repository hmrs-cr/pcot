program pcotsc;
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
 *  Interface de linea de comandos para el servidor
 *
 *)

{ $Id: pcotsc.dpr,v 1.17 2005/05/29 18:31:47 hm Exp $ }

{$APPTYPE CONSOLE}

uses
{$IFDEF LINUX}
  execshieldfix,
{$ENDIF}
  SysUtils,
  Classes,
  Utils,
  IniFiles,
  IdRexecServer,
  IdContext,
  IdStack,
  IdTCPClient,
  IdStreamVCL,
  IdCoderMIME,
  Commands,
  SyncObjs,
{$IFDEF MSWINDOWS}
  ShellAPI,
{$ENDIF}
  ClientObject in '../ClientObject.pas',
  ServerUtils in '../ServerUtils.pas';

type
  TClientCommands = (ccEmpty, ccUnknow, ccHelp, ccVersion, ccStartFreeTimer,
     ccStartCountDown, ccSendMessage, ccStop, ccGetStatus, ccGetIPAddress,
     ccSetBackGround, ccGetScreen, ccGetOSInfo, ccGetVersion, ccList, ccRestart,
     ccPowerOff, ccQuit);

  TClientCommand = record
    Command: string;
    Usage: string;
  end;

const
   FirstClientCommand = ccHelp;
   ClientCommands: array[TClientCommands] of TClientCommand = (
   (Command: 'Empty'; Usage: ''),
   (Command: 'Unknow'; Usage: ''),
   (Command: 'Help'; Usage: 'Help'),
   (Command: 'Version'; Usage: 'Version'),
   (Command: 'StartFreeTimer'; Usage: 'StartFreeTimer host'),
   (Command: 'StartCountDown'; Usage: 'StartCountDown host secs'),
   (Command: 'SendMessage'; Usage: 'SendMessage host message'),
   (Command: 'Stop'; Usage: 'Stop host'),
   (Command: 'GetStatus'; Usage: 'GetStatus host'),
   (Command: 'GetIPAddress'; Usage: 'GetIPAddress host'),
   (Command: 'SetBackGround'; Usage: 'SetBackGround host background_filename'),
   (Command: 'GetScreen'; Usage: 'GetScreen host [filename]'),
   (Command: 'GetOSInfo'; Usage: 'GetOSInfo host'),
   (Command: 'GetVersion'; Usage: 'GetVersion host'),
   (Command: 'List'; Usage: 'List'),
   (Command: 'Restart'; Usage: 'Restart host'),
   (Command: 'PowerOff'; Usage: 'PowerOff host'),
   (Command: 'Quit'; Usage: 'Quit'));

var
  Command: string;
  Config: TIniFile;
  RexecServer: TIdRexecServer;
  CS: TCriticalSection;
  MyExitCode: Integer;
  C: Integer; // contador auxiliar

function CommandTyped(const ACommand: TClientCommands): Boolean;
var
  S: string;
begin
  S := ClientCommands[ACommand].Command;
  Result := SameText(S, Copy(Trim(Command), 1, Length(S)));
end;

function GetCommandTyped: TClientCommands;
begin
  Result := ccEmpty;
  if Command = '' then
    Exit;
  for Result := FirstClientCommand to High(TClientCommands) do
    if CommandTyped(Result) then
      Exit;
  Result := ccUnknow;
end;

function ProsessCommand: Boolean;
var
  GlobalClient: TClient;

  function GetCommandHost(Cmd: TClientCommands): string;
  begin
    Result := Trim(Copy(Command, Length(ClientCommands[Cmd].Command) + 1, MAXINT));
    if Pos(' ', Result) > 0 then
      Result := Copy(Result, 1, Pos(' ', Result) - 1);
  end;

  procedure InternalProsessCommand(Cmd: TClientCommands);
  var
    C: TClientCommands;
    S: string;
    I: Integer;
    Client: TClient;

    function GetCommandParams: string;
    begin
      Result := Trim(Copy(Command, Length(ClientCommands[Cmd].Command) + 1, MAXINT));
      if Pos(' ', Result) > 0 then
        Result := Copy(Result, Pos(' ', Result) + 1, MAXINT);
    end;

    procedure CheckValidHost;
    var
      HostName: string;
    begin
      HostName := GetCommandHost(Cmd);
      if HostName = '' then
      begin
        WriteLn(ClientCommands[Cmd].Usage);
        SysUtils.Abort;
      end else
      begin
        if SameText(HostName, 'all') then
          Client := GlobalClient
        else
          Client := FindHostName(HostName);
        if Client = nil then
        begin
          Writeln('Host no found ' + HostName);
          SysUtils.Abort;
        end;
      end;
    end;

    procedure PrintClientStatus;
    begin
      case Client.Status of
        csUnknow: Writeln(Client.HostName + ': Don''t respond.');
        csFreeTime: Writeln(Client.HostName + ': Unlimited time: '
          + SecToStr(Client.Time));
        csCountDown: Writeln(Client.HostName + ': Countdown time: '
          + SecToStr(Client.AllowedTime) + '/' + SecToStr(Client.Time));
        csVacant: Writeln(Client.HostName + ': Available.');
      end;
    end;

  begin
    case Cmd  of
      ccHelp:
      begin
        for C := FirstClientCommand to High(TClientCommands) do
          Writeln(ClientCommands[C].Command, ': ', ClientCommands[C].Usage);
      end;

      ccStartFreeTimer:
      begin
        CheckValidHost;
        Client.StartTimer(0);
      end;

      ccStartCountDown:
      begin
        CheckValidHost;
        S := GetCommandParams;
        if S = '' then
          WriteLn(ClientCommands[ccStartCountDown].Usage)
        else begin
          try
            Client.StartTimer(StrToInt(S));
          except
            Writeln('Invalid seconds.');
          end;
        end;
      end;

      ccSendMessage:
      begin
        CheckValidHost;
        S := GetCommandParams;
        if S <> '' then
          Client.SendMessage(S);
      end;

      ccRestart:
      begin
        CheckValidHost;
        Client.RestartClient;
      end;

      ccPowerOff:
      begin
        CheckValidHost;
        Client.PowerOffClient;
      end;

      ccStop:
      begin
        CheckValidHost;
        Writeln(Client.HostName + ': Total usage time: ' + SecToStr(Client.ElapsedTime));
        if Client.Status <> csVacant then
          Client.StopTimer;
      end;

      ccGetStatus:
      begin
        CheckValidHost;
        PrintClientStatus;
      end;

      ccGetIPAddress:
      begin
        CheckValidHost;
        Writeln(Client.HostName + ': ' + Client.GetIPAddress);
      end;

      ccVersion:
      begin
        WriteLn(sVersionStr);
      end;

      ccSetBackGround:
      begin
        CheckValidHost;
        S := GetCommandParams;
        if (S <> '') and FileExists(S) then
          Client.SetBackGrount(S)
        else
          WriteLn('File invalid: ' + S);
      end;

      ccList:
      begin
        for I := 0 to ClientList.Count - 1 do
        begin
          Client := TClient(ClientList[I]);
          PrintClientStatus;
        end;
      end;

      ccGetScreen:
      begin
        CheckValidHost;
        S := Trim(GetCommandParams);
        if S = GetCommandHost(Cmd) then
          S := GetScreenShotFileName(Client.HostName);
        if Client.GetScreenShot(S) then
        begin
          Writeln(Client.HostName + ': Screenshoot saved in: ' +
            Client.LastScreenShootFileName);
{$IFDEF MSWINDOWS}
          ShellExecute(0, nil, PChar(S), nil, nil, 0);
{$ENDIF}
        end else
          Writeln(Client.HostName + ': Error geting screenshoot');
      end;

      ccGetOSInfo:
      begin
        CheckValidHost;
        S := Client.GetOSInfo;
        if S = cmdGetOSInfoError then
          Writeln(Client.HostName + ': Error geting OS info')
        else
          Writeln(Client.HostName + ': ' + S);
      end;

      ccGetVersion:
      begin
        CheckValidHost;
        Writeln(Client.HostName + ': ' + Utils.sVersion);
      end else
        Result := False;
    end;
  end;

var
  Cmd: TClientCommands;
  I: Integer;
begin
  Cmd := GetCommandTyped;
  Result := Cmd <> ccUnknow;
  if (not Result) or (Cmd in [ccEmpty, ccQuit]) then
    Exit;

  try
    if SameText(GetCommandHost(Cmd), 'all') then
    begin
      for I := 0 to ClientList.Count - 1 do
        if GlobalClient.Status <> csUnknow then
        begin
          GlobalClient := TClient(ClientList[I]);        
          InternalProsessCommand(Cmd);
        end;
    end else
      InternalProsessCommand(Cmd);
  except
    on EAbort do
      { NADA }
    else
      raise;
  end;
end;

type
  TEnventsObject = class(TObject)
  public
    procedure ClientStartTimer(Sender: TObject);
    procedure ClientUpdateTimer(Sender: TObject);
    procedure ClientStopTimer(Sender: TObject);
    procedure RexecServerCommand(AThread: TIdContext;
      AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
  end;


procedure TEnventsObject.ClientStartTimer(Sender: TObject);
begin
  Writeln('Started: ' + TClient(Sender).HostName );
end;

procedure TEnventsObject.ClientStopTimer(Sender: TObject);
begin
  Writeln('Stoped: ' + TClient(Sender).HostName);
end;

procedure TEnventsObject.ClientUpdateTimer(Sender: TObject);
begin
//  Writeln(TClient(Sender).Time);
end;

procedure TEnventsObject.RexecServerCommand(AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
begin
  CS.Enter;
  try
    RexecServerProcessCommand(RexecServer, AThread, AStdError, AUserName,
      APassword, ACommand);
  finally
    CS.Leave;
  end;
end;

var
  EnventsObject: TEnventsObject;
  // Variables de configuraciòn de los clientes
  HostNameFormat: string;
  StartCounter: Integer;
  ClientCount: Integer;
  DefaultListenPort: Integer;
  Client: TClient; // auxiliar
  ClientStatus: Integer;
begin
  MyExitCode := 0;
  RexecServer := nil;
  Config := nil;
  EnventsObject := nil;
  CS := nil;
  try
    // Se crean los objetos
    Config := TSafeIniFile.CreateReadOnly(GetConfigFileName);
    RexecServer := TIdRexecServer.Create(nil);
    EnventsObject := TEnventsObject.Create;
    RexecServer.OnCommand := EnventsObject.RexecServerCommand;
    CS := TCriticalSection.Create;

    try
      // Se inicializa el servidor
      if RexecServer.Bindings.Count > 0 then
      begin
        RexecServer.Bindings.Items[0].IP := Config.ReadString('Bind', 'IP', GStack.LocalAddress);
        if RexecServer.Bindings.Items[0].IP = '' then
          RexecServer.Bindings.Items[0].IP := GStack.LocalAddress;
        RexecServer.Bindings.Items[0].Port := Config.ReadInteger('Bind', 'Port', 5121);
      end else
      with RexecServer.Bindings.Add do
      begin
        IP := Config.ReadString('Bind', 'IP', GStack.LocalAddress);
        if IP = '' then
          IP := GStack.LocalAddress;
        Port := Config.ReadInteger('Bind', 'Port', 5121);
      end;
      RexecServer.DefaultPort := RexecServer.Bindings.Items[0].Port;

      RexecServer.Active := True;
    except
      on E: Exception do
      begin
        WriteLn(E.Message);
        if not RexecServer.Active then
        begin
          WriteLn('Can not activate the server.');
          WriteLn('The clients will not comunicate with the server.');
        end;
      end;
    end;

    // Se crean los clientes
    HostNameFormat := Config.ReadString('Clients', 'HostNameFormat', 'Compu%d');
    if HostNameFormat = '' then
      HostNameFormat := 'Compu%d';
    StartCounter := Config.ReadInteger('Clients', 'StartCounter', 1);
    ClientCount := Config.ReadInteger('Clients', 'ClientCount', 4);
    DefaultListenPort := Config.ReadInteger('Clients', 'Port', 5120);
    for C := StartCounter to ClientCount do
    begin
      Write('Configuring ', Format(HostNameFormat, [C]), '... ');
      Client := TClient.Create(Format(HostNameFormat, [C]));
      Client.Port := Config.ReadInteger(Client.HostName, 'Port', DefaultListenPort);
      Client.OnStartTimer := EnventsObject.ClientStartTimer;
      Client.OnStopTimer := EnventsObject.ClientStopTimer;
      Client.OnUpdateTimer := EnventsObject.ClientUpdateTimer;
      if not Client.GetStatus(ClientStatus) then
        Writeln('Don''t respond') else
      if ClientStatus = 0 then
        Writeln('Available');
    end;

    // Activa la linea de comandos
    repeat
      Write('HM-PCOT>');
      ReadLn(Command);
      if not ProsessCommand then
        WriteLn(Command, ': Invalid command');
    until CommandTyped(ccQuit);

  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      MyExitCode := 1;
    end;
  end;
  CS.Free;
  while (ClientList <> nil) and (ClientList.Count > 0) do
    TClient(ClientList[0]).Free;
  EnventsObject.Free;
  RexecServer.Free;
  Config.Free;
  Halt(MyExitCode);
end.
