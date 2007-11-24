
unit Reportes;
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
  Windows, SysUtils, Variants, Classes, Graphics, Forms, ZAbstractRODataset, DB,
  ZDataset, ReportCharts;

type
  TPCOTReport = class(TObject)
  protected
    FFileName: string;
    FStartDate: TDateTime;
    FEndDate: TDateTime;
    FStartTime: TDateTime;
    FEndTime: TDateTime;
    FFileStream: TFileStream;
    FQuery: TZReadOnlyQuery;
    FStyleProfile: string;
    FIncludeChart: Boolean;
    FTarifaName: string;
    FCurrencyStr: string;

    FTotalesTiempos: array of Double;
    FTotalesTiemposGlobal: array of Double;
    FTotalVentas: array of Double;
    FTotalVentasGlobal: array of Double;
    FTotalImpresiones: array of Double;
    FTotalImpresionesGlobal: array of Double;
    FCharts: array of TPCOTVertBarsChart;

    procedure WriteToFile(const S: string); overload;
    procedure WriteToFile(const S: string; Params: array of const); overload;
    procedure WriteHeader(const Title: string);
    procedure WriteFooter;
    function GetChartFileName(const Name: string = ''): string;
    function FormatCurr(const F: Double): string;
    function GetByTarifaWhereClause(IncludeAnd: Boolean = True): string;
    procedure InitArrays;
  public
    property FileName: string read FFileName;
    property StartDate: TDateTime read FStartDate write FStartDate;
    property EndDate: TDateTime read FEndDate write FEndDate;
    property StartTime: TDateTime read FStartTime write FStartTime;
    property EndTime: TDateTime read FEndTime write FEndTime;
    property StyleProfile: string read FStyleProfile write FStyleProfile;
    property IncludeChart: Boolean read FIncludeChart write FIncludeChart;
    property TarifaName: string read FTarifaName write FTarifaName;
    property CurrencyStr: string read FCurrencyStr write FCurrencyStr;

    constructor Create(const AFileName: string = ''); virtual;
    destructor Destroy; override;

    procedure Generate(const Title: string = ''); virtual;
    procedure CloseFileStream;
    procedure Show;
  end;

  TPCOTByMachineReport = class(TPCOTReport)
  private
    FSummaryTable: Boolean;
    FPrintDetails: Boolean;
    FSinglePage: Boolean;
    function GenerateDetailPage(const Maquina: string): string;
  public
    property PrintDetails: Boolean read FPrintDetails write FPrintDetails;
    property SinglePage: Boolean read FSinglePage write FSinglePage;
    property SummaryTable: Boolean read FSummaryTable write FSummaryTable;
    procedure Generate(const Title: string = ''); override;
  end;

  TPCOTByMachineReportDetail = class(TPCOTReport)
  private
    FHostName: string;
  public
    property HostName: string read FHostName;
    constructor CreateWHost(const AFileName, AHostname: string);
    procedure Generate(const Title: string = ''); override;
    function GenerateBody(const Title: string = '';
      const InSingleRep: Boolean = False): string;
  end;

  TReportByDates = class(TPCOTReport)
  protected
    //FTotalMontoHoras, FMontoTotalVentas, FMontoTotalVentasNeto,
    //FMontoTotalHorasNeto, FMontoTotalNeto, FTotalTotal: Double;
    FTotalArticulosNeto: Cardinal;
    FCantidadMaquinasNeto, FCantidadMaquinas: Integer;
    FHorasTotal: Cardinal;
    FHorasTotalNeto, FTotalArticulos: Cardinal;
    FVentasQuery, FPrintsQuery: TZReadOnlyQuery;

    procedure WriteTableFooter;
    procedure ResetTotalsFields;
    procedure SumTotalsFields;
    procedure Gencharts;
  public
    constructor Create(const AFileName: string = ''); override;
    destructor Destroy; override;
  end;

  THourlyReport  = class(TReportByDates)
  public
    procedure Generate(const Title: string = ''); override;
  end;

  TDailyReport = class(TReportByDates)
  public
    procedure Generate(const Title: string = ''); override;
  end;

  TMonthlyReport = class(TReportByDates)
  public
    procedure Generate(const Title: string = ''); override;
  end;

  TYearlyReport = class(TReportByDates)
  public
    procedure Generate(const Title: string = ''); override;
  end;

const
  sChartFileName = 'chart.jpg';

implementation
uses
  Utils, UModulo, ShellAPI, ServerMain, PrintDBGrid, Labs, ComCtrls,
  ClientObject, DateUtils, Types, URepOptions, Series, TeEngine, Controls,
  UWebBrowserFrm, PreciosYTarifas;

{ TPCOTReport }

constructor TPCOTReport.Create(const AFileName: string = '');
begin
  if AFileName = '' then
    FFileName := IncludeTrailingPathDelimiter(GetReportUniqueTempPath) + 'report.html'
  else
    FFileName := AFileName;
  FStyleProfile := ReportOptions.Profile;
  FStartTime := -1;
  FEndTime := -1;
  FCurrencyStr := CurrencyString;
  FFileStream := TFileStream.Create(FFileName, fmCreate);
  FQuery := TZReadOnlyQuery.Create(nil);
  FQuery.Connection := Modulo.DBConnection;
end;

destructor TPCOTReport.Destroy;
var
  C: Integer;
begin
  for C := 0 to Length(FCharts) - 1 do
    FCharts[C].Free;
  FQuery.Free;
  FFileStream.Free;
  inherited Destroy;
end;

procedure TPCOTReport.Generate(const Title: string = '');
begin
  { NADA }
end;

procedure TPCOTReport.Show;
begin
  if ReportOptions.UseDefaultBrowser then
    ShowURL(FFileName)
  else
    PrintPreviewDoc(FFileName);
end;

procedure TPCOTReport.WriteToFile(const S: string);
begin
  FFileStream.Write(PChar(S + sLineBreak)^, Length(S + sLineBreak));
end;

procedure TPCOTReport.WriteFooter;
begin
  WriteToFile('%s</body></html>', [GetFileText(GetFooterFileName(FStyleProfile))]);
end;

procedure TPCOTReport.WriteHeader(const Title: string);
begin
  WriteToFile('<html><header><title>%s</title>%s</header>',
    [Title, GetStyleSheet(FStyleProfile)]);
  WriteToFile('<body>%s<h1>%s</h1>', [GetFileText(GetHeaderFileName(FStyleProfile)), Title]);
end;

procedure TPCOTReport.WriteToFile(const S: string; Params: array of const);
begin
  WriteToFile(Format(S, Params));
end;

procedure TPCOTReport.CloseFileStream;
begin
  FreeAndNil(FFileStream);
end;

function TPCOTReport.GetChartFileName(const Name: string = ''): string;
begin
  Result := ExtractFilePath(FFileName) + Name + sChartFileName;
end;

function TPCOTReport.FormatCurr(const F: Double): string;
var
  SaveCurrStr: string;
begin
  SaveCurrStr := CurrencyString;
  try
    CurrencyString := CurrencyStr;
    Result := Utils.FormatCurr(F);
  finally
    CurrencyString := SaveCurrStr;
  end;
end;

function TPCOTReport.GetByTarifaWhereClause(IncludeAnd: Boolean = True): string;
begin
  Result := '';
  if FTarifaName <> '' then
  begin
    if IncludeAnd then
      Result := ' AND';
    Result := Result + Format(' (TarifaName like ''%s'') ', [FTarifaName]);
  end;
end;

procedure TPCOTReport.InitArrays;
var
  I: Integer;
begin
    GetMonedasList;
    SetLength(FTotalesTiempos, MonedaList.Count);
    SetLength(FTotalesTiemposGlobal, MonedaList.Count);
    SetLength(FTotalVentas, MonedaList.Count);
    SetLength(FTotalVentasGlobal, MonedaList.Count);
    SetLength(FTotalImpresiones, MonedaList.Count);
    SetLength(FTotalImpresionesGlobal, MonedaList.Count);
    SetLength(FCharts, MonedaList.Count);
    for I := 0 to MonedaList.Count - 1 do
    begin
      FTotalesTiemposGlobal[I] := 0;
      FTotalVentasglobal[I] := 0;
      FTotalImpresionesGlobal[I] := 0;
      FCharts[I] := TPCOTVertBarsChart.Create(TTipoMoneda(MonedaList.Objects[I]));
      FCharts[I].AddVertBarSeries('Tiempo').SeriesColor := clRed;
      FCharts[I].AddVertBarSeries('Ventas').SeriesColor := clBlue;;
      FCharts[I].AddVertBarSeries('Impresiones').SeriesColor := clGreen;
    end;
end;

{ TPCOTByMachineReport }

function GenWhereDateBetweenClause(const StartDate, StartTime,
  EndDate, EndTime: TDateTime): string;
