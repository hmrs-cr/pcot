unit UNuevoEgresoFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TNuevoEgresoFrm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    TipoMonedaCombo: TComboBox;
    Label3: TLabel;
    MontoEdt: TEdit;
    Aceptar: TButton;
    Cancelar: TButton;
    ConceptoEdt: TMemo;
    RecibidoPorEdt: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    RepLabel: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure MontoEdtKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  NuevoEgresoFrm: TNuevoEgresoFrm;

function NuevoEgreso(var Concepto, TipoMoneda,
  RecibidoPor: string; var Monto: Double): Boolean;
procedure PrintEgreso(const Concepto, TipoMoneda,
  RecibidoPor: string; const Monto: Double);

implementation

uses
  PreciosYTarifas, Utils, VisualUtils, ServerMain, UCobrarForm, Users, Printers;

{$R *.dfm}

type
  TEgresoTicket = class(TPrintTicket)
    FConcepto: string;
    FTipoMoneda: string;
    FRecibidoPor: string;
    FMonto: Double;
  public
    constructor Create(const Concepto, TipoMoneda,
       RecibidoPor: string; const Monto: Double);
    procedure Print; override;
  end;

procedure PrintEgreso(const Concepto, TipoMoneda,
  RecibidoPor: string; const Monto: Double);
begin
      with TEgresoTicket.Create(Concepto, TipoMoneda, RecibidoPor, Monto) do
      try
        Print;
      finally
        Free;
      end;
end;

function NuevoEgreso(var Concepto, TipoMoneda,
  RecibidoPor: string; var Monto: Double): Boolean;
begin
  with TNuevoEgresoFrm.Create(nil) do
  try
    Result := ShowModal = mrOk;
    if Result then
    begin
      Concepto := ConceptoEdt.Text;
      TipoMoneda := TTipoMoneda(TipoMonedaCombo.Items.Objects[TipoMonedaCombo.ItemIndex]).Simbolo;
      RecibidoPor := RecibidoPorEdt.Text;
      Monto := StrToFloat(MontoEdt.Text);
    end;
  finally
    Free;
  end;
end;


procedure TNuevoEgresoFrm.FormCreate(Sender: TObject);
begin
  TipoMonedaCombo.Items := GetMonedasList;
  TipoMonedaCombo.ItemIndex := 0;
  RepLabel.Caption := ServerMainForm.CurrentUser.UserName;
end;

procedure TNuevoEgresoFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult = mrOk then
  begin
    CanClose := (Trim(ConceptoEdt.Text) <> '') and
      (Length(Trim(ConceptoEdt.Text)) >= 4);
    if not CanClose then
    begin
      Beep;
      ConceptoEdt.SetFocus;
      Exit;
    end;
    CanClose := StrToFloatDef(MontoEdt.Text, 0) > 0;
    if not CanClose then
    begin
      Beep;
      MontoEdt.SetFocus;
      Exit;
    end;
    CanClose := (Trim(RecibidoPorEdt.Text) <> '') and
      (Length(Trim(RecibidoPorEdt.Text)) >= 4);
    if not CanClose then
    begin
      Beep;
      RecibidoPorEdt.SetFocus;
    end;
  end;
end;

procedure TNuevoEgresoFrm.MontoEdtKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

{ TEgresoTicket }

constructor TEgresoTicket.Create(const Concepto, TipoMoneda,
  RecibidoPor: string; const Monto: Double);
begin
  inherited Create;
  FConcepto := Concepto;
  FTipoMoneda := TipoMoneda;
  FRecibidoPor := RecibidoPor;
  FMonto := Monto;
end;

procedure TEgresoTicket.Print;
var
  PIdx: Integer;
begin
  FFactLines.Add(UpperCase(CentrarStr(Application.MainForm.Caption)));
  FFactLines.Add(CentrarStr(DateToStr(Date) + ' ' + TimeToStr(Time)));
  FFactLines.Add('');
  FFactLines.Add(CentrarStr('Egreso de caja'));
  FFactLines.Add('');
  FFactLines.Add('Concepto: ' + FConcepto);
  FFactLines.Add('Responsable: ' + GetFullUserName(ServerMainForm.CurrentUser.Id));
  FFactLines.Add('Recibido por: ' + FRecibidoPor);
  FFactLines.Add('Monto: ' + MyFormatCurr(FMonto, FTipoMoneda));
  FFactLines.Add(StringOfChar('-', FPaperWidth));
  
  PIdx := Printers.Printer.Printers.IndexOf(FPrinter);
  if PIdx >= 0 then
  begin
    Printers.Printer.PrinterIndex := PIdx;
    Printers.Printer.Title := 'Egreso de caja';
    InitTiketPrinterFont;
    PrintStrings(FFactLines);
  end else
     SaveStringsToFile('Egreso de caja');
end;

end.
