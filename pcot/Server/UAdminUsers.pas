unit UAdminUsers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Menus, Buttons, CheckLst, Users, ExtCtrls;

type
  TAdminUserFrm = class(TForm)
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    MultiUserAvalChk: TCheckBox;
    GroupBox1: TGroupBox;
    UserListBox: TListBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    UserNameEdt: TEdit;
    SetUserNameBtn: TButton;
    SetPassBtn: TButton;
    GroupBox3: TGroupBox;
    PopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    DelBtn: TBitBtn;
    InsertBtn: TBitBtn;
    Bevel1: TBevel;
    Label8: TLabel;
    CompleteNameEdt: TEdit;
    SetCompleteNameBtn: TButton;
    PermsCheckListBox: TCheckListBox;
    procedure FormCreate(Sender: TObject);
    procedure InsertBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure UserListBoxClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SetUserNameBtnClick(Sender: TObject);
    procedure SetPassBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AdminUsersPermsClickCheck(Sender: TObject);
    procedure PrintReportPermsClickCheck(Sender: TObject);
    procedure AdminStockPermsClickCheck(Sender: TObject);
    procedure AdminSalesPermsClickCheck(Sender: TObject);
    procedure OtherPermsClickCheck(Sender: TObject);
    procedure UserNameEdtChange(Sender: TObject);
    procedure MultiUserAvalChkClick(Sender: TObject);
    procedure CompleteNameEdtChange(Sender: TObject);
    procedure SetCompleteNameBtnClick(Sender: TObject);
  private
    FDeletedUsers: TStrings;
    procedure CreateNewUser(const AUserName, APassword: string);
    procedure DeleteUser(Index: Integer);
    procedure LoadUserData(User: TUser);
    procedure AddUser(Id: Integer);
    function SelectedUser: TUser;
  public
    { Public declarations }
  end;

var
  AdminUserFrm: TAdminUserFrm;

implementation

uses
  ServerMain, ZAbstractRODataset, ZDataset, Utils, VisualUtils, UModulo,
  UNewUserFtm, UChangePasswordFrm;

{$R *.dfm}

procedure TAdminUserFrm.FormCreate(Sender: TObject);

  procedure AddPermsCheckListHeader(const AText: string);
  begin
    PermsCheckListBox.Header[PermsCheckListBox.Items.Add(AText)] := True;
  end;

  procedure AddPermsCheckListCheckItem(const AText: string; AEnabled: Boolean = True);
  begin
    PermsCheckListBox.ItemEnabled[PermsCheckListBox.Items.Add(AText)] := AEnabled;
  end;

