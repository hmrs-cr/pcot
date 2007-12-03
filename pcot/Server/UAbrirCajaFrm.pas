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
  Reportes, Users, UCobrarForm, Printers;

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

type
  TAbrirCajaTicket = class(TPrintTicket)
    FUsuario: string;
    FCaja: string;
    FFecha: TDateTime;
    FHora: TDateTime;
    FMontos: TArrayOfTCajaReg;
  public
    constructor Create(const Usuario, Caja: string; const Fecha, Hora: TDateTime;
      const Monstos: TArrayOfTCajaReg);
    procedure Print; override;
  end;

procedure TAbrirCajaFrm.PrintReport;
var
  Caja: TCaja;
begin
  Caja := TCaja(UsuariosComboBox.Items.Objects[UsuariosComboBox.ItemIndex]);
  with Caja do
    with TAbrirCajaTicket{TAbrirCajaReport}.Create(GetFullUserName(Caja.UId),
       CajaName, Fecha, Hora, Montos) do
    try
      {Generate;
      CloseFileStream;
      Show; }
        Print;
    finally
      Free;
    end;
end;

procedure TAbrirCajaFrm.InitCajas;
var
  C, I, UIdx: Integer;
  Caja: TCaja;
begin
  if (not ServerMainForm.CurrentUser.CanOpenCaja) and
    (ServerMainForm.FCaja.Status = csOpened) then
    ErrorDlg('La caja de %s se encuentra abierta', [ServerMainForm.CurrentUser.UserName], True);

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
  UsuariosComboBox.Enabled := ServerMainForm.CurrentUser.CanOpenCaja;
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

{ TAbrirCajaTicket }

constructor TAbrirCajaTicket.Create(const Usuario, Caja: string;
  const Fecha, Hora: TDateTime; const Monstos: TArrayOfTCajaReg);
begin
  inherited Create;
  FUsuario := Usuario;
  FCaja := Caja;
  FFecha := Fecha;
  FHora := Hora;
  FMontos := Monstos;
end;

procedure TAbrirCajaTicket.Print;
var
  C: Integer;
  CurrSymb: string;
begin
  FFactLines.Add(UpperCase(CentrarStr(Application.MainForm.Caption)));
  FFactLines.Add(CentrarStr(DateToStr(FFecha) + ' ' + TimeToStr(FHora)));
  FFactLines.Add('');
  FFactLines.Add(CentrarStr('Apertura de caja'));
  FFactLines.Add('');
  FFactLines.Add('Cajero: ' + FUsuario);
  FFactLines.Add('');


  for C := 0 to Length(FMontos) - 1 do
  begin
    CurrSymb := FMontos[C].CurrSymb;
    FFactLines.Add(CurrSymbToCurrName(CurrSymb) + ': ' + MyFormatCurr(FMontos[C].Monto, CurrSymb));
  end;
  FFactLines.Add(StringOfChar('-', FPaperWidth));

  C := Printers.Printer.Printers.IndexOf(FPrinter);
  if C >= 0 then
  begin
    Printers.Printer.PrinterIndex := C;
    Printers.Printer.Title := 'Apertura de caja';
    InitTiketPrinterFont;
    PrintStrings(FFactLines);
  end else
     SaveStringsToFile('Apertura de caja');
end;

end.
