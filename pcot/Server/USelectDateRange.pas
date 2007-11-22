unit USelectDateRange;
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
  Dialogs, StdCtrls, ExtCtrls, HMDatePicker,  DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, PreciosYTarifas;

type
  TSelectType = (stHour, stDay, stMonth, stYear);

  TSelectDateRangeFrm = class(TForm)
    ReportDatesGroupBox: TGroupBox;
    ReportDate1Lbl: TLabel;
    ReportDate2Lbl: TLabel;
    DatePicker1: THMDatePicker;
    DatePicker2: THMDatePicker;
    OkBtn: TButton;
    CancelBtn: TButton;
    ReportMonthsComboBox: TGroupBox;
    MesComboBox1: TComboBox;
    AnoComboBox1: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    MesComboBox2: TComboBox;
    AnoComboBox2: TComboBox;
    ReportYearsComboBox: TGroupBox;
    Ano21ComboBox: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Ano22ComboBox: TComboBox;
    RepProfileCombo: TComboBox;
    Label5: TLabel;
    TarifaComboBox: TComboBox;
    Label6: TLabel;
    Bevel1: TBevel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
  public
    procedure SetSelectControls(const SelectType: TSelectType);
  end;

var
  SelectDateRangeFrm: TSelectDateRangeFrm;
  SelectDateRangeLastSelectedProfile: string;
  SelectDateRangeLastSelectedTarifa: TTarifaTiempo;

function SeletDateRange(const SelectType: TSelectType; var
  StartDate, EndDate: TDateTime): Boolean;

implementation

uses
  UModulo, DateUtils, URepOptions;

{$R *.dfm}

var
  YearsText: string;

procedure FillComboBoxYears(ComboBox: TComboBox);
begin
  if YearsText = '' then
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text :=  'SELECT YEAR(Fecha) as Ano FROM Tiempos GROUP BY Ano ORDER BY Ano';
      Open;
      First;
      while not Eof do
      begin
        YearsText := YearsText + FieldByName('Ano').AsString + sLineBreak;
        Next;
      end;
      YearsText := Trim(YearsText);
    finally
      Free;
    end;
    if Trim(YearsText) = '' then
      YearsText := IntToStr(YearOf(Date));
  end;
  ComboBox.Items.Text := YearsText;
end;


function SeletDateRange(const SelectType: TSelectType; var
  StartDate, EndDate: TDateTime): Boolean;
begin
  with TSelectDateRangeFrm.Create(nil) do
  try
    SetSelectControls(SelectType);
    Result := ShowModal = mrOk;
    if Result then
    begin
      case SelectType of
        stDay, stHour:
          begin
            StartDate := DatePicker1.Date;
            EndDate := DatePicker2.Date;
          end;
        stMonth:
          begin
            StartDate := StartOfAMonth(StrToInt(AnoComboBox1.Items[AnoComboBox1.ItemIndex]), MesComboBox1.ItemIndex + 1);
            EndDate := EndOfAMonth(StrToInt(AnoComboBox2.Items[AnoComboBox2.ItemIndex]), MesComboBox2.ItemIndex + 1);
          end;
        stYear:
          begin
            StartDate := StartOfAMonth(StrToInt(Ano21ComboBox.Items[Ano21ComboBox.ItemIndex]), 1);
            EndDate := EndOfAMonth(StrToInt(Ano22ComboBox.Items[Ano22ComboBox.ItemIndex]), 12);
          end;
      end;
      SelectDateRangeLastSelectedProfile := RepProfileCombo.Items[RepProfileCombo.ItemIndex];;
      SelectDateRangeLastSelectedTarifa := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]);
    end;
  finally
    Free;
  end;
end;

{ TSelectDateRangeFrm }

procedure TSelectDateRangeFrm.SetSelectControls(
  const SelectType: TSelectType);
begin
  ReportMonthsComboBox.Visible := SelectType = stMonth;
  ReportDatesGroupBox.Visible := SelectType in [stDay, stHour];
  ReportYearsComboBox.Visible := SelectType = stYear;
  case SelectType of
    stHour:
      begin
        DatePicker1.Date := Date;
        DatePicker2.Date := Date;
      end;
    stDay:
      begin
        DatePicker1.Date := Date - 7;
        DatePicker2.Date := Date;
      end;
    stYear:
       begin
         FillComboBoxYears(Ano21ComboBox);
         FillComboBoxYears(Ano22ComboBox);
         Ano21ComboBox.ItemIndex := Ano21ComboBox.Items.Count - 1;
         Ano22ComboBox.ItemIndex := Ano22ComboBox.Items.Count - 1;
         Ano21ComboBox.ItemIndex := 0;
         Ano22ComboBox.ItemIndex := Ano22ComboBox.Items.Count - 1;
       end;
    stMonth:
       begin
         FillComboBoxYears(AnoComboBox1);
         FillComboBoxYears(AnoComboBox2);
         AnoComboBox1.ItemIndex := AnoComboBox1.Items.Count - 1;
         AnoComboBox2.ItemIndex := AnoComboBox2.Items.Count - 1;
         MesComboBox1.ItemIndex := 0;
         MesComboBox2.ItemIndex := MonthOf(Date) - 1;
       end;
  end;
end;

var
  gStartDateDay: TDateTime = -1;
  gEndDateDay: TDateTime = -1;

procedure TSelectDateRangeFrm.FormCreate(Sender: TObject);
begin
  RepProfileCombo.ItemIndex := ReadProfileNames(RepProfileCombo.Items);
  TarifaComboBox.Items := GetTarifasList;
  TarifaComboBox.ItemIndex := 0;
end;

procedure TSelectDateRangeFrm.FormDestroy(Sender: TObject);
begin
//
end;


end.
