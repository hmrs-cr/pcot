program pcotc;

uses
  Forms,
  UTimer in 'UTimer.pas' {TimerFrm},
  ULockScreenFrm in 'ULockScreenFrm.pas' {LockScreenFrm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TLockScreenFrm, LockScreenFrm);
  Application.Run;
end.
