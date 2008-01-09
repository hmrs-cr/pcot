unit Users;

interface
uses
  SysUtils, Classes, IniFiles;


type
  TUser = class(TObject)
  private

  public
    Id: Integer;
    UserName: string;
    Password: string;
    RealName: string;
    //LastLog: TDateTime;

    // Permisos de usuarios
    CanCreateUsers: Boolean;
    CanDeleteUsers: Boolean;
    CanModifyUsers: Boolean;

    // Permisos de reportes
    CanPrintByMachinesReport: Boolean;
    CanPrintByHourReport: Boolean;
    CanPrintByDayReport: Boolean;
    CanPrintByMonthReport: Boolean;
    CanPrintByYearReport: Boolean;
    CanEditReportOptions: Boolean;

    // Permisos de inventarios
    CanEditStock: Boolean;
    CanAddToStock: Boolean;
    CanDeleteFromStock: Boolean;
    CanSetStockId: Boolean;
    CanSetStockDesc: Boolean;
    CanSetExists: Boolean;
    CanSetPrecio{¿?}: Boolean;
    CanEditOthersStock: Boolean;

    // Permisos de ventas
    CanDeleteFromVentas{¿?}: Boolean;
    CanSetVentasCantidad{¿?}: Boolean;
    CansetVentasPrecio{¿?}: Boolean;
    CanDeleteFromPrints: Boolean;
    CanSetPrintCopies: Boolean;
    CanSetPrintPages: Boolean;

    // Otros Permisos
    CanEditProgramOptions: Boolean;
    CanUseRemoteDesktop: Boolean;
    CanUseFTP: Boolean;
    CanTakeClientScreenshots: Boolean;
    CanSendFiles: Boolean;
    CanFreezyScreen: Boolean;
    CanPauseClient: Boolean;
    CanAnulTime: Boolean;
    CanChat: Boolean;
    CanSendMsgs: Boolean;
    CanOpenCaja: Boolean;
    CanCloseCaja: Boolean;
    CanQueryCaja: Boolean;
    CanQueryEgresos: Boolean;
    CanCloseCajaGeneral: Boolean;
    CanQueryFacs: Boolean;
    CanQueryFacsOthers: Boolean;

    procedure ReadUserPerms(const AText: string);
    procedure GrantAllPerms;
    procedure WriteUserPerms(var AText: string);
    procedure PostChanges;
    constructor Create(AId: Integer);
    procedure LoadUserData;
  end;

const
  sRootUserName = 'Admin';
  sDefaultRootPass = '';
  RootUserId = 1;
var
  UserList: TStrings;

function GetUser(const AUSerName, APass: string): TUser;
function GetUserList(Reload: Boolean = False): TStrings;
function CreateNewUser(const AUserName, APass: string): TUser;
procedure CheckOptionTrue(User: TUser; Option: Boolean);
function GetUserName(UId: Integer): string;
function GetUID(const UserName: string): Integer;
function UID2ListIndex(List: TStrings; UID: Integer): Integer;
function GetFullUserName(Id: Integer): string;
function UserExists(const UserName: string): Boolean;
implementation
uses
  UModulo, ZAbstractRODataset, ZDataset, Utils, VisualUtils, DB;

function UserExists(const UserName: string): Boolean;
begin
  Result := (Trim(UserName) <> '') and (GetUserList.IndexOf(UserName) >= 0);
end;

function GetUID(const UserName: string): Integer;
var
  C: Integer;
begin
  GetUserList;
  for C := 0 to UserList.Count - 1 do
    if SameText(UserList[C], UserName) then
    begin
      Result := Integer(UserList.Objects[C]);
      Exit;
    end;
  Result := -1;
end;

function GetFullUserName(Id: Integer): string;
begin
 Result := 'N/A';
 with TZReadOnlyQuery.Create(nil) do
 try
   Connection := Modulo.DBConnection;
   SQL.Text := Format('SELECT Name, CompleteName FROM Users WHERE Id = %d', [Id]);
   Open;
   if RecordCount > 0 then
   begin
     Result := FieldByName('CompleteName').AsString;
     if Result = '' then
       Result := FieldByName('Name').AsString;
   end;
 finally
   Free;
 end;
end;

function UID2ListIndex(List: TStrings; UID: Integer): Integer;
var
  C: Integer;
begin
  for C := 0 to List.Count - 1 do
    if UID = Integer(List.Objects[C]) then
    begin
      Result := C;
      Exit;
    end;
  Result := -1;
end;

function GetUserName(UId: Integer): string;
var
  C: Integer;
