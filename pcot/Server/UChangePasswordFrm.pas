unit UChangePasswordFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TChangePasWordFrm = class(TForm)
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ConfirNuevaClaveEdit: TEdit;
    NuevaClaveEdit: TEdit;
    ClaveActualEdit: TEdit;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FOldPass: string;
  public
    { Public declarations }
  end;

var
  ChangePasWordFrm: TChangePasWordFrm;

function ChangePasswordDialog(const UserName: string; OldPassword: string;
  var NewPassword: string): Boolean;
implementation
uses
  VisualUtils, Utils;

{$R *.dfm}

function ChangePasswordDialog(const UserName: string; OldPassword: string;
  var NewPassword: string): Boolean;
begin
  with TChangePasWordFrm.Create(nil) do
  try
    FOldPass := OldPassword;
    Caption := Format(Caption, [UserName]);
    Label3.Enabled := FOldPass <> '';
    ClaveActualEdit.Enabled := FOldPass <> '';
    ClaveActualEdit.ParentColor := FOldPass = '';
    Result := ShowModal = mrOk;
    if Result then
      NewPassword := MD5OfString((Trim(NuevaClaveEdit.Text)));
  finally
    Free;
  end;
end;

procedure TChangePasWordFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ModalResult = mrOk then
  begin
    if (FOldPass <> '') and (MD5OfString(ClaveActualEdit.Text) <> FOldPass) then
    begin
      ErrorDlg('La contraseña actual es incorrecta');
      ClaveActualEdit.SetFocus;
      Abort;
    end;
    if Trim(NuevaClaveEdit.Text) = '' then
    begin
      ErrorDlg('Debe especificar una nueva contraseña');
      NuevaClaveEdit.SetFocus;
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
