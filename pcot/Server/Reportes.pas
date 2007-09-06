unit Reportes;

interface
uses
  Windows, SysUtils, Classes, Forms, ZAbstractRODataset, ZDataset;

type
  TReportType = (rtHourly, rtDaily, rtWeekly, rtMontly);

  TPCOTReport = class(TObject)
  protected
    FFileName: string;
    FStartDate: TDateTime;
    FEndDate: TDateTime;
    FStartTime: TDateTime;
    FEndTime: TDateTime;
    FFileStream: TFileStream;
    FReportType: TReportType;
    FQuery: TZReadOnlyQuery;
    procedure WriteToFile(const S: string); overload;
    procedure WriteToFile(const S: string; Params: array of const); overload;
    procedure WriteHeader(const Title: string);
    procedure WriteFooter;
  public
    property FileName: string read FFileName;
    property StartDate: TDateTime read FStartDate write FStartDate;
    property EndDate: TDateTime read FEndDate write FEndDate;
    property StartTime: TDateTime read FStartTime write FStartTime;
    property EndTime: TDateTime read FEndTime write FEndTime;

    property ReportType: TReportType read FReportType write FReportType;


    constructor Create(const AFileName: string = '');
    destructor Destroy; override;

    procedure Generate(const Title: string = ''); virtual;
    procedure CloseFileStream;
    procedure Show;
  end;

  TPCOTByMachineReport = class(TPCOTReport)
  private
    FPrintDetails: Boolean;
    function GenerateDetailPage(const Maquina: string): string;
  public
    property PrintDetails: Boolean read FPrintDetails write FPrintDetails;
    procedure Generate(const Title: string = ''); override;
  end;

  TPCOTByMachineReportDetail = class(TPCOTReport)
  private
    FHostName: string;
  public
    property HostName: string read FHostName;
    constructor CreateWHost(const AFileName, AHostname: string);
    procedure Generate(const Title: string = ''); override;
  end;

implementation
uses
  Utils, UModulo, ShellAPI, ServerMain, PrintDBGrid, Labs, ComCtrls,
  ClientObject;

{ TPCOTReport }

constructor TPCOTReport.Create(const AFileName: string = '');
begin
  FReportType := rtDaily;
  if AFileName = '' then
    FFileName := GetWorkPath + 'report.html'
  else
    FFileName := AFileName;
  FStartTime := -1;
  FEndTime := -1;
  FFileStream := TFileStream.Create(FFileName, fmCreate);
  FQuery := TZReadOnlyQuery.Create(nil);
  FQuery.Connection := Modulo.DBConnection;
end;

destructor TPCOTReport.Destroy;
begin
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
  ShowURL(FFileName);
end;

procedure TPCOTReport.WriteToFile(const S: string);
begin
  FFileStream.Write(PChar(S + sLineBreak)^, Length(S + sLineBreak));
end;

procedure TPCOTReport.WriteFooter;
begin
  WriteToFile('</body></html>');
end;

procedure TPCOTReport.WriteHeader(const Title: string);
begin
  WriteToFile('<html><header><title>%s</title>%s</header>',
    [Title, GetStyleSheet]);
  WriteToFile('<body><h1>%s</h1>', [Title]);
end;

procedure TPCOTReport.WriteToFile(const S: string; Params: array of const);
begin
  WriteToFile(Format(S, Params));
end;

procedure TPCOTReport.CloseFileStream;
begin
  FreeAndNil(FFileStream);
end;

{ TPCOTByMachineReport }

procedure TPCOTByMachineReport.Generate(const Title: string);
var
  C: Integer;
  Client: TClient;


  TiempoUsoStr: string;
  TotalRecaudadoTiempo, TotalRecaudadVentas, TotalNeto: Double;


  GlobTotalTiempo: Cardinal;
  GlobTotalRecaudadoTiempo, GlobTotalRecaudadVentas, GlobTotalNeto: Double;

  function GetHostNameStr(const Hostname: string): string;
  var
    DetailPageFileName: string;
  begin
    if FPrintDetails then
      DetailPageFileName := ExtractFileName(GenerateDetailPage(Client.HostName))
    else
      DetailPageFileName := '';
    if DetailPageFileName <> '' then
      Result := Format('<a href="%s"><b>%s</b></a>', [DetailPageFileName, Hostname])
    else
      Result := '<b>' + Hostname + '</b>';
  end;

