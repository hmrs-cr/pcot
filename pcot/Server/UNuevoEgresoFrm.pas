unit UNuevoEgresoFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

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

function NuevoEgreso(var Concepto, TipoMoneda: string; var Monto: Double): Boolean;
implementation

uses
  PreciosYTarifas, Utils, VisualUtils;

{$R *.dfm}

function NuevoEgreso(var Concepto, TipoMoneda: string; var Monto: Double): Boolean;
begin
  with TNuevoEgresoFrm.Create(nil) do
  try
    Result := ShowModal = mrOk;
    if Result then
    begin
      Concepto := ConceptoEdt.Text;
      TipoMoneda := TTipoMoneda(TipoMonedaCombo.Items.Objects[TipoMonedaCombo.ItemIndex]).Simbolo;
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
      ErrorDlg('Por favor especifique el concepto o razón del egreso');
      ConceptoEdt.SetFocus;
      Exit;
    end;
    CanClose := StrToFloatDef(MontoEdt.Text, 0) > 0;
    if not CanClose then
    begin
      ErrorDlg('Por favor especifique el monto del egreso');
      MontoEdt.SetFocus;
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

end.
