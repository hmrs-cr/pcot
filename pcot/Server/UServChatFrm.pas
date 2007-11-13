unit UServChatFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, InternalChat, ClientObject, Menus;

type
  TServChatForm = class(TInternalChatForm)
  private
    FClientList: TList;
    FCaptionInitialized: Boolean;
    FMenuItem: TMenuItem;
    function GetClientCount: Integer;
    function GetClients(I: Integer): TClient;
    procedure MenuItemClick(Sender: TObject);
  protected
    procedure DoOnAddClient; override;
    procedure DoOnDelClient; override;
    procedure DoSendChat(var MsgSender: string;
      const Msg: string); override;
    procedure DoHide; override;
   procedure DoShow; override;
  public
    property ClientCount: Integer read GetClientCount;
    property Clients[I: Integer]: TClient read GetClients;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function FindClient(Client: TClient): Integer;
    procedure AddClient(Client: TClient);
    procedure RemoveClient(Client: TClient);
    procedure ShowMenuItem;
    procedure HideMenuItem;
  end;

var
  ServChatForm: TServChatForm;

function FindClientChatForm(Client: TClient): TServChatForm;
implementation
uses
  IdStack, ServerMain;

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

procedure TServChatForm.DoHide;
begin
  inherited DoHide;
  HideMenuItem;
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
  MsgSender := GStack.HostName;
  inherited DoSendChat(MsgSender, Msg);
  if FClientList <> nil then
    for C := 0 to FClientList.Count - 1 do
      TClient(FClientList[C]).SendChatMessage(Msg);
end;

procedure TServChatForm.DoShow;
begin
  inherited DoShow;
  ShowMenuItem;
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

procedure TServChatForm.HideMenuItem;
begin
  FMenuItem.Visible := False;
end;

procedure TServChatForm.MenuItemClick(Sender: TObject);
begin
  ShowChat;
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

procedure TServChatForm.ShowMenuItem;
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

end.
