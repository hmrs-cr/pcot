unit UReporteMaquina;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2007  Hector Mauricio Rodríguez Segura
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
 *       
 *
 *)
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
    MultyPageChk: TCheckBox;
    TableChk: TCheckBox;
    RepProfileCombo: TComboBox;
    Label4: TLabel;
    TarifaComboBox: TComboBox;
    Label1: TLabel;
    procedure OkBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure DetailsChkClick(Sender: TObject);
    procedure MultyPageChkClick(Sender: TObject);
  private
  public
  end;

var
  ReporteMaquinaFrm: TReporteMaquinaFrm;

implementation

uses
  Reportes, Utils, DateUtils, Types, URepOptions, PreciosYTarifas;

{$R *.dfm}

procedure TReporteMaquinaFrm.OkBtnClick(Sender: TObject);
var
  ATitle: string;
begin
  with TPCOTByMachineReport.Create(GetReportUniqueTempPath + sReportIndexFileName) do
  try
    StartDate := DatePicker1.Date;
    EndDate := DatePicker2.Date;
    TarifaName := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).Nombre;
    CurrencyStr := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).SimboloMoneda;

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
    StyleProfile := RepProfileCombo.Items[RepProfileCombo.ItemIndex];

    Generate(aTitle);
    CloseFileStream;
    Show;
  finally
    Free;
  end;
  ModalResult := mrOk;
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

  TarifaComboBox.Items := GetTarifasList;
  TarifaComboBox.ItemIndex := 0;

  RepProfileCombo.ItemIndex := ReadProfileNames(RepProfileCombo.Items);
end;

procedure TReporteMaquinaFrm.FormDestroy(Sender: TObject);
begin
  gDate1 := DatePicker1.Date;
  gDate2 := DatePicker2.Date;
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
