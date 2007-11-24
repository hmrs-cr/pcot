unit Caja;

interface
uses
  SysUtils, Classes;

type
  TCajaReg = record
    CurrSymb: string;
    Monto: Double;
  end;

  TArrayOfTCajaReg = array of TCajaReg;

  TCajaStatus = (csClosed, csOpened);
  
  TCaja = class(TObject)
  private
    FId: Integer;
    FStatus: TCajaStatus;
    FUserName: string;
    FFecha: TDateTime;
    FHora: TDateTime;
    FMontos: TArrayOfTCajaReg;
  public
    property Id: Integer read FId;
    property Status: TCajaStatus read FStatus;
    property UserName: string read FUserName;
    property Fecha: TDateTime read FFecha;
    property Hora: TDateTime read FHora;
    property Montos: TArrayOfTCajaReg read FMontos;

    procedure Abrir(Montos: TArrayOfTCajaReg);
    procedure Cerrar(Montos: TArrayOfTCajaReg);
    procedure AbortIfOpen(S: string = '');
    procedure AbortIfClose(S: string = '');
    constructor Create;
  end;

 
implementation
uses
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, UModulo, IdStack,
  ServerMain, VisualUtils;

{ TCaja }

procedure TCaja.AbortIfClose(S: string = '');
begin
  if FStatus = csClosed then
  begin
    if S = '' then
      S := Format('La caja se encuentra cerrada por %s', [FUserName]);
    ErrorDlg(S);
    Abort;
  end;
end;

procedure TCaja.AbortIfOpen(S: string = '');
begin
  if FStatus = csOpened then
  begin
    if S = '' then
      S := Format('La caja se encuentra abierta por %s', [FUserName]);
    ErrorDlg(S);
    Abort;
  end;
end;

procedure TCaja.Abrir(Montos: TArrayOfTCajaReg);
var
  C: Integer;
begin
  AbortIfOpen;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('INSERT INTO CajaMov VALUES(NULL, ''%s'', ''%s'', %d, ''%s'', ''Open'')',
      [Date2SQLDate(Date), Time2SQLTime(Time), ServerMainForm.CurrentUser.Id, GStack.HostName]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() AS Id';
    Open;
    FId := FieldByName('Id').AsInteger;
    FUserName := ServerMainForm.CurrentUser.UserName;
    FFecha := Date;
    FHora := Time;
    FStatus := csOpened;

    SetLength(FMontos, Length(Montos));
    for C := 0 to Length(Montos) - 1 do
    begin
      FMontos[C].CurrSymb := Montos[C].CurrSymb;
      FMontos[C].Monto := Montos[C].Monto;
      Close;
      SQL.Text := Format('INSERT INTO CajaMovMontos VALUES(NULL, %d, ''%s'', ''%s'')',
        [FId, Montos[C].CurrSymb, MyFloat2Str(Montos[C].Monto)]);
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

procedure TCaja.Cerrar(Montos: TArrayOfTCajaReg);
var
  C: Integer;
begin
  AbortIfClose;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('INSERT INTO CajaMov VALUES(NULL, ''%s'', ''%s'', %d, ''%s'', ''Close'')',
      [Date2SQLDate(Date), Time2SQLTime(Time), ServerMainForm.CurrentUser.Id, GStack.HostName]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() AS Id';
    Open;
    FId := FieldByName('Id').AsInteger;
    FUserName := ServerMainForm.CurrentUser.UserName;
    FFecha := Date;
    FHora := Time;
    FStatus := csClosed;

    SetLength(FMontos, Length(Montos));
    for C := 0 to Length(Montos) - 1 do
    begin
      FMontos[C].CurrSymb := Montos[C].CurrSymb;
      FMontos[C].Monto := Montos[C].Monto;
      Close;
      SQL.Text := Format('INSERT INTO CajaMovMontos VALUES(NULL, %d, ''%s'', ''%s'')',
        [FId, Montos[C].CurrSymb, MyFloat2Str(Montos[C].Monto)]);
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

constructor TCaja.Create;

  function GetUserName(UId: Integer): string;
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT Name FROM Users WHERE Id = %d', [UId]);
      Open;
      Result := FieldByName('Name').AsString; 
    finally
      Free;
    end;
  end;

begin
  FStatus := csClosed;
  FId := -1;
  FUserName := ServerMainForm.CurrentUser.UserName;
  FFecha := Date;
  FHora := Time;

  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('SELECT * FROM CajaMov WHERE Caja like ''%s'' ORDER By Id DESC LIMIT 1',
      [GStack.HostName]);
    Open;
    if RecordCount > 0 then
    begin
      FId := FieldByName('Id').AsInteger;
      FUserName := GetUserName(FieldByName('UserId').AsInteger);
      if SameText(FieldByName('TipoMov').AsString, 'Open') then
        FStatus := csOpened;
      FFecha := FieldByName('Fecha').AsDateTime;
      FHora :=  FieldByName('Hora').AsDateTime;
    end;
    Close;
    SQL.Text := Format('SELECT * FROM CajaMovMontos WHERE CajaMovId = %d', [FId]);
    Open;
    SetLength(FMontos, RecordCount);
    while not Eof do
    begin
      with FMontos[RecNo - 1] do
      begin
        CurrSymb := FieldByName('CurSymb').AsString;
        Monto := FieldByName('Monto').AsFloat;
      end;
      Next;
    end;
  finally
    Free;
  end;
end;

end.
