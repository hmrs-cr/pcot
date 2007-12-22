unit EditTarifaFrm;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   This software is provided 'as-is', without any express or implied warranty.
 *   In no event will the authors be held liable for any damages arising from the
 *   use of this software.
 *
 *   Permission is granted to anyone to use this software for any purpose,
 *   including commercial applications, and to alter it and redistribute it
 *   freely, subject to the following restrictions:
 *
 *   1. The origin of this software must not be misrepresented; you must not claim
 *      that you wrote the original software. If you use this software in a product,
 *      an acknowledgment in the product documentation would be appreciated but
 *      is not required.
 *
 *   2. Altered source versions must be plainly marked as such, and must not be
 *      misrepresented as being the original software.
 *
 *  3. This notice may not be removed or altered from any source distribution.
 *
 ********************************************************************************

 $Id: EditTarifaFrm.pas,v 1.11 2007/12/15 16:45:47 ranametal Exp $
 
*)

interface

{$I config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, PreciosYTarifas;

type
  TEditTarifaForm = class(TForm)
    Label1: TLabel;
    DescripcionEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label2: TLabel;
    TarifaEdt: TEdit;
    GroupBox1: TGroupBox;
    RedondeoListView: TListView;
    Button5: TButton;
    Button4: TButton;
    Button3: TButton;
    MonedasComboBox: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    PrintBNEdt: TEdit;
    Label5: TLabel;
    PrintColorEdit: TEdit;
    Label6: TLabel;
    procedure TarifaEdtKeyPress(Sender: TObject; var Key: Char);
    procedure EditarRedondeo(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    procedure InitRedondeo(S: string);
    procedure AssignRedondeo(var S: string);
    function FindMonedaIndex(MonedaId: Integer): Integer;
    function GetCurrendMonedaId: Integer;
  public
    { Public declarations }
  end;

var
  EditTarifaForm: TEditTarifaForm;

function EditTarifa(Tarifa: TTarifaTiempo): Boolean; overload;
implementation
uses
  Utils, UEditRedondeo;


{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}

function EditTarifa(Tarifa: TTarifaTiempo): Boolean;
var
  S: String;
begin
  with TEditTarifaForm.Create(Application) do
  try
    DescripcionEdt.Text := Tarifa.Nombre;
    MonedasComboBox.ItemIndex := FindMonedaIndex(Tarifa.MonedaId);
    TarifaEdt.Text := FloatToStr(Tarifa.MontoXHora);
    PrintBNEdt.Text := FloatToStr(Tarifa.MontoImprecionBN);
    PrintColorEdit.Text := FloatToStr(Tarifa.MontoImprecionColor);
    InitRedondeo(Tarifa.RedondeoStr);
    Result := ShowModal = mrOk;
    if Result then
    begin
      Tarifa.Nombre := DescripcionEdt.Text;
      Tarifa.MonedaId := GetCurrendMonedaId;
      Tarifa.MontoXHora := StrToFloatDef(TarifaEdt.Text, Tarifa.MontoXHora);
      Tarifa.MontoImprecionBN := StrToFloatDef(PrintBNEdt.Text, Tarifa.MontoImprecionBN);
      Tarifa.MontoImprecionColor := StrToFloatDef(PrintColorEdit.Text, Tarifa.MontoImprecionColor);
      AssignRedondeo(S);
      Tarifa.RedondeoStr := S;
    end;
  finally
    Free;
  end;
end;

procedure TEditTarifaForm.AssignRedondeo(var S: string);
var
  C: Integer;
begin
  S := '';
  for C := 0 to RedondeoListView.Items.Count - 1 do
   S := S + Format('%s-%s=%s;', [RedondeoListView.Items[C].Caption,
     RedondeoListView.Items[C].SubItems[0], RedondeoListView.Items[C].SubItems[1]]);
     
  SetLength(S, Length(S) - 1); // Elimina el ";" del final
end;

procedure TEditTarifaForm.InitRedondeo(S: string);
var
  S2: string;
begin
    while S <> '' do
    begin
      S2 := ExtractStr(S, ';');

      with RedondeoListView.Items.Add do
      begin
        Caption := ExtractStr(S2, '-');
        SubItems.Add(ExtractStr(S2, '='));
        SubItems.Add(S2);
      end;
    end;
end;

procedure TEditTarifaForm.TarifaEdtKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TEditTarifaForm.EditarRedondeo(Sender: TObject);
var
  MinS, MinE: Integer;
  Tarifa: Double;
begin
  if RedondeoListView.Selected = nil then
    Exit;
  MinS := StrToInt(RedondeoListView.Selected.Caption);
  MinE := StrToInt(RedondeoListView.Selected.SubItems[0]);
  Tarifa := StrToFloat(RedondeoListView.Selected.SubItems[1]);
  if EditRedondeo(MinS, MinE, Tarifa) then
  begin
    RedondeoListView.Selected.Caption := IntToStr(MinS);
    RedondeoListView.Selected.SubItems[0] := IntToStr(MinE);
    RedondeoListView.Selected.SubItems[1] := FloatToStr(Tarifa);
  end;
end;

procedure TEditTarifaForm.Button3Click(Sender: TObject);

  function GetLastMinute: Integer;
  begin
    if RedondeoListView.Items.Count > 0 then
      with RedondeoListView.Items[RedondeoListView.Items.Count - 1] do
        Result := StrToInt(Subitems[0])
    else
      Result := 0;
  end;

  function GeLastTarifa: Double;
  begin
    if RedondeoListView.Items.Count > 0 then
      with RedondeoListView.Items[RedondeoListView.Items.Count - 1] do
        Result := StrToFloat(Subitems[1])
    else
      Result := 0;
  end;

var
  MinS, MinE: Integer;
  Tarifa: Double;
begin
  MinS := GetLastMinute + 1;
  MinE := MinS + 15;
  Tarifa := GeLastTarifa + 100;
  if EditRedondeo(MinS, MinE, Tarifa) then
  begin
    with RedondeoListView.Items.Add do
    begin
      Caption := IntToStr(MinS);
      SubItems.Add(IntToStr(MinE));
      SubItems.Add(FloatToStr(Tarifa));
    end;
  end;
end;

procedure TEditTarifaForm.Button5Click(Sender: TObject);
begin
  if RedondeoListView.Selected = nil then
    Exit;
  RedondeoListView.Selected.Delete;
end;

procedure TEditTarifaForm.FormCreate(Sender: TObject);
begin
  MonedasComboBox.Items := GetMonedasList;
end;

function TEditTarifaForm.FindMonedaIndex(MonedaId: Integer): Integer;
var
  Moneda: TTipoMoneda;
begin
  for Result := 0 to MonedasComboBox.Items.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedasComboBox.Items.Objects[Result]);
    if Moneda.Id = MonedaId then
      Exit;
  end;
  Result := -1;
end;

function TEditTarifaForm.GetCurrendMonedaId: Integer;
begin
  Result := 0;
  if MonedasComboBox.ItemIndex >= 0 then
    Result := TTipoMoneda(MonedasComboBox.Items.Objects[MonedasComboBox.ItemIndex]).Id;
end;

end.
