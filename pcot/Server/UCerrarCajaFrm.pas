unit UCerrarCajaFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, DB, DBClient, Caja;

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
    procedure FormCreate(Sender: TObject);
    procedure FormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure ClientDataSetCalcFields(DataSet: TDataSet);
    procedure PreciosDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
     procedure ClientDataSetAbort(DataSet: TDataSet);
  public
     MontosApertura: TArrayOfTCajaReg;
     MontosEgresos: TArrayOfTCajaReg;
     MontosRegistrado: TArrayOfTCajaReg;
     MontosCierre: TArrayOfTCajaReg;
     procedure InitMontos;
     procedure PrintReport;
  end;

var
  CerrarCajaFrm: TCerrarCajaFrm;

implementation
uses
  ServerUtils, ServerMain, Utils, PreciosYTarifas, zAbstractRODataset,
  ZAbstractDataset, ZDataset, UModulo, VisualUtils;

{$R *.dfm}

procedure TCerrarCajaFrm.ClientDataSetAbort(DataSet: TDataSet);
begin
  Abort;
end;

procedure TCerrarCajaFrm.FormCreate(Sender: TObject);

  function GetMontRegistrado(const CurrSymb: string): Double;
  const
    sDetailFactSQL =
      'SELECT MontoCobrado AS Total FROM Tiempos WHERE Caja like :Caja AND TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT ((Copias * Paginas) * Precio) AS Total FROM Impresiones WHERE Caja like :Caja AND TarifaCurSymb like :CurrSymb AND  ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now' + sLineBreak +
      'UNION ALL' + sLineBreak +
      'SELECT (Cantidad * Precio) AS Total FROM Ventas WHERE Caja like :Caja AND TarifaCurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now';

  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT SUM(Total) AS Total FROM (%s) AS T', [sDetailFactSQL]);
      ParamByName('StartDate').AsDateTime := ServerMainForm.FCaja.Fecha + ServerMainForm.FCaja.Hora;
      ParamByName('Now').AsDateTime := Now;
      ParamByName('CurrSymb').AsString := CurrSymb;
      ParamByName('Caja').AsString := ServerMainForm.FCaja.CajaName;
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
      SQL.Text := 'SELECT SUM(Monto) AS Total FROM Egresos WHERE Caja like :Caja AND CurSymb like :CurrSymb AND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now';
      ParamByName('StartDate').AsDateTime := ServerMainForm.FCaja.Fecha + ServerMainForm.FCaja.Hora;
      ParamByName('Now').AsDateTime := Now;
      ParamByName('CurrSymb').AsString := CurrSymb;
      ParamByName('Caja').AsString := ServerMainForm.FCaja.CajaName;
      Open;
      Result := FieldByName('Total').AsFloat;
    finally
      Free;
    end;
  end;
  
var
  C: Integer;
begin
  Caption := Format(Caption, [MyGetHostName, DateToStr(Date)]);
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
      ClientDataSetEgresos.Value := GetMontoEgresos(Montos[C].CurrSymb);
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
    CanClose :=  QuestionDlg('%sLa caja será cerrada con los siguentes montos por ' +
      'el cajero %s: %s ¿Seguro que desea cerrar la caja?',
      [MontosNegativosStr, ServerMainForm.CurrentUser.UserName, MontosCaja + sLineBreak]) = mrYes;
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

procedure TCerrarCajaFrm.PrintReport;
begin
  with ServerMainForm.FCaja do
    with TCerrarCajaReport.Create(UserName, CajaName, Fecha, Hora, MontosApertura,
      MontosEgresos, MontosRegistrado, MontosCierre) do
    try
      Generate;
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

end.
