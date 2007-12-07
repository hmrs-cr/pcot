unit UVentasFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, HMDBGrid, StdCtrls, TB97Ctls, TB97Tlbr, TB97,
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, Menus;

type
  TVentasFrame = class(TFrame)
    Dock971: TDock97;
    Toolbar974: TToolbar97;
    ToolbarSep974: TToolbarSep97;
    ShowLookupCodFrmBtn: TButton;
    ProdCodeEdt: TEdit97;
    Toolbar975: TToolbar97;
    TarifaComboBox: TComboBox;
    Dock972: TDock97;
    Toolbar971: TToolbar97;
    Label15: TLabel;
    TotalLbl: TLabel;
    VentasDBGrid: THMDBGrid;
    qryVentas: TZQuery;
    dsVentas: TDataSource;
    qryVentasId: TIntegerField;
    qryVentasMaquina: TStringField;
    qryVentasCajeroId: TIntegerField;
    qryVentasProdId: TStringField;
    qryVentasCantidad: TIntegerField;
    qryVentasDescripcion: TStringField;
    qryVentasPrecio: TFloatField;
    qryVentasTotal: TFloatField;
    qryVentasPrecios: TStringField;
    GrindPopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    procedure qryVentasBeforeDelete(DataSet: TDataSet);
    procedure qryVentasBeforePost(DataSet: TDataSet);
    procedure qryVentasCalcFields(DataSet: TDataSet);
    procedure qryVentasNewRecord(DataSet: TDataSet);
    procedure UpdateTotalLabel(DataSet: TDataSet);
    procedure ProdCodeEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ShowLookupCodFrmBtnClick(Sender: TObject);
    procedure TarifaComboBoxChange(Sender: TObject);
    procedure VentasDBGridDblClick(Sender: TObject);
    procedure VentasDBGridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GrindPopupMenuPopup(Sender: TObject);
    procedure Agregar1Click(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure FormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
  private
    { Private declarations }
  public
    constructor Create(AOwner: TComponent); override;
    procedure OpenQuery;
    procedure ClearVentasData;
    function GetTotal: Double;
  end;

const
  sVentasPref = '_Vnt';
  sVentasSuf = 'Vnt_';
  
function GetPrecioByTarifa(PreciosStr: string; TarifaId: Integer): Double;
function GetMaquinaVentasId: string;
implementation

uses
  PreciosYTarifas, UModulo, ServerMain, ServerUtils, Utils, UProdInventFrm,
  VisualUtils;

{$R *.dfm}

function GetPrecioByTarifa(PreciosStr: string; TarifaId: Integer): Double;
var
  S1: string;
  TempId: Integer;
begin
  Result := 0;
  while PreciosStr <> '' do
  begin
    S1 := ExtractStr(PreciosStr, ';');
    TempId := StrToInt(ExtractStr(S1, '='));
    if TempId = TarifaId then
    begin
      Result := StrToFloat(S1);
      Exit;
    end;
  end;
end;

{ TFrame1 }

constructor TVentasFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  TarifaComboBox.Items := GetTarifasList;
  TarifaComboBox.ItemIndex := 0; 
end;

function GetMaquinaVentasId: string;
begin
  Result := sVentasPref + MyGetHostName + sVentasSuf;
end;

procedure TVentasFrame.OpenQuery;
begin
  qryVentas.Close;
  qryVentas.Connection := Modulo.DBConnection;
  qryVentas.SQL.Text := 'SELECT * FROM VentasTmp WHERE Maquina like :MaquinaID ORDER BY Id';
  qryVentas.ParamByName('MaquinaID').AsString := GetMaquinaVentasId;
  qryVentas.Open;
  UpdateTotalLabel(nil);
end;

procedure TVentasFrame.qryVentasBeforeDelete(DataSet: TDataSet);
begin
  if qryVentasProdId.Value  <> '' then
    Modulo.ExecSQLQuery(Format('UPDATE Productos SET Existencia = Existencia + %d ' +
        'WHERE Id = ''%s''', [qryVentasCantidad.Value, qryVentasProdId.Value]));
end;

procedure TVentasFrame.qryVentasBeforePost(DataSet: TDataSet);
var
  Exist: Integer;
begin
  if (qryVentas.State = dsEdit) then
  begin
    Exist := Modulo.GetProdExistenciaByUser(qryVentasProdId.Value, ServerMainForm.CurrentUser.Id);
    if Exist - qryVentasCantidad.Value < 0 then
    begin
      ErrorDlg('A ingresado una cantidad de artículos mayor a la que hay disponible');
      qryVentas.Cancel;
      Abort;
    end;
  end;
end;

procedure TVentasFrame.qryVentasCalcFields(DataSet: TDataSet);
var
  Precio: Double;
begin
  Precio := StrToFloatDef(qryVentasPrecios.Value, -1);
  if Precio > 0 then
    qryVentasPrecio.Value := Precio
  else
    qryVentasPrecio.Value := GetPrecioByTarifa(qryVentasPrecios.Value,
       TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).Id);
  qryVentasTotal.Value := qryVentasPrecio.Value * qryVentasCantidad.Value;