begin
  GetUserList;
  for C := 0 to UserList.Count - 1 do
    if UId = Integer(UserList.Objects[C]) then
    begin
      Result := UserList[C];
      Exit;
    end;
  Result := '';
end;

function GetUserList(Reload: Boolean = False): TStrings;
begin
  if Reload then
    FreeAndnil(UserList);
  if UserList = nil then
  begin
    UserList := TStringList.Create;
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT Id, Name FROM Users ORDER BY Name';
      Open;
      while not Eof do
      begin
        UserList.AddObject(FieldByName('Name').AsString, TObject(FieldByName('Id').AsInteger));
        Next;
      end;
    finally
      Free;
    end;
  end;
  Result := UserList;
end;

procedure CheckOptionTrue(User: TUser; Option: Boolean);
begin
  if not Option then
  begin
    { TODO: Mostrar nombre del usuario }
    ErrorDlg('%s no está autorizado para realizar esta acción',
      [User.UserName]);
    Abort;
  end;
end;

function CreateNewUser(const AUserName, APass: string): TUser;
begin
  Result := TUser.Create(-1);
  Result.UserName := AUserName;
  Result.Password := MD5OfString(APass);
end;

function GetUser(const AUSerName, APass: string): TUser;
begin
  Result := nil;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;

    // Primeros vemos si hay usuarios o no usuarios configurados
    SQL.Text := 'SELECT Count(*) AS Total FROM Users';
    Open;
    if FieldByName('Total').AsInteger = 1 then
    begin
      Close;
      SQL.Text := 'SELECT Name, Pass FROM USERS';
      Open;
      if SameText(FieldByName('Name').AsString, 'Admin') and (FieldByName('Pass').AsString = '') then
      begin
        // Si no hay usuarios configurados pues retornamos el superusuario
        // o usuario root
        Result := TUser.Create(RootUserId);
        Exit;
      end;
    end;


    Close;
    SQL.Text := Format('SELECT Id FROM Users WHERE (Name like ''%s'') AND ' +
      '(Pass = ''%s'')', [AUserName, MD5OfString(APass)]);
    Open;
    if RecordCount > 0 then
      Result := TUser.Create(FieldByName('Id').AsInteger);
  finally
    Free;
  end;
end;

{ TUser }

constructor TUser.Create(AId: Integer);
begin
  Id := AId;
  LoadUserData;
end;

procedure TUser.GrantAllPerms;
begin
  CanCreateUsers := True;
  CanDeleteUsers := True;
  CanModifyUsers := True;

  CanPrintByMachinesReport := True;
  CanPrintByHourReport := True;
  CanPrintByDayReport := True;
  CanPrintByMonthReport := True;
  CanPrintByYearReport := True;
  CanEditReportOptions := True;

  CanEditStock := True;
  CanAddToStock := True;
  CanDeleteFromStock := True;
  CanSetStockId := True;
  CanSetStockDesc := True;
  CanSetExists := True;
  CanSetPrecio{¿?} := True;
  CanEditOthersStock := True;

  CanDeleteFromVentas{¿?} := True;
  CanSetVentasCantidad{¿?} := True;
  CansetVentasPrecio{¿?} := True;
  CanDeleteFromPrints := True;
  CanSetPrintCopies := True;
  CanSetPrintPages := True;

  CanEditProgramOptions := True;
  CanUseRemoteDesktop := True;
  CanUseFTP := True;
  CanTakeClientScreenshots := True;
  CanSendFiles := True;
  CanFreezyScreen := True;
  CanPauseClient := True;
  CanAnulTime := True;
  CanChat := True;
  CanSendMsgs := True;
  CanOpenCaja :=  True;
  CanCloseCaja := True;
  CanQueryCaja := True;
  CanQueryEgresos := True;
  CanCloseCajaGeneral := True;
  CanQueryFacs := True;
  CanQueryFacsOthers := True;
end;

procedure TUser.LoadUserData;
begin
  if Id >= RootUserId then
    with TZQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT * FROM Users WHERE ' +
        Format('Id = %d', [Id]);
      Open;
      if RecordCount > 0 then
      begin
        UserName := FieldByName('Name').AsString;
        Password := FieldByName('Pass').AsString;
        RealName := FieldByName('CompleteName').AsString;
        if Id = RootUserId then
          GrantAllPerms
        else
          ReadUserPerms(FieldByName('Perms').AsString);
        Edit;
        FieldByName('LastLog').AsDateTime := Now;
        Post;
      end else
      begin
        UserName := sRootUserName;
        ReadUserPerms('');
      end;
    finally
      Free;
    end
  else
    ReadUserPerms('');
