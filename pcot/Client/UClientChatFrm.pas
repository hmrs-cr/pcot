unit UClientChatFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, InternalChat, IdRexec;

type
  TClientChatFrm = class(TInternalChatForm)
  private
    FPort: Integer;
    FHostName: string;
  protected
    procedure DoSendChat(var MsgSender: string; const Msg: string); override;
  public
    property HostName: string read FHostName write FHostName;
    property Port: Integer read FPort write FPort;
  end;

  TSendChatMessageThread = class(TThread)
  private
    FHostName: string;
    FPort: Integer;
    FChatMessage: string;
  protected
    procedure Execute; override;
  public
    constructor Create(const AHostName: string; APort: Integer; const
      AChatMessage: string);
  end;

function CreateChatForm(const HostName: string; Port: Integer): TClientChatFrm;
function FindChatForm(const HostName: string): TClientChatFrm;
implementation

uses
  ULockScreenFrm, IdStack, Commands, Utils;

function CreateChatForm(const HostName: string; Port: Integer): TClientChatFrm;
begin
  Result := TClientChatFrm.Create(LockScreenFrm);
  Result.Caption := Format(Result.Caption, [HostName]);
  Result.FHostName := HostName;
  Result.FPort := Port;
end;

function FindChatForm(const HostName: string): TClientChatFrm;
var
  C: Integer;
  ChatForm: TInternalChatForm;
begin
  if ChatFormList <> nil then
    for C := 0 to ChatFormList.Count - 1 do
    begin
      ChatForm := ChatFormList[C];
      if ChatForm is TClientChatFrm then
      begin
        Result := ChatFormList[C];
        if SameText(Result.HostName, HostName) then
          Exit;
      end;
    end;
  Result := nil;
end;

{ TSendChatMessageThread }

constructor TSendChatMessageThread.Create(const AHostName: string;
  APort: Integer; const AChatMessage: string);
begin
  FHostName := AHostName;
  FPort := APort;
  FChatMessage := AChatMessage;
  FreeOnTerminate := True;
  inherited Create(False);
end;


procedure TSendChatMessageThread.Execute;
var
  Rexec: TIdRexec;
begin
  Rexec := TIdRexec.Create(nil);
  try
    Rexec.Host := FHostName;
    Rexec.Port := FPort;
    Rexec.Username := cmdRexecClientUserName;
    Rexec.Password := cmdRexecClientPassword;
    Rexec.Execute(cmdChat + FChatMessage);
  finally
    Rexec.Free;
  end;
end;

{ TClientChatFrm }

procedure TClientChatFrm.DoSendChat(var MsgSender: string;
  const Msg: string);
begin
  MsgSender := GStack.HostName;
  inherited DoSendChat(MsgSender, Msg);
  TSendChatMessageThread.Create(FHostName, FPort, MsgSender + '|' + Msg);
  {LockScreenFrm.InternalExecCommand(FHostName, FPort, cmdChat +
    MsgSender + '|' + Msg);}
end;

end.
