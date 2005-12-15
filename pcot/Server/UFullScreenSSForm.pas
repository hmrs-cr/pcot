unit UFullScreenSSForm;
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

interface

{$I config.inc}

uses
{$IFNDEF PCOT_USE_CLX}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Menus, ActnList, 
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms, QDialogs,
  QExtCtrls, QMenus, QActnList, QTypes,
{$ENDIF}
  Types;

type
  TFullScreenSSForm = class(TForm)
    Image: TImage;
    PopupMenu1: TPopupMenu;
    Actualizar1: TMenuItem;
    Guardar1: TMenuItem;
    Copiar1: TMenuItem;
    N1: TMenuItem;
    Cerrar1: TMenuItem;
    ActionList1: TActionList;
    ActualizarCmd: TAction;
    GuardarCmd: TAction;
    CopiarCmd: TAction;
    CerrarCmd: TAction;
    procedure FormCreate(Sender: TObject);
    procedure ActualizarCmdExecute(Sender: TObject);
    procedure GuardarCmdExecute(Sender: TObject);
    procedure CopiarCmdExecute(Sender: TObject);
    procedure CerrarCmdExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FullScreenSSForm: TFullScreenSSForm;

implementation

uses
  ServerMain, VisualUtils;

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


procedure TFullScreenSSForm.FormCreate(Sender: TObject);
begin
  Image.Picture.Assign(ServerMainForm.ScreenShotImage.Picture);
  SetBounds(0, 0, Screen.Width, Screen.Height);
  InitFont(Self);
  TranslateActionList(ActionList1);
end;

procedure TFullScreenSSForm.ActualizarCmdExecute(Sender: TObject);
begin
  ServerMainForm.UpdateSSBtn.Click;
  Image.Picture.Assign(ServerMainForm.ScreenShotImage.Picture);
end;

procedure TFullScreenSSForm.GuardarCmdExecute(Sender: TObject);
begin
  ServerMainForm.SaveSSBtn.Click;
end;

procedure TFullScreenSSForm.CopiarCmdExecute(Sender: TObject);
begin
  ServerMainForm.CopySSBtn.Click;
end;

procedure TFullScreenSSForm.CerrarCmdExecute(Sender: TObject);
begin
  Close;
end;

procedure TFullScreenSSForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
