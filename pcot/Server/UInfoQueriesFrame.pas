unit UInfoQueriesFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, Grids, DBGrids, HMDBGrid, StdCtrls, HMDatePicker,
  ComCtrls, ToolWin, DB, ZAbstractRODataset, ZDataset, TB97Ctls, TB97,
  TB97Tlbr;

type
  TInfoQueryFrame = class(TFrame)
    PageControl: TPageControl;
    TabSheet1: TTabSheet;
    Splitter5: TSplitter;
    DetailFactDBGrid: THMDBGrid;
    FactdDBGrid: THMDBGrid;
    Panel4: TPanel;
    _UsageTimeLbl: TLabel;
    _TotalMoneyLbl: TLabel;
    TotalFactLbl: TLabel;
    TotalFactDetailLbl: TLabel;
    TabSheet2: TTabSheet;
    dsFacturas: TDataSource;
    qryFacturas: TZReadOnlyQuery;
    qryFacturasId: TIntegerField;
    qryFacturasCajero: TStringField;
    qryFacturasMaquina: TStringField;
    qryFacturasFecha: TDateField;
    qryFacturasHora: TTimeField;
    qryFacturasTotal: TFloatField;
    qryDetalleFactura: TZReadOnlyQuery;
    qryDetalleFacturaFactId: TIntegerField;
    qryDetalleFacturaCantidad: TLargeintField;
    qryDetalleFacturaDescripcion: TStringField;
    qryDetalleFacturaPrecio: TFloatField;
    qryDetalleFacturaTotal: TFloatField;
    dsDetalleFactura: TDataSource;
    TimeCanceledGrid: THMDBGrid;
    qryTimeCancel: TZReadOnlyQuery;
    dsTimeCancel: TDataSource;
    Bevel1: TBevel;
    qryFacturasTarifaName: TStringField;
    qryFacturasTarifaCurSymb: TStringField;
    Dock971: TDock97;
    Toolbar971: TToolbar97;
    ToolbarButton971: TToolbarButton97;
    Toolbar972: TToolbar97;
    FilterByHostInfoChk: TCheckBox;
    Toolbar973: TToolbar97;
    FilterByDateInfoChk: TCheckBox;
    DatePicker1: THMDatePicker;
    FilterToLbl: TLabel;
    DatePicker2: THMDatePicker;
    Toolbar974: TToolbar97;
    FilterByCajeroChk: TCheckBox;
    CajeroComboBox: TComboBox;
    Toolbar975: TToolbar97;
    FylterByTarifaChk: TCheckBox;
    TarifaComboBox: TComboBox;
    MaquinasComboBox: TComboBox;
    procedure PrintReportBtnClick(Sender: TObject);
    procedure UpdateDataSetFiltered(Sender: TObject);
    procedure qryFacturasAfterClose(DataSet: TDataSet);
    procedure qryFacturasAfterOpen(DataSet: TDataSet);
    procedure qryFacturasAfterScroll(DataSet: TDataSet);
    procedure qryFacturasCalcFields(DataSet: TDataSet);
    procedure qryDetalleFacturaAfterOpen(DataSet: TDataSet);
    procedure PageControlChange(Sender: TObject);
    procedure qryTimeCancelAfterOpen(DataSet: TDataSet);
    procedure CajeroComboBoxChange(Sender: TObject);
    procedure qryFacturasTotalGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure TarifaComboBoxChange(Sender: TObject);
    procedure ToolbarButton971Click(Sender: TObject);
    procedure qryFacturasMaquinaGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
  private
    FMustUpdateQueries: Boolean;
    procedure qryTimeCancelRazonDisplayText(Sender: TField;
      var Text: String; DisplayText: Boolean);
  public
    procedure OpenFacturasQuery(const Maquina, Tarifa: string;
      Uid: Integer; const StartDate: TDateTime = -1; const EndDate: TDateTime = -1); overload;

   procedure OpenTimeCancelQuery(const Maquina: string;
     UId: Integer; const StartDate, EndDate: TDateTime); overload;

   procedure OpenQueries;


    procedure CloseDataSets;

    procedure ResetDatePickerValues;
    procedure UpdateEnabledControls;
    procedure UpdateTotalLabels;
    function GetFactTotal(const FactId: Integer): Double;

    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

