unit UReporteGlobalForm;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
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
 *)

{ $Id: UReporteGlobalForm.pas,v 1.3 2006/03/01 23:25:19 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFNDEF PCOT_USE_CLX}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, NewGroupBox, Grids, DBGrids, ExtCtrls,
  HMDatePicker,
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms, QDialogs,
  QStdCtrls, QComCtrls, QNewGroupBox, QGrids, QDBGrids, QExtCtrls,
  QHMDatePicker,
{$ENDIF}
  DB, Types, dbf;

type
  TReporteGlobalForm = class(TForm)
    ReportDatesGroupBox: TNewGroupBox;
    OkBtn: TButton;
    CancelBtn: TButton;
    DBGrid: TDBGrid;
    DataSet: TDBF;
    DataSetFecha: TDateField;
    DataSetTiempoUso: TIntegerField;
    DataSetMontoCobrado: TFloatField;
    DataSetTiempoUsoStr: TStringField;
    DataSource: TDataSource;
    ReportDate1Lbl: TLabel;
    DatePicker1: THMDatePicker;
    ReportDate2Lbl: TLabel;
    DatePicker2: THMDatePicker;
    DataSetHoraStr: TStringField;
    DataSetFechaStr: TStringField;
    DataSource2: TDataSource;
    DataSet2: TDbf;
    DataSet2FECHA: TDateField;
    DataSet2CANTIDAD: TSmallintField;
    DataSet2DESCRIPCIO: TStringField;
    DataSet2PRECIO: TFloatField;
    DataSet2Total: TFloatField;
    DBGrid2: TDBGrid;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    procedure OkBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DataSetCalcFields(DataSet: TDataSet);
    procedure DataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure DataSet2CalcFields(DataSet: TDataSet);
    procedure DataSet2FilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
  private
    procedure PrintSingleReport;
  public
    { Public declarations }
  end;

var
  ReporteGlobalForm: TReporteGlobalForm;

implementation

uses
  PrintDBGrid, ServerMain, ClientObject, Utils, UPrintProgressGUI, VisualUtils;

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


function SumarCampo(Field: TFloatField): Double; overload;
var
  DataSet: TDataset;
begin
  Result := 0;
  DataSet := Field.DataSet;
  DataSet.DisableControls;
  try
    DataSet.First;
    while not DataSet.Eof do
    begin
      Result := Result + Field.Value;
      DataSet.Next;
    end;
  finally
    DataSet.EnableControls;
  end;
end;

function SumarCampo(Field: TIntegerField): Integer; overload;
var
  DataSet: TDataset;
begin
  Result := 0;
  DataSet := Field.DataSet;
  DataSet.DisableControls;
  try
    DataSet.First;
    while not DataSet.Eof do
    begin
      Result := Result + Field.Value;
      DataSet.Next;
    end;
  finally
    DataSet.EnableControls;
  end;
end;

type
  THTMLPrintMultiDBGrid = class(THTMLPrintDBGrid)
  protected
    procedure DoPrint; override;
  private
     FTotalSegundos: Cardinal;
     FTotalDinero: Double;
     FTotalGlobalSegundos: Cardinal;
     FTotalGlobalDinero: Double;
     FDineroField: TFloatField;
     FSegundosField: TIntegerField;
     FTotalOtros: Double;
     FPrintTime, FPrintOtr: Boolean;
  public
    constructor Create; reintroduce;
    procedure InitPrint(const Title: string);
    procedure PrintGrid(const aTitle: string;  AGrid: TDBGrid;
      DineroField: TFloatField; SegundosField: TIntegerField);
    procedure PrintGrid2(const aTitle: string;  AGrid: TDBGrid);
    procedure EndPrint;
  end;

{ THTMLPrintMultiDBGrid }

constructor THTMLPrintMultiDBGrid.Create;
begin
  FTotalGlobalSegundos := 0;
  FTotalGlobalSegundos := 0;
  inherited Create(nil);
end;

procedure THTMLPrintMultiDBGrid.DoPrint;
var
  SaveCurrent: TBookmark;
begin
  FTotalSegundos := 0;
  FTotalDinero := 0;
  SaveCurrent := FDataSet.GetBookmark;
  try
    FDataSet.DisableControls;
    try
      FDataSet.First;
      while not FDataSet.Eof do
      begin
        UpdatePrintProgressForm;
        if FSegundosField <> nil then
          FTotalSegundos := FTotalSegundos + Cardinal(FSegundosField.Value);
        if FDineroField <> nil then
          FTotalDinero := FTotalDinero + FDineroField.Value;
        DoPrintRecord;
        FDataSet.Next;
      end;
    finally
      FDataSet.GotoBookmark(SaveCurrent);
      FDataSet.EnableControls;
    end;
  finally
    FDataSet.FreeBookmark(SaveCurrent);
  end;
end;