end;

procedure TUser.PostChanges;
var
  PermText: string;
begin
  WriteUserPerms(PermText);
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Name, Pass, Perms, CompleteName FROM Users WHERE ' +
      Format('Id = %d', [Id]);
    Open;

    if (Id = -1) and (RecordCount > 0) then
      raise Exception.Create(Format('Ya existe un usuario con el nombre %s', [UserName]));

    if RecordCount > 0 then
      Edit
    else
      Append;
    FieldByName('Name').AsString := UserName;
    FieldByName('Pass').AsString := Password;
    FieldByName('Perms').AsString := PermText;
    FieldByName('CompleteName').AsString := RealName;
    Post;
  finally
    Free;
  end;
end;

procedure TUser.ReadUserPerms(const AText: string);
var
  Strings: TStrings;
begin
  with TMemIniFile.Create('') do
  try
    Strings := TStringList.Create;
    try
      Strings.Text := AText;
      SetStrings(Strings);
    finally
      Strings.Free;
    end;

    CanCreateUsers := ReadBool('UserPerms', 'CanCreateUsers', False);
    CanDeleteUsers := ReadBool('UserPerms', 'CanDeleteUsers', False);
    CanModifyUsers := ReadBool('UserPerms', 'CanModifyUsers', False);

    CanPrintByMachinesReport := ReadBool('UserPerms', 'CanPrintByMachinesReport', True);
    CanPrintByHourReport := ReadBool('UserPerms', 'CanPrintByHourReport', True);
    CanPrintByDayReport := ReadBool('UserPerms', 'CanPrintByDayReport', True);
    CanPrintByMonthReport := ReadBool('UserPerms', 'CanPrintByMonthReport', True);
    CanPrintByYearReport := ReadBool('UserPerms', 'CanPrintByYearReport', True);
    CanEditReportOptions := ReadBool('UserPerms', 'CanEditReportOptions', True);

    CanEditStock := ReadBool('UserPerms', 'CanEditStock', False);
    CanAddToStock := ReadBool('UserPerms', 'CanAddToStock', False);
    CanDeleteFromStock := ReadBool('UserPerms', 'CanDeleteFromStock', False);
    CanSetStockId := ReadBool('UserPerms', 'CanSetStockId', False);
    CanSetStockDesc := ReadBool('UserPerms', 'CanSetStockDesc', False);
    CanSetExists := ReadBool('UserPerms', 'CanSetExists', False);
    CanSetPrecio{¿?} := ReadBool('UserPerms', 'CanSetPrecio', False);
    CanEditOthersStock := ReadBool('UserPerms', 'CanEditOthersStock', False);

    CanDeleteFromVentas{¿?} := ReadBool('UserPerms', 'CanDeleteFromVentas', True);
    CanSetVentasCantidad{¿?} := ReadBool('UserPerms', 'CanSetVentasCantidad', False);
    CansetVentasPrecio{¿?} := ReadBool('UserPerms', 'CansetVentasPrecio', False);
    CanDeleteFromPrints := ReadBool('UserPerms', 'CanDeleteFromPrints', True);
    CanSetPrintCopies := ReadBool('UserPerms', 'CanSetPrintCopies', False);
    CanSetPrintPages := ReadBool('UserPerms', 'CanSetPrintPages', False);

    CanEditProgramOptions := ReadBool('UserPerms', 'CanEditProgramOptions', False);
    CanUseRemoteDesktop := ReadBool('UserPerms', 'CanUseRemoteDesktop', True);
    CanUseFTP := ReadBool('UserPerms', 'CanUseFTP', True);
    CanTakeClientScreenshots := ReadBool('UserPerms', 'CanTakeClientScreenshots', True);
    CanSendFiles := ReadBool('UserPerms', 'CanSendFiles', True);
    CanFreezyScreen := ReadBool('UserPerms', 'CanFreezyScreen', True);
    CanPauseClient := ReadBool('UserPerms', 'CanPauseClient', True);
    CanAnulTime := ReadBool('UserPerms', 'CanAnulTime', True);
    CanChat := ReadBool('UserPerms', 'CanChat', True);
    CanSendMsgs := ReadBool('UserPerms', 'CanSendMsgs', True);
    CanOpenCaja :=  ReadBool('UserPerms', 'CanOpenCaja', False);
    CanCloseCaja := ReadBool('UserPerms', 'CanCloseCaja', False);
    CanQueryCaja := ReadBool('UserPerms', 'CanQueryCaja', True);;
    CanQueryEgresos := ReadBool('UserPerms', 'CanQueryEgresos', True);
    CanCloseCajaGeneral := ReadBool('UserPerms', 'CanCloseCajaGeneral', False);
    CanQueryFacs := ReadBool('UserPerms', 'CanQueryFacs', True);
    CanQueryFacsOthers := ReadBool('UserPerms', 'CanQueryFacsOthers', False);
  finally
    Free;
  end;