begin
  ServerMainForm.ImageList1.GetBitmap(Agregar1.ImageIndex, InsertBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(Eliminar1.ImageIndex, DelBtn.Glyph);
  FDeletedUsers := TStringList.Create;

  with TZReadOnlyQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Id FROM Users';
    Open;
    if RecordCount = 0 then
      AddUser(RootUserId)
    else begin
      First;
      while not Eof do
      begin
        AddUser(FieldByName('Id').AsInteger);
        Next;
      end;
    end;
  finally
    Free;
  end;

  MultiUserAvalChk.Checked := ServerMainForm.Config.ReadBool('Config', 'EnableUsersSystem', False);
  MultiUserAvalChkClick(MultiUserAvalChk);

  AddPermsCheckListHeader('Permisos para administrar usuarios');
  AddPermsCheckListCheckItem('Crear usuarios');
  AddPermsCheckListCheckItem('Eliminar usuarios');
  AddPermsCheckListCheckItem('Editar información de usuarios');

  AddPermsCheckListHeader('Permisos para imprimir reportes:');
  AddPermsCheckListCheckItem('Imprimir reporte por máquina');
  AddPermsCheckListCheckItem('Imprimir reporte por horas');
  AddPermsCheckListCheckItem('Imprimir reporte diario');
  AddPermsCheckListCheckItem('Imprimir reporte por mes');
  AddPermsCheckListCheckItem('Imprimir reporte por año');
  AddPermsCheckListCheckItem('Modificar opciones de reportes');

  //AddPermsCheckListHeader('Permisos para administrar inventario:');
  //AddPermsCheckListCheckItem('Adminisrar inventario');
  //AddPermsCheckListCheckItem('Agregar artículos');
  //AddPermsCheckListCheckItem('Eliminar articulos');
  //AddPermsCheckListCheckItem('Modificar código de artículos');
  //AddPermsCheckListCheckItem('Modificar descripción de artículos');
  //AddPermsCheckListCheckItem('Modificar existencias de artículos');
  //AddPermsCheckListCheckItem('Modificar precio de artículos');
  //AddPermsCheckListCheckItem('Modifcar inventario de otros usuarios', False);

  AddPermsCheckListHeader('Permisos para manejar ventas:');
  AddPermsCheckListCheckItem('Eliminar ventas');
  AddPermsCheckListCheckItem('Modificar cantidad de artículos', False);
  AddPermsCheckListCheckItem('Modificar precio de artículos', False);
  AddPermsCheckListCheckItem('Eliminar impresiones');
  AddPermsCheckListCheckItem('Modificar cantidad de copias de impresiones');
  AddPermsCheckListCheckItem('Modificar cantidad de paginas de impresion');

  AddPermsCheckListHeader('Cambiar configuración del programa');
  AddPermsCheckListCheckItem('Usar escritorio remoto');
  AddPermsCheckListCheckItem('Tomar instantanea de pantalla');
  AddPermsCheckListCheckItem('Enviar archivos a clientes');
  AddPermsCheckListCheckItem('Congelar pantalla de cliente');
  {AddPermsCheckListCheckItem('Abrir caja de otros usuarios', False);
  AddPermsCheckListCheckItem('Cerrar caja de otros usuarios', False);
  AddPermsCheckListCheckItem('Consultar infromación sobre aperturas y cierrers de caja', False);
  AddPermsCheckListCheckItem('Consultar información sobre egresos de caja', False);
  AddPermsCheckListCheckItem('Realizar cierre general', False);}
end;

procedure TAdminUserFrm.InsertBtnClick(Sender: TObject);
var
  UName, UPass: string;
begin
  ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanCreateUsers);
  if NewUserDialog(UName, UPass) then
    CreateNewUser(UName, UPass);
end;

procedure TAdminUserFrm.DelBtnClick(Sender: TObject);
begin
  if (UserListBox.ItemIndex >= 1) and (QuestionDlg('¿Está seguro que desea ' +
    'eliminar al usuario %s?', [SelectedUser.UserName]) = mrYes) then
  begin
    ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanDeleteUsers);
    FDeletedUsers.Add(SelectedUser.UserName);
    DeleteUser(UserListBox.ItemIndex);
  end;
end;

procedure TAdminUserFrm.CreateNewUser(const AUserName, APassword: string);
var
  User: TUser;
begin
  User := Users.CreateNewUser(AUserName, APassword);
  User.ReadUserPerms('');
  UserListBox.ItemIndex := UserListBox.Items.AddObject(AUserName, User);
  UserListBoxClick(UserListBox);
end;

procedure TAdminUserFrm.DeleteUser(Index: Integer);
begin
  UserListBox.Items.Objects[Index].Free;
  UserListBox.Items.Delete(Index);
  UserListBox.ItemIndex := 0;
  UserListBoxClick(UserListBox);
end;

