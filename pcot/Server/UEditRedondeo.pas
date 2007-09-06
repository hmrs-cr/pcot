unit UEditRedondeo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls;

type
  TEditRedondeoFrm = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    StartUpDown: TUpDown;
    Label2: TLabel;
    Edit2: TEdit;
    EndUpDown: TUpDown;
    Label3: TLabel;
    TarifaEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EditRedondeoFrm: TEditRedondeoFrm;

function EditRedondeo(var MinStart, MinEnd: Integer;
  var Tarifa: Double): Boolean;
implementation

uses DateUtils;

{$R *.dfm}

function EditRedondeo(var MinStart, MinEnd: Integer;
  var Tarifa: Double): Boolean;
begin
  with TEditRedondeoFrm.Create(nil) do
  try
    StartUpDown.Position := MinStart;
    EndUpDown.Position := MinEnd;
    TarifaEdt.Text := FloatToStr(Tarifa);
    Result := ShowModal = mrOk;
    if Result then
    begin
      MinStart := StartUpDown.Position;
      MinEnd := EndUpDown.Position;
      Tarifa := StrToFloatDef(TarifaEdt.Text, Tarifa);
    end;
  finally
    Free;
  end;
end;

procedure TEditRedondeoFrm.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

end.
