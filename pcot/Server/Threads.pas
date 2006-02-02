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

{ $Id: Threads.pas,v 1.4 2006/01/04 20:12:46 ranametal Exp $ }

interface

{$I config.inc}

uses
  SysUtils, Classes, {$IFDEF PCOT_USE_CLX}QForms{$ELSE}Forms{$ENDIF},
  ClientObject;

type
  THMPCOTThread = class(TThread)
  private
  protected
  public
  end;

  TAddClientThread = class(THMPCOTThread)
  private
    FClient: TClient;
    GetStatusResult: Boolean;
    GlobalStatus: Integer;
    FGetStatusOnStart: Boolean;
    procedure AddClientIcon;
  protected
    procedure Execute; override;
  public
    ClientImageIndex: Integer;
    constructor CreateClient(const ClientId: Integer);
  end;

implementation

uses
  Utils, ServerMain, IniFiles;


{ TAddClientThread }

constructor TAddClientThread.CreateClient(const ClientId: Integer);
var
  HostNameFormat: string;
begin
  inherited Create(True);
  FreeOnTerminate := True;
  HostNameFormat := ServerMainForm.Config.ReadString('Clients', 'HostNameFormat', 'Compu%d');
  if HostNameFormat = '' then
    HostNameFormat := 'Compu%d';
  FClient := TClient.Create(Format(HostNameFormat, [ClientId]));
  FClient.ClientId := ClientId;
  FClient.Port := ServerMainForm.Config.ReadInteger(FClient.HostName,
    'Port', ServerMainForm.Config.ReadInteger('Clients', 'Port', 5120));
  FClient.PreConfigIPAddress := ServerMainForm.Config.ReadString(FClient.HostName, 'IPAddress', '');
  FClient.OnStartTimer := ServerMainForm.ClientStartTimer;
  FClient.OnUpdateTimer := ServerMainForm.ClientUpdateTimer;
  FClient.OnStopTimer := ServerMainForm.ClientStopTimer;
  FClient.OnNotifyInput := ServerMainForm.NotifyInput;
  FGetStatusOnStart := ServerMainForm.Config.ReadBool('Clients', 'GetStatusOnStart', True);
end;

procedure TAddClientThread.Execute;
begin
 if (not DebugMode) and (FGetStatusOnStart) then
    GetStatusResult := FClient.GetStatus(GlobalStatus, False);
  Synchronize(AddClientIcon);
//  Synchronize(TestMierda);
end;

procedure TAddClientThread.AddClientIcon;

  function WasInCountDown: Boolean;
  var
    TempCountDownList: string;
    S: string;
  begin
    Result := True;
    TempCountDownList := ServerMainForm.CountDownList;
    while TempCountDownList <> '' do
    begin
      S := ExtractStr(TempCountDownList, ';');
      if SameText(FClient.HostName,  S) then
        Exit;
    end;
    Result := False;
  end;

begin
  with ServerMainForm.ListView.Items.Add do
  begin
    Caption := FClient.HostName;
    ImageIndex := ClientImageIndex;
    Data := FClient;
{$IFDEF PCOT_USE_CLX}
    AllowRename := False;
{$ENDIF}
  end;
  if not GetStatusResult then
    GlobalStatus := ReadStatusFile(FClient);

  if GlobalStatus < 0 then
  begin
    FClient.StartTimer(Abs(GlobalStatus), True, False);
  end else
  if GlobalStatus > 0 then
  begin
    FClient.StartTimer(GlobalStatus, True, True, False);
    FClient.UpdateStartTickCount(GlobalStatus);
  end else
  begin
    if WasInCountDown then
      FClient.MustCobrar := True;
  end;

{$IFDEF PCOT_USE_CLX}
  SerVerMainForm.ListView.Sort := False;
  SerVerMainForm.ListView.Sort := True;
{$ENDIF}  

  ServerMainForm.UpdateIconImageIndex(FClient);
end;

{procedure TAddClientThread.TestMierda;
begin
  if not DebugMode then
    GetStatusResult := FClient.GetStatus(GlobalStatus, False);
  Synchronize(AddClientIcon);
end;}

end.