procedure TAdminUserFrm.LoadUserData(User: TUser);
begin
  UserNameEdt.Text := User.UserName;
  CompleteNameEdt.Text := SelectedUser.RealName;
  PermsCheckListBox.Checked[1] := User.CanCreateUsers;
  PermsCheckListBox.Checked[2] := User.CanDeleteUsers;
  PermsCheckListBox.Checked[3] := User.CanModifyUsers;

  PermsCheckListBox.Checked[5] := User.CanPrintByMachinesReport;
  PermsCheckListBox.Checked[6] := User.CanPrintByHourReport;
  PermsCheckListBox.Checked[7] := User.CanPrintByDayReport;
  PermsCheckListBox.Checked[8] := User.CanPrintByMonthReport;
  PermsCheckListBox.Checked[9] := User.CanPrintByYearReport;
  PermsCheckListBox.Checked[10] := User.CanEditReportOptions;

  PermsCheckListBox.Checked[0] := User.CanEditStock;
  PermsCheckListBox.Checked[1] := User.CanAddToStock;
  PermsCheckListBox.Checked[2] := User.CanDeleteFromStock;
  PermsCheckListBox.Checked[3] := User.CanSetStockId;
  PermsCheckListBox.Checked[4] := User.CanSetStockDesc;
  PermsCheckListBox.Checked[5] := User.CanSetExists;
  PermsCheckListBox.Checked[6] := User.CanSetPrecio{¿?};
  PermsCheckListBox.Checked[7] := User.CanEditOthersStock;

  PermsCheckListBox.Checked[0] := User.CanDeleteFromVentas{¿?};
  PermsCheckListBox.Checked[1] := User.CanSetVentasCantidad{¿?};
  PermsCheckListBox.Checked[2] := User.CansetVentasPrecio{¿?};
  PermsCheckListBox.Checked[3] := User.CanDeleteFromPrints;
  PermsCheckListBox.Checked[4] := User.CanSetPrintCopies;
  PermsCheckListBox.Checked[5] := User.CanSetPrintPages;

  PermsCheckListBox.Checked[0] := User.CanEditProgramOptions;
  PermsCheckListBox.Checked[1] := User.CanUseRemoteDesktop;
  PermsCheckListBox.Checked[2] := User.CanTakeClientScreenshots;
  PermsCheckListBox.Checked[3] := User.CanSendFiles;
  PermsCheckListBox.Checked[4] := User.CanFreezyScreen;
  PermsCheckListBox.Checked[5] := User.CanOpenCaja;
  PermsCheckListBox.Checked[6] := User.CanCloseCaja;
  PermsCheckListBox.Checked[7] := User.CanQueryCaja;
  PermsCheckListBox.Checked[8] := User.CanQueryEgresos;
  PermsCheckListBox.Checked[9] := User.CanCloseCajaGeneral;
end;

procedure TAdminUserFrm.UserListBoxClick(Sender: TObject);
begin
  if UserListBox.ItemIndex >= 0 then
  begin
    LoadUserData(SelectedUser);
    SetPassBtn.Enabled  := True;
    SetUserNameBtn.Enabled := UserNameEdt.Text <> SelectedUser.UserName;
    SetCompleteNameBtn.Enabled := UserNameEdt.Text <> SelectedUser.UserName;
    CompleteNameEdt.Enabled := UserListBox.ItemIndex > 0;
    UserNameEdt.Enabled := UserListBox.ItemIndex > 0;
    DelBtn.Enabled := UserListBox.ItemIndex > 0;
    Label1.Enabled := UserListBox.ItemIndex > 0;
    Label2.Enabled := True;
    Label3.Enabled := UserListBox.ItemIndex > 0;
    Label4.Enabled := UserListBox.ItemIndex > 0;
    Label5.Enabled := UserListBox.ItemIndex > 0;
    Label6.Enabled := UserListBox.ItemIndex > 0;
    Label7.Enabled := UserListBox.ItemIndex > 0;
    Label8.Enabled := UserListBox.ItemIndex > 0;
    AdminUsersPerms.Enabled := UserListBox.ItemIndex > 0;
    PrintReportPerms.Enabled := UserListBox.ItemIndex > 0;
    AdminStockPerms.Enabled := UserListBox.ItemIndex > 0;
    AdminSalesPerms.Enabled := UserListBox.ItemIndex > 0;
    OtherPerms.Enabled := UserListBox.ItemIndex > 0;
  end;
