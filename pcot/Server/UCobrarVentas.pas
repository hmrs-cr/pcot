unit UCobrarVentas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TCobrarVentasFrm = class(TForm)
    TaxPerHourLbl: TLabel;
    TarifasCombo: TComboBox;
    PayWith: TLabel;
    CurrencyStrLbl2: TLabel;
    PagaConEdit: TEdit;
    TotalToPayLbl: TLabel;
    TotalPagarLbl: TLabel;
    ChangeLbl: TLabel;
    CambioLbl: TLabel;
    Bevel1: TBevel;
    Button1: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure PagaConEditChange(Sender: TObject);
    procedure PagaConEditKeyPress(Sender: TObject; var Key: Char);
    procedure TarifasComboChange(Sender: TObject);
  private
    function CalcularCobro: Double;
    function CalcularCambio: Double;
  public
    { Public declarations }
  end;

var
  CobrarVentasFrm: TCobrarVentasFrm;

function CobrarDialog(var PagaCon: Double): Boolean;
implementation

uses UVentasFrm, PreciosYTarifas, UVentasFrame;

{$R *.dfm}

function CobrarDialog(var PagaCon: Double): Boolean;
begin
  with TCobrarVentasFrm.Create(nil) do
  try
    Result := ShowModal = mrOk;
    if Result then
      PagaCon := CalcularCambio;
  finally
    Free;
  end;
end;

function TCobrarVentasFrm.CalcularCambio: Double;
var
  Total, Cambio: Double;
begin
  Total := CalcularCobro;
  Result := StrToFloatDef(PagaConEdit.Text, 0);
  Cambio := Result - Total;
  ChangeLbl.Visible := Result > Total;
  CambioLbl.Visible := ChangeLbl.Visible;
  if not ChangeLbl.Visible  then
    Result := 0;
  CambioLbl.Caption := TTarifaTiempo(TarifasCombo.Items.Objects[TarifasCombo.ItemIndex]).FormatCurr(Cambio);
end;

function TCobrarVentasFrm.CalcularCobro: Double;
var
  Tarifa: TTarifaTiempo;
begin
  Tarifa := TTarifaTiempo(TarifasCombo.Items.Objects[TarifasCombo.ItemIndex]);
  Result := VentasFrm.VentasFrame.GetTotal;
  CurrencyStrLbl2.Caption := Tarifa.SimboloMoneda;
  TotalPagarLbl.Caption := Tarifa.FormatCurr(Result);
end;

procedure TCobrarVentasFrm.FormCreate(Sender: TObject);
begin
  TarifasCombo.Items := GetTarifasList;
  TarifasCombo.ItemIndex := VentasFrm.VentasFrame.TarifaComboBox.ItemIndex;
  CalcularCobro;
end;

procedure TCobrarVentasFrm.PagaConEditChange(Sender: TObject);
begin
  CalcularCambio;
end;

procedure TCobrarVentasFrm.PagaConEditKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TCobrarVentasFrm.TarifasComboChange(Sender: TObject);
begin
  VentasFrm.VentasFrame.TarifaComboBox.ItemIndex := TarifasCombo.ItemIndex;
  VentasFrm.VentasFrame.TarifaComboBoxChange(VentasFrm.VentasFrame.TarifaComboBox);
  CalcularCobro;
end;

end.