procedure THTMLPrintMultiDBGrid.EndPrint;
begin
  FTiempoTotal := SecToStr(FTotalGlobalSegundos);
  FTotalRecaudado := FormatCurr(FTotalGlobalDinero);
  if FPrintTime then
    Write('<p class=aright><b>' + LangStr('GlobalUsageTime') + ' </b>' + FTiempoTotal +
      '<br><b>' + LangStr('GlobalMoney') + ' </b>' + FTotalRecaudado + '</p>');
  if FPrintOtr then
    Write('<p class=aright><b>' + LangStr('TotOtr', 'Total otros:') + ' </b>' + FormatCurr(FTotalOtros) + '</p>');
  if FPrintTime and FPrintOtr then
    Write('<p class=aright><b>' + LangStr('TotNeto', 'Total neto:') + ' </b>' +
      FormatCurr(FTotalOtros + FTotalGlobalDinero ) + '</p>');
  Write('<hr>');  
  DoAfterPrint;
end;

procedure THTMLPrintMultiDBGrid.InitPrint(const Title: string);
begin
  FTitle := Title;
  DoBeforePrint;
  Write('<h1>' + Title + '</h1><hr>' + sLineBreak);
end;

procedure THTMLPrintMultiDBGrid.PrintGrid(const aTitle: string; AGrid: TDBGrid;
  DineroField: TFloatField; SegundosField: TIntegerField);
begin
  FDBGrid := AGrid;
  FDataSet := AGrid.DataSource.DataSet;
  FDineroField := DineroField;
  FSegundosField := SegundosField;
  FTitle := aTitle;
  DoPrintHeader;
  InitPrintProgressForm(Self);
  PrintProgresFrm.CancelBtn.Enabled := False;
  DoPrint;
  EndPrintProgressForm;
  FTiempoTotal := SecToStr(FTotalSegundos);
  FTotalRecaudado := FormatCurr(FTotalDinero);
  DoPrintFooter;
end;

procedure THTMLPrintMultiDBGrid.PrintGrid2(const aTitle: string;
  AGrid: TDBGrid);
begin
  FDBGrid := AGrid;
  FDataSet := AGrid.DataSource.DataSet;
  FTitle := aTitle;
  DoPrintHeader;
  InitPrintProgressForm(Self);
  PrintProgresFrm.CancelBtn.Enabled := False;
  DoPrint;
  EndPrintProgressForm;
  FTiempoTotal := '';
  FTotalRecaudado := '';
  DoPrintFooter;
end;


{ TReporteGlobalForm }

procedure TReporteGlobalForm.OkBtnClick(Sender: TObject);
var
  C: Integer;
  Client: TClient;
  aTitle: string;
  Total: Double;
begin
  Hide;
  try
    if not CheckBox3.Checked then
    begin
      PrintSingleReport;
      Exit;
    end;

    if Trunc(DatePicker1.Date) = Trunc(DatePicker2.Date) then
      aTitle := LangStrFormat('FormatTitle1', [DateToStr(DatePicker1.Date)])
    else
      aTitle :=  LangStrFormat('FormatTitle2',
        [DateToStr(DatePicker1.Date), DateToStr(DatePicker2.Date)]);
    with THTMLPrintMultiDBGrid.Create do
    try
      InitPrint(aTitle);
      FPrintTime := CheckBox1.Checked;
      FPrintOtr := CheckBox2.Checked;
      for C := 0 to ClientList.Count - 1 do
      begin
        { TODO: revisar que esto funcione }
        Client := TClient(ClientList[C]);
        if CheckBox1.Checked then
        begin
          OpenDataSet(Self.DataSet, Client.GetFullNameLab(PathDelim), sRecordTableName);
          PrintGrid(LangStr('RepTit1', 'Tiempo uso ') + Client.HostName, DBGrid, DataSetMontoCobrado, DataSetTiempoUso);
          FTotalGlobalSegundos := FTotalGlobalSegundos + FTotalSegundos;
          FTotalGlobalDinero := FTotalGlobalDinero + FTotalDinero;
        end;
        if CheckBox2.Checked then
        begin
          OpenDataSet(Self.DataSet2, Client.GetFullNameLab(PathDelim), sRecordOtrTableName);
          PrintGrid2(LangStr('RepTit2', 'Otros ') + Client.HostName, DBGrid2);
          Total := SumarCampo(DataSet2Total);
          FtotalOtros := FTotalOtros + Total;
          Write('<p><b>Total: </b>' + FormatCurr(Total) + '</p>');
        end;
        Write('<br><hr><br>' + sLineBreak);
      end;
      EndPrint;
    finally
      Free;
    end;
  finally
    Close;
  end;
end;

procedure TReporteGlobalForm.FormCreate(Sender: TObject);
begin
  DBGrid.Columns.Assign(ServerMainForm.DBGrid.Columns);
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  InitFont(Self);
  TranslateControls(Self);
  Caption := LangStr('PrintReportCaption', Caption);
end;

procedure TReporteGlobalForm.DataSetCalcFields(DataSet: TDataSet);
begin
  DataSetTiempoUsoStr.Value := SecToStr(DataSetTiempoUso.Value);
  DataSetFechaStr.Value := DateToStr(DataSetFecha.Value);
  DataSetHoraStr.Value := TimeToStr(DataSetFecha.Value);
