unit Threads;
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
 *  Implementación de diferentes hilos de ejecución
 *
 *)

{ $Id: Threads.pas,v 1.31 2008/01/07 19:14:37 ranametal Exp $ }

interface

{$I config.inc}

uses
  SysUtils, Classes, Forms, ClientObject, Labs;

type
  TAddClientThread = class(THMPCOTThread)
  private
    FLab: TLab;
    FGetStatusOnStart: Boolean;
    FTimeOutCount: Integer;
    procedure UpdateClientIcon;
  protected
    procedure Execute; override;
  public
    ClientImageIndex: Integer;
    procedure CreateClientObject(aLab: TLab; const HostName: string;
      const ClientId: Integer);
    constructor CreateClient(aLab: TLab; const ClientId: Integer); overload;
    constructor CreateClient(aLab: TLab; const HostName: string;
      const ClientId: Integer); overload;
  end;

  TPowerOnClientThread = class(THMPCOTThread)
  private
    FNoWackeUp: Boolean;
  protected
    procedure Execute; override;
    procedure ErrorMessage;
  public
    constructor Create(ACLient: TClient;
      NoWackeUp: Boolean = False);
  end;

{var
  Synchronizer: TMultiReadExclusiveWriteSynchronizer;}

implementation

uses
  Utils, ServerMain, IniFiles, ComCtrls, VisualUtils, IdGlobal, IdStack,
  IdRexec, IdUDPBase, IdUDPClient, IdException, ExceptionHandler, Commands,
  UModulo, ServerUtils;


{ TAddClientThread }

constructor TAddClientThread.CreateClient(aLab: TLab;
  const HostName: string; const ClientId: Integer);
begin
  FLab := aLab;
  
  CreateClientObject(aLab, HostName, ClientId);
  inherited Create(True);
end;

constructor TAddClientThread.CreateClient(aLab: TLab; const ClientId: Integer);
var
  HostName, HostNameFormat: string;
begin
  FLab := aLab;

  HostNameFormat := FLab.ConfigFile.ReadString('Clients', 'HostNameFormat', 'Compu%d');
  if HostNameFormat = '' then
    HostNameFormat := 'Compu%d';
  HostName := (Format(HostNameFormat, [ClientId]));

  CreateClientObject(aLab, HostName, ClientId);
  inherited Create(True);  
end;

procedure TAddClientThread.Execute;
var
  ResponseOk: Boolean;
  ServersList: TStringList;
  C: Integer;
  S, Host: string;
  Port: Integer;
begin                    
  if (not DebugMode) and (FGetStatusOnStart) then
  begin
    //Synchronizer.BeginRead;
    try
      repeat
        if Terminated then
          Break;
        try
          //Sleep(60000);
          FCommandResult := InternalSendCommand(cmdClientGetStatus);
        except
          on E: Exception do
          begin
            if not (E is EIdSilentException) then
              ExceptionHandler.HandleException(Self, E, True);
          end;
        end;
        ResponseOk := ((FCommandResult <> '') and (FCommandResult <> cmdNoResponce));
        if not ResponseOk then
        begin
          Dec(FTimeOutCount);
          Sleep(1000);
        end;
      until ResponseOk or (FTimeOutCount = 0);
      if Terminated then
        Exit;

      { si hay mas servidores configurados solicitar el estatus desde estos }
      if not ResponseOk then
      begin
        ServersList := TStringList.Create;
        try
          CS.Enter;
          try
            Modulo.GetRegisteredServers(ServersList);
          finally
            CS.Leave;
          end;

          for C := 0 to ServersList.Count - 1 do
          begin
            if Terminated then
              Exit;

            S := ServersList[C];
            Host := ExtractStr(S, ':');
            if not SameText(Host, MyGetHostName) then
            begin
              Port := StrToIntDef(S, 5121);
              FCommandResult := InternalSendCommand(cmdClientGetStatus,
                cmdRexecClientUserName, cmdRexecClientPassword, Host, Port);
              if ((FCommandResult <> '') and (FCommandResult <> cmdNoResponce)) and
                (FCommandResult <> cmdHelloErrorNoPC) then
                  Break;
            end;
          end;
        finally
          ServersList.Free;
        end;
      end;
    finally
      //Synchronizer.EndRead;
    end
  end;
  Synchronize(UpdateClientIcon);
