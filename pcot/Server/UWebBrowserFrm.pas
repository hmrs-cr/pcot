unit UWebBrowserFrm;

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