end;

procedure TUser.WriteUserPerms(var AText: string);
var
  Strings: TStrings;
begin
  with TMemIniFile.Create('') do
  try
    WriteBool('UserPerms', 'CanCreateUsers', CanCreateUsers);
    WriteBool('UserPerms', 'CanDeleteUsers', CanDeleteUsers);
    WriteBool('UserPerms', 'CanModifyUsers', CanModifyUsers);

    WriteBool('UserPerms', 'CanPrintByMachinesReport', CanPrintByMachinesReport);
    WriteBool('UserPerms', 'CanPrintByHourReport', CanPrintByHourReport);
    WriteBool('UserPerms', 'CanPrintByDayReport', CanPrintByDayReport);
    WriteBool('UserPerms', 'CanPrintByMonthReport', CanPrintByMonthReport);
    WriteBool('UserPerms', 'CanPrintByYearReport', CanPrintByYearReport);
    WriteBool('UserPerms', 'CanEditReportOptions', CanEditReportOptions);

    WriteBool('UserPerms', 'CanEditStock', CanEditStock);
    WriteBool('UserPerms', 'CanAddToStock', CanAddToStock);
    WriteBool('UserPerms', 'CanDeleteFromStock', CanDeleteFromStock);
    WriteBool('UserPerms', 'CanSetStockId', CanSetStockId);
    WriteBool('UserPerms', 'CanSetStockDesc', CanSetStockDesc);
    WriteBool('UserPerms', 'CanSetExists', CanSetExists);
    {¿?}WriteBool('UserPerms', 'CanSetPrecio', CanSetPrecio);
    WriteBool('UserPerms', 'CanEditOthersStock', CanEditOthersStock);

    {¿?}WriteBool('UserPerms', 'CanDeleteFromVentas', CanDeleteFromVentas);
    {¿?}WriteBool('UserPerms', 'CanSetVentasCantidad', CanSetVentasCantidad);
    {¿?}WriteBool('UserPerms', 'CansetVentasPrecio', CansetVentasPrecio);
    WriteBool('UserPerms', 'CanDeleteFromPrints', CanDeleteFromPrints);
    WriteBool('UserPerms', 'CanSetPrintCopies', CanSetPrintCopies);
    WriteBool('UserPerms', 'CanSetPrintPages', CanSetPrintPages);

    WriteBool('UserPerms', 'CanEditProgramOptions', CanEditProgramOptions);
    WriteBool('UserPerms', 'CanUseRemoteDesktop', CanUseRemoteDesktop);
    WriteBool('UserPerms', 'CanUseFTP', CanUseFTP);
    WriteBool('UserPerms', 'CanTakeClientScreenshots', CanTakeClientScreenshots);
    WriteBool('UserPerms', 'CanSendFiles', CanSendFiles);
    WriteBool('UserPerms', 'CanFreezyScreen', CanFreezyScreen);
    WriteBool('UserPerms', 'CanPauseClient', CanPauseClient);
    WriteBool('UserPerms', 'CanAnulTime', CanAnulTime);
    WriteBool('UserPerms', 'CanChat', CanChat);
    WriteBool('UserPerms', 'CanSendMsgs', CanSendMsgs);

    WriteBool('UserPerms', 'CanOpenCaja', CanOpenCaja);;
    WriteBool('UserPerms', 'CanCloseCaja', CanCloseCaja); ;
    WriteBool('UserPerms', 'CanQueryCaja', CanQueryCaja);;
    WriteBool('UserPerms', 'CanQueryEgresos', CanQueryEgresos);
    WriteBool('UserPerms', 'CanCloseCajaGeneral', CanCloseCajaGeneral);
    WriteBool('UserPerms', 'CanQueryFacs', CanQueryFacs);
    WriteBool('UserPerms', 'CanQueryFacsOthers', CanQueryFacsOthers);


    Strings := TStringList.Create;
    try
      GetStrings(Strings);
      AText := Strings.Text;
    finally
      Strings.Free;
    end;
  finally
    Free;
  end;
end;

end.