end;

procedure TAddClientThread.UpdateClientIcon;
var
  //SavedStatus: Integer;
  StatusResult: Boolean;
  Status: Integer;
  Paused: Boolean;
begin
  StatusResult := FClient.GetStatusFromStr(FCommandResult, Status, Paused, False);

  //SavedStatus := ReadStatusFile(FClient);
  if (not StatusResult) or (FClient.DisableCommandsToClient) then
    Status := ReadStatusFile(FClient);

  if Status < 0 then
  begin
    FClient.StartTimer(Abs(Status), True, False);
    if Paused then
      FClient.PauseClient(False);
  end else
  if Status > 0 then
  begin
    FClient.StartTimer(Status, True, True, False);
    FClient.UpdateStartTickCount(Status);
    if Paused then
      FClient.PauseClient(False);
  end else
  begin
    {if SavedStatus < 0 then
      FClient.MustCobrar := True;}
  end;

  FClient.InvalidateUndoInfo;
  // Un feo y poco elegante truco para que se actualice el "Caption" del icono
  // fep pero funciona
  FClient.Thread := nil;
  ServerMainForm.UpdateItemIconCaption(FClient.Data);
  FClient.Thread := Self;

  ServerMainForm.UpdateIconImageIndex(FClient);
end;

procedure TAddClientThread.CreateClientObject(aLab: TLab;
  const HostName: string; const ClientId: Integer);
var
  ConfigSection: string;
begin
  FClient := TClient.Create(HostName, aLab);
  FClient.Thread := Self;
  FClient.ClientId := ClientId;
  FTimeOutCount := ServerMainForm.Config.ReadInteger('Config',
    'GetStatusRetryTimeOut', 3);
  

  //***
  if FLab.ConfigFile.SectionExists(FClient.HostName) then
    ConfigSection := FClient.HostName
  else
    ConfigSection := sClientSection + FClient.HostName;

  FClient.Port := FLab.ConfigFile.ReadInteger(ConfigSection,
    'Port', ServerMainForm.Config.ReadInteger('Clients', 'Port', 5120));
  FClient.PreConfigIPAddress := FLab.ConfigFile.ReadString(ConfigSection, 'IPAddress', '');
  FClient.DisableCommandsToClient := FLab.ConfigFile.ReadBool(ConfigSection,
    'DisableCommandsToClient', False);

  FClient.UseThreadCommand :=
    ServerMainForm.Config.ReadBool('Config', 'UseClientThreadCommand', True);

  FClient.OnStartTimer := ServerMainForm.ClientStartTimer;
  FClient.OnUpdateTimer := ServerMainForm.ClientUpdateTimer;
  FClient.OnStopTimer := ServerMainForm.ClientStopTimer;
  FClient.OnPrintNotify := ServerMainForm.ClientNotifyPrint;
  FClient.OnCommandThreadStart := ServerMainForm.ClientCommandThreadStart;
  FClient.OnCommandThreadFinish := ServerMainForm.ClientCommandThreadFinish;
  FClient.OnCommandThreadCanceled := ServerMainForm.ClientCommandThreadFinish;
  Fclient.OnCommandTimeout := ServerMainForm.ShowCommunicatingPanelTimerTimer;
  FGetStatusOnStart := FLab.ConfigFile.ReadBool('Clients', 'GetStatusOnStart', True);
  
  FClient.Data := FLab.ListView.Items.Add;
  with TListItem(FClient.Data) do
  begin
    Caption := FClient.HostName;
    ImageIndex := ClientImageIndex;
    Data := FClient;
  end;
end;


{ TPowerOnClientThread }

constructor TPowerOnClientThread.Create(ACLient: TClient;
  NoWackeUp: Boolean = False);
begin
  FClient := AClient;
  FClient.Thread := Self;
  FNoWackeUp := NoWackeUp;
  inherited Create(False);
