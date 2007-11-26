unit UConsultarEgresosFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, HMDatePicker, TB97, TB97Tlbr, Grids,
  DBGrids, HMDBGrid, TB97Ctls, DB, ZAbstractRODataset, ZDataset, ActnList;

type
  TConsultarEgresosFrm = class(TForm)
    Dock971: TDock97;
    Toolbar971: TToolbar97;
    FilterByDateInfoChk: TCheckBox;
    DatePicker1: THMDatePicker;
    FilterToLbl: TLabel;
    DatePicker2: THMDatePicker;
    Toolbar972: TToolbar97;
    CajeroComboBox: TComboBox;
    FilterByCajeroChk: TCheckBox;
    Toolbar973: TToolbar97;
    FiltByCajaChk: TCheckBox;
    CajaComboBox: TComboBox;
    Toolbar974: TToolbar97;
    FiltByMonedaChk: TCheckBox;
    MonedaComboBox: TComboBox;
    Toolbar975: TToolbar97;
    ToolbarButton971: TToolbarButton97;
    ToolbarButton972: TToolbarButton97;
    ToolbarSep971: TToolbarSep97;
    HMDBGrid1: THMDBGrid;
    Panel1: TPanel;
    qryEgresos: TZReadOnlyQuery;
    DataSource: TDataSource;
    ActionList1: TActionList;
    ImprimirCmd: TAction;
    CerrarCmd: TAction;
    qryEgresosMonto: TFloatField;
    qryEgresosCurSymb: TStringField;
    qryEgresosFecha: TDateField;
    qryEgresosHora: TTimeField;
    qryEgresosCajero: TStringField;
    qryEgresosConcepto: TStringField;
    qryEgresosCaja: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure ReopenQuery(Sender: TObject);
    procedure CajeroComboBoxChange(Sender: TObject);
    procedure CajaComboBoxChange(Sender: TObject);
    procedure MonedaComboBoxChange(Sender: TObject);
    procedure ImprimirCmdExecute(Sender: TObject);
    procedure CerrarCmdExecute(Sender: TObject);
    procedure qryEgresosCurSymbGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure qryEgresosMontoGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure UpdateDate(Sender: TObject);
  private
    procedure OpenEgresos;
  public
    { Public declarations }
  end;

var
  ConsultarEgresosFrm: TConsultarEgresosFrm;

implementation

uses
  UModulo, ServerMain, PreciosYTarifas, PrintDBGrid, Utils;

{$R *.dfm}

procedure TConsultarEgresosFrm.FormCreate(Sender: TObject);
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
  MonedaComboBox.Items := GetMonedasList;
  MonedaComboBox.ItemIndex := 0;
  CajaComboBox.ItemIndex := CajaComboBox.Items.IndexOf(ServerMainForm.FCaja.CajaName);
  if CajaComboBox.ItemIndex < 0 then
    CajaComboBox.ItemIndex := 0;

  OpenEgresos;
end;

procedure TConsultarEgresosFrm.OpenEgresos;
var
  WhereClause: string;
begin
  qryEgresos.Close;
  qryEgresos.Connection := Modulo.DBConnection;

  WhereClause := '';
  if FilterByDateInfoChk.Checked then
    WhereClause := Format(' AND Fecha BETWEEN ''%s'' AND ''%s'' ',
      [Date2SQLDate(DatePicker1.Date), Date2SQLDate(DatePicker2.Date)]);

  if FilterByCajeroChk.Checked then
    WhereClause := Format(' %s AND UserId = %d ',
      [WhereClause, Integer(CajeroComboBox.Items.Objects[CajeroComboBox.ItemIndex])]);

  if FiltByCajaChk.Checked then
    WhereClause := Format(' %s AND Caja like ''%s'' ', [WhereClause, CajaComboBox.Items[CajaComboBox.ItemIndex]]);

  if FiltByMonedaChk.Checked then
    WhereClause := Format(' %s AND CurSymb like ''%s'' ',
      [WhereClause, TTipoMoneda(MonedaComboBox.Items.Objects[MonedaComboBox.ItemIndex]).Simbolo]);

  qryEgresos.SQL.Text := 'SELECT Egresos.*, Users.Name AS Cajero FROM Egresos, ' +
    'Users WHERE Egresos.UserId = Users.Id ' +  WhereClause + ' ORDER BY Fecha DESC, Hora DESC';
  qryEgresos.Open;
end;

procedure TConsultarEgresosFrm.ReopenQuery(Sender: TObject);
begin
  OpenEgresos;
end;

procedure TConsultarEgresosFrm.CajeroComboBoxChange(Sender: TObject);
begin
 if FilterByCajeroChk.Checked then
    OpenEgresos;
end;

procedure TConsultarEgresosFrm.CajaComboBoxChange(Sender: TObject);
begin
  if FiltByCajaChk.Checked then
    OpenEgresos;
end;

procedure TConsultarEgresosFrm.MonedaComboBoxChange(Sender: TObject);
begin
  if FiltByMonedaChk.Checked then
    OpenEgresos;
end;

procedure TConsultarEgresosFrm.ImprimirCmdExecute(Sender: TObject);
begin
  PrintGrid(HMDBGrid1, 'Lista de egresos');
end;

procedure TConsultarEgresosFrm.CerrarCmdExecute(Sender: TObject);
begin
  Close;
end;

procedure TConsultarEgresosFrm.qryEgresosCurSymbGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := CurrSymbToCurrName(Sender.AsString)
  else
    Text := Sender.AsString;
end;

procedure TConsultarEgresosFrm.qryEgresosMontoGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, qryEgresosCurSymb.Value)
  else
    Text := Sender.AsString;
end;

procedure TConsultarEgresosFrm.UpdateDate(Sender: TObject);
begin
  if FilterByDateInfoChk.Checked then
    OpenEgresos;
end;

end.
