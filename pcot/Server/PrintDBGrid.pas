unit PrintDBGrid;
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

{ $Id: PrintDBGrid.pas,v 1.6 2007/09/14 23:53:50 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, Messages,
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
  SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids;
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms,
  QDialogs, DB, QGrids, QDBGrids;
{$ENDIF}

type
  TPrintDBGrid = class(TObject)
  private
  protected
    FDBGrid: TDBGrid;
    FDataSet: TDataSet;
    FTitle: string;
    FPrintCanceled: Boolean;
    procedure DoBeforePrint; virtual;
    procedure DoAfterPrint; virtual;
    procedure DoPrint; virtual;
    procedure DoPrintFail; virtual;
    procedure DoCleanup; virtual;
    procedure DoPrintHeader; virtual;
    procedure DoPrintRecord; virtual;
    procedure DoPrintColumn(Column: TColumn); virtual;
    procedure DoPrintFooter; virtual;
    function IsPrintable(Column: TColumn): Boolean; virtual;
  public
    class function GetDescription: string; virtual;
    procedure Print(const aTitle: string); virtual;
    constructor Create(ADBGrid: TDBGrid); virtual;
    procedure CancelPrint;
    property Title: string read FTitle;
    property DataSet: TDataSet read FDataSet;
  end;

  TPrintDBGridClass = class of TPrintDBGrid;


  THTMLPrintDBGrid = class(TPrintDBGrid)
  protected
    FTiempoTotal, FTotalRecaudado: string;
    procedure DoBeforePrint; override;
    procedure DoAfterPrint; override;
    procedure DoPrintHeader; override;
    procedure DoPrintFooter; override;
    procedure DoPrintRecord; override;
    procedure DoPrintColumn(Column: TColumn); override;
    procedure DoCleanup; override;
    procedure Write(const S: string);
  private
    FFileStream: TFileStream;
    FFileName: string;
  end;

const
  sTab = #9;

procedure PrintGrid(Grid: TDBGrid; const ATitle: string;
  const TotalUso: string = ''; const TotalRecaudado: string = '');

procedure GetPrintClasses(const List: TStrings);
function GetPrintClass(const I: Integer): TPrintDBGridClass;
procedure RegisterPrintClasses(PrintDBGridClasses: array of TPrintDBGridClass);
procedure RegisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
procedure UnregisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
function GetStyleSheet(const ProfileName: string = ''): string;
implementation
uses
{$IFDEF LINUX}
  Libc,
{$ENDIF}  
  UPrintProgressGUI, Utils, ServerMain, URepOptions;

procedure PrintGrid(Grid: TDBGrid; const ATitle: string;
  const TotalUso: string = ''; const TotalRecaudado: string = '');
begin
  with THTMLPrintDBGrid.Create(Grid) do
  try
    FTiempoTotal := TotalUso;
    FTotalRecaudado := TotalRecaudado;
    Print(ATitle);
  finally
    Free;
  end;
end;

var
  FPrintClassList: TList = nil;

procedure GetPrintClasses(const List: TStrings);
var
  C: Integer;
  PrintDBGridClass: TPrintDBGridClass;
begin
  List.BeginUpdate;
  try
    List.Clear;
    if FPrintClassList <> nil then
      for C := 0 to FPrintClassList.Count - 1 do
      begin
        PrintDBGridClass := TPrintDBGridClass(FPrintClassList[C]);
        List.AddObject(PrintDBGridClass.GetDescription, TObject(PrintDBGridClass));
      end;
  finally
    List.EndUpdate;
  end;
end;

function GetPrintClass(const I: Integer): TPrintDBGridClass;
begin
  Result := nil;
  if FPrintClassList <> nil then
  begin
    if I in [0..FPrintClassList.Count-1] then
      Result := FPrintClassList[I]
    else
      Result := THTMLPrintDBGrid;
  end;
end;

procedure RegisterPrintClasses(PrintDBGridClasses: array of TPrintDBGridClass);
var
  C: Integer;
begin
  for C := Low(PrintDBGridClasses) to High(PrintDBGridClasses) do
    RegisterPrintClass(PrintDBGridClasses[C]);
end;

procedure RegisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
begin
  if FPrintClassList = nil then
    FPrintClassList := TList.Create;
  FPrintClassList.Add(PrintDBGridClass);
end;

procedure UnregisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
begin
  if FPrintClassList = nil then
    Exit;
  FPrintClassList.Remove(PrintDBGridClass);
  if FPrintClassList.Count = 0 then
    FreeAndNil(FPrintClassList);
end;

{ TPrintDBGrid }

procedure TPrintDBGrid.DoAfterPrint;
begin
  UpdatePrintProgressForm;
end;

procedure TPrintDBGrid.DoBeforePrint;
begin
  UpdatePrintProgressForm;
end;

constructor TPrintDBGrid.Create(ADBGrid: TDBGrid);
begin
  FDBGrid := ADBGrid;
  if ADBGrid <> nil then
    FDataSet := FDBGrid.DataSource.DataSet;
end;

procedure TPrintDBGrid.DoPrint;
var
  SaveCurrent: TBookmark;
begin
  SaveCurrent := FDataSet.GetBookmark;
  try
    FDataSet.DisableControls;
    try
      FDataSet.First;
      while not FDataSet.Eof do
      begin
        UpdatePrintProgressForm;
        if FPrintCanceled then
          Abort;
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

procedure TPrintDBGrid.DoPrintColumn(Column: TColumn);
begin
end;

procedure TPrintDBGrid.DoPrintFail;
begin
end;

procedure TPrintDBGrid.DoPrintFooter;
begin
end;

procedure TPrintDBGrid.DoPrintHeader;
begin
end;

procedure TPrintDBGrid.DoPrintRecord;
var
  C: Integer;
begin
  for C := 0 to FDBGrid.Columns.Count - 1 do
    if IsPrintable(FDBGrid.Columns[C]) then
      DoPrintColumn(FDBGrid.Columns[C]);
end;

function TPrintDBGrid.IsPrintable(Column: TColumn): Boolean;
begin
  Result := Column.Visible and (Column.Field.DataType in [ftString, ftSmallint,
    ftInteger, ftWord,  ftBoolean, ftFloat, ftCurrency, ftBCD, ftDate, ftTime, ftDateTime,
     ftAutoInc, ftMemo]);
end;

procedure TPrintDBGrid.Print(const aTitle: string);
begin
  FTitle := aTitle;
  InitPrintProgressForm(Self);
  try
    try
      DoBeforePrint;
      DoPrintHeader;
      DoPrint;
      DoPrintFooter;
      DoAfterPrint;
    except
      if not FPrintCanceled then
        DoPrintFail;
    end;
  finally
    EndPrintProgressForm;
    DoCleanup;
  end;
end;

procedure TPrintDBGrid.DoCleanup;
begin
end;

procedure TPrintDBGrid.CancelPrint;
begin
  FPrintCanceled := True;
end;

class function TPrintDBGrid.GetDescription: string;
begin
  Result := ClassName;
end;

{ THTMLPrintDBGrid }

procedure THTMLPrintDBGrid.DoAfterPrint;
begin
  inherited DoAfterPrint;
  Write('<p class=acenter>' +
    LangStrFormat('ReportLabel', [Utils.sVersionStr]) + '</p><br>' +
      sLineBreak + '</body>');
  Write(GetFileText(GetFooterFileName('')) + '</html>');
  FreeAndNil(FFileStream);
  ShowURL('file://' + FFileName);
end;

function GetStyleSheet(const ProfileName: string = ''): string;
begin
  Result := GetFileText(GetStyleSheetFileName(ProfileName));
  if Result = '' then
    Result :=
      '  <style type="text/css" title="Screen">' + sLineBreak +
      '    <!--' + sLineBreak +
      '    body { color: #000000; font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 13px; font-weight: normal; height: 100%; text-align: left}' + sLineBreak +
      '    a { color: #294F75; text-decoration: none; }' + sLineBreak +
      '    a:active { color: #294F75; text-decoration: none; }' + sLineBreak +
      '    a:hover { color: #294F75; text-decoration: underline }' + sLineBreak +
      '    p { font-size: 13px }' + sLineBreak +
      '    th {background-color: #CCCCCC; font-weight: bold;}' + sLineBreak +
      '    table { margin: auto; text-align: left; width: 100%;}' + sLineBreak +
      '    tr {background-color: #EEEEEE; }' + sLineBreak +
      '    th { font-size: 13px; width: auto; } ' + sLineBreak +
      '    td { font-size: 13px; width: auto; }' + sLineBreak +
      '    .aright {text-align: right }' + sLineBreak +
      '    .acenter {text-align: center }' + sLineBreak +
      '    -->' + sLineBreak +
      '  </style>' + sLineBreak +
      '  <style type="text/css" title="Printer">' + sLineBreak +
      '    <!--' + sLineBreak +
      '    table { margin: auto; text-align: left; width: 100%;}' + sLineBreak +
      '    td { width: auto; }' + sLineBreak +
      '    .aright {text-align: right }' + sLineBreak +
      '    .acenter {text-align: center }' + sLineBreak +
      '    -->' + sLineBreak +
      '  </style>' + sLineBreak;
end;

procedure THTMLPrintDBGrid.DoBeforePrint;
begin
  inherited DoBeforePrint;
  FFileName := GetReportUniqueTempPath + 'index.html';
  FFileStream := TFileStream.Create(FFileName, fmCreate);
  Write('<html>' + sLineBreak + '<header>' + sLineBreak +'  <title>' +
    FTitle + '</title>' + sLineBreak + '  <meta name="generator" content="' +
      Utils.sVersionStr + '" />' + sLineBreak + GetStyleSheet + '</header>' +
    sLineBreak +  sLineBreak + '<body>' + sLineBreak + sLineBreak);
  Write(GetFileText(GetHeaderFileName('')));
end;

procedure THTMLPrintDBGrid.DoCleanup;
begin
  FreeAndNil(FFileStream);
end;

procedure THTMLPrintDBGrid.DoPrintColumn(Column: TColumn);
var
  S: string;
begin
  if Column.Field.DataType = ftMemo then
    S := Column.Field.AsString
  else
    S := Column.Field.DisplayText;
  if S = '' then
    S := '&nbsp;';
  Write('<td>' + S + '</td>');
end;

procedure THTMLPrintDBGrid.DoPrintFooter;
var
  Totales: string;
begin
  inherited;
  Totales := '';
  if (FTiempoTotal <> '') and (FTotalRecaudado <> '') then
    Totales := '<p><b>' {+ ServerMainForm.UsageTimeLbl.Caption} + ' </b>' +
    FTiempoTotal + '<br><b>' {+ ServerMainForm.TotalMoneyLbl.Caption} +' </b>' +
    FTotalRecaudado + '</p>';
  Write('</table>' + sLineBreak  +  Totales +   sLineBreak);
end;

procedure THTMLPrintDBGrid.DoPrintHeader;
var
  C: Integer;
begin
  if FTitle <> '' then
    Write('<h1>' + FTitle + '</h1>' + sLineBreak);
  Write('<table>' + sLineBreak + '  <tr>');
  for C := 0 to FDBGrid.Columns.Count - 1 do
   if IsPrintable(FDBGrid.Columns[C]) then
     Write('<th>' + FDBGrid.Columns[C].Title.Caption + '</th>');
   Write('</tr>' + sLineBreak);
end;

procedure THTMLPrintDBGrid.DoPrintRecord;
var
  C: Integer;
begin
  Write('  <tr>');
  for C := 0 to FDBGrid.Columns.Count - 1 do
    if IsPrintable(FDBGrid.Columns[C]) then
      DoPrintColumn(FDBGrid.Columns[C]);
  Write('</tr>' + sLineBreak);
end;

procedure THTMLPrintDBGrid.Write(const S: string);
begin
  FFileStream.Write(PChar(S)^, Length(S));
end;


initialization
  RegisterPrintClass(THTMLPrintDBGrid);
finalization
  FPrintClassList.Free;
end.
