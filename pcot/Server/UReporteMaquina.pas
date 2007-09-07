unit UReporteMaquina;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, HMDatePicker, ComCtrls, NewGroupBox;

type
  TReporteMaquinaFrm = class(TForm)
    ReportDatesGroupBox: TGroupBox;
    ReportDate1Lbl: TLabel;
    ReportDate2Lbl: TLabel;
    DatePicker1: THMDatePicker;
    DatePicker2: THMDatePicker;
    OkBtn: TButton;
    CancelBtn: TButton;
    DetailsChk: TCheckBox;
    ReportDateGroupBox: TGroupBox;
    Calendar1: TMonthCalendar;
    TimePicker1: TDateTimePicker;
    TimePicker2: TDateTimePicker;
    MultyPageChk: TCheckBox;
    TableChk: TCheckBox;
    procedure OkBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure DetailsChkClick(Sender: TObject);
    procedure MultyPageChkClick(Sender: TObject);
  private
    FSingleDay: Boolean;
    procedure SetSingleDay(const Value: Boolean);
    { Private declarations }
  public
    property SingleDay: Boolean read FSingleDay Write SetSingleDay;
  end;

var
  ReporteMaquinaFrm: TReporteMaquinaFrm;

implementation

uses
  Reportes, Utils, DateUtils, Types;

{$R *.dfm}

procedure TReporteMaquinaFrm.OkBtnClick(Sender: TObject);

  function GetReportPath: string;
  var
    C: Integer;
  begin
    C := 0;
    repeat
      Result := GetWorkPath + Format('reports\report%d\', [C]);
      Inc(C);
    until not DirectoryExists(Result);
    ForceDirectories(Result)
  end;

var
  ATitle: string;
begin
  with TPCOTByMachineReport.Create(GetReportPath + 'index.html') do
  try
    if SingleDay then
    begin
      StartDate := Calendar1.Date;
      EndDate := Calendar1.Date;
    end else
    begin
      StartDate := DatePicker1.Date;
      EndDate := DatePicker2.Date;
      StartTime := TimePicker1.Time;
      EndTime := TimePicker2.Time;
    end;

    if CompareDateTime(StartDate, EndDate) = GreaterThanValue then
      raise Exception.Create('La fecha de inicio es mayor a la fecha de fin');


    if SameDateTime(StartDate, EndDate) then
    begin
      if (StartTime > -1) and (EndTime > -1) then
        aTitle := Format('Reporte por m&aacute;quina para la fecha %s entre las %s y %s',
          [DateToStr(StartDate), TimeToStr(StartTime), TimeToStr(EndTime)])
      else
        aTitle := Format('Reporte por m&aacute;quina para la fecha %s', [DateToStr(StartDate)])
    end else
    begin
      if (StartTime > -1) and (EndTime > -1) then
        aTitle :=  Format('Reporte por m&aacute;quina para las fechas entre %s %s y %s %s',
          [ DateToStr(StartDate), TimeToStr(StartTime), DateToStr(EndDate), TimeToStr(EndTime)])
      else
        aTitle :=  Format('Reporte por m&aacute;quina para las fechas entre %s y %s',
          [DateToStr(StartDate), DateToStr(EndDate)])
    end;
    
    PrintDetails := DetailsChk.Checked;
    SummaryTable := TableChk.Checked;
    SinglePage := not MultyPageChk.Checked;

    Generate(aTitle);
    aTitle := FileName;
  finally
    Free;
  end;
  ShowURL(aTitle);
  ModalREsult := mrOk;
end;

var
  gDate1: TDateTime = -1;
  gDate2: TDateTime = -1;
  gTime1: TDateTime = -1;
  gTime2: TDateTime = -1;

procedure TReporteMaquinaFrm.FormCreate(Sender: TObject);
begin
  if gDate1 = -1 then
    gDate1 := Date;
  if gDate2 = -1 then
    gDate2 := gDate1;

  if gTime1 = -1 then
    gTime1 := EncodeTime(0, 0, 0, 0);
  if gTime2 = -1 then
    gTime2 := EncodeTime(23, 59, 59, 999);

  DatePicker1.Date := gDate1;
  DatePicker2.Date := gDate2;
  TimePicker1.Time := gTime1;
  TimePicker2.Time := gTime2;

  Calendar1.Date := Date;
end;

procedure TReporteMaquinaFrm.FormDestroy(Sender: TObject);
begin
  gDate1 := DatePicker1.Date;
  gDate2 := DatePicker2.Date;
end;

procedure TReporteMaquinaFrm.SetSingleDay(const Value: Boolean);
begin
  FSingleDay := Value;
  ReportDateGroupBox.Visible := FSingleDay;
  ReportDatesGroupBox.Visible := not FSingleDay;
end;

procedure TReporteMaquinaFrm.DetailsChkClick(Sender: TObject);
begin
  MultyPageChk.Enabled := DetailsChk.Checked;
  MultyPageChkClick(nil);
end;

procedure TReporteMaquinaFrm.MultyPageChkClick(Sender: TObject);
begin
  TableChk.Enabled := (not MultyPageChk.Checked) and MultyPageChk.Enabled;
end;

end.