begin
  WriteHeader(Title);

  WriteToFile('<table><tr><th>M&aacute;quina</th><th>Tiempo de uso</th>' +
    '<th>Monto recaudado</th><th>Monto recaudado por ventas</th><th>Total</th></tr>');

  GlobTotalTiempo := 0;
  GlobTotalRecaudadoTiempo := 0;
  GlobTotalRecaudadVentas := 0;
  GlobTotalNeto := 0;
  for C := 0 to ClientList.Count - 1 do
  begin
    Client := ClientList[C];

    FQuery.Close;
    FQuery.SQL.Text := Format('SELECT SUM(TiempoUso) AS TotalTiempo, SUM(MontoCobrado) ' +
      'AS TotalMonto FROM Tiempos WHERE Fecha BETWEEN ''%s'' AND ''%s'' AND (Maquina LIKE ''%s'')',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), Client.HostName]);
    FQuery.Open;
    TiempoUsoStr := SecToStr(FQuery.FieldByName('TotalTiempo').AsInteger);
    GlobTotalTiempo := GlobTotalTiempo + FQuery.FieldByName('TotalTiempo').AsInteger;
    TotalRecaudadoTiempo := FQuery.FieldByName('TotalMonto').AsFloat;
    GlobTotalRecaudadoTiempo := GlobTotalRecaudadoTiempo + TotalRecaudadoTiempo;
    FQuery.Close;

    FQuery.SQL.Text := Format('SELECT SUM(Cantidad * Precio) AS Total FROM Ventas ' +
      'WHERE Fecha BETWEEN ''%s'' AND ''%s'' AND (Maquina LIKE ''%s'')',
      [Date2SQLDate(FStartDate), Date2SQLDate(FEndDate), Client.HostName]);
    FQuery.Open;
    TotalRecaudadVentas := FQuery.FieldByName('Total').AsFloat;
    FQuery.Close;
    GlobTotalRecaudadVentas := GlobTotalRecaudadVentas + TotalRecaudadVentas;
    TotalNeto := TotalRecaudadVentas + TotalRecaudadoTiempo;
    GlobTotalNeto := GlobTotalNeto + TotalNeto;

    WriteToFile('<tr><tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>',
     [GetHostNameStr(Client.HostName), TiempoUsoStr, FormatCurr(TotalRecaudadoTiempo),
       FormatCurr(TotalRecaudadVentas), FormatCurr(TotalNeto)]);
  end;
  WriteToFile('<tr><th>Total:</th><th>%s</th><th>%s</th><th>%s</th><th>%s</th></tr>',
    [SecToStr(GlobTotalTiempo), FormatCurr(GlobTotalRecaudadoTiempo),
    FormatCurr(GlobTotalRecaudadVentas), FormatCurr(GlobTotalNeto)]);
  WriteToFile('</table><hr>');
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
    EndDate := Self.EndDate;

    if Trunc(StartDate) = Trunc(EndDate) then
      aTitle := Format('Detalle para %s en la fecha %s', [Maquina, DateToStr(StartDate)])
    else
      aTitle :=  Format('Detalle para %s en las fechas entre %s y %s',
        [FHostName, DateToStr(StartDate), DateToStr(EndDate)]);

    Generate(aTitle);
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
var
  MontoCobradoTotal, MontoCobradoTotalVentas: Double;
  TiempoUsoTotal: Cardinal;
begin
  WriteHeader(Title);

  FQuery.Close;
  FQuery.SQL.Text := Format('SELECT * FROM Tiempos WHERE (Maquina LIKE ''%s'') ' +
    'AND (Fecha BETWEEN ''%s'' AND ''%s'') ORDER By Fecha DESC, HORA DESC',
      [FHostName, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
   FQuery.Open;

   WriteToFile('<h3>Desglose de horas vendidas</h3>');
   WriteToFile('<table><tr><th>Fecha</th><th>Hora</th>' +
    '<th>Tiempo de uso</th><th>Monto cobrado</th></tr>');

  MontoCobradoTotal := 0;
  TiempoUsoTotal := 0;
  FQuery.First;
  while not FQuery.Eof do
  begin
    WriteToFile('<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>',
      [FQuery.FieldByName('Fecha').DisplayText,
      FQuery.FieldByName('Hora').DisplayText,
      SecToStr(FQuery.FieldByName('TiempoUso').AsInteger),
      FormatCurr(FQuery.FieldByName('MontoCobrado').AsFloat)]);
    TiempoUsoTotal := TiempoUsoTotal + FQuery.FieldByName('TiempoUso').AsInteger;
    MontoCobradoTotal := MontoCobradoTotal + FQuery.FieldByName('MontoCobrado').AsFloat;
    FQuery.Next;
  end;
  WriteToFile('<tr><th></th><th>Total:</th><th>%s</th><th>%s</th></tr>',
    [SecToStr(TiempoUsoTotal), FormatCurr(MontoCobradoTotal)]);
  WriteToFile('</table>');


  WriteToFile('<hr><h3>Desglose de art&iacute;culos vendidos</h3>');
   WriteToFile('<table><tr><th>Fecha</th><th>Hora</th>' +
    '<th>Cantidad</th><th>Descripci&oacute;m</th><th>Precio</th><th>Total</th></tr>');

  FQuery.Close;
  FQuery.SQL.Text := Format('SELECT * FROM Ventas WHERE (Maquina LIKE ''%s'') ' +
    'AND (Fecha BETWEEN ''%s'' AND ''%s'') ORDER By Fecha DESC, HORA DESC',
      [FHostName, Date2SQLDate(FStartDate), Date2SQLDate(FEndDate)]);
  FQuery.Open;
  MontoCobradoTotalVentas := 0;
  FQuery.First;
  while not FQuery.Eof do
  begin
    WriteToFile('<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>',
      [FQuery.FieldByName('Fecha').DisplayText,
      FQuery.FieldByName('Hora').DisplayText,
      FQuery.FieldByName('Cantidad').AsString,
      FQuery.FieldByName('Descripcion').AsString,
      FormatCurr(FQuery.FieldByName('Precio').AsFloat),
      FormatCurr(FQuery.FieldByName('Cantidad').AsInteger * FQuery.FieldByName('Precio').AsFloat)]);
    MontoCobradoTotalVentas := MontoCobradoTotalVentas + FQuery.FieldByName('Cantidad').AsInteger * FQuery.FieldByName('Precio').AsFloat;

    FQuery.Next;
  end;
  WriteToFile('<tr><th></th><th></th><th></th><th></th><th>Total:</th><th>%s</tr>',
    [FormatCurr(MontoCobradoTotalVentas)]);
  WriteToFile('</table><hr>');
  WriteToFile('<p class=aright><b>Total generado:</b> %s</p>',
    [FormatCurr(MontoCobradoTotalVentas + MontoCobradoTotal)]);
  WriteFooter;
end;

end.
