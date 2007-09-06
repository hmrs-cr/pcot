unit UReporteMaquina;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, HMDatePicker, NewGroupBox;

type
  TReporteMaquinaFrm = class(TForm)
    ReportDatesGroupBox: TNewGroupBox;
    ReportDate1Lbl: TLabel;
    ReportDate2Lbl: TLabel;
    DatePicker1: THMDatePicker;
    DatePicker2: THMDatePicker;
    OkBtn: TButton;
    CancelBtn: TButton;
    CheckBox3: TCheckBox;
    procedure OkBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ReporteMaquinaFrm: TReporteMaquinaFrm;

implementation

uses Reportes, Utils;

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
    StartDate := DatePicker1.Date;
    EndDate := DatePicker2.Date;
    if Trunc(StartDate) = Trunc(EndDate) then
      aTitle := Format('Reporte por m&aacute;quina para la fecha %s', [DateToStr(EndDate)])
    else
      aTitle :=  Format('Reporte por m&aacute;quina para las fechas entre %s y %s',
        [DateToStr(StartDate), DateToStr(EndDate)]);
    PrintDetails := CheckBox3.Checked;
    Generate(aTitle);
    aTitle := FileName;
  finally
    Free;
  end;
  ShowURL(aTitle);
end;

procedure TReporteMaquinaFrm.FormCreate(Sender: TObject);
begin
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;   
end;

end.
