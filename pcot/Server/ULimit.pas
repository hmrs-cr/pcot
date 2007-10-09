unit ULimit;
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
 *)

{ $Id: ULimit.pas,v 1.2 2006/03/08 23:10:23 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFNDEF PCOT_USE_CLX}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, 
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms, QDialogs,
  QStdCtrls,
{$ENDIF}
  Types;

type
  TLimitFrm = class(TForm)
    NoLimitRadio: TRadioButton;
    LimitRadio: TRadioButton;
    HorasCombo: TComboBox;
    MinutosCombo: TComboBox;
    OKBtn: TButton;
    CancelBtn: TButton;
    procedure LimitRadioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    function GetTime: Cardinal;
  end;

const
  LimitFrmCanceled = Cardinal(-1);

var
  LimitFrm: TLimitFrm;

function GetTime(const Title: string = ''): Cardinal;
implementation

uses
  Utils, VisualUtils, ServerMain;
  
{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


function GetTime(const Title: string = ''): Cardinal;
begin
  Result := LimitFrmCanceled;
  LimitFrm := TLimitFrm.Create(Application);
  try
    LimitFrm.Caption := Format(LimitFrm.Caption, [Title]);
    if LimitFrm.ShowModal = mrOK then
      Result := LimitFrm.GetTime;
  finally
    FreeAndNil(LimitFrm);
  end;
end;

function TLimitFrm.GetTime: Cardinal;
const
  SpH = 60 * 60;
  MinutsSecs: array[0..8] of Cardinal = (0, 5*60, 60*10, 60*15, 60*20, 60*30, 60*40,
    60*45, 60*50);
begin
  if LimitRadio.Checked then
  begin
    if DebugMode and IsShiftPressed then
      Result := 30
    else
      Result := Cardinal(HorasCombo.ItemIndex * SpH) + MinutsSecs[MinutosCombo.ItemIndex]
  end else
    Result := 0;
end;

procedure TLimitFrm.LimitRadioClick(Sender: TObject);
begin
  HorasCombo.Enabled := LimitRadio.Checked;
  MinutosCombo.Enabled := LimitRadio.Checked;
end;

procedure TLimitFrm.FormCreate(Sender: TObject);
var
  C: Integer;
begin
  Caption := LangStr('LimiTimeCaption');
  TranslateControls(Self);

  for C := 0 to HorasCombo.Items.Count - 1 do
    HorasCombo.Items[C] := Format(LangStr('HoursListBox'), [HorasCombo.Items[C]]);
  HorasCombo.ItemIndex := 1;
  for C := 0 to MinutosCombo.Items.Count - 1 do
    MinutosCombo.Items[C] := Format(LangStr('MinutesListBox'), [MinutosCombo.Items[C]]);
  MinutosCombo.ItemIndex := 0;
  InitFont(Self);
end;

end.