end;

procedure TReporteGlobalForm.DataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  D1, D2, D3: Integer;
begin
  D1 := DateTimeToTimeStamp(DataSetFecha.Value).Date;
  D2 := DateTimeToTimeStamp(DatePicker1.Date).Date;
  D3 := DateTimeToTimeStamp(DatePicker2.Date).Date;
  Accept := (D1 >= D2) and (D1 <= D3);
end;

procedure TReporteGlobalForm.DataSet2CalcFields(DataSet: TDataSet);
begin
  DataSet2Total.Value := DataSet2CANTIDAD.Value * DataSet2PRECIO.Value;
end;

procedure TReporteGlobalForm.DataSet2FilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  D1, D2, D3: Integer;
begin
  D1 := DateTimeToTimeStamp(DataSet2Fecha.Value).Date;
  D2 := DateTimeToTimeStamp(DatePicker1.Date).Date;
  D3 := DateTimeToTimeStamp(DatePicker2.Date).Date;
  Accept := (D1 >= D2) and (D1 <= D3);
end;

procedure TReporteGlobalForm.CheckBox1Click(Sender: TObject);
begin
  OkBtn.Enabled := CheckBox1.Checked or CheckBox2.Checked;
end;

procedure TReporteGlobalForm.PrintSingleReport;
var
  C, Rc: Integer;
  Client: TClient;
  TotalUso, TmpTotalUso: Integer;
  TotalMontoCobrado, TmpTotalMontoCobrado: Double;
  TotalOtros, TmpTotalOtros: Double;
  aTitle: string;
begin
  TotalUso := 0;
  TotalMontoCobrado := 0;
  TotalOtros := 0;
  Rc := 0;
  if Trunc(DatePicker1.Date) = Trunc(DatePicker2.Date) then
    aTitle := LangStrFormat('FormatTitle1', [DateToStr(DatePicker1.Date)])
  else
    aTitle :=  LangStrFormat('FormatTitle2',
      [DateToStr(DatePicker1.Date), DateToStr(DatePicker2.Date)]);
  with TStringList.Create do
  try
    Add('<html>');
    Add('<header>');
    Add(Format('  <title>%s</title>', [aTitle]));
    Add('  <meta name="generator" content="HM-PCOT v0.1.15" />');
    Add(GetStyleSheet);
    Add('</header>');
    Add('<body>');
    Add(Format('<h1>%s</h1><hr><table>', [aTitle]));
    for C := 0 to ClientList.Count - 1 do
    begin
     Client := TClient(ClientList[C]);
     OpenDataSet(Self.DataSet, Client.GetFullNameLab(PathDelim), sRecordTableName);
     TmpTotalUso := SumarCampo(DataSetTiempoUso);
     TotalUso := TotalUso + TmpTotalUso;
     TmpTotalMontoCobrado := SumarCampo(DataSetMontoCobrado);
     TotalMontoCobrado := TotalMontoCobrado + TmpTotalMontoCobrado;

     OpenDataSet(Self.DataSet2, Client.GetFullNameLab(PathDelim), sRecordOtrTableName);
     TmpTotalOtros := SumarCampo(DataSet2Total);
     TotalOtros := TotalOtros + TmpTotalOtros;

     if Rc = 0 then
       Add('<tr>');
     Add('<td>');
     Add(Format('<b style="font-size: 16px">%s:</b><br>', [Client.HostName]));
     Add(Format('<b>Tiempo de uso:</b> %s<br>', [SecToStr(TmpTotalUso)]));
     Add(Format('<b>Total recaudado:</b> %s<br>', [FormatCurr(TmpTotalMontoCobrado)]));
     Add(Format('<b>Total otros:</b> %s<br><br>', [FormatCurr(TmpTotalOtros)]));
     Add('</td>');
     Inc(Rc);
     if Rc = 3 then
     begin
       Add('</tr>');
       Rc := 0;
     end;
    end;
    Add('</table>');
    Add(Format('<p class=aright><b>Tiempo total de uso: </b>%s<br>', [SecToStr(TotalUso)]));
    Add(Format('<b>Total global recaudado: </b>%s</p>', [FormatCurr(TotalMontoCobrado)]));
    Add(Format('<p class=aright><b>Total otros: </b>%s</p>', [FormatCurr(TotalOtros)]));
    Add(Format('<p class=aright><b>Total neto: </b>%s</p>',[FormatCurr(TotalMontoCobrado + TotalOtros)]));
    Add(Format('<hr><p class=acenter>Reporte generado por %s</p><br>', [sVersionStr]));
    Add('</body></html>');
    SaveToFile(GetWorkPath + 'hmpcot-last-report.html');
  finally
    Free;
  end;
  ShowURL(GetWorkPath + 'hmpcot-last-report.html');
end;

procedure TReporteGlobalForm.CheckBox3Click(Sender: TObject);
begin
  CheckBox1.Enabled := CheckBox3.Checked;
  CheckBox2.Enabled := CheckBox3.Checked;
end;

end.
