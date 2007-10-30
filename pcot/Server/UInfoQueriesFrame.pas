unit UInfoQueriesFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, Grids, DBGrids, HMDBGrid, StdCtrls, HMDatePicker,
  ComCtrls, ToolWin, DB, ZAbstractRODataset, ZDataset;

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
    ToolBar1: TToolBar;
    PrintReportBtn: TToolButton;
    ToolButton2: TToolButton;
    FilterByHostInfoChk: TCheckBox;
    ToolButton1: TToolButton;
    FilterByDateInfoChk: TCheckBox;
    DatePicker1: THMDatePicker;
    FilterToLbl: TLabel;
    DatePicker2: THMDatePicker;
    qryTimeCancelFecha: TDateField;
    qryTimeCancelHora: TTimeField;
    qryTimeCancelRazon: TStringField;
    qryTimeCancelMaquina: TStringField;
    qryTimeCancelTimeStr: TStringField;
    qryTimeCancelCajero: TStringField;
    Bevel1: TBevel;
    procedure PrintReportBtnClick(Sender: TObject);
    procedure UpdateDataSetFiltered(Sender: TObject);
    procedure qryFacturasAfterClose(DataSet: TDataSet);
    procedure qryFacturasAfterOpen(DataSet: TDataSet);
    procedure qryFacturasAfterScroll(DataSet: TDataSet);
    procedure qryFacturasCalcFields(DataSet: TDataSet);
    procedure qryDetalleFacturaAfterOpen(DataSet: TDataSet);
  private
    FGetFactTotalQuery: TZReadOnlyQuery;
  public
    procedure OpenFacturasQuery(const Maquina: string;
      const StartDate: TDateTime = -1; const EndDate: TDateTime = -1); overload;

   procedure OpenTimeCancelQuery(const Maquina: string;
     const StartDate, EndDate: TDateTime); overload;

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
    '  (CONCAT(''Impreciones '', Impresora)) AS Descripcion,' + sLineBreak +
    '  Precio, ((Copias * Paginas) * Precio) AS Total' + sLineBreak +
    'FROM impresiones WHERE FactId = :Id AND ((Copias * Paginas) * Precio) > 0' + sLineBreak +
    'UNION ALL' + sLineBreak +
    'SELECT FactId, Cantidad, Descripcion, Precio, (Cantidad * Precio) AS Total FROM Ventas WHERE FactId = :Id AND (Cantidad * Precio)';

implementation

uses
  ServerMain, UModulo, UCobrarForm, Utils, PrintDBGrid;

{$R *.dfm}

constructor TInfoQueryFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FactdDBGrid.Width := ServerMainForm.UIConfig.ReadInteger('Status', 'FactdDBGrid.Width', FactdDBGrid.Width);
  FactdDBGrid.LoadOptions;
  DetailFactDBGrid.LoadOptions;
  qryDetalleFactura.SQL.Text := sDetailFactSQL;
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
end;

destructor TInfoQueryFrame.Destroy;
begin
  FactdDBGrid.SaveOptions;
  DetailFactDBGrid.SaveOptions;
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
end;

procedure TInfoQueryFrame.ResetDatePickerValues;
begin
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  UpdateDataSetFiltered(nil);
end;


procedure TInfoQueryFrame.UpdateEnabledControls;
begin
  PrintReportBtn.Enabled := qryFacturas.Active;
  FilterByDateInfoChk.Enabled := qryFacturas.Active;
  FilterByHostInfoChk.Enabled :=  qryFacturas.Active;
  DatePicker1.Enabled := qryFacturas.Active;
  DatePicker2.Enabled := qryFacturas.Active;
  //InfoDBGridEnabled := Modulo.qryTiempos.Active;
  FilterToLbl.Enabled := qryFacturas.Active;
end;

procedure TInfoQueryFrame.UpdateTotalLabels;
begin
 TotalFactLbl.Caption := FormatCurr(Modulo.SumarCampo(qryFacturasTotal));
end;

