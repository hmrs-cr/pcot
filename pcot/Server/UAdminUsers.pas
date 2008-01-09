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
    procedure UserNameEdtChange(Sender: TObject);
    procedure MultiUserAvalChkClick(Sender: TObject);
    procedure CompleteNameEdtChange(Sender: TObject);
    procedure SetCompleteNameBtnClick(Sender: TObject);
  private
    CanCreateUsersIdx: Integer;
    CanDeleteUsersIdx: Integer;
    CanModifyUsersIdx: Integer;

    // Permisos de reportes
    CanPrintByMachinesReportIdx: Integer;
    CanPrintByHourReportIdx: Integer;
    CanPrintByDayReportIdx: Integer;
    CanPrintByMonthReportIdx: Integer;
    CanPrintByYearReportIdx: Integer;
    CanEditReportOptionsIdx: Integer;

    // Permisos de inventarios
    {CanEditStockIdx: Integer;
    CanAddToStockIdx: Integer;
    CanDeleteFromStockIdx: Integer;
    CanSetStockIdIdx: Integer;
    CanSetStockDescIdx: Integer;
    CanSetExistsIdx: Integer;
    CanSetPrecioIdx: Integer;
    CanEditOthersStockIdx: Integer; }

    // Permisos de ventas
    CanDeleteFromVentasIdx: Integer;
    {CanSetVentasCantidadIdx: Integer;
    CansetVentasPrecioIdx: Integer;}
    CanDeleteFromPrintsIdx: Integer;
    CanSetPrintCopiesIdx: Integer;
    CanSetPrintPagesIdx: Integer;

    // Otros Permisos
    CanEditProgramOptionsIdx: Integer;
    CanUseRemoteDesktopIdx: Integer;
    CanUseFTPIdx: Integer;
    CanTakeClientScreenshotsIdx: Integer;
    CanSendFilesIdx: Integer;
    CanFreezyScreenIdx: Integer;
    CanPauseClientIdx: Integer;
    CanAnulTimeIdx: Integer;
    CanChatIdx: Integer;
    CanSendMsgsIdx: Integer;
    {CanOpenCajaIdx: Integer;
    CanCloseCajaIdx: Integer;
    CanQueryCajaIdx: Integer;
    CanQueryEgresosIdx: Integer;
    CanCloseCajaGeneralIdx: Integer;}
    CanQueryFacsIdx: Integer;
    CanQueryFacsOthersIdx: Integer;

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

  function AddPermsCheckListCheckItem(const AText: string;
    AEnabled: Boolean = True): Integer;
  begin
    Result := PermsCheckListBox.Items.Add(AText);
    PermsCheckListBox.ItemEnabled[Result] := AEnabled;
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
  CanCreateUsersIdx := AddPermsCheckListCheckItem('Crear usuarios');
  CanDeleteUsersIdx := AddPermsCheckListCheckItem('Eliminar usuarios');
  CanModifyUsersIdx := AddPermsCheckListCheckItem('Editar información de usuarios');

  AddPermsCheckListHeader('Permisos para imprimir reportes:');
  CanPrintByMachinesReportIdx := AddPermsCheckListCheckItem('Imprimir reporte por máquina');
  CanPrintByHourReportIdx := AddPermsCheckListCheckItem('Imprimir reporte por horas');
  CanPrintByDayReportIdx := AddPermsCheckListCheckItem('Imprimir reporte diario');
  CanPrintByMonthReportIdx := AddPermsCheckListCheckItem('Imprimir reporte por mes');
  CanPrintByYearReportIdx := AddPermsCheckListCheckItem('Imprimir reporte por año');
  CanEditReportOptionsIdx := AddPermsCheckListCheckItem('Modificar opciones de reportes');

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
  CanDeleteFromVentasIdx := AddPermsCheckListCheckItem('Eliminar ventas');
  //AddPermsCheckListCheckItem('Modificar cantidad de artículos', False);
  //AddPermsCheckListCheckItem('Modificar precio de artículos', False);
  CanDeleteFromPrintsIdx := AddPermsCheckListCheckItem('Eliminar impresiones');
  CanSetPrintCopiesIdx := AddPermsCheckListCheckItem('Modificar cantidad de copias de impresiones');
  CanSetPrintPagesIdx := AddPermsCheckListCheckItem('Modificar cantidad de paginas de impresion');

  AddPermsCheckListHeader('Otros permisos');
  CanEditProgramOptionsIdx := AddPermsCheckListCheckItem('Cambiar configuración del programa');
  CanUseRemoteDesktopIdx := AddPermsCheckListCheckItem('Usar escritorio remoto');
  CanUseFTPIdx := AddPermsCheckListCheckItem('Usar el administrador de archivos remoto (FTP)');
  CanTakeClientScreenshotsIdx := AddPermsCheckListCheckItem('Tomar instantanea de pantalla');
  CanSendFilesIdx := AddPermsCheckListCheckItem('Enviar archivos a clientes');
  CanFreezyScreenIdx := AddPermsCheckListCheckItem('Congelar pantalla de cliente');
  CanPauseClientIdx := AddPermsCheckListCheckItem('Pausar el tiempo de uso');
  CanAnulTimeIdx := AddPermsCheckListCheckItem('Anular tiempo de uso');
  CanChatIdx := AddPermsCheckListCheckItem('Iniciar chat con clientes');
  CanSendMsgsIdx := AddPermsCheckListCheckItem('Enviar mensajes a clientes');
  CanQueryFacsIdx := AddPermsCheckListCheckItem('Consultar facturas');
  CanQueryFacsOthersIdx := AddPermsCheckListCheckItem('Consultar facturas de otros cajeros');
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

  procedure SetItemChecked(ItemIdx: Integer; ItemChecked: Boolean);
  begin
   if ItemIdx > 0 then
     PermsCheckListBox.Checked[ItemIdx] := ItemChecked;
  end;

