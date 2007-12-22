unit ULogginFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, PNGImage, ExtCtrls;

type
  TLogginForm = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    UserNameEdt: TEdit;
    Label2: TLabel;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    PasswordEdt: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormHide(Sender: TObject);
  private
    FHideOnClose: Boolean;
    FDondShow: Boolean;
  public
    { Public declarations }
  end;

var
  LogginForm: TLogginForm;                           

function LogginDialog(var UserName, Password: string;
  HideOnClose: Boolean = False; DontShow: Boolean = False): Boolean;
procedure ShowLogginDialog;
implementation
uses
  Utils;

{$R *.dfm}

procedure ShowLogginDialog;
begin
  if IsIconic(Application.Handle) then
    Application.Restore
  else begin
    LogginForm.Show;
    Application.BringToFront;
    ForceForegroundWindow(Application.Handle);
  end;
end;

function InternalLogginDialog(var UserName, Password: string;
  HideOnClose, DontShow: Boolean): Boolean;
begin
  Result := False;

  if LogginForm <> nil then
  begin
    ShowLogginDialog;
    Exit;
  end;

  LogginForm := TLogginForm.Create(Application);
  try
    LogginForm.UserNameEdt.Text := UserName;
    LogginForm.FHideOnClose := HideOnClose;
    LogginForm.FDondShow := DontShow;
    Result := LogginForm.ShowModal = mrOk;
    if Result then
    begin
      UserName := LogginForm.UserNameEdt.Text;
      Password := LogginForm.PasswordEdt.Text;
    end;
  finally
    FreeAndNil(LogginForm);
  end;
end;

function LogginDialog(var UserName, Password: string;
  HideOnClose: Boolean = False; DontShow: Boolean = False): Boolean;
begin
  Result := InternalLogginDialog(UserName, Password, HideOnClose,
    DontShow);
end;


procedure TLogginForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FHideOnClose and (ModalResult = mrCancel) then
  begin
    Action := caNone;
    Hide;
  end; 
end;

procedure TLogginForm.FormCreate(Sender: TObject);
begin
  Caption := Application.MainForm.Caption + ' - ' + Caption;
  Image1.Picture.Icon := Application.Icon;
end;

procedure TLogginForm.FormShow(Sender: TObject);
begin
  ShowWindow(Application.Handle, SW_SHOW);
  Application.BringToFront;
  ForceForegroundWindow(Application.Handle);
end;

procedure TLogginForm.FormActivate(Sender: TObject);
begin
  if FDondShow then
    Hide; 
end;

procedure TLogginForm.FormHide(Sender: TObject);
begin
  if not Application.MainForm.Visible then
    ShowWindow(Application.Handle, SW_HIDE);
end;

end.