begin
    if (StartTime > -1) and (EndTime > -1) then
      Result := Format(' (ADDTIME(Fecha, Hora) BETWEEN ''%s'' AND ''%s'') ',
        [DateTime2SQLDateTime(StartDate, StartTime), DateTime2SQLDateTime(EndDate, EndTime)])
    else
      Result := Format(' (Fecha BETWEEN ''%s'' AND ''%s'') ',
        [Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);
end;

procedure TPCOTByMachineReport.Generate(const Title: string);
var
  C, I: Integer;
  Client: TClient;

  TiempoUsoStr: string;

  GlobTotalTiempo: Cardinal;
  ArticulosVendidos, GlobArticulosVendidosNeto: Integer;

  function GetHostNameStr(const Hostname: string): string;
  var
    DetailPageFileName: string;
  begin
    if FPrintDetails and (not FSinglePage) then
      DetailPageFileName := ExtractFileName(GenerateDetailPage(Client.HostName))
    else
      DetailPageFileName := '';
    if DetailPageFileName <> '' then
      Result := Format('<a href="%s">%s</a>', [DetailPageFileName, Hostname])
    else
      Result := Hostname;
  end;

var
  TempStr, VentasStr, TiemposStr, ImpresionesStr, TotalesStr: string;
  Moneda: TTipoMoneda;
begin
  WriteHeader(Title);

  if (FPrintDetails and FSummaryTable) or (not FPrintDetails) or
    (not FSinglePage) then
  begin
    InitArrays;

    WriteToFile('<table class=summarytable><tr class=summaryrow><th class=ByMachineReportH1>M&aacute;quina</th><th class=ByMachineReportH2>Tiempo de uso</th>' +
      '<th class=ByMachineReportH3>Monto recaudado</th><th class=ByMachineReportH4>Art&iacute;culos vendidos</th><th class=ByMachineReportH5>Monto por ventas</th><th class=ByMachineReportH6>Impresiones</th><th class=ByMachineReportH7>Total</th></tr>');

    GlobTotalTiempo := 0;
    GlobArticulosVendidosNeto := 0;

    for C := 0 to ClientList.Count - 1 do
    begin
      Client := ClientList[C];

      TempStr := '';
      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        TempStr := TempStr + Format('(SELECT SUM(MontoCobrado) FROM Tiempos ' +
          'WHERE TarifaCurSymb like ''%s'' AND %s AND (Maquina LIKE ''%s'')) as ''%s'',',
          [Moneda.Simbolo, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
            Client.HostName, Moneda.Nombre]);
      end;

      FQuery.Close;
      FQuery.SQL.Text := Format('SELECT %s SUM(TiempoUso) AS TotalTiempo ' +
        'FROM Tiempos WHERE ' +
        GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime) +
        ' AND (Maquina LIKE ''%s'') %s', [TempStr, Client.HostName, GetByTarifaWhereClause]);


      FQuery.Open;
      TiempoUsoStr := SecToStr(FQuery.FieldByName('TotalTiempo').AsInteger);
      GlobTotalTiempo := GlobTotalTiempo + Cardinal(FQuery.FieldByName('TotalTiempo').AsInteger);

      //TotalRecaudadoTiempo := FQuery.FieldByName('TotalMonto').AsFloat;
      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        FTotalesTiempos[I] := FQuery.FieldByName(Moneda.Nombre).AsFloat;
        FTotalesTiemposGlobal[I] := FTotalesTiemposGlobal[I] + FTotalesTiempos[I];
      end;

      //GlobTotalRecaudadoTiempo := GlobTotalRecaudadoTiempo + TotalRecaudadoTiempo;

      FQuery.Close;

      TempStr := '';
      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        TempStr := TempStr + Format('(SELECT SUM(Cantidad * Precio) FROM Ventas ' +
          'WHERE TarifaCurSymb like ''%s'' AND %s AND (Maquina LIKE ''%s'')) as ''%s'',',
          [Moneda.Simbolo, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
            Client.HostName, Moneda.Nombre]);
      end;

      FQuery.SQL.Text := Format('SELECT %s SUM(Cantidad) AS TotalArt FROM Ventas WHERE ' +
      GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime) +
      ' AND (Maquina LIKE ''%s'') %s',  [TempStr, Client.HostName, GetByTarifaWhereClause]);
      FQuery.Open;
      //TotalRecaudadVentas := FQuery.FieldByName('Total').AsFloat;
      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        FTotalVentas[I] := FQuery.FieldByName(Moneda.Nombre).AsFloat;
        FTotalVentasGlobal[I] := FTotalVentasGlobal[I] + FTotalVentas[I];
      end;

      ArticulosVendidos := FQuery.FieldByName('TotalArt').AsInteger;
      FQuery.Close;


      { TODO : Agregar opcion para incluir las impresiones en una columna diferente }
      { TODO : Incluir las impresiones para el resto de reportes }
      { TODO : Incluir reportes especificos de impresiones }

      TempStr := '';
      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        TempStr := TempStr + Format('(SELECT SUM((Copias * Paginas) * Precio) FROM Impresiones ' +
          'WHERE TarifaCurSymb like ''%s'' AND %s AND (Maquina LIKE ''%s'')) as ''%s'',',
          [Moneda.Simbolo, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
            Client.HostName, Moneda.Nombre]);
      end;
      SetLength(TempStr, Length(TempStr) -1);

      FQuery.SQL.Text := Format('SELECT %s FROM Impresiones WHERE ' +
        GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime) +
        ' AND (Maquina LIKE ''%s'') %s',  [TempStr, Client.HostName, GetByTarifaWhereClause]);
      FQuery.Open;

      for I := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        FTotalImpresiones[I] := FQuery.FieldByName(Moneda.Nombre).AsFloat;
        FTotalImpresionesGlobal[I] := FTotalImpresionesGlobal[I] + FTotalImpresiones[I];
      end;

      //TotalRecaudadoImpresiones := FQuery.FieldByName('Total').AsFloat;
      FQuery.Close;


      GlobArticulosVendidosNeto := GlobArticulosVendidosNeto + ArticulosVendidos;

      {if TotalRecaudadoTiempo > 0 then
      begin
        PorTiempoSeries.AddBar(TotalRecaudadoTiempo, Client.HostName, clTeeColor);
        PorVentasSeries.AddBar(TotalRecaudadVentas, Client.HostName, clTeeColor);
      end; }

      TiemposStr := '';
      VentasStr := '';
      TotalesStr := '';
      ImpresionesStr := '';
      for I := 0 to Length(FTotalesTiempos) - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[I]);
        TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiempos[I]) + ' - ';
        VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentas[I]) + ' - ';
        ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresiones[I]) + ' - ';
        TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalesTiempos[I] + FTotalVentas[I] + FTotalImpresiones[I]) + ' - ';

        FCharts[I].BarSeries[0].AddBar(FTotalesTiempos[I], Client.HostName, clTeeColor);
        FCharts[I].BarSeries[1].AddBar(FTotalVentas[I], Client.HostName, clTeeColor);
        FCharts[I].BarSeries[2].AddBar(FTotalImpresiones[I], Client.HostName, clTeeColor);
      end;
      SetLength(TiemposStr, Length(TiemposStr) - 2);
      SetLength(VentasStr, Length(VentasStr) - 2);
      SetLength(TotalesStr, Length(TotalesStr) - 2);
      SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);

      WriteToFile('<tr class=summaryrow><tr>' +
        '<td class=ByMachineReportC1>%s</td>' +
        '<td class=ByMachineReportC2>%s</td>' +
        '<td class=ByMachineReportC3>%s</td>' +
        '<td class=ByMachineReportC4>%d</td>' +
        '<td class=ByMachineReportC5>%s</td>' +
        '<td class=ByMachineReportC6>%s</td>' +
        '<td class=ByMachineReportC7>%s</td></tr>',
       [GetHostNameStr(Client.HostName), TiempoUsoStr, TiemposStr,
         ArticulosVendidos, VentasStr, ImpresionesStr, TotalesStr]);
    end;

    TiemposStr := '';
    VentasStr := '';
    TotalesStr := '';
    ImpresionesStr := '';
    for I := 0 to Length(FTotalesTiempos) - 1 do
    begin
      Moneda := TTipoMoneda(MonedaList.Objects[I]);
      TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiemposGlobal[I]) + ' - ';
      VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentasGlobal[I]) + ' - ';
      ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresionesGlobal[I]) + ' - ';
      TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalVentasGlobal[I] + FTotalesTiemposGlobal[I] + FTotalImpresionesGlobal[I]) + ' - ';
    end;
    SetLength(TiemposStr, Length(TiemposStr) - 2);
    SetLength(VentasStr, Length(VentasStr) - 2);
    SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);
    SetLength(TotalesStr, Length(TotalesStr) - 2);

    WriteToFile('<tr class=summaryrow><th class=ByMachineReportF1>Total:</th>' +
      '<th class=ByMachineReportF2>%s</th><th class=ByMachineReportF3>%s</th>' +
      '<th class=ByMachineReportF4>%d</th><th class=ByMachineReportF5>%s</th>' +
      '<th class=ByMachineReportF6>%s</th><th class=ByMachineReportF7>%s</th></tr>',
      [SecToStr(GlobTotalTiempo), TiemposStr,
       GlobArticulosVendidosNeto, VentasStr, ImpresionesStr, TotalesStr]);
    WriteToFile('</table><br>');

    for I := 0 to MonedaList.Count - 1 do
    begin
      Moneda := TTipoMoneda(MonedaList.Objects[I]);
      TempStr := GetChartFileName(Moneda.Nombre);
      FCharts[I].SaveToFile(TempStr);
      WriteToFile('<br><p><b>%s</b><div align=center><img src="%s"</div></p>',
        [Moneda.Nombre, ExtractFileName(TempStr)]);
    end;
  end;

  if FSinglePage and FPrintDetails then
    for C := 0 to ClientList.Count - 1 do
    begin
      Client := ClientList[C];
      WriteToFile(GenerateDetailPage(Client.HostName));
    end;

  WriteFooter;
