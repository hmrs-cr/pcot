unit Threads;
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
 *  Implementación de diferentes hilos de ejecución
 *
 *)

{ $Id: Threads.pas,v 1.13 2007/09/24 19:17:41 ranametal Exp $ }

interface

{$I config.inc}

uses
  SysUtils, Classes, {$IFDEF PCOT_USE_CLX}QForms{$ELSE}Forms{$ENDIF},
  ClientObject, Labs;

type
  THMPCOTThread = class(TThread)
  private
  protected
  public
  end;

  TAddClientThread = class(THMPCOTThread)
  private
    FClient: TClient;
    FLab: TLab;
    GetStatusResult: Boolean;
    GlobalStatus: Integer;
    GlobalPaused: Boolean;
    FGetStatusOnStart: Boolean;
    procedure AddClientIcon;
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

implementation

uses
  Utils, ServerMain, IniFiles, ComCtrls;


{ TAddClientThread }

constructor TAddClientThread.CreateClient(aLab: TLab;
  const HostName: string; const ClientId: Integer);
begin
  inherited Create(True);
  FLab := aLab;
  FreeOnTerminate := True;
  
  CreateClientObject(aLab, HostName, ClientId);
end;

constructor TAddClientThread.CreateClient(aLab: TLab; const ClientId: Integer);
var
  HostName, HostNameFormat: string;
begin
  inherited Create(True);
  FLab := aLab;
  FreeOnTerminate := True;

  HostNameFormat := FLab.ConfigFile.ReadString('Clients', 'HostNameFormat', 'Compu%d');
  if HostNameFormat = '' then
    HostNameFormat := 'Compu%d';
  HostName := (Format(HostNameFormat, [ClientId]));

  CreateClientObject(aLab, HostName, ClientId);
end;

procedure TAddClientThread.Execute;
begin
 if (not DebugMode) and (FGetStatusOnStart) then
    GetStatusResult := FClient.GetStatus(GlobalStatus, GlobalPaused, False);
  Synchronize(AddClientIcon);
end;

procedure TAddClientThread.AddClientIcon;
var
  SavedStatus: Integer;
begin
  FClient.Data := FLab.ListView.Items.Add;
  with TListItem(FClient.Data) do
  begin
    Caption := FClient.HostName;
    ImageIndex := ClientImageIndex;
    Data := FClient;
  end;

  SavedStatus := ReadStatusFile(FClient);
  if (not GetStatusResult) or (FClient.DisableCommandsToClient) then
    GlobalStatus := SavedStatus;

  if GlobalStatus < 0 then
  begin
    FClient.StartTimer(Abs(GlobalStatus), True, False);
    if GlobalPaused then
      FClient.PauseClient(False);
  end else
  if GlobalStatus > 0 then
  begin
    FClient.StartTimer(GlobalStatus, True, True, False);
    FClient.UpdateStartTickCount(GlobalStatus);
    if GlobalPaused then
      FClient.PauseClient(False);
  end else
  begin
    if SavedStatus < 0 then
      FClient.MustCobrar := True;
  end;

{$IFDEF PCOT_USE_CLX}
  FLab.ListView.Sort := False;
  FLab.ListView.Sort := True;
{$ENDIF}

  ServerMainForm.UpdateItemIconCaption(FClient.Data);
  ServerMainForm.UpdateIconImageIndex(FClient);
end;

procedure TAddClientThread.CreateClientObject(aLab: TLab;
  const HostName: string; const ClientId: Integer);
var
  ConfigSection: string;
begin
  FClient := TClient.Create(HostName, aLab);
  FClient.ClientId := ClientId;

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

  FClient.RemotePrintNotifyDisabled :=
    ServerMainForm.Config.ReadBool('Config', 'ImpMonitorLocal', True);

  FClient.OnStartTimer := ServerMainForm.ClientStartTimer;
  FClient.OnUpdateTimer := ServerMainForm.ClientUpdateTimer;
  FClient.OnStopTimer := ServerMainForm.ClientStopTimer;
  FClient.OnPrintNotify := ServerMainForm.ClientNotifyPrint;
  FClient.OnNotifyInput := ServerMainForm.NotifyInput;
  FGetStatusOnStart := FLab.ConfigFile.ReadBool('Clients', 'GetStatusOnStart', True);
end;

end.