end;

procedure TPowerOnClientThread.ErrorMessage;
begin
  //ErrorDlg('No se pudo obtener la dirección MAC de ' + FClient.HostName)
end;

procedure TPowerOnClientThread.Execute;

  procedure WakeUPComputer(const aMacAddress: string);

    function HexToInt(const S: String): LongInt;
    const
      DecDigits: Set Of '0'..'9' = ['0'..'9'];
      HexVals: Array [0..$F] Of Integer = (0, 1, 2, 3, 4, 5, 6, 7,
         8, 9, $A, $B, $C, $D, $E, $F);
      UpCaseHexLetters: Set Of 'A'..'F' = ['A'..'F'];
      LowCaseHexLetters: Set Of 'a'..'f' = ['a'..'f'];
    var
      v: LongInt;
      i: integer;
      LookUpIndex: integer;
    begin
      if length(S) <= 8 then begin
        v := 0;
        for i := 1 to length(S) do begin
           {$R-}
             v := v Shl 4;
           {$R+}
           if S[i] in DecDigits then begin
              LookUpIndex := Ord(S[i]) - Ord('0');
           end
           else begin
              if S[i] in UpCaseHexLetters then begin
                 LookUpIndex := Ord(S[i]) - Ord('A') + $A;
              end
              else begin
                 if S[i] in LowCaseHexLetters then begin
                    LookUpIndex := Ord(S[i]) - Ord('a') + $A;
                 end
                 else begin
                    LookUpIndex := 0;
                 end;
              end;
           end;
           v := v Or HexVals[LookUpIndex];
        end;
        result := v;
      end
      else begin
        result := 0;
      end;
    end;

  const
    BufLength = 116;
  var
    i, j: Byte;
    lBuffer: array[1..BufLength] of Byte;
    Buffer: TIdBytes;
    lUDPClient: TIdUDPClient;
  begin
    for i := 1 to 6 do begin
      lBuffer[i] := HexToInt(aMacAddress[(i * 2) - 1] +
         aMacAddress[i * 2]);
    end;
    lBuffer[7] := $00;
    lBuffer[8] := $74;
    lBuffer[9] := $FF;
    lBuffer[10] := $FF;
    lBuffer[11] := $FF;
    lBuffer[12] := $FF;
    lBuffer[13] := $FF;
    lBuffer[14] := $FF;
    for j := 1 to 16 do begin
      for i := 1 to 6 do begin
        lBuffer[15 + (j - 1) * 6 + (i - 1)] := lBuffer[i];
      end;
    end;
    lBuffer[116] := $00;
    lBuffer[115] := $40;
    lBuffer[114] := $90;
    lBuffer[113] := $90;
    lBuffer[112] := $00;
    lBuffer[111] := $40;

    lUDPClient := TIdUDPClient.Create(nil);
    try
      lUDPClient.BroadcastEnabled := true;
      lUDPClient.Host := '255.255.255.255';
      lUDPClient.Port := 2050;

      SetLength(Buffer, BufLength);
      Move(lBuffer[1], Buffer[0], BufLength);

      lUDPClient.SendBuffer(Buffer);
    finally
      lUDPClient.Free;
    end;
  end;

var
  MACAddr: string;
  C: Integer;
begin
  //Sleep(5000); // For test purposes
  try
    //Synchronizer.BeginRead;
    try
      MACAddr := FClient.GetMACAddress;
    finally
      //Synchronizer.EndRead;
    end;
    if not FNoWackeUp then
    begin
      if (MACAddr = '') or (MACAddr = '000000000000') then
      begin
        if not FClient.DisableCommandsToClient then
          Synchronize(ErrorMessage)
      end else
      begin
        for C := 1 to 3 do
        begin
          WakeUPComputer(MACAddr);
          Sleep(1000);
        end;
      end;
    end;
  except
    on E: Exception do
    begin
      FException := E;
      Synchronize(HandleException);
    end;
  end;
end;

initialization
  //Synchronizer := TMultiReadExclusiveWriteSynchronizer.Create;
finalization
  //Synchronizer.Free;
end.
