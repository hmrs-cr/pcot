unit UAdminUsers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Menus, Buttons, CheckLst, Users;

type
  TAdminUserFrm = class(TForm)
    GroupBox1: TGroupBox;
    UserListBox: TListBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    UserNameEdt: TEdit;
    SerUserNameBtn: TButton;
    Label2: TLabel;
    SerPassBtn: TButton;
    GroupBox3: TGroupBox;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    PopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    AdminUsersPerms: TCheckListBox;
    OtherPerms: TCheckListBox;
    AdminSalesPerms: TCheckListBox;
    AdminStockPerms: TCheckListBox;
    PrintReportPerms: TCheckListBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DelBtn: TSpeedButton;
    InsertBtn: TSpeedButton;
    Label7: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure InsertBtnClick(Sender: TObject);
    procedure DelBtnClick(Sender: TObject);
    procedure UserListBoxClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SerUserNameBtnClick(Sender: TObject);
    procedure SerPassBtnClick(Sender: TObject);
  private
    procedure CreateNewUser(const AUserName, APassword: string);
    procedure DeleteUser(Index: Integer);
    procedure LoadUserData(User: TUser);
    procedure AddUser(Id: Integer);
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
begin
  ServerMainForm.ImageList1.GetBitmap(Agregar1.ImageIndex, InsertBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(Eliminar1.ImageIndex, DelBtn.Glyph);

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
end;

procedure TAdminUserFrm.InsertBtnClick(Sender: TObject);
var
  UName, UPass: string;
begin
  if GetNewUserData(UName, UPass) then
    CreateNewUser(UName, UPass);
end;

procedure TAdminUserFrm.DelBtnClick(Sender: TObject);
begin
  if (UserListBox.ItemIndex >= 1) {and } then 
    DeleteUser(UserListBox.ItemIndex);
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
  AdminUsersPerms.Checked[0] := User.CanCreateUsers;
  AdminUsersPerms.Checked[1] := User.CanDeleteUsers;
  AdminUsersPerms.Checked[2] := User.CanModifyUsers;

  PrintReportPerms.Checked[0] := User.CanPrintByMachinesReport;
  PrintReportPerms.Checked[1] := User.CanPrintByHourReport;
  PrintReportPerms.Checked[2] := User.CanPrintByDayReport;
  PrintReportPerms.Checked[3] := User.CanPrintByMonthReport;
  PrintReportPerms.Checked[4] := User.CanPrintByYearReport;
  PrintReportPerms.Checked[5] := User.CanEditReportOptions;

  AdminStockPerms.Checked[0] := User.CanEditStock;
  AdminStockPerms.Checked[1] := User.CanAddToStock;
  AdminStockPerms.Checked[2] := User.CanDeleteFromStock;
  AdminStockPerms.Checked[3] := User.CanSetStockId;
  AdminStockPerms.Checked[4] := User.CanSetStockDesc;
  AdminStockPerms.Checked[5] := User.CanSetExists;
  AdminStockPerms.Checked[6] := User.CanSetPrecio{¿?};

  AdminSalesPerms.Checked[0] := User.CanDeleteFromVentas{¿?};
  AdminSalesPerms.Checked[1] := User.CanSetVentasCantidad{¿?};
  AdminSalesPerms.Checked[2] := User.CansetVentasPrecio{¿?};
  AdminSalesPerms.Checked[3] := User.CanDeleteFromPrints;
  AdminSalesPerms.Checked[4] := User.CanSetPrintCopies;
  AdminSalesPerms.Checked[5] := User.CanSetPrintPages;

  OtherPerms.Checked[0] := User.CanEditProgramOptions;
  OtherPerms.Checked[1] := User.CanUseRemoteDesktop;
  OtherPerms.Checked[2] := User.CanTakeClientScreenshots;
  OtherPerms.Checked[3] := User.CanSendFiles;
  OtherPerms.Checked[4] := User.CanFreezyScreen; 
end;

procedure TAdminUserFrm.UserListBoxClick(Sender: TObject);
begin
  if UserListBox.ItemIndex >= 0 then
  begin
    LoadUserData(TUser(UserListBox.Items.Objects[UserListBox.ItemIndex]));
    SerPassBtn.Enabled  := True;
    SerUserNameBtn.Enabled := True;
    UserNameEdt.Enabled := True;
    Label1.Enabled := True;
    Label2.Enabled := True;
    Label3.Enabled := True;
    Label4.Enabled := True;
    Label5.Enabled := True;
    Label6.Enabled := True;
    Label7.Enabled := True;
    AdminUsersPerms.Enabled := True;
    PrintReportPerms.Enabled := True;
    AdminStockPerms.Enabled := True;
    AdminSalesPerms.Enabled := True;
    OtherPerms.Enabled := True;
  end;
end;

procedure TAdminUserFrm.FormDestroy(Sender: TObject);
begin
  while UserListBox.Items.Count > 0 do
  begin
    if ModalResult = mrOk then
      TUser(UserListBox.Items.Objects[0]).PostChanges;
    DeleteUser(0);
  end;
end;

procedure TAdminUserFrm.AddUser(Id: Integer);
var
  User: TUser;
begin
  User := TUser.Create(Id);
  UserListBox.Items.AddObject(User.UserName, User);
end;

procedure TAdminUserFrm.SerUserNameBtnClick(Sender: TObject);
begin
  if UserListBox.Items.IndexOf(UserNameEdt.Text) >= 0 then
    ErrorDlg('Ya existe un usuario con nombre %s', [UserNameEdt.Text])
  else begin
    UserListBox.Items[UserListBox.ItemIndex] := UserNameEdt.Text;
    TUser(UserListBox.Items.Objects[UserListBox.ItemIndex]).UserName := UserNameEdt.Text;
  end;
end;

procedure TAdminUserFrm.SerPassBtnClick(Sender: TObject);
var
  User: TUser;
  NewPass: string;
begin
  User := TUser(UserListBox.Items.Objects[UserListBox.ItemIndex]);
  if ChangePasswordDialog(User.UserName, User.Password, NewPass) then
    User.Password := NewPass;
end;

end.
