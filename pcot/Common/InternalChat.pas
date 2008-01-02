unit InternalChat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, Menus;

type
  TInternalChatForm = class;

  TInternalChatSendChatEvent = procedure (Sender: TInternalChatForm;
     var MsgSender: string; const Msg: string) of object;
     
  TInternalChatForm = class(TForm)
    ChatTextEdt: TRichEdit;
    Panel1: TPanel;
    AddClientBtn: TButton;
    DelClientBtn: TButton;
    CloseBtn: TButton;
    Panel2: TPanel;
    Label1: TLabel;
    MessageEdt: TEdit;
    EnviarBtn: TButton;
    ClearChatBtn: TButton;
    SaveChatBtn: TButton;
    SaveDialog: TSaveDialog;
    PopupMenu1: TPopupMenu;
    Copiar1: TMenuItem;
    procedure CloseBtnClick(Sender: TObject);
    procedure EnviarBtnClick(Sender: TObject);
    procedure AddClientBtnClick(Sender: TObject);
    procedure DelClientBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ClearChatBtnClick(Sender: TObject);
    procedure SaveChatBtnClick(Sender: TObject);
    procedure Copiar1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FOnSendChat: TInternalChatSendChatEvent;
    FOnAddClient: TNotifyEvent;
    FOnDelClient: TNotifyEvent;
    FMustClearChat: Boolean;
    FData: Pointer;
    FObjectData: TObject;
    FPlaySoundOnNewChat: Boolean;
  protected
    procedure DoOnAddClient; virtual;
    procedure DoOnDelClient; virtual;
    procedure DoSendChat(var MsgSender: string; const Msg: string); virtual;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure FlashWindow;
  public
    property OnSendChat: TInternalChatSendChatEvent read FOnSendChat write FOnSendChat;
    property OnAddClient: TNotifyEvent read FOnAddClient write FOnAddClient;
    property OnDelClient: TNotifyEvent read FOnDelClient write FOnDelClient;
    property Data: Pointer read FData write FData;
    property ObjectData: TObject read FObjectData write FObjectData;
    property PlaySoundOnNewChat: Boolean read FPlaySoundOnNewChat write FPlaySoundOnNewChat;
    procedure AddChatLine(const Sender, Msg: string;
        SenderColor: TColor = clMaroon; MsgColor: TColor = clBlack);
    procedure ShowChat;
    procedure NotyfyChat;
    procedure HandleChatExeption(E: Exception);
    constructor Create(AOwner: TComponent); override;
  end;


//clNavy

var
  InternalChatForm: TInternalChatForm;
  ChatFormList: TList = nil;


implementation
uses
  MMSystem, Utils, IdException;

{$R *.dfm}

procedure TInternalChatForm.AddChatLine(const Sender, Msg: string;
  SenderColor: TColor = clMaroon; MsgColor: TColor = clBlack);
begin
  if FMustClearChat then
  begin
    ChatTextEdt.SelectAll;
    FMustClearChat := False;
  end else
    ChatTextEdt.SelStart := Length(ChatTextEdt.Text);

  with ChatTextEdt.DefAttributes do
  begin
    Color := SenderColor;
    Style := [fsBold];
  end;
  with ChatTextEdt.SelAttributes do
  begin
    Color := SenderColor;
    Style := [fsBold];
  end;
  ChatTextEdt.SelText := Sender + ': ';

  with ChatTextEdt.DefAttributes do
  begin
    Color := MsgColor;
    Style := [];
  end;
  with ChatTextEdt.SelAttributes do
  begin
    Color := MsgColor;
    Style := [];
  end;
  ChatTextEdt.SelText := Msg + sLineBreak;
  ChatTextEdt.SelStart := Length(ChatTextEdt.Text);
  ChatTextEdt.CaretPos := Point(0, ChatTextEdt.Lines.Count);
  SendMessage(ChatTextEdt.Handle, EM_LINESCROLL, 0, 1);
end;

procedure TInternalChatForm.CloseBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TInternalChatForm.EnviarBtnClick(Sender: TObject);
var
  SenderMsg, Msg: string;