const
  sDetailFactSQL =
    'SELECT' + sLineBreak +
    '  FactId, 1 AS Cantidad,' + sLineBreak +
    '  (CONCAT(TIME_FORMAT(SEC_TO_TIME(TiempoUso), ''%H:%i''), '' horas uso '', Maquina)) AS Descripcion,' + sLineBreak +
    '  MontoCobrado AS Precio, MontoCobrado AS Total' + sLineBreak +
    'FROM Tiempos WHERE FactId = :Id AND MontoCobrado > 0' + sLineBreak +
    'UNION ALL' + sLineBreak +
    'SELECT' + sLineBreak +
    '  FactId, (Copias * Paginas) AS Cantidad,' + sLineBreak +
    '  (CONCAT(''Impresiones '', Impresora)) AS Descripcion,' + sLineBreak +
    '  Precio, ((Copias * Paginas) * Precio) AS Total' + sLineBreak +
    'FROM impresiones WHERE FactId = :Id AND ((Copias * Paginas) * Precio) > 0' + sLineBreak +
    'UNION ALL' + sLineBreak +
    'SELECT FactId, Cantidad, Descripcion, Precio, (Cantidad * Precio) AS Total FROM Ventas WHERE FactId = :Id AND (Cantidad * Precio)';

implementation

uses
  ServerMain, UModulo, UCobrarForm, Utils, PrintDBGrid, PreciosYTarifas,
  Users, StrUtils, UVentasFrame, ClientObject;

{$R *.dfm}

constructor TInfoQueryFrame.Create(AOwner: TComponent);
var
  C: Integer;
begin
  inherited Create(AOwner);
  FactdDBGrid.Width := ServerMainForm.UIConfig.ReadInteger('Status', 'FactdDBGrid.Width', FactdDBGrid.Width);
  FactdDBGrid.LoadOptions(sSettingsRegKey);
  DetailFactDBGrid.LoadOptions(sSettingsRegKey);
  qryDetalleFactura.SQL.Text := sDetailFactSQL;
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  FMustUpdateQueries := True;
  TarifaComboBox.Items := GetTarifasList;
  TarifaComboBox.ItemIndex := 0;

  CajeroComboBox.Items := GetUserList;
  CajeroComboBox.ItemIndex := CajeroComboBox.Items.IndexOf(ServerMainForm.CurrentUser.UserName);
  MaquinasComboBox.Items.Clear;
  for C := 0 to ClientList.Count - 1 do
    MaquinasComboBox.Items.Add(TClient(ClientList[C]).HostName);
  if ServerMainForm.CurrentClient = nil then
    FilterByHostInfoChk.Checked := False
  else
    MaquinasComboBox.ItemIndex := MaquinasComboBox.Items.IndexOf(ServerMainForm.CurrentClient.HostName);
  if MaquinasComboBox.ItemIndex < 0 then
   MaquinasComboBox.ItemIndex := 0;

  CajeroComboBox.Enabled := ServerMainForm.CurrentUser.CanQueryFacsOthers;
  FilterByCajeroChk.Enabled := CajeroComboBox.Enabled;
end;

destructor TInfoQueryFrame.Destroy;
begin
  FactdDBGrid.SaveOptions(sSettingsRegKey);
  DetailFactDBGrid.SaveOptions(sSettingsRegKey);
  ServerMainForm.UIConfig.WriteInteger('Status', 'FactdDBGrid.Width', FactdDBGrid.Width);
  inherited Destroy;
end;

procedure TInfoQueryFrame.PrintReportBtnClick(Sender: TObject);
begin
  case PageControl.ActivePageIndex of
    0: PrintFact(qryFacturasId.Value);
    1: PrintGrid(TimeCanceledGrid, 'Tiempos cancelados');
  end;
end;

procedure TInfoQueryFrame.UpdateDataSetFiltered(Sender: TObject);
begin
  OpenQueries;
  FMustUpdateQueries := True;
end;

procedure TInfoQueryFrame.ResetDatePickerValues;
begin
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  UpdateDataSetFiltered(nil);
end;