end;

procedure TVentasFrame.qryVentasNewRecord(DataSet: TDataSet);
begin
  qryVentasMaquina.Value := GetMaquinaVentasId;
  qryVentasCantidad.Value := 0;
  qryVentasPrecio.Value := 0;
  qryVentasDescripcion.Value := '';
end;

procedure TVentasFrame.UpdateTotalLabel(DataSet: TDataSet);
var
  Tarifa: TTarifaTiempo; 
begin
  Tarifa := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]);
  TotalLbl.Caption := Tarifa.FormatCurr(GetTotal);
end;

procedure TVentasFrame.ProdCodeEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    ServerMainForm.AddProductoTolist(Trim(ProdCodeEdt.Text), qryVentas);
    ProdCodeEdt.Text := '';
  end;
end;

procedure TVentasFrame.ShowLookupCodFrmBtnClick(Sender: TObject);
var
  CodStr: string;
begin
  CodStr := LookupProdCod;
  if CodStr <> '' then
  begin
    ServerMainForm.AddProductoTolist(CodStr, qryVentas);
    ProdCodeEdt.Text := '';
  end;
end;

procedure TVentasFrame.TarifaComboBoxChange(Sender: TObject);
begin
  UpdateTotalLabel(nil);
end;

procedure TVentasFrame.VentasDBGridDblClick(Sender: TObject);
var
  ProdName, Precio: string;
begin
  if Trim(qryVentasProdId.Value) = '' then
  begin
    Precio := qryVentasPrecios.Value;
    if Precio = '' then
      Precio := '0';
    ProdName := qryVentasDescripcion.Value;
    if ProdName = '' then
      ProdName := 'producto fuera de inventario';
    if InputQuery('Precio de %s', 'Por favor escriba el precio de %s:',
      [ProdName], [ProdName], Precio) and (StrToFloatDef(Precio, -1) > 0) then
    begin
      EditRec(qryVentas);
      qryVentasPrecios.Value := Precio;
      PostRec(qryVentas);
    end;
  end;
end;

procedure TVentasFrame.VentasDBGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  DataSet: TDataSet;
begin
  DataSet := TDBGrid(Sender).DataSource.DataSet;
  if (Key = VK_RETURN) and (DataSet.State in [dsInsert, dsEdit]) then
    DataSet.Post;
end;

procedure TVentasFrame.ClearVentasData;
begin
  while not qryVentas.IsEmpty do
    qryVentas.Delete;
end;

function TVentasFrame.GetTotal: Double;
begin
  Result := Modulo.SumarCampo(qryVentasTotal);
end;

procedure TVentasFrame.GrindPopupMenuPopup(Sender: TObject);
begin
  Eliminar1.Enabled := VentasDBGrid.DataSource.DataSet.RecordCount > 0;
end;

procedure TVentasFrame.Agregar1Click(Sender: TObject);
begin
  VentasDBGrid.DataSource.DataSet.Append;
end;

procedure TVentasFrame.Eliminar1Click(Sender: TObject);
begin
  if (VentasDBGrid.DataSource.DataSet.RecordCount > 0) and
    (QuestionDlg('¿Está seguro que desea eliminar el registro seleccionado?') = mrYes) then
      VentasDBGrid.DataSource.DataSet.Delete;
end;

procedure TVentasFrame.FormatCurrField(Sender: TField; var Text: String;
  DisplayText: Boolean);
begin
  if DisplayText then
    Text := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).FormatCurr(Sender.AsFloat)
  else
    Text := Sender.AsString;
end;

end.