begin
  Msg := Trim(MessageEdt.Text);
  MessageEdt.Clear;
  MessageEdt.SetFocus;
  if Msg <> '' then
  begin
    SenderMsg := 'Local';
    DoSendChat(SenderMsg, Msg);
    AddChatLine(SenderMsg, Msg);
  end;
end;

procedure TInternalChatForm.AddClientBtnClick(Sender: TObject);
begin
  DoOnAddClient;
end;

procedure TInternalChatForm.DelClientBtnClick(Sender: TObject);
begin
  DoOnDelClient;
end;

procedure TInternalChatForm.FormCreate(Sender: TObject);
begin
  FMustClearChat := True;
  if ChatFormList = nil then
    ChatFormList := TList.Create;
  ChatFormList.Add(Self);
end;

procedure TInternalChatForm.ClearChatBtnClick(Sender: TObject);
begin
  ChatTextEdt.Clear;
end;

procedure TInternalChatForm.SaveChatBtnClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    ChatTextEdt.Lines.SaveToFile(SaveDialog.FileName);
end;

procedure TInternalChatForm.Copiar1Click(Sender: TObject);
begin
  ChatTextEdt.CopyToClipboard;
end;

procedure TInternalChatForm.FormDestroy(Sender: TObject);
begin
  ChatFormList.Remove(Self);
  if ChatFormList.Count = 0 then
    FreeAndNil(ChatFormList);
end;

procedure TInternalChatForm.DoOnAddClient;
begin
  if Assigned(FOnAddClient) then
    FOnAddClient(Self);
end;

procedure TInternalChatForm.DoOnDelClient;
begin
  if Assigned(FOnDelClient) then
    FOnDelClient(Self);
end;

procedure TInternalChatForm.DoSendChat(var MsgSender: string;
  const Msg: string);
begin
  if Assigned(fOnSendChat) then
    FOnSendChat(Self, MsgSender, Msg);
end;

procedure TInternalChatForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.ExStyle := Params.ExStyle or WS_EX_APPWINDOW;
end;

procedure TInternalChatForm.ShowChat;
begin
  if IsIconic(Handle) then
    DefWindowProc(Handle, WM_SYSCOMMAND, SC_RESTORE, 0);
  Show;
  BringToFront;
  ForceForegroundWindow(Application.Handle);
end;

var
  SoundFileName: string = '';
const
  sNoSound = 'NO-Sound';

procedure TInternalChatForm.NotyfyChat;
begin
  if not Visible then
    Show;

  FlashWindow;

  if FPlaySoundOnNewChat then
  begin
    if SoundFileName = '' then
    begin
      if FileExists(ExtractFilePath(ParamStr(0)) + 'received.wav') then
        SoundFileName := ExtractFilePath(ParamStr(0)) + 'received.wav'
      else if FileExists(ExtractFilePath(ParamStr(0)) + '..\Common\received.wav') then
        SoundFileName := ExtractFilePath(ParamStr(0)) + '..\Common\received.wav'
      else
        SoundFileName := sNoSound;
    end;

    if (SoundFileName <> sNoSound) then
      PlaySound(PChar(SoundFileName), 0, SND_FILENAME or SND_ASYNC);
  end;
end;

procedure TInternalChatForm.HandleChatExeption(E: Exception);
begin
  FlashWindow;
  if (not (E is EAbort)) and (not (E is EIdSilentException)) then
    AddChatLine('ERROR: ', E.Message, clRed, clRed);
  MessageBeep(MB_ICONSTOP)
end;

procedure TInternalChatForm.FlashWindow;
var
 FlashInf: TFlashWInfo;
begin
  FlashInf.cbSize := SizeOf(TFlashWInfo);
  FlashInf.hwnd := Handle;
  FlashInf.dwFlags := FLASHW_ALL or FLASHW_TIMERNOFG;
  FlashInf.uCount := 11;
  FlashInf.dwTimeout := 0;
  FlashWindowEx(FlashInf);
end;

constructor TInternalChatForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPlaySoundOnNewChat := True;
end;

end.
