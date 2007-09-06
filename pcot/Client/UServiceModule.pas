unit UServiceModule;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, SvcMgr, Dialogs;

type
  TServModule = class(TService)
    procedure ServiceExecute(Sender: TService);
  private
    { Private declarations }
  public
    function GetServiceController: TServiceController; override;
    { Public declarations }
  end;

var
  ServModule: TServModule;

implementation

uses UMain;

{$R *.DFM}

procedure ServiceController(CtrlCode: DWord); stdcall;
begin
  ServModule.Controller(CtrlCode);
end;

function TServModule.GetServiceController: TServiceController;
begin
  Result := ServiceController;
end;

procedure TServModule.ServiceExecute(Sender: TService);
begin
  Application.CreateForm(TClientMainForm, ClientMainForm);
  while not Terminated do
    ServiceThread.ProcessRequests(True);
end;

end.
