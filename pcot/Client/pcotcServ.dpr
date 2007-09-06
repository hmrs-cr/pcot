program pcotcServ;

uses
  SvcMgr,
  UServiceModule in 'UServiceModule.pas' {ServModule: TService},
  UConfigForm in 'UConfigForm.pas' {ConfigForm},
  UMain in 'UMain.pas' {ClientMainForm},
  UTimer in 'UTimer.pas' {TimerFrm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TServModule, ServModule);
  Application.CreateForm(TConfigForm, ConfigForm);
  Application.Run;
end.
