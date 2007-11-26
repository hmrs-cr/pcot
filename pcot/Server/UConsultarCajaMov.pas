unit UConsultarCajaMov;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, HMDatePicker, TB97Tlbr, TB97Ctls, TB97,
  Grids, DBGrids, HMDBGrid, DB, ZAbstractRODataset, ZDataset, ActnList, Caja;

type
  TConsultaCajaMovFrm = class(TForm)
    Dock971: TDock97;
    Toolbar971: TToolbar97;
    FilterToLbl: TLabel;
    FilterByDateInfoChk: TCheckBox;
    DatePicker1: THMDatePicker;
    DatePicker2: THMDatePicker;
    Toolbar972: TToolbar97;
    CajeroComboBox: TComboBox;
    FilterByCajeroChk: TCheckBox;
    Toolbar973: TToolbar97;
    FiltByCajaChk: TCheckBox;
    CajaComboBox: TComboBox;
    Toolbar975: TToolbar97;
    ToolbarButton971: TToolbarButton97;
    ToolbarButton972: TToolbarButton97;
    ToolbarSep971: TToolbarSep97;
    HMDBGrid1: THMDBGrid;
    Splitter1: TSplitter;
    Panel1: TPanel;
    qryCajaMovs: TZReadOnlyQuery;
    dsCajaMovs: TDataSource;
    ActionList1: TActionList;
    ImprimirCmd: TAction;
    CerrarCmd: TAction;
    qryCajaMovsTipoMov: TStringField;
    qryCajaMovsCaja: TStringField;
    qryCajaMovsFecha: TDateField;
    qryCajaMovsHora: TTimeField;
    qryCajaMovsCajero: TStringField;
    qryMontosApertura: TZReadOnlyQuery;
    qryMontosCierre: TZReadOnlyQuery;
    dsMontosCierre: TDataSource;
    dsMontosApertura: TDataSource;
    qryCajaMovsId: TIntegerField;
    Panel2: TPanel;
    MontosCierreDBGrid: THMDBGrid;
    MontosAperturaDBGrid: THMDBGrid;
    MontosLbl: TLabel;
    qryMontosAperturaCurSymb: TStringField;
    qryMontosAperturaMonto: TFloatField;
    qryMontosCierreCurSymb: TStringField;
    qryMontosCierreMontoApertura: TFloatField;
    qryMontosCierreMontoEgresos: TFloatField;
    qryMontosCierreMontoRegistrado: TFloatField;
    qryMontosCierreMontoCierre: TFloatField;
    qryMontosCierreDiferencia: TFloatField;
    procedure ReopenQuery(Sender: TObject);
    procedure CajeroComboBoxChange(Sender: TObject);
    procedure CajaComboBoxChange(Sender: TObject);
    procedure UpdateDate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure qryCajaMovsTipoMovGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure CerrarCmdExecute(Sender: TObject);
    procedure qryMontosAperturaCurSymbGetText(Sender: TField;
      var Text: String; DisplayText: Boolean);
    procedure qryMontosAperturaMontoGetText(Sender: TField;
      var Text: String; DisplayText: Boolean);
    procedure qryMontosCierreCalcFields(DataSet: TDataSet);
    procedure FormatFloatCurr(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure MontosCierreDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure ImprimirCmdExecute(Sender: TObject);
  private
    FCierreMontosApertura: TArrayOfTCajaReg;
    FCierreMontosEgresos: TArrayOfTCajaReg;
    FCierreMontosRegistrado: TArrayOfTCajaReg;
    FCierreMontosCierre: TArrayOfTCajaReg;
    FAperturaMontos: TArrayOfTCajaReg;
    procedure InitMontosApertura;
    procedure InitMontosCierre;

    procedure OpenCajaMovs;
    procedure OpenMontosApertura;
    procedure OpenMontosCierre;
    procedure qryCajaMovsAfterScroll(DataSet: TDataSet);
  public
    { Public declarations }
  end;

var
  ConsultaCajaMovFrm: TConsultaCajaMovFrm;

implementation

uses
  UModulo, ServerMain, PreciosYTarifas, Utils, Reportes;

{$R *.dfm}

{ TConsultaCajaMovFrm }

procedure TConsultaCajaMovFrm.OpenCajaMovs;
var
  WhereClause: string;
begin
  qryCajaMovs.AfterScroll := nil;
  qryCajaMovs.Close;
  qryCajaMovs.Connection := Modulo.DBConnection;

  WhereClause := '';

  if FilterByDateInfoChk.Checked then
    WhereClause := Format(' AND Fecha BETWEEN ''%s'' AND ''%s'' ',
      [Date2SQLDate(DatePicker1.Date), Date2SQLDate(DatePicker2.Date)]);

  if FilterByCajeroChk.Checked then
    WhereClause := Format(' %s AND UserId = %d ',
      [WhereClause, Integer(CajeroComboBox.Items.Objects[CajeroComboBox.ItemIndex])]);

  if FiltByCajaChk.Checked then
    WhereClause := Format(' %s AND Caja like ''%s'' ', [WhereClause, CajaComboBox.Items[CajaComboBox.ItemIndex]]);


  qryCajaMovs.SQL.Text := 'SELECT CajaMov.*, Users.Name AS Cajero FROM ' +
    'CajaMov, Users WHERE CajaMov.UserId = Users.Id ' + WhereClause + ' ORDER BY Fecha DESC, Hora DESC';
  qryCajaMovs.Open;
  qryCajaMovs.AfterScroll := qryCajaMovsAfterScroll;
  qryCajaMovsAfterScroll(qryCajaMovs);
end;

procedure TConsultaCajaMovFrm.ReopenQuery(Sender: TObject);
begin
  OpenCajaMovs;
end;

procedure TConsultaCajaMovFrm.CajeroComboBoxChange(Sender: TObject);
begin
  if FilterByCajeroChk.Checked then
    OpenCajaMovs;
end;

procedure TConsultaCajaMovFrm.CajaComboBoxChange(Sender: TObject);
begin
  if FiltByCajaChk.Checked then
    OpenCajaMovs;
end;

procedure TConsultaCajaMovFrm.UpdateDate(Sender: TObject);
begin
  if FiltByCajaChk.Checked then
    OpenCajaMovs;
end;

procedure TConsultaCajaMovFrm.FormCreate(Sender: TObject);
begin
  with TZReadOnlyQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Id, Name FROM Users ORDER BY Name';
    Open;
    First;
    while not Eof do
    begin
      CajeroComboBox.Items.AddObject(FieldByName('Name').AsString,
        TObject(FieldByName('Id').AsInteger));
      Next;
    end;
    Close;
    SQL.Text := 'SELECT Caja FROM Egresos GROUP BY Caja ORDER BY Caja';
    Open;
    while not Eof do
    begin
      CajaComboBox.Items.Add(FieldByName('Caja').AsString);
      Next;
    end;
  finally
    Free;
  end;
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  if CajaComboBox.Items.Count = 0 then
    CajaComboBox.Items.Add(ServerMainForm.FCaja.CajaName);
  CajeroComboBox.ItemIndex := CajeroComboBox.Items.IndexOf(ServerMainForm.CurrentUser.UserName);
  CajaComboBox.ItemIndex := CajaComboBox.Items.IndexOf(ServerMainForm.FCaja.CajaName);
  if CajaComboBox.ItemIndex < 0 then
    CajaComboBox.ItemIndex := 0;
  OpenCajaMovs;
end;

procedure TConsultaCajaMovFrm.qryCajaMovsTipoMovGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
  begin
    if SameText(Sender.AsString, 'Open') then
      Text := 'Apertura'
    else if SameText(Sender.AsString, 'Close') then
      Text := 'Cierre'
    else
      Text := 'Desconocido';
  end else
    Text := Sender.AsString;
end;

procedure TConsultaCajaMovFrm.qryCajaMovsAfterScroll(DataSet: TDataSet);
begin
    if SameText(qryCajaMovsTipoMov.Value, 'Open') then
      OpenMontosApertura
    else if SameText(qryCajaMovsTipoMov.Value, 'Close') then
      OpenMontosCierre
    else begin
      MontosCierreDBGrid.Visible := False;
      MontosAperturaDBGrid.Visible := False;
      MontosLbl.Caption := '';
      qryMontosApertura.Close;
      qryMontosCierre.Close;
    end;
end;

procedure TConsultaCajaMovFrm.OpenMontosApertura;
begin
  qryMontosApertura.Close;
  qryMontosCierre.Close;
  qryMontosApertura.Connection := Modulo.DBConnection;
  MontosAperturaDBGrid.Align := alClient;
  MontosAperturaDBGrid.Visible := True;
  MontosCierreDBGrid.Visible := False;
  MontosLbl.Caption := 'Montos de apertura:';
  qryMontosApertura.SQL.Text := Format('SELECT * FROM CajaMovMontos WHERE CajaMovId = %d',
    [qryCajaMovsId.Value]);
  qryMontosApertura.Open;
end;

procedure TConsultaCajaMovFrm.OpenMontosCierre;
begin
  qryMontosApertura.Close;
  qryMontosCierre.Close;
  qryMontosCierre.Connection := Modulo.DBConnection;
  MontosCierreDBGrid.Align := alClient;
  MontosAperturaDBGrid.Visible := False;
  MontosCierreDBGrid.Visible := True;
  MontosLbl.Caption := 'Montos de cierre:';
  qryMontosCierre.SQL.Text := Format('SELECT CajaCierreMontos.*, ' +
    'CajaMovMontos.Monto AS MontoCierre  FROM CajaCierreMontos, CajaMovMontos ' +
    'WHERE CajaCierreMontos.CajaCierreId = %d AND CajaMovMontos.CajaMovId = %d AND CajaCierreMontos.CurSymb = CajaMovMontos.CurSymb',
    [qryCajaMovsId.Value, qryCajaMovsId.Value]);
  qryMontosCierre.Open;
end;

procedure TConsultaCajaMovFrm.CerrarCmdExecute(Sender: TObject);
begin
  Close;
end;

procedure TConsultaCajaMovFrm.qryMontosAperturaCurSymbGetText(
  Sender: TField; var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := CurrSymbToCurrName(Sender.AsString)
  else
    Text := Sender.AsString;
end;

procedure TConsultaCajaMovFrm.qryMontosAperturaMontoGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, qryMontosAperturaCurSymb.Value)
  else
    Text := Sender.AsString;
end;

procedure TConsultaCajaMovFrm.qryMontosCierreCalcFields(DataSet: TDataSet);
begin
  qryMontosCierreDiferencia.Value := qryMontosCierreMontoCierre.Value -
    ((qryMontosCierreMontoApertura.Value - qryMontosCierreMontoEgresos.Value) +
      qryMontosCierreMontoRegistrado.Value)
end;

procedure TConsultaCajaMovFrm.FormatFloatCurr(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, qryMontosCierreCurSymb.Value)
  else
    Text := Sender.AsString;
end;

procedure TConsultaCajaMovFrm.MontosCierreDBGridDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if qryMontosCierreDiferencia.Value < 0 then
  begin
    MontosCierreDBGrid.Canvas.Font.Color := clRed;
    MontosCierreDBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TConsultaCajaMovFrm.ImprimirCmdExecute(Sender: TObject);
var
  Reporte: TCajaReport;
begin
  Reporte := nil; 
  if SameText(qryCajaMovsTipoMov.Value, 'Open') then
  begin
    InitMontosApertura;
    Reporte := TAbrirCajaReport.Create(qryCajaMovsCajero.Value, qryCajaMovsCaja.Value,
      qryCajaMovsFecha.Value, qryCajaMovsHora.Value, FAperturaMontos);
  end else
  if SameText(qryCajaMovsTipoMov.Value, 'Close') then
  begin
    InitMontosCierre;
    Reporte := TCerrarCajaReport.Create(qryCajaMovsCajero.Value, qryCajaMovsCaja.Value,
      qryCajaMovsFecha.Value, qryCajaMovsHora.Value, FCierreMontosApertura,
        FCierreMontosEgresos, FCierreMontosRegistrado, FCierreMontosCierre);
  end;
  try
    if Reporte <> nil then
    begin
      Reporte.Generate;
      Reporte.CloseFileStream;
      Reporte.Show;
    end;
  finally
    Reporte.Free;
  end;
end;

procedure TConsultaCajaMovFrm.InitMontosCierre;
begin
  SetLength(FCierreMontosApertura, qryMontosCierre.RecordCount);
  SetLength(FCierreMontosEgresos, qryMontosCierre.RecordCount);
  SetLength(FCierreMontosRegistrado, qryMontosCierre.RecordCount);
  SetLength(FCierreMontosCierre, qryMontosCierre.RecordCount);

  qryMontosCierre.DisableControls;
  try
    qryMontosCierre.First;
    while not qryMontosCierre.Eof do
    begin
      with FCierreMontosApertura[qryMontosCierre.RecNo - 1] do
      begin
        CurrSymb := qryMontosCierreCurSymb.Value;
        Monto := qryMontosCierreMontoApertura.Value;
      end;
      with FCierreMontosEgresos[qryMontosCierre.RecNo - 1] do
      begin
        CurrSymb := qryMontosCierreCurSymb.Value;
        Monto := qryMontosCierreMontoEgresos.Value;
      end;
      with FCierreMontosRegistrado[qryMontosCierre.RecNo - 1] do
      begin
        CurrSymb := qryMontosCierreCurSymb.Value;
        Monto := qryMontosCierreMontoRegistrado.Value;
      end;
      with FCierreMontosCierre[qryMontosCierre.RecNo - 1] do
      begin
        CurrSymb := qryMontosCierreCurSymb.Value;
        Monto := qryMontosCierreMontoCierre.Value;
      end;
      qryMontosCierre.Next;
    end;
  finally
    qryMontosCierre.EnableControls;
  end
end;

procedure TConsultaCajaMovFrm.InitMontosApertura;
begin
  SetLength(FAperturaMontos, qryMontosApertura.RecordCount);
  qryMontosApertura.DisableControls;
  try
    qryMontosApertura.First;
    while not qryMontosApertura.Eof do
    begin
      with FAperturaMontos[qryMontosApertura.RecNo - 1] do
      begin
        CurrSymb := qryMontosAperturaCurSymb.Value;
        Monto := qryMontosAperturaMonto.Value;
      end;
      qryMontosApertura.Next;
    end;
  finally
    qryMontosApertura.EnableControls;
  end;
end;

end.
