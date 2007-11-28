unit UAbrirCajaFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, DB, DBClient, Caja, midaslib;

type
  TAbrirCajaFrm = class(TForm)
    CajeroLbl: TLabel;
    PreciosDBGrid: THMDBGrid;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    ClientDataSet: TClientDataSet;
    DataSource: TDataSource;
    ClientDataSetMonedaId: TIntegerField;
    ClientDataSetMonedanombre: TStringField;
    ClientDataSetMonedaSimb: TStringField;
    ClientDataSetMonto: TFloatField;
    ImpRepChk: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure ClientDataSetMontoGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    procedure ClientDataSetAbort(DataSet: TDataSet);
  public
    function GetMontos: TArrayOfTCajaReg;
    procedure PrintReport;
  end;


var
  AbrirCajaFrm: TAbrirCajaFrm;

implementation

uses
  ServerMain, Utils, PreciosYTarifas, VisualUtils, ServerUtils, DateUtils,
  Reportes;

{$R *.dfm}

procedure TAbrirCajaFrm.FormCreate(Sender: TObject);
var
  C: Integer;
  Moneda: TTipoMoneda;
begin
  Caption := Format(Caption, [MyGetHostName, DateToStr(Date)]);
  CajeroLbl.Caption := Format(CajeroLbl.Caption, [ServerMainForm.CurrentUser.UserName]);
  ClientDataSet.CreateDataSet;
  ClientDataSet.Open;
  GetMonedasList;
  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    ClientDataSet.Append;
    ClientDataSetMonedaId.Value := Moneda.Id;
    ClientDataSetMonedanombre.Value := Moneda.Nombre;
    ClientDataSetMonedaSimb.Value := Moneda.Simbolo;
    ClientDataSetMonto.Value := 0;
    ClientDataSet.Post;
  end;
  ClientDataSet.First;
  ClientDataSet.BeforeInsert := ClientDataSetAbort;
  ClientDataSet.BeforeDelete := ClientDataSetAbort;
end;

procedure TAbrirCajaFrm.ClientDataSetMontoGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := MyFormatCurr(Sender.AsFloat, ClientDataSetMonedaSimb.Value)
  else
    Text := Sender.AsString;
end;

procedure TAbrirCajaFrm.ClientDataSetAbort(DataSet: TDataSet);
begin
  Abort;
end;

procedure TAbrirCajaFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  MontosCaja: string;
begin
  if ModalResult = mrOk then
  begin
    MontosCaja := sLineBreak + sLineBreak;
    ClientDataSet.DisableControls;
    try
      ClientDataSet.First;
      while not ClientDataSet.Eof do
      begin
        MontosCaja := MontosCaja + ClientDataSetMonedanombre.Value + #9 +
          MyFormatCurr(ClientDataSetMonto.Value, ClientDataSetMonedaSimb.Value) + sLineBreak;
        ClientDataSet.Next;
      end;
    finally
      ClientDataSet.EnableControls;
    end;
    ClientDataSet.First;
    CanClose :=  QuestionDlg('La caja será abierta con los siguentes montos por el cajero %s: %s ¿Seguro que desea abrir la caja?',
      [ServerMainForm.CurrentUser.UserName, MontosCaja + sLineBreak]) = mrYes;
    if CanClose then
    begin
      { ??? }
    end;
  end;
end;

function TAbrirCajaFrm.GetMontos: TArrayOfTCajaReg;
begin
  SetLength(Result, ClientDataSet.RecordCount);
  ClientDataSet.DisableControls;
  try
    ClientDataSet.First;
    while not ClientDataSet.Eof do
    begin
      with Result[ClientDataSet.RecNo - 1] do
      begin
        CurrSymb := ClientDataSetMonedaSimb.Value;
        Monto := ClientDataSetMonto.Value;
      end;
      ClientDataSet.Next;
    end;
  finally
    ClientDataSet.EnableControls;
  end;
end;

procedure TAbrirCajaFrm.PrintReport;
begin
  with ServerMainForm.FCaja do
    with TAbrirCajaReport.Create(UserName, CajaName, Fecha, Hora, Montos) do
    try
      Generate;
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

end.
