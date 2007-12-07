unit UCierreGeneral;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ZAbstractRODataset, ZDataset, Grids, DBGrids, HMDBGrid,
  StdCtrls, DBClient;

type
  TCierreGeneralFrm = class(TForm)
    v: THMDBGrid;
    MontosCierreDBGrid: THMDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    HMDBGrid2: THMDBGrid;
    qryMontosCierre: TZReadOnlyQuery;
    qryMontosCierreCurSymb: TStringField;
    qryMontosCierreMontoApertura: TFloatField;
    qryMontosCierreMontoEgresos: TFloatField;
    qryMontosCierreMontoRegistrado: TFloatField;
    qryMontosCierreMontoCierre: TFloatField;
    qryMontosCierreDiferencia: TFloatField;
    qryCajaMovs: TZReadOnlyQuery;
    qryCajaMovsCaja: TStringField;
    qryCajaMovsFecha: TDateField;
    qryCajaMovsHora: TTimeField;
    qryCajaMovsCajero: TStringField;
    qryCajaMovsId: TIntegerField;
    dsMontosCierre: TDataSource;
    dsCajaMovs: TDataSource;
    ClientDataSet: TClientDataSet;
    ClientDataSetMonedaSimb: TStringField;
    ClientDataSetApertura: TFloatField;
    ClientDataSetEgresos: TFloatField;
    ClientDataSetRegistrado: TFloatField;
    ClientDataSetCierre: TFloatField;
    ClientDataSetDiferencia: TFloatField;
    DataSource: TDataSource;
    Button1: TButton;
    Button2: TButton;
    Label4: TLabel;
    MonedasComboBox: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure GetMonedaNameText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure FormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure qryMontosCierreCalcFields(DataSet: TDataSet);
    procedure PreciosDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure ClientDataSetCalcFields(DataSet: TDataSet);
    procedure FormatCurrField2(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure qryMontosCierreFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure ClientDataSetFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure MonedasComboBoxChange(Sender: TObject);
  private
    FLastCierreFecha: TDateTime;
    FLastCierreHora: TDateTime;
    procedure qryCajaMovsAfterScroll(DataSet: TDataSet);
    procedure CalcularCierreGeneral;
  public
    { Public declarations }
  end;

var
  CierreGeneralFrm: TCierreGeneralFrm;

function CierreGenaralDone: Boolean;
procedure UndoCierreGeneral;
procedure AbortIfCierreGenaralDone(S: string = '');
procedure CheckCajasCerradas(S: string = '');
implementation

uses
  UModulo, PreciosYTarifas, Utils, ServerMain, VisualUtils, Users, Caja,
  Reportes, UCobrarForm, Printers;

{$R *.dfm}
var
  QueryCierreDone: Boolean = True;
  GCierreDone: Boolean;

(*ype
  TCierreGeneralReport = class(TPCOTReport)
  private

  public
     procedure Generate(const Title: string = ''); override;
  end;

{ TCierreGeneralReport }

procedure TCierreGeneralReport.Generate(const Title: string);
begin

end;
*)

type
  TCierreGeneralTicket = class(TPrintTicket)
    FCurSymb: string;
    FMontosApertura,
    FMontosEgresos,
    FMontosRegistrado,
    FMontosCierre: Double;
    FFecha, FHora: TDateTime; 
  public
    constructor Create(const ACurSymb: string; const AMontosApertura,
      AMontosEgresos, AMontosRegistrado, AMontosCierre: Double;
         const AFecha, AHora: TDateTime);
    procedure Print; override;
  end;
{ TCierreGeneralTicket }

constructor TCierreGeneralTicket.Create(const ACurSymb: string; const AMontosApertura,
  AMontosEgresos, AMontosRegistrado, AMontosCierre: Double;
         const AFecha, AHora: TDateTime);
begin
  inherited Create;
  FCurSymb := ACurSymb;
  FMontosApertura := AMontosApertura;
  FMontosEgresos := AMontosEgresos;
  FMontosRegistrado := AMontosRegistrado;
  FMontosCierre := AMontosCierre;
  FFecha := AFecha;
  FHora := AHora;
end;

procedure TCierreGeneralTicket.Print;
const
  sSep = '    ';
var
  C: Integer;
begin
  FFactLines.Add(UpperCase(CentrarStr(Application.MainForm.Caption)));
  FFactLines.Add(CentrarStr(DateToStr(FFecha) + ' ' + TimeToStr(FHora)));
  FFactLines.Add('');
  FFactLines.Add(CentrarStr('Cierre general'));
  FFactLines.Add('');

  FFactLines.Add(sSep + 'Apertura: ' + MyFormatCurr(FMontosApertura, FCurSymb));
  FFactLines.Add(sSep + 'Egresos: ' + MyFormatCurr(FMontosEgresos, FCurSymb));
  FFactLines.Add(sSep + 'Registrado: ' + MyFormatCurr(FMontosRegistrado, FCurSymb));
  FFactLines.Add(sSep + 'Cierre: ' + MyFormatCurr(FMontosCierre, FCurSymb));
  FFactLines.Add(sSep + 'Direrencia: ' + MyFormatCurr(FMontosCierre - ((FMontosApertura - FMontosEgresos) + FMontosRegistrado), FCurSymb));
  FFactLines.Add(sSep);
  FFactLines.Add(StringOfChar('-', FPaperWidth));

  C := Printers.Printer.Printers.IndexOf(FPrinter);
  if C >= 0 then
  begin
    Printers.Printer.PrinterIndex := C;
    Printers.Printer.Title := Format('Cierre genral (%s)', [CurrSymbToCurrName(FCurSymb)]);
    InitTiketPrinterFont;
    PrintStrings(FFactLines);
  end else
     SaveStringsToFile( Format('Cierre genral (%s)', [CurrSymbToCurrName(FCurSymb)]));
end;


procedure CheckCajasCerradas(S: string = '');
var
  Caja: TCaja;
  C: Integer;
begin
  GetUserList;
  for C := 0 to UserList.Count - 1 do
  begin
    Caja := TCaja.Create(Integer(UserList.Objects[C]));
    try
      if Caja.Status = csOpened then
      begin
        if S = '' then
          S := 'Aún hay cajas abiertas';
        ErrorDlg(S);
        Abort;
      end;
    finally
      Caja.Free;
    end;
  end;
end;

procedure AbortIfCierreGenaralDone(S: string = '');
begin
  if CierreGenaralDone then
  begin
    if S = '' then
      S := 'Ya se realizó el cierre general';
    ErrorDlg(S);
    Abort;
  end;
end;

procedure UndoCierreGeneral;
var
  CierreId: Integer;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Id FROM CierreGeneral WHERE Fecha = :Hoy';
    ParamByName('Hoy').AsDate := Date;
    Open;
    CierreId := FieldByName('Id').AsInteger;
    Close;
    SQL.Text := Format('DELETE FROM CierreGeneral WHERE Id = %d', [CierreId]);
    ExecSQL;
    Close;
    SQL.Text := Format('DELETE FROM CierreGeneralMontos WHERE CierreId = %d', [CierreId]);
    ExecSQL;
    QueryCierreDone := True;
  finally
    Free;
  end;
end;

function CierreGenaralDone: Boolean;
begin
  if QueryCierreDone then
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT Count(*) AS Total FROM CierreGeneral WHERE Fecha = :Hoy';
      ParamByName('Hoy').AsDate := Date;
      Open;
      GCierreDone := FieldByName('Total').AsInteger > 0;
    finally
      Free;
    end;
    QueryCierreDone := False;
  end;
  Result := GCierreDone;
end;

procedure TCierreGeneralFrm.FormCreate(Sender: TObject);
begin
  MonedasComboBox.Items := GetMonedasList;
  MonedasComboBox.ItemIndex := 0;
  FLastCierreFecha := 0;
  FLastCierreHora := 0;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Fecha, Hora FROM CierreGeneral ORDER BY Id DESC LIMIT 1';
    Open;
    if RecordCount > 0 then
    begin
      FLastCierreFecha := FieldByName('Fecha').AsDateTime;
      FLastCierreHora := FieldByName('Hora').AsDateTime;
    end;
  finally
    Free;
  end;
  qryCajaMovs.Connection := Modulo.DBConnection;
  qryCajaMovs.SQL.Text := 'SELECT CajaMov.*, Users.Name AS Cajero FROM CajaMov, Users WHERE (ADDTIME(Fecha, Hora) ' +
    'BETWEEN :FechaHora AND :Ahora) AND (TipoMov like ''Close'') AND (CajaMov.UserId = Users.Id) ORDER BY Fecha DESC, Hora DESC';
  qryCajaMovs.ParamByName('FechaHora').AsDateTime := Trunc(FLastCierreFecha) + Frac(FLastCierreHora);
  qryCajaMovs.ParamByName('Ahora').AsDateTime := Now;
  qryCajaMovs.Open;
  qryCajaMovs.AfterScroll := qryCajaMovsAfterScroll;
  qryCajaMovsAfterScroll(nil);
  CalcularCierreGeneral;
end;

procedure TCierreGeneralFrm.qryCajaMovsAfterScroll(DataSet: TDataSet);
begin
  qryMontosCierre.Close;
  qryMontosCierre.Connection := Modulo.DBConnection;
  qryMontosCierre.SQL.Text := Format('SELECT CajaCierreMontos.*, ' +
    'CajaMovMontos.Monto AS MontoCierre  FROM CajaCierreMontos, CajaMovMontos ' +
    'WHERE CajaCierreMontos.CajaCierreId = %d AND CajaMovMontos.CajaMovId = %d AND CajaCierreMontos.CurSymb = CajaMovMontos.CurSymb',
    [qryCajaMovsId.Value, qryCajaMovsId.Value]);
  qryMontosCierre.Open;
end;

procedure TCierreGeneralFrm.GetMonedaNameText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := CurrSymbToCurrName(Sender.AsString);
end;

procedure TCierreGeneralFrm.FormatCurrField(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := MyFormatCurr(Sender.AsFloat, qryMontosCierreCurSymb.Value);
end;

procedure TCierreGeneralFrm.qryMontosCierreCalcFields(DataSet: TDataSet);
var
  AperturaNeto, RegistradoNeto: Double;
begin
  AperturaNeto := (qryMontosCierreMontoApertura.Value - qryMontosCierreMontoEgresos.Value);
  RegistradoNeto := AperturaNeto + qryMontosCierreMontoRegistrado.Value;
  qryMontosCierreDiferencia.Value := qryMontosCierreMontoCierre.Value - REgistradoNeto;
end;

procedure TCierreGeneralFrm.PreciosDBGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if qryMontosCierreDiferencia.Value < 0 then
  begin
    MontosCierreDBGrid.Canvas.Font.Color := clREd;
    MontosCierreDBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TCierreGeneralFrm.ClientDataSetCalcFields(DataSet: TDataSet);
var
  AperturaNeto, RegistradoNeto: Double;
begin
  AperturaNeto := (ClientDataSetApertura.Value - ClientDataSetEgresos.Value);
  RegistradoNeto := AperturaNeto + ClientDataSetRegistrado.Value;
  ClientDataSetDiferencia.Value := ClientDataSetCierre.Value - REgistradoNeto;
end;

procedure TCierreGeneralFrm.FormatCurrField2(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
    Text := MyFormatCurr(Sender.AsFloat, ClientDataSetMonedaSimb.Value);
end;

procedure TCierreGeneralFrm.Button1Click(Sender: TObject);
var
  CierreId: Integer;
begin
  if QuestionDlg('¿Seguro que desea realizar el cierre general?') <> mrYes then
    Exit;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('INSERT INTO CierreGeneral VALUES(NULL, ''%s'', ''%s'', ' +
      '%d, ''%s'')', [Date2SQLDate(Date), Time2SQLTime(Time), ServerMainForm.CurrentUser.Id,
        ServerMainForm.FCaja.CajaName]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() as LastId';
    Open;
    CierreId := FieldByName('LastId').AsInteger;
    ClientDataSet.DisableControls;
    try
      ClientDataSet.First;
      while not ClientDataSet.Eof do
      begin
        Close;
        SQL.Text := Format('INSERT INTO CierreGeneralMontos VALUES(NULL, %d, ' +
          '''%s'', ''%s'', ''%s'', ''%s'', ''%s'')', [CierreId, ClientDataSetMonedaSimb.Value,
            MyFloat2Str(ClientDataSetApertura.Value),
            MyFloat2Str(ClientDataSetEgresos.Value),
            MyFloat2Str(ClientDataSetRegistrado.Value),
            MyFloat2Str(ClientDataSetCierre.Value)]);
        ExecSQL;
        ClientDataSet.Next;
      end;
    finally
      ClientDataSet.EnableControls;
    end;
  finally
    Free;
  end;

  ClientDataSet.DisableControls;
  try
    ClientDataSet.First;
    while not ClientDataSet.Eof do
    begin
      with TCierreGeneralTicket.Create( ClientDataSetMonedaSimb.Value,
       ClientDataSetApertura.Value, ClientDataSetEgresos.Value,
       ClientDataSetRegistrado.Value, ClientDataSetCierre.Value, Date, Time) do
      try
        Print;
      finally
        Free;
      end;
      ClientDataSet.Next;
    end;
  finally
    ClientDataSet.EnableControls;
  end;

  QueryCierreDone := True;
  ModalResult := mrOk;
end;

procedure TCierreGeneralFrm.qryMontosCierreFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  Moneda: TTipoMoneda;
begin
  Moneda := TTipoMoneda(MonedasComboBox.Items.Objects[MonedasComboBox.ItemIndex]);
  Accept := SameText(qryMontosCierreCurSymb.Value, Moneda.Simbolo);
end;

procedure TCierreGeneralFrm.ClientDataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  Moneda: TTipoMoneda;
begin
  Moneda := TTipoMoneda(MonedasComboBox.Items.Objects[MonedasComboBox.ItemIndex]);
  Accept := SameText(ClientDataSetMonedaSimb.Value, Moneda.Simbolo);
end;


procedure TCierreGeneralFrm.MonedasComboBoxChange(Sender: TObject);
begin
  qryMontosCierre.Filtered := False;
  qryMontosCierre.Filtered := True;
  ClientDataSet.Filtered := False;
  ClientDataSet.Filtered := True;
  CalcularCierreGeneral;
end;

procedure TCierreGeneralFrm.CalcularCierreGeneral;
begin
  ClientDataSet.Close;
  ClientDataSet.CreateDataSet;
  ClientDataSet.Open;
  qryCajaMovs.DisableControls;
  qryMontosCierre.DisableControls;
  try
    qryCajaMovs.First;
    while not qryCajaMovs.Eof do
    begin
      qryMontosCierre.First;
      while not qryMontosCierre.Eof do
      begin
        if ClientDataSet.Locate('MonedaSimb', qryMontosCierreCurSymb.Value, []) then
          ClientDataSet.Edit
        else
          ClientDataSet.Append;
        ClientDataSetMonedaSimb.Value := qryMontosCierreCurSymb.Value;
        ClientDataSetApertura.Value := ClientDataSetApertura.Value + qryMontosCierreMontoApertura.Value;
        ClientDataSetEgresos.Value := ClientDataSetEgresos.Value + qryMontosCierreMontoEgresos.Value;
        ClientDataSetRegistrado.Value := ClientDataSetRegistrado.Value + qryMontosCierreMontoRegistrado.Value;
        ClientDataSetCierre.Value := ClientDataSetCierre.Value + qryMontosCierreMontoCierre.Value;
        ClientDataSet.Post;
        qryMontosCierre.Next;
      end;
      qryCajaMovs.Next;
    end;
    qryCajaMovs.First;
    ClientDataSet.First;
  finally
    qryMontosCierre.EnableControls;
    qryCajaMovs.EnableControls;
  end;
end;

end.
