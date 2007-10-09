unit UWebBrowserFrm;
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
  Dialogs, OleCtrls, SHDocVw;

type
  TWebBrowserFrm = class(TForm)
    WebBrowser: TWebBrowser;
    procedure WebBrowserNavigateComplete2(Sender: TObject;
      const pDisp: IDispatch; var URL: OleVariant);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    procedure ShowDocument(const Url: string);
  end;

var
  WebBrowserFrm: TWebBrowserFrm;

function WebBrowserForm: TWebBrowserFrm;
procedure PrintPreviewDoc(const DocUrl: string);
implementation

{$R *.dfm}

procedure PrintPreviewDoc(const DocUrl: string);
begin
  FreeAndNil(WebBrowserFrm);
  WebBrowserForm.ShowDocument(DocUrl);
end;

function WebBrowserForm: TWebBrowserFrm;
begin
  if WebBrowserFrm = nil then
    Application.CreateForm(TWebBrowserFrm, WebBrowserFrm);
  Result := WebBrowserFrm;
end;

procedure TWebBrowserFrm.ShowDocument(const Url: string);
begin
  WebBrowser.HandleNeeded;
  WebBrowser.Navigate(Url);
end;

procedure TWebBrowserFrm.WebBrowserNavigateComplete2(Sender: TObject;
  const pDisp: IDispatch; var URL: OleVariant);
begin
  WebBrowser.ExecWB(OLECMDID_PRINTPREVIEW, 0);
end;

procedure TWebBrowserFrm.FormDestroy(Sender: TObject);
begin
  WebBrowserFrm := nil;
end;

procedure TWebBrowserFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
