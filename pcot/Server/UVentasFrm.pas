unit UVentasFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UVentasFrame, StdCtrls, ExtCtrls;

type
  TVentasFrm = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private

  public
    VentasFrame: TVentasFrame;
  end;

var
  VentasFrm: TVentasFrm;

procedure ShowVentasForm;
procedure DestroyVentasForm;
implementation
uses
  VisualUtils, ServerMain, UCobrarVentas, PreciosYTarifas, UModulo,
  UConfigForm, UCobrarForm;

{$R *.dfm}

procedure ShowVentasForm;
begin
  if VentasFrm = nil then
    VentasFrm := TVentasFrm.Create(Application);
  if IsIconic(VentasFrm.Handle) then
    ShowWindow(VentasFrm.Handle, SW_RESTORE);  
  VentasFrm.Show;
end;

procedure DestroyVentasForm;
begin
  FreeAndNil(VentasFrm);
end;


procedure TVentasFrm.FormCreate(Sender: TObject);
begin
  VentasFrame := TVentasFrame.Create(Self);
  VentasFrame.Align := alClient;
  VentasFrame.Parent := Self;
  VentasFrame.OpenQuery;
end;

procedure TVentasFrm.Button2Click(Sender: TObject);
begin
  if QuestionDlg('¿Seguro que desea cancelar la operación actal?') = mrYes then
  begin
    VentasFrame.ClearVentasData;
    Close;
  end;
end;

procedure TVentasFrm.Button1Click(Sender: TObject);
var
  FactId: Integer;
  Tarifa: TTarifaTiempo;
  PagaCon: Double;
begin
  ServerMainForm.CheckCierreGeneral;
  ServerMainForm.CheckCantidadProdCorrecta(VentasFrame.qryVentas);
  if CobrarDialog(PagaCon) then
  begin
    Tarifa := TTarifaTiempo(VentasFrame.TarifaComboBox.Items.Objects[VentasFrame.TarifaComboBox.ItemIndex]);
    FactId := Modulo.CreateNewFact(GetMaquinaVentasId, PagaCon,  Tarifa.Nombre, Tarifa.SimboloMoneda);
    ServerMainForm.AddVentasEntries(FactId, Tarifa.Nombre, Tarifa.SimboloMoneda, VentasFrame.qryVentas);
    case ServerMainForm.UIConfig.ReadInteger('TiketeCaja', 'PrintPrompt', ppDefault) of
      ppSiempre: PrintFact(FactId);
      ppPreguntar: if QuestionDlg('¿Imprimir tiquete de caja?') = mrYes then PrintFact(FactId);
      ppNunca: { NADA };
    end;
    ServerMainForm.ClearVentasDataSet(GetMaquinaVentasId);
    Close;
  end;
end;

procedure TVentasFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree
end;

procedure TVentasFrm.FormDestroy(Sender: TObject);
begin
  VentasFrm := nil;
end;

end.
