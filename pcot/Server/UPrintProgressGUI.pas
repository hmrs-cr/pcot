unit UPrintProgressGUI;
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
 *)

{ $Id: UPrintProgressGUI.pas,v 1.6 2005/05/29 18:21:51 hm Exp $ }

interface

{$I config.inc}

uses
{$IFNDEF PCOT_USE_CLX}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, 
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms,
  QDialogs, QComCtrls, QStdCtrls, 
{$ENDIF}
  PrintDBGrid;

type
  TPrintProgresFrm = class(TForm)
    CancelBtn: TButton;
    ProgressBar: TProgressBar;
    procedure CancelBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FPrintDBGrid: TPrintDBGrid;
{$IFNDEF PCOT_USE_CLX}
    FWindowList: Pointer;
{$ENDIF}    
    FStartTickCount: Cardinal;
  public
    procedure EnableWindows(const Enable: boolean);
  end;

var
  PrintProgresFrm: TPrintProgresFrm;

procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
procedure UpdatePrintProgressForm;
procedure EndPrintProgressForm;
implementation

uses
  Utils, VisualUtils, IdGlobal;

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
begin
  if PrintProgresFrm <> nil then
    Exit;
  PrintProgresFrm := TPrintProgresFrm.Create(Application);
  PrintProgresFrm.FStartTickCount := IdGlobal.Ticks;
  PrintProgresFrm.EnableWindows(False);
  PrintProgresFrm.ProgressBar.Max := PrintDBGrid.DataSet.RecordCount + 2;
  PrintProgresFrm.Caption := PrintProgresFrm.Caption + PrintDBGrid.Title;
  PrintProgresFrm.FPrintDBGrid := PrintDBGrid;
end;

procedure UpdatePrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;

  PrintProgresFrm.ProgressBar.Position := PrintProgresFrm.ProgressBar.Position + 1;
  if (IdGlobal.Ticks - PrintProgresFrm.FStartTickCount) > 600 then
  begin
    PrintProgresFrm.Show;
    PrintProgresFrm.Update;
  end;
  Application.ProcessMessages;
end;

procedure EndPrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;
  PrintProgresFrm.EnableWindows(True);
  FreeAndNil(PrintProgresFrm);
end;

procedure TPrintProgresFrm.CancelBtnClick(Sender: TObject);
begin
  FPrintDBGrid.CancelPrint;
end;

procedure TPrintProgresFrm.EnableWindows(const Enable: boolean);
begin
{$IFNDEF PCOT_USE_CLX}
  if Enable then
    EnableTaskWindows(FWindowList)
  else
    FWindowList := DisableTaskWindows(0);
{$ENDIF}    
end;

procedure TPrintProgresFrm.FormCreate(Sender: TObject);
begin
  TranslateControls(Self);
  Caption := LangStr('PrintProgressFormCaption', Caption);
end;

end.