begin
  UserNameEdt.Text := User.UserName;
  CompleteNameEdt.Text := SelectedUser.RealName;
   SetItemChecked(CanCreateUsersIdx, User.CanCreateUsers);
   SetItemChecked(CanDeleteUsersIdx, User.CanDeleteUsers);
   SetItemChecked(CanModifyUsersIdx, User.CanModifyUsers);

   SetItemChecked(CanPrintByMachinesReportIdx, User.CanPrintByMachinesReport);
   SetItemChecked(CanPrintByHourReportIdx, User.CanPrintByHourReport);
   SetItemChecked(CanPrintByDayReportIdx, User.CanPrintByDayReport);
   SetItemChecked(CanPrintByMonthReportIdx, User.CanPrintByMonthReport);
   SetItemChecked(CanPrintByYearReportIdx, User.CanPrintByYearReport);
   SetItemChecked(CanEditReportOptionsIdx, User.CanEditReportOptions);

  { SetItemChecked(CanEditStockIdx, User.CanEditStock);
   SetItemChecked(CanAddToStockIdx, User.CanAddToStock);
   SetItemChecked(CanDeleteFromStockIdx, User.CanDeleteFromStock);
   SetItemChecked(CanSetStockIdIdx, User.CanSetStockId);
   SetItemChecked(CanSetStockDescIdx, User.CanSetStockDesc);
   SetItemChecked(CanSetExistsIdx, User.CanSetExists);
   SetItemChecked(CanSetPrecioIdx, User.CanSetPrecio{¿?);
   SetItemChecked(CanEditOthersStockIdx, User.CanEditOthersStock);}

   SetItemChecked(CanDeleteFromVentasIdx, User.CanDeleteFromVentas{¿?});
  { SetItemChecked(CanSetVentasCantidadIdx, User.CanSetVentasCantidad{¿?);
   SetItemChecked(CansetVentasPrecioIdx, User.CansetVentasPrecio{¿?}
   SetItemChecked(CanDeleteFromPrintsIdx, User.CanDeleteFromPrints);
   SetItemChecked(CanSetPrintCopiesIdx, User.CanSetPrintCopies);
   SetItemChecked(CanSetPrintPagesIdx, User.CanSetPrintPages);

   SetItemChecked(CanEditProgramOptionsIdx, User.CanEditProgramOptions);
   SetItemChecked(CanUseRemoteDesktopIdx, User.CanUseRemoteDesktop);
   SetItemChecked(CanUseFTPIdx, User.CanUseFTP);
   SetItemChecked(CanTakeClientScreenshotsIdx, User.CanTakeClientScreenshots);
   SetItemChecked(CanSendFilesIdx, User.CanSendFiles);
   SetItemChecked(CanFreezyScreenIdx, User.CanFreezyScreen);
   SetItemChecked(CanPauseClientIdx, User.CanPauseClient);
   SetItemChecked(CanAnulTimeIdx, User.CanAnulTime);
   SetItemChecked(CanChatIdx, User.CanChat);
   SetItemChecked(CanSendMsgsIdx, User.CanSendMsgs);
  { SetItemChecked(CanOpenCajaIdx, User.CanOpenCaja);
   SetItemChecked(CanCloseCajaIdx, User.CanCloseCaja);
   SetItemChecked(CanQueryCajaIdx, User.CanQueryCaja);
   SetItemChecked(CanQueryEgresosIdx, User.CanQueryEgresos);
   SetItemChecked(CanCloseCajaGeneralIdx, User.CanCloseCajaGeneral);}
   SetItemChecked(CanQueryFacsIdx, User.CanQueryFacs);
   SetItemChecked(CanQueryFacsOthersIdx, User.CanQueryFacsOthers);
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
    Label8.Enabled := Label1.Enabled;
    Label2.Enabled := True;
    PermsCheckListBox.Enabled := UserListBox.ItemIndex > 0;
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
    CanCreateUsers := PermsCheckListBox.Checked[CanCreateUsersIdx];
    CanDeleteUsers := PermsCheckListBox.Checked[CanDeleteUsersIdx];
    CanModifyUsers := PermsCheckListBox.Checked[CanModifyUsersIdx];

    CanPrintByMachinesReport := PermsCheckListBox.Checked[CanModifyUsersIdx];
    CanPrintByHourReport := PermsCheckListBox.Checked[CanPrintByHourReportIdx];
    CanPrintByDayReport := PermsCheckListBox.Checked[CanPrintByDayReportIdx];
    CanPrintByMonthReport := PermsCheckListBox.Checked[CanPrintByMonthReportIdx];
    CanPrintByYearReport := PermsCheckListBox.Checked[CanPrintByYearReportIdx];
    CanEditReportOptions := PermsCheckListBox.Checked[CanEditReportOptionsIdx];

    {CanEditStock := PermsCheckListBox.Checked[0Idx];
    CanAddToStock := PermsCheckListBox.Checked[1Idx];
    CanDeleteFromStock := PermsCheckListBox.Checked[2Idx];
    CanSetStockId := PermsCheckListBox.Checked[3Idx];
    CanSetStockDesc := PermsCheckListBox.Checked[4Idx];
    CanSetExists := PermsCheckListBox.Checked[5Idx];
    CanSetPrecio{¿? := PermsCheckListBox.Checked[6Idx];
    CanEditOthersStock := PermsCheckListBox.Checked[7Idx];}

    CanDeleteFromVentas{¿?} := PermsCheckListBox.Checked[CanDeleteFromVentasIdx];
    {CanSetVentasCantidad{¿? := PermsCheckListBox.Checked[1Idx];
    CansetVentasPrecio{¿? := PermsCheckListBox.Checked[2Idx];}
    CanDeleteFromPrints := PermsCheckListBox.Checked[CanDeleteFromPrintsIdx];
    CanSetPrintCopies := PermsCheckListBox.Checked[CanSetPrintCopiesIdx];
    CanSetPrintPages := PermsCheckListBox.Checked[CanSetPrintPagesIdx];

    CanEditProgramOptions := PermsCheckListBox.Checked[CanEditProgramOptionsIdx];
    CanUseRemoteDesktop := PermsCheckListBox.Checked[CanUseRemoteDesktopIdx];
    CanUseFTP := PermsCheckListBox.Checked[CanUseFTPIdx];
    CanTakeClientScreenshots := PermsCheckListBox.Checked[CanTakeClientScreenshotsIdx];
    CanSendFiles := PermsCheckListBox.Checked[CanSendFilesIdx];
    CanFreezyScreen := PermsCheckListBox.Checked[CanFreezyScreenIdx];
    CanPauseClient := PermsCheckListBox.Checked[CanPauseClientIdx];
    CanAnulTime := PermsCheckListBox.Checked[CanAnulTimeIdx];
    CanChat :=  PermsCheckListBox.Checked[CanChatIdx];
    CanSendMsgs := PermsCheckListBox.Checked[CanSendMsgsIdx];
    {CanOpenCaja := PermsCheckListBox.Checked[CanOpenCajaIdx];
    CsanCloseCaja := PermsCheckListBox.Checked[CanCloseCajaIdx];
    CanQueryCaja := PermsCheckListBox.Checked[CanQueryCajaIdx];
    CanQueryEgresos  := PermsCheckListBox.Checked[CanQueryEgresosIdx];
    CanCloseCajaGeneral := PermsCheckListBox.Checked[CanCloseCajaGeneralIdx];}
    CanQueryFacs := PermsCheckListBox.Checked[CanQueryFacsIdx];
    CanQueryFacsOthers := PermsCheckListBox.Checked[CanQueryFacsOthersIdx];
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
    PermsCheckListBox.Enabled := False;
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
