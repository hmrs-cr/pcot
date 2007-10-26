unit UNewUserFtm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TNewUserFrm = class(TForm)
    Label4: TLabel;
    NuevaClaveEdit: TEdit;
    ConfirNuevaClaveEdit: TEdit;
    Label5: TLabel;
    Label1: TLabel;
    UserNameEdt: TEdit;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  NewUserFrm: TNewUserFrm;

function NewUserDialog(var UserName, PassWord: string): Boolean;
implementation

uses
  VisualUtils, UAdminUsers;

{$R *.dfm}

function NewUserDialog(var UserName, PassWord: string): Boolean;
begin
  with TNewUserFrm.Create(nil) do
  try
    Result := ShowModal = mrOk;
    if Result then
    begin
      UserName := Trim(UserNameEdt.Text);
      PassWord := Trim(NuevaClaveEdit.Text);
    end;
  finally
    Free;
  end;
end;

procedure TNewUserFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ModalResult = mrOk then
  begin
    if (Trim(UserNameEdt.Text) = '') or (Trim(NuevaClaveEdit.Text) = '') then
    begin
      ErrorDlg('Debe especificar un nombre de usuario y contraseña');
      if Trim(UserNameEdt.Text) = '' then
        UserNameEdt.SetFocus
      else if Trim(NuevaClaveEdit.Text) = '' then
        NuevaClaveEdit.SetFocus;
      Abort;
    end;
    if AdminUserFrm.UserListBox.Items.IndexOf(UserNameEdt.Text) >= 0 then
    begin
      ErrorDlg('Ya existe un usuario con nombre %s', [UserNameEdt.Text]);
      UserNameEdt.SetFocus;
      Abort;
    end;
    if NuevaClaveEdit.Text <> ConfirNuevaClaveEdit.Text then
    begin
      ErrorDlg('Las contraseñas que escribió no coinsiden');
      NuevaClaveEdit.SetFocus;
      Abort;
    end;
  end;
end;

end.
