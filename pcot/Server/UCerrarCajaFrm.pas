unit UCerrarCajaFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, DB, DBClient, Caja,
  ZAbstractRODataset, ZDataset;

type
  TCerrarCajaFrm = class(TForm)
    OpenLbl: TLabel;
    PreciosDBGrid: THMDBGrid;
    Button1: TButton;
    Button2: TButton;
    ClientDataSet: TClientDataSet;
    DataSource: TDataSource;
    ClientDataSetMonedanombre: TStringField;
    ClientDataSetMonedaSimb: TStringField;
    ClientDataSetApertura: TFloatField;
    ClientDataSetEgresos: TFloatField;
    ClientDataSetRegistrado: TFloatField;
    ClientDataSetCierre: TFloatField;
    ClientDataSetDiferencia: TFloatField;
    ImpRepChk: TCheckBox;
    Label1: TLabel;
    UsuariosComboBox: TComboBox;
    HMDBGrid1: THMDBGrid;
    qryVentas: TZReadOnlyQuery;
    DataSource1: TDataSource;
    qryVentasTarifaName: TStringField;
    qryVentasTarifaCurSymb: TStringField;
    qryVentasCodigo: TStringField;
    qryVentasDescripcion: TStringField;
    qryVentasPrecio: TFloatField;
    qryVentasTotal: TFloatField;
    qryVentasCant: TLargeintField;
    HMDBGrid2: THMDBGrid;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    qryVentasOtroInv: TZReadOnlyQuery;
    DataSource2: TDataSource;
    qryVentasOtroInvCant: TIntegerField;
    qryVentasOtroInvCodigo: TStringField;
    qryVentasOtroInvDescripcion: TStringField;
    qryVentasOtroInvCajeroIdOrg: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure FormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure ClientDataSetCalcFields(DataSet: TDataSet);
    procedure PreciosDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure UsuariosComboBoxChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure qryVentasCalcFields(DataSet: TDataSet);
    procedure FormatCurrFieldVenta(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure qryVentasDescripcionGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure qryVentasOtroInvCajeroIdOrgGetText(Sender: TField;
      var Text: String; DisplayText: Boolean);
  private
     procedure ClientDataSetAbort(DataSet: TDataSet);
     procedure OpenDataSet;
  public
     MontosApertura: TArrayOfTCajaReg;
     MontosEgresos: TArrayOfTCajaReg;
     MontosRegistrado: TArrayOfTCajaReg;
     MontosCierre: TArrayOfTCajaReg;
     procedure InitCajas;
     procedure InitMontos;
     procedure PrintReport;
     procedure CloseCurrCaja;
  end;

var
  CerrarCajaFrm: TCerrarCajaFrm;

implementation
uses
  ServerUtils, ServerMain, Utils, PreciosYTarifas, ZAbstractDataset, UModulo,
  VisualUtils, Users, UCobrarForm, Printers;

{$R *.dfm}

procedure TCerrarCajaFrm.ClientDataSetAbort(DataSet: TDataSet);
begin
  Abort;
end;

procedure TCerrarCajaFrm.FormCreate(Sender: TObject);
begin
  Caption := Format(Caption, [MyGetHostName, DateToStr(Date)]);
end;

procedure TCerrarCajaFrm.FormatCurrField(Sender: TField; var Text: String;
  DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, ClientDataSetMonedaSimb.Value)
  else
    Text := Sender.AsString;
end;

procedure TCerrarCajaFrm.ClientDataSetCalcFields(DataSet: TDataSet);
var
  AperturaNeto, RegistradoNeto: Double;
begin
  AperturaNeto := (ClientDataSetApertura.Value - ClientDataSetEgresos.Value);
  RegistradoNeto := AperturaNeto + ClientDataSetRegistrado.Value;
  ClientDataSetDiferencia.Value := ClientDataSetCierre.Value - REgistradoNeto;
end;

procedure TCerrarCajaFrm.PreciosDBGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if ClientDataSetDiferencia.Value < 0 then
  begin
    PreciosDBGrid.Canvas.Font.Color := clREd;
    PreciosDBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TCerrarCajaFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  MontosCaja: string;
  MontosNegativos: Boolean;
  MontosNegativosStr: string;
begin
  if ModalResult = mrOk then
  begin
    MontosNegativos := False;
    MontosNegativosStr := '';
    MontosCaja := sLineBreak + sLineBreak;
    ClientDataSet.DisableControls;
    try
      ClientDataSet.First;
      while not ClientDataSet.Eof do
      begin
        MontosCaja := MontosCaja + ClientDataSetMonedanombre.Value + #9 +
          MyFormatCurr(ClientDataSetCierre.Value, ClientDataSetMonedaSimb.Value) + sLineBreak;
        if ClientDataSetDiferencia.Value < 0 then
          MontosNegativos := True;
        ClientDataSet.Next;
      end;
    finally
      ClientDataSet.EnableControls;
    end;
    ClientDataSet.First;
    if MontosNegativos then
    begin
      MontosNegativosStr := '¡ATENCION! NO hay conciliación en el cierre.' + sLineBreak + sLineBreak;
    end;
    CanClose :=  QuestionDlg('%sLa caja de %s será cerrada con los siguentes montos: ' +
      '%s ¿Seguro que desea cerrar la caja?',
      [MontosNegativosStr, UsuariosComboBox.Items[UsuariosComboBox.ItemIndex], MontosCaja + sLineBreak]) = mrYes;
    if CanClose then
    begin
      { ??? }
    end;
  end;
end;

procedure TCerrarCajaFrm.InitMontos;
begin
  SetLength(MontosApertura, ClientDataSet.RecordCount);
  SetLength(MontosEgresos, ClientDataSet.RecordCount);
  SetLength(MontosRegistrado, ClientDataSet.RecordCount);
  SetLength(MontosCierre, ClientDataSet.RecordCount);

  ClientDataSet.DisableControls;
  try
    ClientDataSet.First;
    while not ClientDataSet.Eof do
    begin
      with MontosApertura[ClientDataSet.RecNo - 1] do
      begin
        CurrSymb := ClientDataSetMonedaSimb.Value;
        Monto := ClientDataSetApertura.Value;
      end;
      with MontosEgresos[ClientDataSet.RecNo - 1] do
      begin
        CurrSymb := ClientDataSetMonedaSimb.Value;
        Monto := ClientDataSetEgresos.Value;
      end;
      with MontosRegistrado[ClientDataSet.RecNo - 1] do
      begin
        CurrSymb := ClientDataSetMonedaSimb.Value;
        Monto := ClientDataSetRegistrado.Value;
      end;
      with MontosCierre[ClientDataSet.RecNo - 1] do
      begin
        CurrSymb := ClientDataSetMonedaSimb.Value;
        Monto := ClientDataSetCierre.Value;
      end;
      ClientDataSet.Next;
    end;
  finally
    ClientDataSet.EnableControls;
  end
end;

type
  TCerrarCajaTicket = class(TPrintTicket)
    FUsuario: string;
    FCaja: string;
    FFecha: TDateTime;
    FHora: TDateTime;
    FMontosApertura,
    FMontosEgresos,
    FMontosRegistrado,
    FMontosCierre: TArrayOfTCajaReg;
  public
    constructor Create(const Usuario, Caja: string; const Fecha, Hora: TDateTime;
      const MontosApertura, MontosEgresos, MontosRegistrados, MonstosCierre: TArrayOfTCajaReg);
    procedure Print; override;
  end;

procedure TCerrarCajaFrm.PrintReport;
var
  Caja: TCaja;
begin
  Caja := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  with Caja do
    with TCerrarCajaTicket{TCerrarCajaReport}.Create(GetFullUserName(Caja.UId),
      CajaName, Fecha, Hora, MontosApertura, MontosEgresos,
      MontosRegistrado, MontosCierre) do
    try
      {Generate;
      CloseFileStream;
      Show;}
      Print;
    finally
      Free;
    end;
end;

procedure TCerrarCajaFrm.OpenDataSet;

  function CurrentCaja: TCaja;
  begin
    Result := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  end;

  function CurrentUID: Integer;
  begin
    Result := CurrentCaja.UId;
  end;

  function GetMontRegistrado(const CurrSymb: string): Double;
  const
    sDetailFactSQL =
      'SELECT MontoCobrado AS Total FROM Tiempos WHERE CajeroId = :UID AND TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT ((Copias * Paginas) * Precio) AS Total FROM Impresiones WHERE CajeroId = :UID AND TarifaCurSymb like :CurrSymb AND  ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT (Cantidad * Precio) AS Total FROM Ventas WHERE CajeroId = :UID AND TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now';

  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT SUM(Total) AS Total FROM (%s) AS T', [sDetailFactSQL]);
      ParamByName('StartDate').AsDateTime := CurrentCaja.Fecha + CurrentCaja.Hora;
      ParamByName('Now').AsDateTime := Now;
      ParamByName('CurrSymb').AsString := CurrSymb;
      ParamByName('UID').AsInteger := CurrentUID;
      Open;
      Result := FieldByName('Total').AsFloat;
    finally
      Free;
    end;
  end;

  function GetMontoEgresos(const CurrSymb: string): Double;
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT SUM(Monto) AS Total FROM Egresos WHERE UserId = :UID AND CurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now';
      ParamByName('StartDate').AsDateTime := CurrentCaja.Fecha + CurrentCaja.Hora;
      ParamByName('Now').AsDateTime := Now;
      ParamByName('CurrSymb').AsString := CurrSymb;
      ParamByName('UID').AsInteger := CurrentUID;
      Open;
      Result := FieldByName('Total').AsFloat;
    finally
      Free;
    end;
  end;

var
  C: Integer;
begin
  ClientDataSet.BeforeInsert := nil;
  ClientDataSet.BeforeDelete := nil;
  try
    ClientDataSet.Close;
    ClientDataSet.CreateDataSet;
    ClientDataSet.Open;
    with CurrentCaja do
    begin
      OpenLbl.Caption := Format(OpenLbl.Caption, [DateToStr(Fecha),
        TimeToStr(Hora), ServerMainForm.CurrentUser.UserName, CajaName]);
      for C := 0 to Length(Montos) - 1 do
      begin
        ClientDataSet.Append;
        ClientDataSetMonedanombre.Value := CurrSymbToCurrName(Montos[C].CurrSymb);
        ClientDataSetMonedaSimb.Value := Montos[C].CurrSymb;
        ClientDataSetApertura.Value := Montos[C].Monto;
        ClientDataSetEgresos.Value := GetMontoEgresos(Montos[C].CurrSymb);
        ClientDataSetRegistrado.Value := GetMontRegistrado(Montos[C].CurrSymb);
      end;
    end;
    ClientDataSet.First;
  finally
    ClientDataSet.BeforeInsert := ClientDataSetAbort;
    ClientDataSet.BeforeDelete := ClientDataSetAbort;
  end;
  qryVentas.Close;
  qryVentas.ParamByName('UID').AsInteger := CurrentCaja.UId;
  qryVentas.ParamByName('StartDate').AsDateTime := CurrentCaja.Fecha + CurrentCaja.Hora;;
  qryVentas.ParamByName('Now').AsDateTime := Now;
  qryVentas.Open;
  qryVentasOtroInv.Close;
  qryVentasOtroInv.ParamByName('UID').AsInteger := CurrentCaja.UId;
  qryVentasOtroInv.Open;
end;

procedure TCerrarCajaFrm.UsuariosComboBoxChange(Sender: TObject);
begin
  OpenDataSet;
  Label4.Caption := Format('Artículos cobrados por %s que no pertenesen al inventario de %s:',
    [UsuariosComboBox.Text, UsuariosComboBox.Text]);
  Label3.Caption := Format('Ventas realizadas por %s:', [UsuariosComboBox.Text]);
end;

procedure TCerrarCajaFrm.InitCajas;
var
  C, I, UIdx: Integer;
  Caja: TCaja;
begin
  if (not ServerMainForm.CurrentUser.CanCloseCaja) and
    (ServerMainForm.FCaja.Status = csClosed) then
    ErrorDlg('La caja de %s se encuentra cerrada', [ServerMainForm.CurrentUser.UserName], True);

  GetUserList;
  UIdx := 0;
  for C := 0 to UserList.Count - 1 do
  begin
    Caja := TCaja.Create(Integer(UserList.Objects[C]));
    if Caja.Status = csOpened then
    begin
      I := UsuariosComboBox.Items.AddObject(UserList[C], Caja);
      if Caja.UId = ServerMainForm.CurrentUser.Id then
        UIdx := I;
    end else
      Caja.Free;
  end;
  if UsuariosComboBox.Items.Count = 0 then
    ErrorDlg('No hay cajas abiertas', True);
  UsuariosComboBox.ItemIndex := UIdx;
  UsuariosComboBox.Enabled := ServerMainForm.CurrentUser.CanCloseCaja;
  UsuariosComboBoxChange(nil);
end;

procedure TCerrarCajaFrm.FormDestroy(Sender: TObject);
var
  C: Integer;
begin
  for C := 0 to UsuariosComboBox.Items.Count - 1 do
    TCaja(UsuariosComboBox.Items.Objects[C]).Free;
end;

procedure TCerrarCajaFrm.CloseCurrCaja;
var
  Caja: TCaja;
begin
  Caja := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  InitMontos;
  Caja.Cerrar(MontosApertura, MontosEgresos, MontosRegistrado, MontosCierre);
  if ServerMainForm.FCaja.UId = Caja.UId then
    ServerMainForm.FCaja.LoadData;
end;

{ TCerrarCajaTicket }

constructor TCerrarCajaTicket.Create(const Usuario, Caja: string;
  const Fecha, Hora: TDateTime; const MontosApertura, MontosEgresos,
    MontosRegistrados, MonstosCierre: TArrayOfTCajaReg);
begin
  inherited Create;
  FUsuario := Usuario;
  FCaja := Caja;
  FFecha := Fecha;
  FHora := Hora;
  FMontosApertura := MontosApertura;
  FMontosEgresos := MontosEgresos;
  FMontosRegistrado := MontosRegistrados;
  FMontosCierre := MonstosCierre;
end;

const
  sSep = '    ';

procedure TCerrarCajaTicket.Print;
var
  C: Integer;
  CurrSymb: string;
begin
  FFactLines.Add(UpperCase(CentrarStr(Application.MainForm.Caption)));
  FFactLines.Add(CentrarStr(DateToStr(FFecha) + ' ' + TimeToStr(FHora)));
  FFactLines.Add('');
  FFactLines.Add(CentrarStr('Cierre de caja'));
  FFactLines.Add('');
  FFactLines.Add('Cajero: ' + FUsuario);
  FFactLines.Add('');

  for C := 0 to Length(FMontosCierre) - 1 do
  begin
    CurrSymb := FMontosCierre[C].CurrSymb;
    FFactLines.Add(CurrSymbToCurrName(CurrSymb) + ':');
    FFactLines.Add(sSep + 'Apertura: ' + MyFormatCurr(FMontosApertura[C].Monto, CurrSymb));
    FFactLines.Add(sSep + 'Egresos: ' + MyFormatCurr(FMontosEgresos[C].Monto, CurrSymb));
    FFactLines.Add(sSep + 'Registrado: ' + MyFormatCurr(FMontosRegistrado[C].Monto, CurrSymb));
    FFactLines.Add(sSep + 'Cierre: ' + MyFormatCurr(FMontosCierre[C].Monto, CurrSymb));
    FFactLines.Add(sSep + 'Diferencia: ' + MyFormatCurr(FMontosCierre[C].Monto - ((FMontosApertura[C].Monto - FMontosEgresos[C].Monto) + FMontosRegistrado[C].Monto), CurrSymb));
    FFactLines.Add(sSep);
  end;
  FFactLines.Add(StringOfChar('-', FPaperWidth));

  C := Printers.Printer.Printers.IndexOf(FPrinter);
  if C >= 0 then
  begin
    Printers.Printer.PrinterIndex := C;
    Printers.Printer.Title := 'Cierre de caja';
    InitTiketPrinterFont;
    PrintStrings(FFactLines);
  end else
     SaveStringsToFile('Cierre de caja');
end;

procedure TCerrarCajaFrm.qryVentasCalcFields(DataSet: TDataSet);
begin
  qryVentasTotal.Value := qryVentasCant.Value * qryVentasPrecio.Value;
end;

procedure TCerrarCajaFrm.FormatCurrFieldVenta(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := MyFormatCurr(Sender.AsFloat, qryVentasTarifaCurSymb.Value);
end;

procedure TCerrarCajaFrm.qryVentasDescripcionGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := Sender.AsString;
  if SameText(Trim(Text), 'Y')  then
    Text := 'Impresion a color'
  else if SameText(Trim(Text), 'N') then
    Text := 'Impresion blanco y negro';
end;

procedure TCerrarCajaFrm.qryVentasOtroInvCajeroIdOrgGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := GetUserName(Sender.AsInteger);
  if Text = '' then
    Text := Sender.AsString;
end;

end.