procedure TInfoQueryFrame.UpdateEnabledControls;
begin
{  PrintReportBtn.Enabled := qryFacturas.Active;
  FilterByDateInfoChk.Enabled := qryFacturas.Active;
  FilterByHostInfoChk.Enabled :=  qryFacturas.Active;
  DatePicker1.Enabled := qryFacturas.Active;
  DatePicker2.Enabled := qryFacturas.Active;
  //InfoDBGridEnabled := Modulo.qryTiempos.Active;
  FilterToLbl.Enabled := qryFacturas.Active;}
end;

procedure TInfoQueryFrame.UpdateTotalLabels;
begin
  if FylterByTarifaChk.Checked then
  begin
     TotalFactLbl.Caption := FormatCurr(Modulo.SumarCampo(qryFacturasTotal));
     TotalFactLbl.Visible := True;
     _UsageTimeLbl.Visible := True;
  end else
  begin
     TotalFactLbl.Visible := False;
     _UsageTimeLbl.Visible := False;
  end;
end;

procedure TInfoQueryFrame.qryFacturasAfterClose(DataSet: TDataSet);
begin
  qryDetalleFactura.Close;
  qryFacturas.AfterScroll := nil;
end;

procedure TInfoQueryFrame.qryFacturasAfterOpen(DataSet: TDataSet);
begin
  UpdateTotalLabels;
  qryFacturas.AfterScroll := qryFacturasAfterScroll;
end;

procedure TInfoQueryFrame.qryFacturasAfterScroll(DataSet: TDataSet);
begin
  // No se por que putas la mierda de Master/Detail no funca bien, entoses
  // se hace esta maniobra para solucionar el problema
  qryDetalleFactura.Close;
  qryDetalleFactura.Params.ParamByName('Id').AsInteger := qryFacturasId.Value;
  qryDetalleFactura.Open;
end;

procedure TInfoQueryFrame.qryFacturasCalcFields(DataSet: TDataSet);
begin
  qryFacturasTotal.Value := GetFactTotal(qryFacturasId.Value);
end;

function TInfoQueryFrame.GetFactTotal(const FactId: Integer): Double;
begin
  Result := Modulo.GetFactTotal(FactId);
end;

procedure TInfoQueryFrame.qryDetalleFacturaAfterOpen(DataSet: TDataSet);
begin
  TotalFactDetailLbl.Caption := MyFormatCurr(GetFactTotal(qryFacturasId.Value), qryFacturasTarifaCurSymb.Value);
end;

procedure TInfoQueryFrame.OpenFacturasQuery(const Maquina, Tarifa: string;
  UId: Integer; const StartDate, EndDate: TDateTime);
var
  TempSQL: string;
