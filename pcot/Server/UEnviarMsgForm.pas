unit UEnviarMsgForm;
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
 *
 *)

{ $Id: UEnviarMsgForm.pas,v 1.1 2005/12/15 20:26:14 ranametal Exp $ }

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
  TEnviarMsgForm = class(TForm)
    SendMessageLbl: TLabel;
    Memo1: TMemo;
    OkBtn: TButton;
    CancelBtn: TButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EnviarMsgForm: TEnviarMsgForm;


function EnviarMensaje(const Title: string; var Mensaje: string): Boolean;
function InputQueryMultyLine(const ACaption, APrompt: string; var Text: string): Boolean;
implementation
uses
  Utils, VisualUtils;

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


function InputQueryMultyLine(const ACaption, APrompt: string; var Text: string): Boolean;
begin
  EnviarMsgForm := TEnviarMsgForm.Create(Application);
  try
    EnviarMsgForm.Caption := ACaption;
    EnviarMsgForm.SendMessageLbl.Caption := APrompt;
    EnviarMsgForm.Memo1.Text := Text;
    Result := EnviarMsgForm.ShowModal = mrOk;
    if Result then
      Text := EnviarMsgForm.Memo1.Text;
  finally
    FreeAndNil(EnviarMsgForm);
  end;
end;

function EnviarMensaje(const Title: string; var Mensaje: string): Boolean;
begin
  EnviarMsgForm := TEnviarMsgForm.Create(Application);
  try
    EnviarMsgForm.Caption := Format(EnviarMsgForm.Caption, [Title]);
    EnviarMsgForm.Memo1.Text := Mensaje;
    Result := EnviarMsgForm.ShowModal = mrOk;
    if Result then
      Mensaje := Trim(EnviarMsgForm.Memo1.Text);
  finally
    FreeAndNil(EnviarMsgForm);
  end;
end;

procedure TEnviarMsgForm.FormCreate(Sender: TObject);
begin
  InitFont(Self);
  TranslateControls(Self);
  Caption := LangStr('SendMessageFormCaption', Caption);
end;

end.
