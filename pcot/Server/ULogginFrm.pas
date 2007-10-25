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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  LogginForm: TLogginForm;

function GetUserNamePassword(var UserName, Password: string): Boolean;
procedure ShowLogginForm;
implementation
uses
  Utils;

{$R *.dfm}

procedure ShowLogginForm;
begin
  if IsIconic(Application.Handle) then
    Application.Restore
  else begin
    LogginForm.Show;
    Application.BringToFront;
    ForceForegroundWindow(Application.Handle);
  end;
end;

function GetUserNamePassword(var UserName, Password: string): Boolean;
begin
  Result := False;

  if LogginForm <> nil then
  begin
    ShowLogginForm;
    Exit;
  end;

  LogginForm := TLogginForm.Create(Application);
  try
    LogginForm.UserNameEdt.Text := UserName;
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

procedure TLogginForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if ModalResult = mrCancel then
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

end.
