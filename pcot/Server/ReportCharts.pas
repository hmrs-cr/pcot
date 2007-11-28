unit ReportCharts;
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
  SysUtils, Classes, Graphics, TeeProcs, TeEngine, Chart, Series, Jpeg,
  PreciosYTarifas;

type
   TPCOTReportChart = class(TObject)
   protected
     FChart: TChart;
   public
     constructor Create(Moneda: TTipoMoneda);
     destructor Destroy; override;
     procedure SaveToStream(Stream: TStream);
     procedure SaveToFile(const FileName: string);
   end;

   TPCOTVertBarsChart = class(TPCOTReportChart)
  private
    function GetBarSeries(Index: Integer): TBarSeries;
    function GetCount: Integer;
   protected
     FSeriesList: TList;
   public
     function AddVertBarSeries(const ALabel: string): TBarSeries;
     constructor Create(Moneda: TTipoMoneda = nil);
     destructor Destroy; override;

     property BarSeries[Index: Integer]: TBarSeries read GetBarSeries; default;
     property Count: Integer read GetCount;
   end;

   TPCOTVertBarsChartTime = class(TPCOTVertBarsChart)
   private
     procedure GetAxisLabel(Sender: TChartAxis; Series: TChartSeries;
       ValueIndex: Integer; var LabelText: String);
   public
     constructor Create;
   end;

implementation

uses
  Controls, Utils;


{ TPCOTReportChart }

destructor TPCOTReportChart.Destroy;
begin
  FChart.Free;
  inherited Destroy;
end;

constructor TPCOTReportChart.Create(Moneda: TTipoMoneda);
begin
  FChart := TChart.Create(nil);
  FChart.Width := 800;
  FChart.Height := 200;
  FChart.BackWall.Brush.Color := clWhite;
  FChart.BackWall.Color := clWhite;
  FChart.BottomWall.Brush.Color := clWhite;
  FChart.BottomWall.Brush.Style := bsClear;
  FChart.Gradient.EndColor := clWhite;
  FChart.Gradient.Visible := True;
  FChart.LeftWall.Brush.Color := clWhite;
  FChart.LeftWall.Brush.Style := bsClear;
  FChart.BackColor := clWhite;
  FChart.View3D := False;
  if Moneda <> nil then
    FChart.LeftAxis.AxisValuesFormat := Moneda.Simbolo + '##.###.###,##'
  else
    FChart.LeftAxis.AxisValuesFormat := CurrencyString + '##.###.###,##'
end;

procedure TPCOTReportChart.SaveToStream(Stream: TStream);
var
  Bmp: TBitmap;
  Jpg: TJpegImage;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Width := FChart.Width;
    Bmp.Height := FChart.Height;
    FChart.Draw(Bmp.Canvas, Bmp.Canvas.ClipRect);

    Jpg := TJPEGImage.Create;
    try
      Jpg.Assign(Bmp);
      FreeAndNil(Bmp); // <-- Libera memoria cuanto antes
      Jpg.SaveToStream(Stream);
    finally
      Jpg.Free;
    end;
  finally
    Bmp.Free;
  end;
end;

procedure TPCOTReportChart.SaveToFile(const FileName: string);
var
  FileStream: TFileStream;
begin
  FileStream := TFileStream.Create(FileName, fmCreate);
  try
    SaveToStream(FileStream);
  finally
    FileStream.Free;
  end;
end;

{ TPCOTVertBarsChart }

function TPCOTVertBarsChart.AddVertBarSeries(const ALabel: string): TBarSeries;
begin
  Result := TBarSeries.Create(FChart);
  Result.Title := ALabel;
  Result.ParentChart := FChart;
  Result.ColorEachPoint := False;
  Result.Marks.Visible := False;
  Result.BarStyle := bsRectGradient;
  FSeriesList.Add(Result);
end;

constructor TPCOTVertBarsChart.Create(Moneda: TTipoMoneda = nil);
begin
  inherited Create(Moneda);
  FSeriesList := TList.Create;
end;

destructor TPCOTVertBarsChart.Destroy;
var
  C: Integer;
begin
  for C := 0 to FSeriesList.Count - 1 do
    TBarSeries(FSeriesList[C]).Free;
  FSeriesList.Free;
  inherited Destroy;
end;

function TPCOTVertBarsChart.GetBarSeries(Index: Integer): TBarSeries;
begin
  Result := TBarSeries(FSeriesList[Index]);
end;

function TPCOTVertBarsChart.GetCount: Integer;
begin
  Result := FSeriesList.Count;
end;

{ TPCOTVertBarsChartTime }

constructor TPCOTVertBarsChartTime.Create;
begin
  inherited Create(nil);
  FChart.OnGetAxisLabel := GetAxisLabel;
  FChart.LeftAxis.AxisValuesFormat := '';
  FChart.Legend.Visible := False;
end;

procedure TPCOTVertBarsChartTime.GetAxisLabel(Sender: TChartAxis;
  Series: TChartSeries; ValueIndex: Integer; var LabelText: String);
begin
  if Sender = FChart.LeftAxis then
    LabelText := SecToStr(StrToIntDef(LabelText, 0) * 60, False);
end;

end.