end;

function TPCOTByMachineReport.GenerateDetailPage(
  const Maquina: string): string;
var
  aTitle: string;
begin
  Result := ExtractFilePath(FFileName) + Maquina + '.html';
  with TPCOTByMachineReportDetail.CreateWHost(Result, Maquina) do
  try
    StartDate := Self.FStartDate;
    EndDate := Self.FEndDate;
    StartTime := Self.FStartTime;
    EndTime := Self.FEndTime;
    TarifaName := Self.FTarifaName;

    if FSinglePage then
    begin
      Result := GenerateBody(Maquina, True)
    end else
     begin
      if SameDateTime(StartDate, EndDate) then
      begin
        if (StartTime > -1) and (EndTime > -1) then
          aTitle := Format('Detalle para %s en la fecha %s desde las %s hasta las %s',
            [Maquina, DateToStr(StartDate), TimeToStr(StartTime), TimeToStr(EndTime)])
        else
          aTitle := Format('Detalle para %s en la fecha %s ', [Maquina, DateToStr(StartDate)])
      end else
      begin
        if (StartTime > -1) and (EndTime > -1) then
          aTitle :=  Format('Detalle para %s en las fechas entre %s y %s',
            [FHostName, DateToStr(StartDate), DateToStr(EndDate)])
        else
          aTitle :=  Format('Detalle para %s en las fechas entre %s %s y %s %s',
            [FHostName, DateToStr(StartDate), TimeToStr(StartTime), DateToStr(EndDate), TimeToStr(EndTime)]);
      end;
      Generate(aTitle);
    end;
  finally
    Free;
  end;
end;


{ TPCOTByMachineReportDetail }

constructor TPCOTByMachineReportDetail.CreateWHost(const AFileName, AHostname: string);
begin
  Create(AFileName);
  FHostName := AHostName;
end;

procedure TPCOTByMachineReportDetail.Generate(const Title: string);
begin
  WriteHeader(Title);

  WriteToFile(GenerateBody);

  WriteFooter;
end;

function TPCOTByMachineReportDetail.GenerateBody(const Title: string = '';
  const InSingleRep: Boolean = False): string;

  procedure WriteToFile(const S: string); overload;
  begin
    Result := Result + S + sLineBreak;
  end;

  procedure WriteToFile(const S: string; Params: array of const); overload;
  begin
    WriteToFile(Format(S, Params));
  end;

var
  MontoCobradoTotal, MontoCobradoTotalVentas: Double;
//  TiempoUsoTotal: Cardinal;
begin
  Result := '';
  FQuery.Close;
  
  FQuery.SQL.Text := Format('SELECT * FROM Tiempos WHERE (Maquina LIKE ''%s'') AND %s ' +
    '%s ORDER By Fecha, HORA',
    [FHostName, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
      GetByTarifaWhereClause]);
   FQuery.Open;

   if FQuery.RecordCount = 0 then
   begin
     Result := '<!-- -->';
     Exit;
   end;

   if InSingleRep then
     WriteToFile('<br><hr>'); 

   if Title <> '' then
     WriteToFile('<h2>%s</h2>', [Title]);

   WriteToFile('<h3>Desglose de horas vendidas</h3>');
   WriteToFile('<table class=detailtable><tr class=detailyrow><th class=ByMachineReportDetailH1>Fecha</th><th class=ByMachineReportDetailH2>Hora</th>' +
    '<th class=ByMachineReportDetailH3>Tiempo de uso</th><th class=ByMachineReportDetailH4>Monto cobrado</th></tr>');

  MontoCobradoTotal := 0;
  FQuery.First;
  while not FQuery.Eof do
  begin
    WriteToFile('<tr class=detailyrow><td class=ByMachineReportDetailC1>%s</td><td class=ByMachineReportDetailC2>%s</td><td class=ByMachineReportDetailC3>%s</td><td class=ByMachineReportDetailC4>%s</td></tr>',
      [FQuery.FieldByName('Fecha').DisplayText,
      FQuery.FieldByName('Hora').DisplayText,
      SecToStr(FQuery.FieldByName('TiempoUso').AsInteger),
      MyFormatCurr(FQuery.FieldByName('MontoCobrado').AsFloat, FQuery.FieldByName('TarifaCurSymb').AsString)]);
//    TiempoUsoTotal := TiempoUsoTotal + Cardinal(FQuery.FieldByName('TiempoUso').AsInteger);
    MontoCobradoTotal := MontoCobradoTotal + FQuery.FieldByName('MontoCobrado').AsFloat;
    FQuery.Next;
  end;
  {WriteToFile('<tr class=detailyrow><th class=ByMachineReportDetailF1>&nbsp;</th><th class=ByMachineReportDetailF2>Total:</th><th class=ByMachineReportDetailF3>%s</th><th class=ByMachineReportDetailF4>%s</th></tr>',
    [SecToStr(TiempoUsoTotal), FormatCurr(MontoCobradoTotal)]);}
  WriteToFile('</table>');


  FQuery.Close;

  FQuery.SQL.Text := Format('SELECT * FROM Ventas WHERE (Maquina LIKE ''%s'') AND ' +
     '%s %s ORDER By Fecha, HORA',
      [FHostName, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
        GetByTarifaWhereClause]);
  FQuery.Open;

  MontoCobradoTotalVentas := 0;
  if FQuery.RecordCount > 0 then
  begin
    WriteToFile('<h3>Desglose de art&iacute;culos vendidos</h3>');
     WriteToFile('<table class=detailtable><tr class=detailyrow><th class=ByMachineReportDetailH1>Fecha</th><th class=ByMachineReportDetailH2>Hora</th>' +
     '<th class=ByMachineReportDetailH3>Cantidad</th><th class=ByMachineReportDetailH4>Descripci&oacute;m</th><th class=ByMachineReportDetailH5>Precio</th><th class=ByMachineReportDetailH6>Total</th></tr>');

    FQuery.First;
    while not FQuery.Eof do
    begin
      WriteToFile('<tr class=detailyrow><td class=ByMachineReportDetailC1>%s</td>' +
        '<td class=ByMachineReportDetailC2>%s</td><td class=ByMachineReportDetailC3>%s</td>' +
        '<td class=ByMachineReportDetailC4>%s</td><td class=ByMachineReportDetailC5>%s</td>' +
        '<td class=ByMachineReportDetailC6>%s</td></tr>',
        [FQuery.FieldByName('Fecha').DisplayText,
        FQuery.FieldByName('Hora').DisplayText,
        FQuery.FieldByName('Cantidad').AsString,
        FQuery.FieldByName('Descripcion').AsString,
        MyFormatCurr(FQuery.FieldByName('Precio').AsFloat, FQuery.FieldByName('TarifaCurSymb').AsString),
        MyFormatCurr(FQuery.FieldByName('Cantidad').AsInteger * FQuery.FieldByName('Precio').AsFloat, FQuery.FieldByName('TarifaCurSymb').AsString)]);
      MontoCobradoTotalVentas := MontoCobradoTotalVentas + FQuery.FieldByName('Cantidad').AsInteger * FQuery.FieldByName('Precio').AsFloat;
         FQuery.Next;
    end;

    { Se incluyen la simpresiones en el detalle }

    { TODO : Las impresiones deben salir en orden de fecha conparado con ventas }
    FQuery.Close;
    FQuery.SQL.Text := Format('SELECT * FROM Impresiones WHERE (Maquina LIKE ''%s'') AND ' +
      '%s %s ORDER By Fecha, HORA',
        [FHostName, GenWhereDateBetweenClause(FStartDate, FStartTime, FEndDate, FEndTime),
          GetByTarifaWhereClause]);
     FQuery.Open;

    FQuery.First;
    while not FQuery.Eof do
    begin
      WriteToFile('<tr class=detailyrow><td class=ByMachineReportDetailC1>%s</td>' +
        '<td class=ByMachineReportDetailC2>%s</td><td class=ByMachineReportDetailC3>%s</td>' +
        '<td class=ByMachineReportDetailC4>%s</td><td class=ByMachineReportDetailC5>%s</td>' +
        '<td class=ByMachineReportDetailC6>%s</td></tr>',
        [FQuery.FieldByName('Fecha').DisplayText,
        FQuery.FieldByName('Hora').DisplayText,
        FQuery.FieldByName('Paginas').AsString,
        FQuery.FieldByName('Impresora').AsString,
        MyFormatCurr(FQuery.FieldByName('Precio').AsFloat, FQuery.FieldByName('TarifaCurSymb').AsString),
        MyFormatCurr((FQuery.FieldByName('Copias').AsInteger * FQuery.FieldByName('Paginas').AsInteger) * FQuery.FieldByName('Precio').AsFloat, FQuery.FieldByName('TarifaCurSymb').AsString)]);
        MontoCobradoTotalVentas := MontoCobradoTotalVentas +
          (FQuery.FieldByName('Copias').AsInteger * FQuery.FieldByName('Paginas').AsInteger) * FQuery.FieldByName('Paginas').AsInteger * FQuery.FieldByName('Precio').AsFloat;
        FQuery.Next;
    end;

    {WriteToFile('<tr class=detailyrow><th class=ByMachineReportDetailF1>&nbsp;</th>' +
    '<th class=ByMachineReportDetailF2>&nbsp;</th><th class=ByMachineReportDetailF3>&nbsp;</th>' +
    '<th class=ByMachineReportDetailF4>&nbsp;</th><th class=ByMachineReportDetailF5>Total:</th>' +
    '<th class=ByMachineReportDetailF6>%s</tr>',
      [FormatCurr(MontoCobradoTotalVentas)]);  }
    WriteToFile('</table>');
  end;

  {if (MontoCobradoTotalVentas > 0) and (MontoCobradoTotal > 0) then
  WriteToFile('<p class=aright><b>Total generado:</b> %s</p>',
    [FormatCurr(MontoCobradoTotalVentas + MontoCobradoTotal)]);}
