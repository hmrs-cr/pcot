program pcotc;

uses
  XPTheme,
  ExceptionHandler,
  Forms,
  UTimer in 'UTimer.pas' {TimerFrm},
  ULockScreenFrm in 'ULockScreenFrm.pas' {LockScreenFrm},
  UConfigForm in 'UConfigForm.pas' {ConfigForm},
  TimerCount in 'TimerCount.pas',
  ClientUtils in 'ClientUtils.pas';

{$R *.res}

begin
  Application.Initialize;
  try
    if CannotRun then
      Exit;
    Application.ShowMainForm := False;
    Application.CreateForm(TLockScreenFrm, LockScreenFrm);
  Application.Run;
  except
    Application.HandleException(Application);
    Halt(1);
  end;
end.
