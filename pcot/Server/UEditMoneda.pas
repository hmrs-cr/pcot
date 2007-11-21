unit UEditMoneda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TEditMonedaFrm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    NombreMonedaEdt: TEdit;
    OkBtn: TButton;
    CancelBtn: TButton;
    SimboloMonedaEdt: TComboBox;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EditMonedaFrm: TEditMonedaFrm;

function EditMoneda(var Nombre, Simbolo: string): Boolean;
implementation

{$R *.dfm}

function EditMoneda(var Nombre, Simbolo: string): Boolean;
begin
  with TEditMonedaFrm.Create(nil) do
  try
    NombreMonedaEdt.Text := Nombre;
    SimboloMonedaEdt.Text := Simbolo;
    Result := ShowModal = mrOk;
    if Result then
    begin
      Nombre := NombreMonedaEdt.Text;
      Simbolo := SimboloMonedaEdt.Text;
    end;
  finally
    Free;
  end;
end;

end.