procedure TInfoQueryFrame.qryFacturasAfterClose(DataSet: TDataSet);
begin
  qryDetalleFactura.Close;
  FreeAndNil(FGetFactTotalQuery);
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
  if FGetFactTotalQuery = nil then
  begin
    FGetFactTotalQuery := TZReadOnlyQuery.Create(Self);
    FGetFactTotalQuery.Connection := Modulo.DBConnection;
    FGetFactTotalQuery.SQL.Text := 'SELECT SUM(Total) AS Total From  ( ' +
      qryDetalleFactura.SQL.Text +' ) AS FactTotal';
  end;
  FGetFactTotalQuery.Close;
  FGetFactTotalQuery.Params.ParamByName('Id').AsInteger := FactId;
  FGetFactTotalQuery.Open;
  Result := FGetFactTotalQuery.FieldByName('Total').AsFloat;
end;

procedure TInfoQueryFrame.qryDetalleFacturaAfterOpen(DataSet: TDataSet);
begin
  TotalFactDetailLbl.Caption := FormatCurr(GetFactTotal(qryFacturasId.Value));
end;

procedure TInfoQueryFrame.OpenFacturasQuery(const Maquina: string;
  const StartDate, EndDate: TDateTime);
var
  TempSQL: string;
begin
  qryFacturas.Close;

  TempSQL := 'SELECT Facturas.*, Users.Name AS Cajero FROM Facturas, Users WHERE ' +
    'Facturas.CajeroId = Users.Id ';

  if Maquina <> '' then
    TempSQL := Format('%s AND (Maquina LIKE ''%s'') ', [TempSQL, Maquina]);

  if (StartDate > -1) and (EndDate > -1) then
    TempSQL := Format('%s AND (Fecha BETWEEN ''%s'' AND ''%s'') ',
      [TempSQL, Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);

  TempSQL := TempSQL + ' ORDER By Fecha DESC, HORA DESC';

  qryFacturas.SQL.Text := TempSQL;
  qryFacturas.Open;
end;

procedure TInfoQueryFrame.CloseDataSets;
begin
  qryFacturas.Close;
  qryTimeCancel.Close;
end;

procedure TInfoQueryFrame.OpenTimeCancelQuery(const Maquina: string;
  const StartDate, EndDate: TDateTime);
var
  TempSQL: string;
begin
  qryTimeCancel.Close;

  TempSQL := 'SELECT DATE(TimeCanceled.Fecha) AS Fecha, TIME(TimeCanceled.Fecha) ' +
    'AS Hora, TimeCanceled.Maquina, TimeCanceled.Razon, ' +
    'TIME_FORMAT(SEC_TO_TIME(TimeCanceled.TiempoUso), ''%H:%i'') ' +
    'AS TimeStr, Users.Name AS Cajero FROM TimeCanceled, Users WHERE ' +
    'TimeCanceled.CajeroId = Users.Id ';

  if Maquina <> '' then
    TempSQL := Format('%s AND (Maquina LIKE ''%s'') ', [TempSQL, Maquina]);

  if (StartDate > -1) and (EndDate > -1) then
    TempSQL := Format('%s AND (Fecha BETWEEN ''%s 00:00:00'' AND ''%s 23:59:59'') ',
      [TempSQL, Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);

  TempSQL := TempSQL + ' ORDER By Fecha DESC';

  qryTimeCancel.SQL.Text := TempSQL;
  qryTimeCancel.Open;
end;

procedure TInfoQueryFrame.OpenQueries;
var
  StartD, EndD: TDateTime;
  Host: string;
begin
  Host := '';
  StartD := -1;
  EndD := -1;
  
  if FilterByHostInfoChk.Checked then
    Host := ServerMainForm.CurrentClient.HostName;

  if FilterByDateInfoChk.Checked then
  begin
    StartD := DatePicker1.Date;
    EndD := DatePicker2.Date;
  end;

  OpenFacturasQuery(Host, StartD, EndD);
  OpenTimeCancelQuery(Host, StartD, EndD);
end;

end.
