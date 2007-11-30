 unit UAbrirCajaFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, DB, DBClient, Caja, midaslib;

type
  TAbrirCajaFrm = class(TForm)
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
    UsuariosComboBox: TComboBox;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ClientDataSetMontoGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure UsuariosComboBoxChange(Sender: TObject);
  private
    procedure ClientDataSetAbort(DataSet: TDataSet);
    procedure OpenDataSet;
  public
    procedure InitCajas;
    function GetMontos: TArrayOfTCajaReg;
    procedure PrintReport;
    procedure OpenCurrCaja;
  end;


var
  AbrirCajaFrm: TAbrirCajaFrm;

implementation

uses
  ServerMain, Utils, PreciosYTarifas, VisualUtils, ServerUtils, DateUtils,
  Reportes, Users;

{$R *.dfm}

procedure TAbrirCajaFrm.FormCreate(Sender: TObject);
begin
  Caption := Format(Caption, [MyGetHostName, DateToStr(Date)]);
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
    CanClose :=  QuestionDlg('La caja de %s será abierta con los siguentes montos: %s ¿Seguro que desea abrir la caja?',
      [UsuariosComboBox.Items[UsuariosComboBox.ItemIndex], MontosCaja + sLineBreak]) = mrYes;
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
var
  Caja: TCaja;
begin
  Caja := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  with Caja do
    with TAbrirCajaReport.Create(UsuariosComboBox.Items[UsuariosComboBox.ItemIndex],
       CajaName, Fecha, Hora, Montos) do
    try
      Generate;
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

procedure TAbrirCajaFrm.InitCajas;
var
  C, I, UIdx: Integer;
  Caja: TCaja;
begin
  GetUserList;
  UIdx := 0;
  for C := 0 to UserList.Count - 1 do
  begin
    Caja := TCaja.Create(Integer(UserList.Objects[C]));
    if Caja.Status = csClosed then
    begin
      I := UsuariosComboBox.Items.AddObject(UserList[C], Caja);
      if Caja.UId = ServerMainForm.CurrentUser.Id then
        UIdx := I;
    end else
      Caja.Free;
  end;
  if UsuariosComboBox.Items.Count = 0 then
    raise Exception.Create('No hay cajas cerradas');
  UsuariosComboBox.ItemIndex := UIdx;
  UsuariosComboBox.Enabled := ServerMainForm.CurrentUser.Id <= RootUserId;
  OpenDataSet;
end;

procedure TAbrirCajaFrm.OpenDataSet;
var
  C: Integer;
  Moneda: TTipoMoneda;
begin
  ClientDataSet.BeforeInsert := nil;
  ClientDataSet.BeforeDelete := nil;
  try
    ClientDataSet.Close;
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
  finally
    ClientDataSet.BeforeInsert := ClientDataSetAbort;
    ClientDataSet.BeforeDelete := ClientDataSetAbort;
  end;
end;

procedure TAbrirCajaFrm.FormDestroy(Sender: TObject);
var
  C: Integer;
begin
  for C := 0 to UsuariosComboBox.Items.Count - 1 do
    TCaja(UsuariosComboBox.Items.Objects[C]).Free;
end;

procedure TAbrirCajaFrm.UsuariosComboBoxChange(Sender: TObject);
begin
  OpenDataSet;
end;

procedure TAbrirCajaFrm.OpenCurrCaja;
var
  Caja: TCaja;
begin
  Caja := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  Caja.Abrir(GetMontos);
  if ServerMainForm.FCaja.UId = Caja.UId then
    ServerMainForm.FCaja.LoadData;
end;

end.