begin
  qryFacturas.Close;

  TempSQL := 'SELECT Facturas.*, Users.Name AS Cajero FROM Facturas, Users WHERE ' +
    'Facturas.CajeroId = Users.Id ';

  if Maquina <> '' then
    TempSQL := Format('%s AND (Facturas.Maquina LIKE ''%s'') ', [TempSQL, Maquina]);

  if UId <> 0 then
    TempSQL := Format('%s AND (Facturas.CajeroId = %d) ', [TempSQL, UId]);

  if (StartDate > -1) and (EndDate > -1) then
    TempSQL := Format('%s AND (Facturas.Fecha BETWEEN ''%s'' AND ''%s'') ',
      [TempSQL, Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);

  if Tarifa <> '' then
    TempSQL := Format('%s AND TarifaName like ''%s'' ', [TempSQL, Tarifa]);

  TempSQL := TempSQL + ' ORDER By Facturas.Fecha DESC, Facturas.Hora DESC';

  qryFacturas.SQL.Text := TempSQL;
  qryFacturas.Open;
end;

procedure TInfoQueryFrame.CloseDataSets;
begin
  qryFacturas.Close;
  qryTimeCancel.Close;
end;

procedure TInfoQueryFrame.OpenTimeCancelQuery(const Maquina: string;
  UId: Integer; const StartDate, EndDate: TDateTime);
var
  TempSQL: string;
begin
  qryTimeCancel.Close;

  TempSQL := 'SELECT DATE(TimeCanceled.Fecha) AS Fecha1, TIME(TimeCanceled.Fecha) ' +
    'AS Hora, TimeCanceled.Maquina, TimeCanceled.Razon, ' +
    'TIME_FORMAT(SEC_TO_TIME(TimeCanceled.TiempoUso), ''%H:%i'') ' +
    'AS TimeStr, Users.Name AS Cajero FROM TimeCanceled, Users WHERE ' +
    '(TimeCanceled.CajeroId = Users.Id) ';

  if Maquina <> '' then
    TempSQL := Format('%s AND (TimeCanceled.Maquina LIKE ''%s'') ', [TempSQL, Maquina]);

  if UId <> 0 then
    TempSQL := Format('%s AND (TimeCanceled.CajeroId = %d) ', [TempSQL, UId]);

  if (StartDate > -1) and (EndDate > -1) then
    TempSQL := Format('%s AND (TimeCanceled.Fecha BETWEEN ''%s 00:00:00'' AND ''%s 23:59:59'') ',
      [TempSQL, Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);

  TempSQL := TempSQL + ' ORDER By TimeCanceled.Fecha DESC';

  qryTimeCancel.SQL.Text := TempSQL;
  qryTimeCancel.Open;
end;

procedure TInfoQueryFrame.OpenQueries;
var
  StartD, EndD: TDateTime;
  Host, Tarifa: string;
  User: Integer;
begin
  Host := '';
  Tarifa := '';
  User := 0;
  StartD := -1;
  EndD := -1;

  if FylterByTarifaChk.Checked then
    Tarifa := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).Nombre;

  if FilterByHostInfoChk.Checked then
    Host := MaquinasComboBox.Items[MaquinasComboBox.ItemIndex];

  if FilterByCajeroChk.Checked then
    User := Integer(CajeroComboBox.Items.Objects[CajeroComboBox.ItemIndex]);

  if FilterByDateInfoChk.Checked then
  begin
    StartD := DatePicker1.Date;
    EndD := DatePicker2.Date;
  end;

  Application.ProcessMessages;
  Screen.Cursor := crHourGlass;
  try
    case PageControl.ActivePageIndex of
      0: OpenFacturasQuery(Host, Tarifa, User, StartD, EndD);
      1: OpenTimeCancelQuery(Host, User, StartD, EndD);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TInfoQueryFrame.PageControlChange(Sender: TObject);
begin
  if FMustUpdateQueries then
    OpenQueries;
  FMustUpdateQueries := False;
end;

procedure TInfoQueryFrame.qryTimeCancelRazonDisplayText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := StringReplace(Sender.AsString, sLineBreak, ' ', [rfReplaceAll])
  else
    Text := Sender.AsString;
end;

procedure TInfoQueryFrame.qryTimeCancelAfterOpen(DataSet: TDataSet);
var
  RazonField: TField;
begin
  RazonField := qryTimeCancel.FindField('Razon');
  if RazonField <> nil then
    RazonField.OnGetText := qryTimeCancelRazonDisplayText;
end;

procedure TInfoQueryFrame.CajeroComboBoxChange(Sender: TObject);
begin
  if FilterByCajeroChk.Checked then
  begin
    OpenQueries;
    FMustUpdateQueries := True;
  end;
end;

procedure TInfoQueryFrame.qryFacturasTotalGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, qryFacturasTarifaCurSymb.Value)
  else
    Text := Sender.AsString;
end;

procedure TInfoQueryFrame.TarifaComboBoxChange(Sender: TObject);
begin
  if FylterByTarifaChk.Checked then
  begin
    OpenQueries;
    FMustUpdateQueries := True;
  end;
end;

procedure TInfoQueryFrame.ToolbarButton971Click(Sender: TObject);
begin
//
end;

procedure TInfoQueryFrame.qryFacturasMaquinaGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  Text := Sender.AsString;
  if DisplayText and AnsiStartsStr(sVentasPref, Text) and
    AnsiEndsStr(sVentasSuf, Text) then
      Text := Copy(Text, 1 + Length(sVentasPref), Pos(sVentasSuf, Text) - (1 + Length(sVentasPref)));
end;

end.