end;

procedure TAdminUserFrm.FormDestroy(Sender: TObject);
begin
  while UserListBox.Items.Count > 0 do
  begin
    DeleteUser(0);
  end;
  FDeletedUsers.Free;
end;

procedure TAdminUserFrm.AddUser(Id: Integer);
var
  User: TUser;
begin
  User := TUser.Create(Id);
  UserListBox.Items.AddObject(User.UserName, User);
end;

procedure TAdminUserFrm.SetUserNameBtnClick(Sender: TObject);
begin
  if UserListBox.Items.IndexOf(UserNameEdt.Text) >= 0 then
    ErrorDlg('Ya existe un usuario con nombre %s', [UserNameEdt.Text])
  else begin
    UserListBox.Items[UserListBox.ItemIndex] := UserNameEdt.Text;
    SelectedUser.UserName := UserNameEdt.Text;
    UserNameEdtChange(UserNameEdt);
  end;
end;

procedure TAdminUserFrm.SetPassBtnClick(Sender: TObject);
var
  User: TUser;
  NewPass: string;
begin
  User := SelectedUser;
  if ChangePasswordDialog(User.UserName, '', NewPass) then
    User.Password := NewPass;
end;

function TAdminUserFrm.SelectedUser: TUser;
begin
  Result := nil;
  if UserListBox.ItemIndex >= 0 then
    Result := TUser(UserListBox.Items.Objects[UserListBox.ItemIndex])
end;

procedure TAdminUserFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  C: Integer;
  User: TUser;
  NewPass: string;
begin
  if ModalResult = mrOk then
  begin
    if MultiUserAvalChk.Checked then
    begin
      User := TUser(UserListBox.Items.Objects[0]);
      if User.Password = '' then
      begin
        ErrorDlg('Debe especificar una contraseña para el usuario Admin');
        if ChangePasswordDialog(User.UserName, '', NewPass) then
          User.Password := NewPass;
        Abort;
      end;

      with TZReadOnlyQuery.Create(Self) do
      try
        Connection := Modulo.DBConnection;
        for C := 0 to FDeletedUsers.Count - 1 do
        begin
          Close;
          SQL.Text := Format('DELETE FROM Users WHERE Name like ''%s''', [FDeletedUsers[C]]);
          ExecSQL;
        end;
      finally
        Free;
      end;
      for C := 0 to UserListBox.Items.Count - 1 do
        TUser(UserListBox.Items.Objects[C]).PostChanges;
      FreeAndNil(Users.UserList);
    end;
    ServerMainForm.Config.WriteBool('Config', 'EnableUsersSystem',
      MultiUserAvalChk.Checked);
  end;
end;

procedure TAdminUserFrm.AdminUsersPermsClickCheck(Sender: TObject);
begin
  with SelectedUser do
  begin
    CanCreateUsers := AdminUsersPerms.Checked[0];
    CanDeleteUsers := AdminUsersPerms.Checked[1];
    CanModifyUsers := AdminUsersPerms.Checked[2];
  end;
end;

procedure TAdminUserFrm.PrintReportPermsClickCheck(Sender: TObject);
begin
  with SelectedUser do
  begin
    CanPrintByMachinesReport := PrintReportPerms.Checked[0];
    CanPrintByHourReport := PrintReportPerms.Checked[1];
    CanPrintByDayReport := PrintReportPerms.Checked[2];
    CanPrintByMonthReport := PrintReportPerms.Checked[3];
    CanPrintByYearReport := PrintReportPerms.Checked[4];
    CanEditReportOptions := PrintReportPerms.Checked[5];
  end;
end;

