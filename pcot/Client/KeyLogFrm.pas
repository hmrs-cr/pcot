unit KeyLogFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TKeyLogForm = class(TForm)
    Memo1: TMemo;
    Panel1: TPanel;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  KeyLogForm: TKeyLogForm;

implementation
uses
  KeyLogger;
{$R *.dfm}

procedure TKeyLogForm.FormCreate(Sender: TObject);
begin
   CloseLogFile;
   if FileExists(GetKeylogFileName) then
   begin
     CloseLogFile;
     Memo1.Lines.LoadFromFile(GetKeylogFileName);
   end;
end;

end.
