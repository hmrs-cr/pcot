unit UEditRedondeo;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2007  Hector Mauricio Rodríguez Segura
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
 *
 *       
 *
 *)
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