end;

{ TReportByDates }

constructor TReportByDates.Create(const AFileName: string);
begin
  inherited Create(AFileName);
  FVentasQuery := TZReadOnlyQuery.Create(nil);
  FPrintsQuery := TZReadOnlyQuery.Create(nil);
  FVentasQuery.Connection := Modulo.DBConnection;
  FPrintsQuery.Connection := Modulo.DBConnection;
end;

destructor TReportByDates.Destroy;
begin
  FVentasQuery.Free;
  FPrintsQuery.Free;
  inherited Destroy;
end;

procedure TReportByDates.Gencharts;
begin

end;

procedure TReportByDates.ResetTotalsFields;
begin
  //FMontoTotalVentasNeto := 0;
  //FMontoTotalHorasNeto := 0;
  //FMontoTotalNeto := 0;
  FHorasTotalNeto := 0;
  FTotalArticulosNeto := 0;
  FCantidadMaquinasNeto := 0;
end;

procedure TReportByDates.SumTotalsFields;
begin
    //FMontoTotalHorasNeto := FMontoTotalHorasNeto + FTotalMontoHoras;
    //FMontoTotalVentasNeto := FMontoTotalVentasNeto + FMontoTotalVentas;
    //FMontoTotalNeto := FMontoTotalNeto + FTotalTotal;
    FHorasTotalNeto := FHorasTotalNeto + FHorasTotal;
    FTotalArticulosNeto := FTotalArticulosNeto + FTotalArticulos;
    FCantidadMaquinasNeto := FCantidadMaquinasNeto + FCantidadMaquinas;
end;

procedure TReportByDates.WriteTableFooter;
var
  TiemposStr, VentasStr, ImpresionesStr, TotalesStr: string;
  I: Integer;
  Moneda: TTipoMoneda;
begin
  TiemposStr := '';
  VentasStr := '';
  TotalesStr := '';
  ImpresionesStr := '';
  for I := 0 to Length(FTotalesTiempos) - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[I]);
    TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiemposGlobal[I]) + ' - ';
    VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentasGlobal[I]) + ' - ';
    ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresionesGlobal[I]) + ' - ';
    TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalVentasGlobal[I] + FTotalesTiemposGlobal[I] + FTotalImpresionesGlobal[I]) + ' - ';
  end;
  SetLength(TiemposStr, Length(TiemposStr) - 2);
  SetLength(VentasStr, Length(VentasStr) - 2);
  SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);
  SetLength(TotalesStr, Length(TotalesStr) - 2);

  WriteToFile('<tr class=summaryrow>' +
    '<th class=ByDatesReportF1>Total:</th>' +
    '<th class=ByDatesReportF2>%d</th>' +
    '<th class=ByDatesReportF3>%s</th>'  +
    '<th class=ByDatesReportF4>%s</th>' +
    '<th class=ByDatesReportF5>%d</th>' +
    '<th class=ByDatesReportF6>%s</th>' +
    '<th class=ByDatesReportF7>%s</th>' +
    '<th class=ByDatesReportF8>%s</th></tr>',
     [FCantidadMaquinasNeto,
      SecToStr(FHorasTotalNeto),
      TiemposStr,
      FTotalArticulosNeto,
      VentasStr,
      ImpresionesStr,
      TotalesStr]);
end;

{ TDailyReport }

procedure TDailyReport.Generate(const Title: string);


   {function GetMontoTotalVentas(const Fecha: TDateTime): Double;

     // Ls impresiones se podrian incluir en una columna por aparte
     function GetMontoTotalPrints(const Fecha: TDateTime): Double;
     begin
       if FPrintsQuery.Locate('Fecha', Fecha, []) then
         Result := FPrintsQuery.FieldByName('TotalPrints').AsFloat
       else
         Result := 0;
     end;

   begin
     if FVentasQuery.Locate('Fecha', Fecha, []) then
       Result := FVentasQuery.FieldByName('TotalVentas').AsFloat
     else
       Result := 0;
     Result := Result + GetMontoTotalPrints(Fecha);
   end;}

   function GetCantidadTotalArticulos(const Fecha: TDateTime): Cardinal;
   begin
     if FVentasQuery.Locate('Fecha', Fecha, []) then
       Result := FVentasQuery.FieldByName('Cantidad').AsInteger
     else
       Result := 0;
   end;

   function GetCantidadMaquinas(const Fecha: TDateTime): Integer;
   begin
     with TZReadOnlyQuery.Create(nil) do
     try
       Connection :=  Modulo.DBConnection;
       SQL.Text := Format('Select Count(*) AS Total FROM (SELECT maquina FROM Tiempos WHERE ' +
         'Fecha = ''%s'' and (TiempoUso > 0) %s GROUP BY maquina) AS T',
            [Date2SQLDate(Fecha), GetByTarifaWhereClause]);
       Open;
       Result := FieldByName('Total').AsInteger;
     finally
       Free;
     end;
    end;

var
  C: Integer;
  Moneda: TTipoMoneda;
  qryTotalesTiempo, qryTotalesVentas, qryTotalesImpresiones: TZReadOnlyQuery;
  TempStr, TiemposStr, VentasStr, ImpresionesStr, TotalesStr: string;
  Fecha: TDateTime ;
