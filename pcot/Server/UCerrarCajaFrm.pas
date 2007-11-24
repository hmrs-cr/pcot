unit UCerrarCajaFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, DB, DBClient;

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
    procedure FormCreate(Sender: TObject);
    procedure FormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure ClientDataSetCalcFields(DataSet: TDataSet);
    procedure PreciosDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
     procedure ClientDataSetAbort(DataSet: TDataSet);
  public
    { Public declarations }
  end;

var
  CerrarCajaFrm: TCerrarCajaFrm;

implementation
uses
  IdStack, Caja, ServerMain, Utils, PreciosYTarifas, zAbstractRODataset,
  ZAbstractDataset, ZDataset, UModulo;

{$R *.dfm}

procedure TCerrarCajaFrm.ClientDataSetAbort(DataSet: TDataSet);
begin
  Abort;
end;

procedure TCerrarCajaFrm.FormCreate(Sender: TObject);

  function GetMontRegistrado(const CurrSymb: string): Double;
  const
    { TODO : Agregar al WHERE el nombre de la caja }
    sDetailFactSQL =
      'SELECT MontoCobrado AS Total FROM Tiempos WHERE TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT ((Copias * Paginas) * Precio) AS Total FROM Impresiones WHERE TarifaCurSymb like :CurrSymb AND  ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT (Cantidad * Precio) AS Total FROM Ventas WHERE TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now';

  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT SUM(Total) AS Total FROM (%s) AS T', [sDetailFactSQL]);
      ParamByName('StartDate').AsDateTime := ServerMainForm.FCaja.Fecha + ServerMainForm.FCaja.Hora;
      ParamByName('Now').AsDateTime := Now;
      ParamByName('CurrSymb').AsString := CurrSymb;
      Open;
      Result := FieldByName('Total').AsFloat; 
    finally
      Free;
    end;
  end;
  
var
  C: Integer;
begin
  Caption := Format(Caption, [GStack.HostName, DateToStr(Date)]);
  ClientDataSet.CreateDataSet;
  ClientDataSet.Open;
  with ServerMainForm.FCaja do
  begin
    OpenLbl.Caption := Format(OpenLbl.Caption, [DateToStr(Fecha),
      TimeToStr(Hora), UserName]);
    for C := 0 to Length(Montos) - 1 do
    begin
      ClientDataSet.Append;
      ClientDataSetMonedanombre.Value := CurrSymbToCurrName(Montos[C].CurrSymb);
      ClientDataSetMonedaSimb.Value := Montos[C].CurrSymb;
      ClientDataSetApertura.Value := Montos[C].Monto;
      ClientDataSetEgresos.Value := 0; { TODO : Incluir la suma de todos los egresos }
      ClientDataSetRegistrado.Value := GetMontRegistrado(Montos[C].CurrSymb);
    end;
  end;
  ClientDataSet.First;
  ClientDataSet.BeforeInsert := ClientDataSetAbort;
  ClientDataSet.BeforeDelete := ClientDataSetAbort;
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
begin
  ClientDataSetDiferencia.Value :=
    ClientDataSetCierre.Value - ((ClientDataSetApertura.Value - ClientDataSetEgresos.Value) +
      ClientDataSetRegistrado.Value)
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

end.