procedure TAdminUserFrm.AdminStockPermsClickCheck(Sender: TObject);
begin
  with SelectedUser do
  begin
    CanEditStock := AdminStockPerms.Checked[0];
    CanAddToStock := AdminStockPerms.Checked[1];
    CanDeleteFromStock := AdminStockPerms.Checked[2];
    CanSetStockId := AdminStockPerms.Checked[3];
    CanSetStockDesc := AdminStockPerms.Checked[4];
    CanSetExists := AdminStockPerms.Checked[5];
    CanSetPrecio{¿?} := AdminStockPerms.Checked[6];
    CanEditOthersStock := AdminStockPerms.Checked[7];
  end;
end;

procedure TAdminUserFrm.AdminSalesPermsClickCheck(Sender: TObject);
begin
  with SelectedUser do
  begin
    CanDeleteFromVentas{¿?} := AdminSalesPerms.Checked[0];
    CanSetVentasCantidad{¿?} := AdminSalesPerms.Checked[1];
    CansetVentasPrecio{¿?} := AdminSalesPerms.Checked[2];
    CanDeleteFromPrints := AdminSalesPerms.Checked[3];
    CanSetPrintCopies := AdminSalesPerms.Checked[4];
    CanSetPrintPages := AdminSalesPerms.Checked[5];
  end;
end;

procedure TAdminUserFrm.OtherPermsClickCheck(Sender: TObject);
begin
  with SelectedUser do
  begin
    CanEditProgramOptions := OtherPerms.Checked[0];
    CanUseRemoteDesktop := OtherPerms.Checked[1];
    CanTakeClientScreenshots := OtherPerms.Checked[2];
    CanSendFiles := OtherPerms.Checked[3];
    CanFreezyScreen := OtherPerms.Checked[4];
    CanOpenCaja := OtherPerms.Checked[5];
    CanCloseCaja := OtherPerms.Checked[6];
    CanQueryCaja := OtherPerms.Checked[7];
    CanQueryEgresos  := OtherPerms.Checked[8];
    CanCloseCajaGeneral  := OtherPerms.Checked[9];
  end;
end;

procedure TAdminUserFrm.UserNameEdtChange(Sender: TObject);
begin
  SetUserNameBtn.Enabled := (UserNameEdt.Text <> '') and
    (UserNameEdt.Text <> SelectedUser.UserName);
end;

procedure TAdminUserFrm.MultiUserAvalChkClick(Sender: TObject);
begin
  UserListBox.Enabled := MultiUserAvalChk.Checked;
  if UserListBox.Enabled then
    UserListBoxClick(UserListBox)
  else begin
    SetPassBtn.Enabled  := False;
    SetUserNameBtn.Enabled := False;
    SetCompleteNameBtn.Enabled := False;
    UserNameEdt.Enabled := False;
    Label1.Enabled := False;
    Label2.Enabled := False;
    Label3.Enabled := False;
    Label4.Enabled := False;
    Label5.Enabled := False;
    Label6.Enabled := False;
    Label7.Enabled := False;
    AdminUsersPerms.Enabled := False;
    PrintReportPerms.Enabled := False;
    AdminStockPerms.Enabled := False;
    AdminSalesPerms.Enabled := False;
    OtherPerms.Enabled := False;
  end;
  InsertBtn.Enabled := MultiUserAvalChk.Checked;
  DelBtn.Enabled := MultiUserAvalChk.Checked;
end;

procedure TAdminUserFrm.CompleteNameEdtChange(Sender: TObject);
begin
  SetCompleteNameBtn.Enabled := (CompleteNameEdt.Text <> '') and
    (CompleteNameEdt.Text <> SelectedUser.RealName);
end;

procedure TAdminUserFrm.SetCompleteNameBtnClick(Sender: TObject);
begin
  SelectedUser.RealName := CompleteNameEdt.Text;
  CompleteNameEdtChange(CompleteNameEdt);
end;

end.
