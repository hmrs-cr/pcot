{$IFNDEF HM_USE_CLX}
unit HMDatePicker;
{$ENDIF}

{ Copyright (c) Hector Mauricio Rodríguez Segura }

(*
 *  Componente que facilita portar proyectos VCL que usan TDateTimePicker a CLX
 *  Requiere QMonthCalendar.pas
 *
 *)

{ $Id: HMDatePicker.pas,v 1.4 2005/05/24 19:50:48 hm Exp $ }

interface
uses
  SysUtils, Classes, Variants, Types,
{$IFDEF HM_USE_CLX}
  QMonthCalendar,  QControls, QExtCtrls, QForms;
{$ELSE}
  ComCtrls, Controls, ExtCtrls, Forms;
{$ENDIF}

type
  THMDatePicker = class(TCustomPanel)
  private
    FDatePicker: {$IFDEF HM_USE_CLX}TMonthCalendarCombo{$ELSE}TDateTimePicker{$ENDIF};
    FOnDateChange: TNotifyEvent;
    procedure SetDate(AValue: TDateTime);
    function GetDate: TDateTime;
    procedure DateChange(Sender: TObject);
  protected
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Date: TDateTime read GetDate write SetDate;
    property OnDateChange: TNotifyEvent read FOnDateChange write FOnDateChange;
  end;

procedure Register;
implementation

{ THMDatePicker }

constructor THMDatePicker.Create(AOwner: TComponent);
begin
  FDatePicker := {$IFDEF HM_USE_CLX}TMonthCalendarCombo{$ELSE}TDateTimePicker{$ENDIF}.Create(Self);
  inherited Create(AOwner);
  FDatePicker.Parent := Self;
{$IFDEF HM_USE_CLX}          
  FDatePicker.OnDateChange := DateChange;
  FDatePicker.EditorEnabled := False;
{$ELSE}
  FDatePicker.OnChange := DateChange;
{$ENDIF}
  Caption := '';
  BevelInner := bvNone;
  BevelOuter := bvNone;
  BorderStyle := bsNone;
  Width := 105;
  Height := 25;
{$IFNDEF HM_USE_CLX}
  FullRepaint := False;
{$ENDIF}
end;

procedure THMDatePicker.DateChange(Sender: TObject);
begin
  if Assigned(FOnDateChange) then
    FOnDateChange(Self);
end;

function THMDatePicker.GetDate: TDateTime;
begin
  Result := FDatePicker.Date;
end;

procedure THMDatePicker.Resize;
begin
  FDatePicker.SetBounds(0, 0, Width, Height);
  inherited Resize;
end;

procedure THMDatePicker.SetDate(AValue: TDateTime);
begin
  FDatePicker.Date := AValue;
end;

procedure Register;
begin
     RegisterComponents('Additional', [THMDatePicker]);
end;

end.
