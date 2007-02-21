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

 $Id: EditTarifaFrm.pas,v 1.2 2005/12/30 22:00:22 ranametal Exp $
 
*)

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, Messages,
{$ENDIF}  
  SysUtils, Variants, Classes,
{$IFDEF PCOT_USE_CLX}
  QGraphics, QControls, QForms, QDialogs, QStdCtrls, StdCtrls, Controls;
{$ELSE}
  Graphics, Controls, Forms, Dialogs, StdCtrls;
{$ENDIF}

type
  TEditTarifaForm = class(TForm)
    Label1: TLabel;
    DescripcionEdt: TEdit;
    Label2: TLabel;
    TarifaEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    procedure TarifaEdtKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EditTarifaForm: TEditTarifaForm;

function EditTarifa(var Descripcion: string; var Tarifa: Double): Boolean;
implementation


{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


function EditTarifa(var Descripcion: string; var Tarifa: Double): Boolean;
begin
  with TEditTarifaForm.Create(Application) do
  try
    DescripcionEdt.Text := Descripcion;
    TarifaEdt.Text := FloatToStr(Tarifa);
    Result := ShowModal = mrOk;
    if Result then
    begin
      Descripcion := DescripcionEdt.Text;
      Tarifa := StrToFloatDef(TarifaEdt.Text, 0);
    end;
  finally
    Free;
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

end.
