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
    FChatForm: TInternalChatForm;
    FChatException: Exception;
  protected
    procedure Execute; override;
    procedure ShowChatException;
  public
    constructor Create(AChatForm: TInternalChatForm; const AHostName: string;
      APort: Integer; const AChatMessage: string);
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

constructor TSendChatMessageThread.Create(AChatForm: TInternalChatForm;
  const AHostName: string; APort: Integer; const AChatMessage: string);
begin
  FChatForm := AChatForm; 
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
  try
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
  except
    on E: Exception do
    begin
      FChatException := E;
      Synchronize(ShowChatException);
    end;
  end;
end;

procedure TSendChatMessageThread.ShowChatException;
begin
  FChatForm.HandleChatExeption(FChatException);
end;

{ TClientChatFrm }

procedure TClientChatFrm.DoSendChat(var MsgSender: string;
  const Msg: string);
begin
  MsgSender := GStack.HostName;
  inherited DoSendChat(MsgSender, Msg);
  TSendChatMessageThread.Create(Self, FHostName, FPort, MsgSender + '|' + Msg);
  {LockScreenFrm.InternalExecCommand(FHostName, FPort, cmdChat +
    MsgSender + '|' + Msg);}
end;

end.