begin
  WriteHeader(Title);
  InitArrays;

  WriteToFile('<table class=summarytable><tr class=summaryrow>' +
  '<th class=ByDatesReportH1>Fecha</th>' +
  '<th class=ByDatesReportH2>Cantidad maquinas</th>' +
  '<th class=ByDatesReportH3>Horas de uso</th>' +
  '<th class=ByDatesReportH4>Total por horas</th>' +
  '<th class=ByDatesReportH5>Art&iacute;culos vendidos</th>' +
  '<th class=ByDatesReportH6>Total por ventas</th>' +
  '<th class=ByDatesReportH7>Impresiones</th>' +
  '<th class=ByDatesReportH8>Total</th></tr>');

  //SUM(MontoCobrado) AS TotalMonto
  FQuery.SQL.Text := Format('SELECT Fecha, SUM(TiempoUso) AS TotalHoras ' +
    ' FROM Tiempos WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Fecha ORDER BY Fecha',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  // SUM(Cantidad * Precio) AS TotalVentas
  FVentasQuery.SQL.Text := Format('SELECT Fecha, ' +
    'SUM(Cantidad) AS Cantidad FROM Ventas WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Fecha ORDER BY Fecha',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  // SUM((Copias * Paginas) * Precio) AS TotalPrints
  {FPrintsQuery.SQL.Text := Format('SELECT Fecha ' +
    'FROM Impresiones WHERE Fecha BETWEEN ''%s'' AND ''%s'' %s GROUP BY Fecha ORDER BY Fecha',
    [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);}

  FQuery.Open;
  FVentasQuery.Open;
 //FPrintsQuery.Open;
  ResetTotalsFields;

  {PorTiempoSeries := FChart.AddVertBarSeries('Monto horas');
  PorTiempoSeries.SeriesColor := clRed;
  PorVentasSeries := FChart.AddVertBarSeries('Monto por ventas');
  PorVentasSeries.SeriesColor := clBlue;}

  qryTotalesTiempo := TZReadOnlyQuery.Create(nil);
  qryTotalesTiempo.Connection := Modulo.DBConnection;
  qryTotalesVentas := TZReadOnlyQuery.Create(nil);
  qryTotalesVentas.Connection := Modulo.DBConnection;
  qryTotalesImpresiones := TZReadOnlyQuery.Create(nil);
  qryTotalesImpresiones.Connection := Modulo.DBConnection;
  try
    while not FQuery.Eof do
    begin
      Fecha := FQuery.FieldByName('Fecha').AsDateTime;
      qryTotalesTiempo.SQL.Text := Format('SELECT TarifaCurSymb, SUM(MontoCobrado) AS TotalMonto FROM Tiempos ' +
          'WHERE Fecha = ''%s'' GROUP BY TarifaCurSymb',
             [Date2SQLDate(Fecha)]);
      qryTotalesTiempo.Open;

      qryTotalesVentas.SQL.Text := Format('SELECT TarifaCurSymb, SUM(Cantidad * Precio) AS TotalVentas FROM Ventas ' +
        'WHERE Fecha = ''%s'' GROUP BY TarifaCurSymb', [Date2SQLDate(Fecha)]);
      qryTotalesVentas.Open;

      qryTotalesImpresiones.SQL.Text := Format('SELECT TarifaCurSymb, SUM((Copias * Paginas) * Precio) AS TotalPrints FROM Impresiones ' +
         'WHERE Fecha = ''%s'' GROUP BY TarifaCurSymb', [Date2SQLDate(Fecha)]);
      qryTotalesImpresiones.Open;

      for C := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        if qryTotalesTiempo.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalesTiempos[C] := qryTotalesTiempo.FieldByName('TotalMonto').AsFloat;
          FTotalesTiemposGlobal[C] := FTotalesTiemposGlobal[C] + FTotalesTiempos[C];
        end;
        if qryTotalesVentas.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalVentas[C] := qryTotalesVentas.FieldByName('TotalVentas').AsFloat;
          FTotalVentasGlobal[C] := FTotalVentasGlobal[C] + FTotalVentas[C];
        end;
        if qryTotalesImpresiones.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalImpresiones[C] := qryTotalesImpresiones.FieldByName('TotalPrints').AsFloat;
          FTotalImpresionesGlobal[C] := FTotalImpresionesGlobal[C] + FTotalImpresiones[C];
        end;
      end;

      qryTotalesTiempo.Close;
      qryTotalesVentas.Close;
      qryTotalesImpresiones.Close;

      //FMontoTotalVentas := GetMontoTotalVentas(FQuery.FieldByName('Fecha').AsDateTime);
      FTotalArticulos := GetCantidadTotalArticulos(FQuery.FieldByName('Fecha').AsDateTime);
      //FTotalMontoHoras := FQuery.FieldByName('TotalMonto').AsFloat;
      FHorasTotal := FQuery.FieldByName('TotalHoras').AsInteger;
      FCantidadMaquinas := GetCantidadMaquinas(FQuery.FieldByName('Fecha').AsDateTime);

      //FTotalTotal :=  FMontoTotalVentas + FTotalMontoHoras;


      TiemposStr := '';
      VentasStr := '';
      TotalesStr := '';
      ImpresionesStr := '';
      for C := 0 to Length(FTotalesTiempos) - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiempos[C]) + ' - ';
        VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentas[C]) + ' - ';
        ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresiones[C]) + ' - ';
        TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalesTiempos[C] + FTotalVentas[C] + FTotalImpresiones[C]) + ' - ';

        FCharts[C].BarSeries[0].AddBar(FTotalesTiempos[C], DateToStr(Fecha), clTeeColor);
        FCharts[C].BarSeries[1].AddBar(FTotalVentas[C], DateToStr(Fecha), clTeeColor);
        FCharts[C].BarSeries[2].AddBar(FTotalImpresiones[C], DateToStr(Fecha), clTeeColor);
      end;
      SetLength(TiemposStr, Length(TiemposStr) - 2);
      SetLength(VentasStr, Length(VentasStr) - 2);
      SetLength(TotalesStr, Length(TotalesStr) - 2);
      SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);

      WriteToFile('<tr class=summaryrow>' +
        '<td class=ByDatesReportC1>%s</td>' +
        '<td class=ByDatesReportC2>%d</td>' +
        '<td class=ByDatesReportC3>%s</td>' +
        '<td class=ByDatesReportC4>%s</td>' +
        '<td class=ByDatesReportC5>%d</td>' +
        '<td class=ByDatesReportC6>%s</td>' +
        '<td class=ByDatesReportC7>%s</td>' +
        '<td class=ByDatesReportC8>%s</td></tr>',

        [FQuery.FieldByName('Fecha').DisplayText,
         FCantidadMaquinas,
         SecToStr(FHorasTotal),
         TiemposStr,
         FTotalArticulos,
         VentasStr,
         ImpresionesStr,
         TotalesStr]);

      {PorTiempoSeries.AddBar(FTotalMontoHoras,
        FQuery.FieldByName('Fecha').DisplayText, clTeeColor);
      PorVentasSeries.AddBar(FMontoTotalVentas,
        FQuery.FieldByName('Fecha').DisplayText, clTeeColor);}

      SumTotalsFields;
      FQuery.Next;
    end;
  finally
    qryTotalesTiempo.Free;
    qryTotalesVentas.Free;
    qryTotalesImpresiones.Free;
  end;

  FQuery.Close;
  FVentasQuery.Close;
  FPrintsQuery.Close;

  WriteTableFooter;

  WriteToFile('</table>');


  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    TempStr := GetChartFileName(Moneda.Nombre);
    FCharts[C].SaveToFile(TempStr);
    WriteToFile('<br><p><b>%s</b><div align=center><img src="%s"</div></p>',
      [Moneda.Nombre, ExtractFileName(TempStr)]);
  end;

  WriteFooter;
end;

{ TMontlyReport }

procedure TMonthlyReport.Generate(const Title: string);

  function GetMontoTotalVentas(const Ano, Mes: string): Double;

     // Ls impresiones se podrian incluir en una columna por aparte
     function GetMontoTotalPrints(const Ano, Mes: string): Double;
     begin
       if FPrintsQuery.Locate('Ano;Mes', VarArrayOf([Ano, Mes]), [loCaseInsensitive]) then
         Result := FPrintsQuery.FieldByName('TotalPrints').AsFloat
       else
         Result := 0;
     end;

  begin
     if FVentasQuery.Locate('Ano;Mes', VarArrayOf([Ano, Mes]), [loCaseInsensitive]) then
       Result := FVentasQuery.FieldByName('TotalVentas').AsFloat
     else
       Result := 0;
     Result := Result + GetMontoTotalPrints(Ano, Mes);
  end;

  function GetCantidadTotalArticulos(const Ano, Mes: string): Cardinal;
  begin
    if FVentasQuery.Locate('Ano;Mes', VarArrayOf([Ano, Mes]), []) then
      Result := FVentasQuery.FieldByName('Cantidad').AsInteger
    else
      Result := 0;
  end;

   function GetCantidadMaquinas(const Month, Year: Word): Integer;
   var
     Fecha1, Fecha2: TDateTime;
   begin
     Fecha1 := EncodeDate(Year, Month, 1);
     Fecha2 := Trunc(EndOfTheMonth(Fecha1));
     with TZReadOnlyQuery.Create(nil) do
     try
       Connection :=  Modulo.DBConnection;
       SQL.Text := Format('Select Count(*) AS Total FROM (SELECT maquina FROM Tiempos WHERE ' +
         'Fecha BETWEEN ''%s'' AND ''%s'' AND (TiempoUso > 0) %s GROUP BY maquina) AS T',
           [Date2SQLDate(Fecha1), Date2SQLDate(Fecha2), GetByTarifaWhereClause]);
       Open;
       Result := FieldByName('Total').AsInteger;
     finally
       Free;
     end;
    end;


  function GetMonthName(const MonthNumber: Byte): string;
  begin
    Result := FormatDateTime('mmmm', EncodeDateTime(1983, MonthNumber, 11,
      0, 0, 0, 0));
  end;

