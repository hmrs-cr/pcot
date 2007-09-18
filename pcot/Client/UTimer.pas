unit UTimer;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2006  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   This software is provided 'as-is', without any express or implied warranty.
 *   In no event will the authors be held liable for any damages arising from the
 *   use of this software.
 *
 *   Permission is granted to anyone to use this software for any purpose,
 *   including commercial applications, and to alter it and redistribute it
 *   freely, subject to the following restrictions:
 *
 *   1. The origin of this software must not be misrepresented; you must not claim
 *      that you wrote the original software. If you use this software in a product,
 *      an acknowledgment in the product documentation would be appreciated but
 *      is not required.
 *
 *   2. Altered source versions must be plainly marked as such, and must not be
 *      misrepresented as being the original software.
 *
 *  3. This notice may not be removed or altered from any source distribution.
 *
 ********************************************************************************
 *
 *   Ventana del reloj. Muestra el tiempo de uso de la PC.
 *)

{ $Id: UTimer.pas,v 1.13 2007/09/15 02:41:43 ranametal Exp $ }

interface

{$I config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, IniFiles, IdGlobal, TimerCount;

type
  TTimerFrm = class(TForm)
    Timer: TTimer;
    TimerPanel: TPanel;
    Shape1: TShape;
    TimerLbl: TLabel;
    procedure TimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure TimerPanelDblClick(Sender: TObject);
  private
    FStatusCount: Byte;
    FTimerCount: TTimerCount;
  public
    property TimerCount: TTimerCount read FTimerCount;
    procedure StartTimer(const Seconds: Cardinal;
      const AllowedTimeServer: Cardinal = 0);
    procedure ContinueFreeTimer(const  Seconds: Cardinal);
    procedure StopTimer;
    procedure UpdateTimer;
  end;

var
  TimerFrm: TTimerFrm;

implementation

uses
  Utils, VisualUtils,  ULockScreenFrm;

{$R *.dfm}

const
  SaveStatusCount = 60;

procedure TTimerFrm.TimerTimer(Sender: TObject);
begin
  if not Timer.Enabled  then
    Exit;
  UpdateTimer;
  if (LockScreenFrm.Visible and not LockScreenFrm.ScreenFreezed) and
     Timer.Enabled  then
        LockScreenFrm.UnLockScreen;

  // Se acomoda para que quede en la parete de arriba de la pantalla
  Top := 6;
  Left := (Screen.Width - Width) div 2;
  ShowWindow(Application.Handle, SW_HIDE); 
end;

procedure TTimerFrm.StartTimer(const Seconds: Cardinal;
  const AllowedTimeServer: Cardinal = 0);
begin
  Timer.Enabled := True;

  TimerCount.StartTimer(Seconds, AllowedTimeServer);

  TimerPanel.Caption := SecToStr(TimerCount.SecondCount);
  if LockScreenFrm.Visible then
    LockScreenFrm.UnLockScreen;
  Show;
  SetForegroundWindow(Handle);
  FormShow(Self);
  ShowWindow(Application.Handle, SW_HIDE);
end;

procedure TTimerFrm.StopTimer;
begin
  Timer.Enabled := False;

  TimerCount.StopTimer;

  TimerPanel.Caption := SecToStr(TimerCount.SecondCount);
  LockScreenFrm.LockScreen;
end;

procedure TTimerFrm.ContinueFreeTimer(const Seconds: Cardinal);
begin
  if LockScreenFrm.Visible then
    LockScreenFrm.UnLockScreen;
  Show;
  SetForegroundWindow(Handle);

  TimerCount.ContinueFreeTimer(Seconds);

  TimerPanel.Caption := SecToStr(TimerCount.SecondCount);
  FormShow(Self);
  Timer.Enabled := True;
end;

procedure TTimerFrm.UpdateTimer;
begin
  TimerCount.UpdateTimer;

  if not TimerCount.FreeTime and timerCount.TimerStoped then
    StopTimer;

  TimerPanel.Caption := SecToStr(TimerCount.SecondCount);

  if FStatusCount = 0 then
  begin
    FTimerCount.SaveStatus;
    FStatusCount := SaveStatusCount;
  end else
    Dec(FStatusCount);
end;

procedure TTimerFrm.FormShow(Sender: TObject);
begin
  Top := 6;
  Left := (Screen.Width - Width) div 2;
end;

procedure TTimerFrm.FormCreate(Sender: TObject);
begin
  FStatusCount := SaveStatusCount;
  TimerLbl.Caption := LangStr('TimerLabel');
  PopupMenu := LockScreenFrm.PopupMenu;
  FTimerCount := TTimerCount.Create;
end;

procedure TTimerFrm.FormDestroy(Sender: TObject);
begin
  FTimerCount.UpdateStatusRunning(False);
  FTimerCount.Free;
end;

procedure TTimerFrm.TimerPanelDblClick(Sender: TObject);
begin
  Hide;
end;

end.

