unit UServChatFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, InternalChat, ClientObject, Menus;

type
  TMenuItemServChatForm = class(TInternalChatForm)
  private
    FMenuItem: TMenuItem;
    procedure MenuItemClick(Sender: TObject);
  protected
    procedure DoHide; override;
    procedure DoShow; override;
  public
    procedure ShowMenuItem;
    procedure HideMenuItem;
  end;

  TServChatForm = class(TMenuItemServChatForm)
  private
    FClientList: TList;
    FCaptionInitialized: Boolean;
    function GetClientCount: Integer;
    function GetClients(I: Integer): TClient;
  protected
    procedure DoOnAddClient; override;
    procedure DoOnDelClient; override;
    procedure DoSendChat(var MsgSender: string;
      const Msg: string); override;
  public
    property ClientCount: Integer read GetClientCount;
    property Clients[I: Integer]: TClient read GetClients;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function FindClient(Client: TClient): Integer;
    procedure AddClient(Client: TClient);
    procedure RemoveClient(Client: TClient);
  end;

  TSendChatMessageThread = class(TThread)
  private
    FHostName: string;
    FPort: Integer;
    FChatMessage: string;
    FChatForm: TInternalChatForm;
    FChatException: Exception;
  protected
    procedure Execute; override;
    procedure ShowChatException;
  public
    constructor Create(AChatForm: TInternalChatForm; const AHostName: string;
      APort: Integer; const AChatMessage: string);
  end;

  TServ2ServChatForm = class(TMenuItemServChatForm)
  private
    FHostName: string;
    FPort: Integer;
  protected
    procedure DoSendChat(var MsgSender: string;
      const Msg: string); override;
  public
    property HostName: string read FHostName write FHostName;
    property Port: Integer read FPort write FPort;
    procedure InitCaption;
  end;

var
  ServChatForm: TServChatForm;

function FindClientChatForm(Client: TClient): TServChatForm;
function FindServ2ServCharForm(const HostName: string): TServ2ServChatForm;
implementation
uses
  ServerUtils, IdRexec, ServerMain, Commands;

function FindServ2ServCharForm(const HostName: string): TServ2ServChatForm;
var
  C: Integer;
  ChatForm: TInternalChatForm;
begin
  if ChatFormList <> nil then
  begin
    for C := 0 to ChatFormList.Count - 1 do
    begin
      ChatForm := ChatFormList[C];
      if ChatForm is TServ2ServChatForm then
      begin
        Result := TServ2ServChatForm(ChatForm);
        if SameText(Result.FHostName, HostName) then
          Exit;
      end;
    end;
  end;
  Result := nil;
end;

function FindClientChatForm(Client: TClient): TServChatForm;
var
  C, I: Integer;
  ChatForm: TInternalChatForm;
begin
  if ChatFormList <> nil then
  begin
    for C := 0 to ChatFormList.Count - 1 do
    begin
      ChatForm := ChatFormList[C];
      if ChatForm is TServChatForm then
      begin
        Result := TServChatForm(ChatForm);
        for I := 0 to Result.ClientCount - 1 do
          if Result.Clients[I] = Client then
            Exit;
      end;
    end;
  end;
  Result := nil;
end;


{ TMenuItemServChatForm }

procedure TMenuItemServChatForm.DoHide;
begin
  inherited DoHide;
  HideMenuItem;
end;

procedure TMenuItemServChatForm.DoShow;
begin
  inherited DoShow;
  ShowMenuItem;
end;

procedure TMenuItemServChatForm.HideMenuItem;
begin
   FMenuItem.Visible := False;
end;

procedure TMenuItemServChatForm.MenuItemClick(Sender: TObject);
begin
  ShowChat;
end;

procedure TMenuItemServChatForm.ShowMenuItem;
begin
  if FMenuItem = nil then
  begin
    FMenuItem := TMenuItem.Create(Self);
    FMenuItem.OnClick := MenuItemClick;
    ServerMainForm.Ventanasdechat1.Add(FMenuItem);
  end;
  FMenuItem.Caption := Caption;
  FMenuItem.Visible := True;
end;

{ TServChatForm }

procedure TServChatForm.AddClient(Client: TClient);
begin
  if FClientList = nil then
    FClientList := TList.Create;
  FClientList.Add(Client);
  if not FCaptionInitialized then
  begin
    Caption := Format(Caption, [Client.HostName]);
    FCaptionInitialized := True;
  end;
end;

constructor TServChatForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TServChatForm.Destroy;
begin
  FClientList.Free;
  inherited Destroy;
end;

procedure TServChatForm.DoOnAddClient;
begin
  inherited DoOnAddClient;
  { TODO: Implementar }
end;

procedure TServChatForm.DoOnDelClient;
begin
  inherited DoOnDelClient;
  { TODO: Implementar }
end;

procedure TServChatForm.DoSendChat(var MsgSender: string;
  const Msg: string);
var
  C: Integer;
begin
  MsgSender := MyGetHostName;
  inherited DoSendChat(MsgSender, Msg);
  if FClientList <> nil then
    for C := 0 to FClientList.Count - 1 do
      TClient(FClientList[C]).SendChatMessage(Msg);
end;

function TServChatForm.FindClient(Client: TClient): Integer;
begin
  Result := -1;
  if FClientList <> nil then
    Result := FClientList.IndexOf(Client);
end;

function TServChatForm.GetClientCount: Integer;
begin
  Result := 0;
  if FClientList <> nil then
    Result := FClientList.Count;
end;

function TServChatForm.GetClients(I: Integer): TClient;
begin
  Result := nil;
  if FClientList <> nil then
    Result := TClient(FClientList[I]);
end;

procedure TServChatForm.RemoveClient(Client: TClient);
begin
  if FClientList <> nil then
  begin
    FClientList.Remove(Client);
    if FClientList.Count = 0 then
      FreeAndNil(FClientList);
  end;
end;                      

{ TSendChatMessageThread }

constructor TSendChatMessageThread.Create(AChatForm: TInternalChatForm;
   const AHostName: string; APort: Integer; const AChatMessage: string);
begin
  FChatForm := AChatForm;
  FHostName := AHostName;
  FPort := APort;
  FChatMessage := AChatMessage;
  FreeOnTerminate := True;
  inherited Create(False);
end;

procedure TSendChatMessageThread.Execute;
var
  Rexec: TIdRexec;
begin
  try
    Rexec := TIdRexec.Create(nil);
    try
      Rexec.Host := FHostName;
      if FPort = 0 then
        Rexec.Port := 5121
      else
        Rexec.Port := FPort;
      Rexec.Username := cmdRexecClientUserName;
      Rexec.Password := cmdRexecClientPassword;
      Rexec.Execute(cmdChat + FChatMessage);
    finally
      Rexec.Free;
    end;
  except
    on E: Exception do
    begin
      FChatException := E;
      Synchronize(ShowChatException);
    end;
  end;
end;


procedure TSendChatMessageThread.ShowChatException;
begin
  FChatForm.HandleChatExeption(FChatException);
end;

{ TServ2ServChatForm }

procedure TServ2ServChatForm.DoSendChat(var MsgSender: string;
  const Msg: string);
begin
  MsgSender := MyGetHostName;
  inherited DoSendChat(MsgSender, Msg);
  TSendChatMessageThread.Create(Self, FHostName, FPort, MsgSender + '|' + Msg);
end;

procedure TServ2ServChatForm.InitCaption;
begin
  Caption := Format(Caption, [FHostName]);
end;

end.
