program pcotc;

uses
  XPTheme,
  ExceptionHandler,
  Forms,
  UTimer in 'UTimer.pas' {TimerFrm},
  ULockScreenFrm in 'ULockScreenFrm.pas' {LockScreenFrm},
  UConfigForm in 'UConfigForm.pas' {ConfigForm},
  InternalChat in '..\Common\InternalChat.pas' {InternalChatForm},
  UClientChatFrm in 'UClientChatFrm.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  try
    if CannotRun then
      Exit;
    Application.ShowMainForm := False;
    Application.CreateForm(TLockScreenFrm, LockScreenFrm);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
  except
    Application.HandleException(Application);
    Halt(1);
  end;
end.
