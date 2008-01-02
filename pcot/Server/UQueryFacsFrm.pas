unit UQueryFacsFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UInfoQueriesFrame;

type
  TConsultarFactsFrm = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private

  public
    InfoQueryFrame: TInfoQueryFrame;
  end;

var
  ConsultarFactsFrm: TConsultarFactsFrm;

implementation

{$R *.dfm}

procedure TConsultarFactsFrm.FormCreate(Sender: TObject);
begin
  InfoQueryFrame := TInfoQueryFrame.Create(Self);
  InfoQueryFrame.Parent := Self;
  InfoQueryFrame.Align := alClient;
  InfoQueryFrame.OpenQueries;
end;

procedure TConsultarFactsFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TConsultarFactsFrm.FormDestroy(Sender: TObject);
begin
  ConsultarFactsFrm := nil;
end;

end.