var
  qryTotalesTiempo, qryTotalesVentas, qryTotalesImpresiones: TZReadOnlyQuery;
  TempStr, TiemposStr, VentasStr, ImpresionesStr, TotalesStr: string;
  C: Integer;
  Moneda: TTipoMoneda;
  Mes, Ano: Word;
  MesStr: string;
begin
  WriteHeader(Title);
  InitArrays;

  WriteToFile('<table class=summarytable><tr class=summaryrow>' +
  '<th class=ByDatesReportH1>Mes</th>' +
  '<th class=ByDatesReportH2>Cantidad maquinas</th>' +
  '<th class=ByDatesReportH3>Horas de uso</th>' +
  '<th class=ByDatesReportH4>Total por horas</th>' +
  '<th class=ByDatesReportH5>Art&iacute;culos vendidos</th>' +
  '<th class=ByDatesReportH6>Total por ventas</th>' +
  '<th class=ByDatesReportH7>Impresiones</th>' +
  '<th class=ByDatesReportH8>Total</th></tr>');


  // SUM(MontoCobrado) AS TotalMonto
  FQuery.SQL.Text := Format('SELECT YEAR(Fecha) as Ano, MONTH(Fecha) as Mes, ' +
    'SUM(TiempoUso) AS TotalHoras FROM Tiempos WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano, Mes ORDER BY Ano, Mes',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  // SUM(Cantidad * Precio) AS TotalVentas
  FVentasQuery.SQL.Text := Format('SELECT YEAR(Fecha) as Ano, MONTH(Fecha) as Mes, ' +
    ' SUM(Cantidad) AS Cantidad  FROM Ventas WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano, Mes ORDER BY Ano, Mes',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  // SUM((Copias * Paginas) * Precio) AS TotalPrints
  {FPrintsQuery.SQL.Text := Format('SELECT YEAR(Fecha) AS Ano, MONTH(Fecha) AS Mes ' +
    'FROM Impresiones WHERE Fecha BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano, Mes ORDER BY Ano, Mes',
    [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);}


  FQuery.Open;
  FVentasQuery.Open;
  //FPrintsQuery.Open;
  ResetTotalsFields;


  qryTotalesTiempo := TZReadOnlyQuery.Create(nil);
  qryTotalesTiempo.Connection := Modulo.DBConnection;
  qryTotalesVentas := TZReadOnlyQuery.Create(nil);
  qryTotalesVentas.Connection := Modulo.DBConnection;
  qryTotalesImpresiones := TZReadOnlyQuery.Create(nil);
  qryTotalesImpresiones.Connection := Modulo.DBConnection;
  try
    while not FQuery.Eof do
    begin
      Mes := FQuery.fieldByName('Mes').AsInteger;
      Ano := FQuery.fieldByName('Ano').AsInteger;

      qryTotalesTiempo.SQL.Text := Format('SELECT TarifaCurSymb, SUM(MontoCobrado) AS TotalMonto FROM Tiempos ' +
          'WHERE MONTH(Fecha) = %d AND YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb',
             [Mes, Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesTiempo.Open;

      qryTotalesVentas.SQL.Text := Format('SELECT TarifaCurSymb, SUM(Cantidad * Precio) AS TotalVentas FROM Ventas ' +
        'WHERE MONTH(Fecha) = %d AND YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb', [Mes, Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesVentas.Open;

      qryTotalesImpresiones.SQL.Text := Format('SELECT TarifaCurSymb, SUM((Copias * Paginas) * Precio) AS TotalPrints FROM Impresiones ' +
         'WHERE MONTH(Fecha) = %d AND YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb', [Mes, Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesImpresiones.Open;

      for C := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        if qryTotalesTiempo.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalesTiempos[C] := qryTotalesTiempo.FieldByName('TotalMonto').AsFloat;
          FTotalesTiemposGlobal[C] := FTotalesTiemposGlobal[C] + FTotalesTiempos[C];
        end;
        if qryTotalesVentas.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalVentas[C] := qryTotalesVentas.FieldByName('TotalVentas').AsFloat;
          FTotalVentasGlobal[C] := FTotalVentasGlobal[C] + FTotalVentas[C];
        end;
        if qryTotalesImpresiones.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalImpresiones[C] := qryTotalesImpresiones.FieldByName('TotalPrints').AsFloat;
          FTotalImpresionesGlobal[C] := FTotalImpresionesGlobal[C] + FTotalImpresiones[C];
        end;
      end;

      qryTotalesTiempo.Close;
      qryTotalesVentas.Close;
      qryTotalesImpresiones.Close;


      {FMontoTotalVentas := GetMontoTotalVentas(FQuery.FieldByName('Ano').AsString,
        FQuery.FieldByName('Mes').AsString);}
      FTotalArticulos := GetCantidadTotalArticulos(FQuery.FieldByName('Ano').AsString,
        FQuery.FieldByName('Mes').AsString);
      //FTotalMontoHoras := FQuery.FieldByName('TotalMonto').AsFloat;
      FHorasTotal := FQuery.FieldByName('TotalHoras').AsInteger;
      FCantidadMaquinas := GetCantidadMaquinas(FQuery.FieldByName('Mes').AsInteger,
        FQuery.FieldByName('Ano').AsInteger);

      //FTotalTotal := FMontoTotalVentas + FTotalMontoHoras;

      MesStr := GetMonthName(FQuery.FieldByName('Mes').AsInteger) + ' ' +
        FQuery.FieldByName('Ano').AsString;

      TiemposStr := '';
      VentasStr := '';
      TotalesStr := '';
      ImpresionesStr := '';
      for C := 0 to Length(FTotalesTiempos) - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiempos[C]) + ' - ';
        VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentas[C]) + ' - ';
        ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresiones[C]) + ' - ';
        TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalesTiempos[C] + FTotalVentas[C] + FTotalImpresiones[C]) + ' - ';

        FCharts[C].BarSeries[0].AddBar(FTotalesTiempos[C], MesStr, clTeeColor);
        FCharts[C].BarSeries[1].AddBar(FTotalVentas[C], MesStr, clTeeColor);
        FCharts[C].BarSeries[2].AddBar(FTotalImpresiones[C], MesStr, clTeeColor);
      end;
      SetLength(TiemposStr, Length(TiemposStr) - 2);
      SetLength(VentasStr, Length(VentasStr) - 2);
      SetLength(TotalesStr, Length(TotalesStr) - 2);
      SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);

      WriteToFile('<tr class=summaryrow>' +
      '<td class=ByDatesReportC1>%s</td>' +
      '<td class=ByDatesReportC2>%d</td>' +
      '<td class=ByDatesReportC3>%s</td>' +
      '<td class=ByDatesReportC4>%s</td>' +
      '<td class=ByDatesReportC5>%d</td>' +
      '<td class=ByDatesReportC6>%s</td>' +
      '<td class=ByDatesReportC7>%s</td>' +
      '<td class=ByDatesReportC8>%s</td></tr>',
        [MesStr,
         FCantidadMaquinas,
         SecToStr(FHorasTotal),
         TiemposStr,
         FTotalArticulos,
         VentasStr,
         ImpresionesStr,
         TotalesStr]);


      SumTotalsFields;

      FQuery.Next;
    end;
  finally
    qryTotalesTiempo.Free;
    qryTotalesVentas.Free;
    qryTotalesImpresiones.Free;
  end;

  FQuery.Close;
  FVentasQuery.Close;
  FPrintsQuery.Close;

  WriteTableFooter;

  WriteToFile('</table>');

  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    TempStr := GetChartFileName(Moneda.Nombre);
    FCharts[C].SaveToFile(TempStr);
    WriteToFile('<br><p><b>%s</b><div align=center><img src="%s"</div></p>',
      [Moneda.Nombre, ExtractFileName(TempStr)]);
  end;

  WriteFooter;
end;

{ TYearlyReport }

procedure TYearlyReport.Generate(const Title: string);

  {function GetMontoTotalVentas(const Ano: string): Double;

     // Ls impresiones se podrian incluir en una columna por aparte
     function GetMontoTotalPrints(const Ano: string): Double;
     begin
       if FPrintsQuery.Locate('Ano', Ano, []) then
         Result := FPrintsQuery.FieldByName('TotalPrints').AsFloat
       else
         Result := 0;
     end;

  begin
     if FVentasQuery.Locate('Ano', Ano, []) then
       Result := FVentasQuery.FieldByName('TotalVentas').AsFloat
     else
       Result := 0;
     Result := Result + GetMontoTotalPrints(Ano);
  end;}

  function GetCantidadTotalArticulos(const Ano: string): Cardinal;
  begin
    if FVentasQuery.Locate('Ano', Ano, []) then
      Result := FVentasQuery.FieldByName('Cantidad').AsInteger
    else
      Result := 0;
  end;

   function GetCantidadMaquinas(const Year: Word): Integer;
   var
     Fecha1, Fecha2: TDateTime;
   begin
     Fecha1 := EncodeDate(Year, 1, 1);
     Fecha2 := Trunc(EndOfTheYear(Fecha1));
     with TZReadOnlyQuery.Create(nil) do
     try
       Connection :=  Modulo.DBConnection;
       SQL.Text := Format('Select Count(*) AS Total FROM (SELECT maquina FROM Tiempos WHERE ' +
         'Fecha BETWEEN ''%s'' AND ''%s'' AND (TiempoUso > 0) %s GROUP BY maquina) AS T',
           [Date2SQLDate(Fecha1), Date2SQLDate(Fecha2), GetByTarifaWhereClause]);
       Open;
       Result := FieldByName('Total').AsInteger;
     finally
       Free;
     end;
    end;


var    
  qryTotalesTiempo, qryTotalesVentas, qryTotalesImpresiones: TZReadOnlyQuery;
  TempStr, TiemposStr, VentasStr, ImpresionesStr, TotalesStr: string;
  C: Integer;
  Moneda: TTipoMoneda;
  Ano: Word;
begin
  WriteHeader(Title);
  InitArrays;

  WriteToFile('<table class=summarytable>' +
  '<tr class=summaryrow>' +
  '<th class=ByDatesReportH1>A&ntilde;o</th>' +
  '<th class=ByDatesReportH2>Cantidad maquinas</th>' +
  '<th class=ByDatesReportH3>Horas de uso</th>' +
  '<th class=ByDatesReportH4>Total por horas</th>' +
  '<th class=ByDatesReportH5>Art&iacute;culos vendidos</th>' +
  '<th class=ByDatesReportH6>Total por ventas</th>' +
  '<th class=ByDatesReportH7>Impresiones</th>' +
  '<th class=ByDatesReportH8>Total</th></tr>');

  FQuery.SQL.Text := Format('SELECT YEAR(Fecha) as Ano, ' +
    'SUM(TiempoUso) AS TotalHoras ' +
    ' FROM Tiempos WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano ORDER BY Ano',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  FVentasQuery.SQL.Text := Format('SELECT YEAR(Fecha) as Ano,  ' +
    '  SUM(Cantidad) AS Cantidad FROM Ventas WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano ORDER BY Ano',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  {FPrintsQuery.SQL.Text := Format('SELECT YEAR(Fecha) AS Ano ' +
    'FROM Impresiones WHERE Fecha BETWEEN ''%s'' AND ''%s'' %s GROUP BY Ano ORDER BY Ano',
    [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);}


  FQuery.Open;
  FVentasQuery.Open;
  //FPrintsQuery.Open;
  ResetTotalsFields;


  qryTotalesTiempo := TZReadOnlyQuery.Create(nil);
  qryTotalesTiempo.Connection := Modulo.DBConnection;
  qryTotalesVentas := TZReadOnlyQuery.Create(nil);
  qryTotalesVentas.Connection := Modulo.DBConnection;
  qryTotalesImpresiones := TZReadOnlyQuery.Create(nil);
  qryTotalesImpresiones.Connection := Modulo.DBConnection;
  try
    while not FQuery.Eof do
    begin
      Ano := FQuery.fieldByName('Ano').AsInteger;

      qryTotalesTiempo.SQL.Text := Format('SELECT TarifaCurSymb, SUM(MontoCobrado) AS TotalMonto FROM Tiempos ' +
          'WHERE YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb',
             [Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesTiempo.Open;

      qryTotalesVentas.SQL.Text := Format('SELECT TarifaCurSymb, SUM(Cantidad * Precio) AS TotalVentas FROM Ventas ' +
        'WHERE YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s''  GROUP BY TarifaCurSymb', [Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesVentas.Open;

      qryTotalesImpresiones.SQL.Text := Format('SELECT TarifaCurSymb, SUM((Copias * Paginas) * Precio) AS TotalPrints FROM Impresiones ' +
         'WHERE YEAR(Fecha) = %d AND Fecha BETWEEN ''%s'' AND ''%s''  GROUP BY TarifaCurSymb', [Ano, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesImpresiones.Open;

      for C := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        if qryTotalesTiempo.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalesTiempos[C] := qryTotalesTiempo.FieldByName('TotalMonto').AsFloat;
          FTotalesTiemposGlobal[C] := FTotalesTiemposGlobal[C] + FTotalesTiempos[C];
        end;
        if qryTotalesVentas.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalVentas[C] := qryTotalesVentas.FieldByName('TotalVentas').AsFloat;
          FTotalVentasGlobal[C] := FTotalVentasGlobal[C] + FTotalVentas[C];
        end;
        if qryTotalesImpresiones.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalImpresiones[C] := qryTotalesImpresiones.FieldByName('TotalPrints').AsFloat;
          FTotalImpresionesGlobal[C] := FTotalImpresionesGlobal[C] + FTotalImpresiones[C];
        end;
      end;

      qryTotalesTiempo.Close;
      qryTotalesVentas.Close;
      qryTotalesImpresiones.Close;              


      //FMontoTotalVentas := GetMontoTotalVentas(FQuery.FieldByName('Ano').AsString);
      FTotalArticulos := GetCantidadTotalArticulos(FQuery.FieldByName('Ano').AsString);
      //FTotalMontoHoras := FQuery.FieldByName('TotalMonto').AsFloat;
      FHorasTotal := FQuery.FieldByName('TotalHoras').AsInteger;
      FCantidadMaquinas := GetCantidadMaquinas(FQuery.FieldByName('Ano').AsInteger);

      TiemposStr := '';
      VentasStr := '';
      TotalesStr := '';
      ImpresionesStr := '';
      for C := 0 to Length(FTotalesTiempos) - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiempos[C]) + ' - ';
        VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentas[C]) + ' - ';
        ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresiones[C]) + ' - ';
        TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalesTiempos[C] + FTotalVentas[C] + FTotalImpresiones[C]) + ' - ';

        FCharts[C].BarSeries[0].AddBar(FTotalesTiempos[C], IntToStr(Ano), clTeeColor);
        FCharts[C].BarSeries[1].AddBar(FTotalVentas[C], IntToStr(Ano), clTeeColor);
        FCharts[C].BarSeries[2].AddBar(FTotalImpresiones[C], IntToStr(Ano), clTeeColor);
      end;
      SetLength(TiemposStr, Length(TiemposStr) - 2);
      SetLength(VentasStr, Length(VentasStr) - 2);
      SetLength(TotalesStr, Length(TotalesStr) - 2);
      SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);

      WriteToFile('<tr class=summaryrow>' +
      '<td class=ByDatesReportC1>%s</td>' +
      '<td class=ByDatesReportC2>%d</td>' +
      '<td class=ByDatesReportC3>%s</td>' +
      '<td class=ByDatesReportC4>%s</td>' +
      '<td class=ByDatesReportC5>%d</td>' +
      '<td class=ByDatesReportC6>%s</td>' +
      '<td class=ByDatesReportC7>%s</td>' +
      '<td class=ByDatesReportC8>%s</td></tr>',

        [IntToStr(Ano),
         FCantidadMaquinas,
         SecToStr(FHorasTotal),
         TiemposStr,
         FTotalArticulos,
         VentasStr,
         ImpresionesStr,
         TotalesStr]);

      SumTotalsFields;

      FQuery.Next;
    end;
  finally
    qryTotalesTiempo.Free;
    qryTotalesVentas.Free;
    qryTotalesImpresiones.Free;
  end;

  FQuery.Close;
  FVentasQuery.Close;
  FPrintsQuery.Close;

  WriteTableFooter;

  WriteToFile('</table>');

  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    TempStr := GetChartFileName(Moneda.Nombre);
    FCharts[C].SaveToFile(TempStr);
    WriteToFile('<br><p><b>%s</b><div align=center><img src="%s"</div></p>',
      [Moneda.Nombre, ExtractFileName(TempStr)]);
  end;


  WriteFooter;
end;

{ THourlyReport }

procedure THourlyReport.Generate(const Title: string);

  {function GetMontoTotalVentas(const Hora: string): Double;

     // Ls impresiones se podrian incluir en una columna por aparte
     function GetMontoTotalPrints(const Hora: string): Double;
     begin
       if FPrintsQuery.Locate('Hora1', Hora, []) then
         Result := FPrintsQuery.FieldByName('TotalPrints').AsFloat
       else
         Result := 0;
     end;

  begin
     if FVentasQuery.Locate('Hora1', Hora, []) then
       Result := FVentasQuery.FieldByName('TotalVentas').AsFloat
     else
       Result := 0;
     Result := Result + GetMontoTotalPrints(Hora);
  end;   }

   function GetCantidadMaquinas(const Hora: Word): Integer;
   begin
     with TZReadOnlyQuery.Create(nil) do
     try
       Connection :=  Modulo.DBConnection;
       SQL.Text := Format('Select Count(*) AS Total FROM (SELECT maquina FROM Tiempos WHERE ' +
         'Fecha BETWEEN ''%s'' AND ''%s'' AND HOUR(Hora) = %d AND (TiempoUso > 0) %s GROUP BY maquina) AS T',
           [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), Hora, GetByTarifaWhereClause]);
       Open;
       Result := FieldByName('Total').AsInteger;
     finally
       Free;
     end;
    end;

  function GetCantidadTotalArticulos(const Hora: string): Cardinal;
  begin
    if FVentasQuery.Locate('Hora1', Hora,  []) then
      Result := FVentasQuery.FieldByName('Cantidad').AsInteger
    else
      Result := 0;
  end;


var
  qryTotalesTiempo, qryTotalesVentas, qryTotalesImpresiones: TZReadOnlyQuery;
  TempStr, TiemposStr, VentasStr, ImpresionesStr, TotalesStr: string;
  C: Integer;
  Moneda: TTipoMoneda;
  HoraI: Integer;
begin
  WriteHeader(Title);
  InitArrays;

  WriteToFile('<table class=summarytable><tr class=summaryrow>' +
  '<th class=ByHourReportH1>Hora</th>' +
  '<th class=ByDatesReportH2>Cantidad maquinas</th>' +
  '<th class=ByHourReportH3>Horas de uso</th>' +
  '<th class=ByHourReportH4>Total por horas</th>' +
  '<th class=ByDatesReportH5>Art&iacute;culos vendidos</th>' +
  '<th class=ByHourReportH6>Total por ventas</th>' +
  '<th class=ByHourReportH7>Total</th></tr>');

  FQuery.SQL.Text := Format('SELECT Hour(Hora) as Hora1, ' +
    'SUM(TiempoUso) AS TotalHoras FROM Tiempos ' +
    ' WHERE  Fecha BETWEEN ''%s'' AND ''%s'' %s' +
    ' GROUP BY Hora1 ORDER BY Hora1', [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  FVentasQuery.SQL.Text := Format('SELECT Hour(Hora) as Hora1, ' +
    ' SUM(Cantidad) AS Cantidad FROM Ventas ' +
    ' WHERE  Fecha BETWEEN ''%s'' AND ''%s'' %s' +
    ' GROUP BY Hora1 ORDER BY Hora1', [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);

  {FPrintsQuery.SQL.Text := Format('SELECT Hour(Hora) AS Hora1, ' +
  ' SUM((Copias * Paginas) * Precio) AS TotalPrints ' +
    'FROM Impresiones WHERE Fecha BETWEEN ''%s'' AND ''%s'' %s GROUP BY Hora1 ORDER BY Hora1',
    [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), GetByTarifaWhereClause]);}

  FQuery.Open;
  FVentasQuery.Open;
  //FPrintsQuery.Open;
  ResetTotalsFields;


  qryTotalesTiempo := TZReadOnlyQuery.Create(nil);
  qryTotalesTiempo.Connection := Modulo.DBConnection;
  qryTotalesVentas := TZReadOnlyQuery.Create(nil);
  qryTotalesVentas.Connection := Modulo.DBConnection;
  qryTotalesImpresiones := TZReadOnlyQuery.Create(nil);
  qryTotalesImpresiones.Connection := Modulo.DBConnection;
  try
    // Esto es un "quick hack" para resolver un pequeño problema que se presenta
    // con las horas.
    // Poco elegante pero funciona.
    //for HoraI := 0 to 23 do
    while not FQuery.Eof do
    begin
      //FMontoTotalVentas := GetMontoTotalVentas(IntToStr(HoraI));
      HoraI := FQuery.FieldByName('Hora1').AsInteger;

      FTotalArticulos :=  GetCantidadTotalArticulos(IntToStr(HoraI));
      FCantidadMaquinas := GetCantidadMaquinas(HoraI);

      //if FQuery.Locate('Hora1', HoraI, []) then
      begin

      qryTotalesTiempo.SQL.Text := Format('SELECT TarifaCurSymb, SUM(MontoCobrado) AS TotalMonto FROM Tiempos ' +
          'WHERE Hour(Hora) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb',
             [HoraI, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesTiempo.Open;

      qryTotalesVentas.SQL.Text := Format('SELECT TarifaCurSymb, SUM(Cantidad * Precio) AS TotalVentas FROM Ventas ' +
        'WHERE Hour(Hora) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb', [HoraI, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesVentas.Open;

      qryTotalesImpresiones.SQL.Text := Format('SELECT TarifaCurSymb, SUM((Copias * Paginas) * Precio) AS TotalPrints FROM Impresiones ' +
         'WHERE Hour(Hora) = %d AND Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY TarifaCurSymb', [HoraI, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
      qryTotalesImpresiones.Open;

      for C := 0 to MonedaList.Count - 1 do
      begin
        Moneda := TTipoMoneda(MonedaList.Objects[C]);
        if qryTotalesTiempo.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalesTiempos[C] := qryTotalesTiempo.FieldByName('TotalMonto').AsFloat;
          FTotalesTiemposGlobal[C] := FTotalesTiemposGlobal[C] + FTotalesTiempos[C];
        end;
        if qryTotalesVentas.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalVentas[C] := qryTotalesVentas.FieldByName('TotalVentas').AsFloat;
          FTotalVentasGlobal[C] := FTotalVentasGlobal[C] + FTotalVentas[C];
        end;
        if qryTotalesImpresiones.Locate('TarifaCurSymb', Moneda.Simbolo, []) then
        begin
          FTotalImpresiones[C] := qryTotalesImpresiones.FieldByName('TotalPrints').AsFloat;
          FTotalImpresionesGlobal[C] := FTotalImpresionesGlobal[C] + FTotalImpresiones[C];
        end;
      end;

      qryTotalesTiempo.Close;
      qryTotalesVentas.Close;
      qryTotalesImpresiones.Close;


        FHorasTotal := FQuery.fieldByName('TotalHoras').AsInteger;
        TiemposStr := '';
        VentasStr := '';
        TotalesStr := '';
        ImpresionesStr := '';
        for C := 0 to Length(FTotalesTiempos) - 1 do
        begin
          Moneda := TTipoMoneda(MonedaList.Objects[C]);
          TiemposStr := TiemposStr + Moneda.FormatCurr(FTotalesTiempos[C]) + ' - ';
          VentasStr := VentasStr + Moneda.FormatCurr(FTotalVentas[C]) + ' - ';
          ImpresionesStr := ImpresionesStr + Moneda.FormatCurr(FTotalImpresiones[C]) + ' - ';
          TotalesStr := TotalesStr + Moneda.FormatCurr(FTotalesTiempos[C] + FTotalVentas[C] + FTotalImpresiones[C]) + ' - ';

          FCharts[C].BarSeries[0].AddBar(FTotalesTiempos[C], IntToStr(HoraI), clTeeColor);
          FCharts[C].BarSeries[1].AddBar(FTotalVentas[C], IntToStr(HoraI), clTeeColor);
          FCharts[C].BarSeries[2].AddBar(FTotalImpresiones[C], IntToStr(HoraI), clTeeColor);
        end;
        SetLength(TiemposStr, Length(TiemposStr) - 2);
        SetLength(VentasStr, Length(VentasStr) - 2);
        SetLength(TotalesStr, Length(TotalesStr) - 2);
        SetLength(ImpresionesStr, Length(ImpresionesStr) - 2);

        WriteToFile('<tr class=summaryrow>' +
        '<td class=ByHourReportC1>%s</td>' +
        '<td class=ByHourReportC2>%d</td>' +
        '<td class=ByHourReportC4>%s</td>' +
        '<td class=ByHourReportC5>%s</td>' +
        '<td class=ByHourReportC6>%d</td>' +
        '<td class=ByHourReportC7>%s</td>' +
        '<td class=ByHourReportC8>%s</td></tr>',

        [IntToStr(HoraI),
         FCantidadMaquinas,
         SecToStr(FHorasTotal),
         TiemposStr,
         FTotalArticulos,
         VentasStr,
         TotalesStr]);
      end;

      SumTotalsFields;
      FQuery.Next;
    end;
  finally
    qryTotalesTiempo.Free;
    qryTotalesVentas.Free;
    qryTotalesImpresiones.Free;
  end;
  FQuery.Close;
  FVentasQuery.Close;
  FPrintsQuery.Close;

  WriteTableFooter;

  WriteToFile('</table>');

  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    TempStr := GetChartFileName(Moneda.Nombre);
    FCharts[C].SaveToFile(TempStr);
    WriteToFile('<br><p><b>%s</b><div align=center><img src="%s"</div></p>',
      [Moneda.Nombre, ExtractFileName(TempStr)]);
  end;

  WriteFooter;
end;

end.
