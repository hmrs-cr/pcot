unit UModulo;

interface

uses
  Windows, SysUtils, Classes, ZConnection, Dialogs, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ZSqlProcessor;

type
  TModulo = class(TDataModule)
    DBConnection: TZConnection;
    qryTiempos: TZQuery;
    qryTiemposMaquina: TStringField;
    qryTiemposFactId: TIntegerField;
    qryTiemposFecha: TDateField;
    qryTiemposHora: TTimeField;
    qryTiemposMontoCobrado: TFloatField;
    qryTiemposTiempoUsoStr: TStringField;
    qryTiemposFechaStr: TStringField;
    qryTiemposHoraStr: TStringField;
    qryTiemposTiempoUso: TIntegerField;
    dsTiempos: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryTiemposCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    procedure OpenSession;
    procedure OpenTiemposQuery(const Maquina: string;
      const StartDate: TDateTime = -1; const EndDate: TDateTime = -1);
    procedure ExecSQLQuery(const aSQL: string);
    procedure CreateDatabaseIfNotExists;
    function DatabaseDirectoy: string;

    function SumarCampo(Field: TNumericField): Double;
    function CreateNewFact(const Hostname: string): Integer;
  end;

var
  Modulo: TModulo;

function Date2SQLDate(const Date: TDateTime): string;
function Time2SQLTime(const Date: TDateTime): string;
function DateTime2SQLDateTime(const Date: TDateTime): string; overload;
function DateTime2SQLDateTime(const Date, Time: TDateTime): string; overload;
function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
implementation

uses
  ServerMain, Utils;

{$R *.dfm}

{ TModulo }

const
  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = 'yyyy-mm-dd hh:nn:ss';

function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
var
  FormatSettings: TFormatSettings;
begin
  GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
  FormatSettings.DecimalSeparator := DecimalSeparator;
  Result := Format('%f', [F], FormatSettings);
end;

function Date2SQLDate(const Date: TDateTime): string;
begin
  Result := FormatDateTime(SSQLDateFormat, Date);
end;

function Time2SQLTime(const Date: TDateTime): string;
begin
  Result := FormatDateTime(SSQLTimeFormat, Date);
end;

function DateTime2SQLDateTime(const Date: TDateTime): string;
begin
  Result := FormatDateTime(SSQLDateTimeFormat, Date);
end;

function DateTime2SQLDateTime(const Date, Time: TDateTime): string;
begin
  Result := Date2SQLDate(Date) + ' ' + Time2SQLTime(Time);
end;

function ReadIniString(const Section, Ident, Default: string): string;
var
  Buffer: array[0..2047] of Char;
begin
  SetString(Result, Buffer, GetPrivateProfileString(PChar(Section),
    PChar(Ident), PChar(Default), Buffer, SizeOf(Buffer), PChar(GetConfigFileName)));
end;

const
  sDBConfig = 'MySQLConfig';
  sMySQLEmbeddedArgs = 'EmbeddedArgs';

  sDefaultMySQLEmbededArgs =
    '"--skip-bdb","--skip-innodb","--key_buffer_size=8M"';

var
  gMySQLOptionsCommaText: string = '';
function ReadMySQLOptionsCommaText: string;
begin
   if gMySQLOptionsCommaText = '' then
     gMySQLOptionsCommaText := ReadIniString(sDBConfig, sMySQLEmbeddedArgs,
       sDefaultMySQLEmbededArgs);
   Result := gMySQLOptionsCommaText;
end;

function DataDir: String;
begin
  Result := GetWorkPath + 'Data';
end;

function MySQLDataDir: string;
begin
  {Result := ReadXOption(sMySQLDataDir, ReadMySQLParam('--datadir'));
  if Result = '' then}
    Result := IncludeTrailingPathDelimiter(DataDir) + 'data';
end;

function CharsetsDir: string;
begin
  Result := IncludeTrailingPathDelimiter(DataDir) + 'share\charsets'
end;

function LanguageDir: string;
begin
  Result := IncludeTrailingPathDelimiter(DataDir) + 'share\spanish';
end;


procedure TModulo.OpenSession;

  procedure ReadMySQLArgs(Props: TStrings);
  const
    sServArg = 'ServerArgument%d=%s';
  var
    C: Integer;
  begin
    with TStringList.Create do
    try
      CommaText := ReadMySQLOptionsCommaText;
      Values['--datadir'] := MySQLDataDir;
      Values['--character-sets-dir'] := CharsetsDir;
      Values['--language'] := LanguageDir;
      for C := 0 to Count - 1 do
        Props.Add(Format(sServArg, [C + 1, Strings[C]]));
    finally
      Free;
    end;
    // Para ahorrar unos cuantos bytes de memoria
    gMySQLOptionsCommaText := '';
  end;

begin
  DBConnection.Properties.Text := 'compress=yes' + sLineBreak +
                                        'dbless=no' + sLineBreak +
                                        'useresult=no' + sLineBreak +
                                        'timeout=30';
  ReadMySQLArgs(DBConnection.Properties);
  DBConnection.Connect;
end;

procedure TModulo.DataModuleCreate(Sender: TObject);
begin
  if not DirectoryExists(DatabaseDirectoy) then
    ForceDirectories(DatabaseDirectoy);
  OpenSession;
end;

procedure TModulo.OpenTiemposQuery(const Maquina: string;
  const StartDate: TDateTime = -1; const EndDate: TDateTime = -1);
var
  TempSQL: string;
begin
  qryTiempos.Close;

  TempSQL := Format('SELECT * FROM Tiempos WHERE (Maquina LIKE ''%s'')', [Maquina]);

  if (StartDate > -1) and (EndDate > -1) then
    TempSQL := TempSQL + Format(' AND (Fecha BETWEEN ''%s'' AND ''%s'') ',
      [Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);

  TempSQL := TempSQL + ' ORDER By Fecha DESC, HORA DESC';


  qryTiempos.SQL.Text := TempSQL;
  qryTiempos.Open;  
end;

procedure TModulo.qryTiemposCalcFields(DataSet: TDataSet);
begin
  qryTiemposTiempoUsoStr.Value := SecToStr(qryTiemposTiempoUso.Value);
  qryTiemposFechaStr.Value := qryTiemposFecha.AsString;
  qryTiemposHoraStr.Value := qryTiemposHora.AsString;
end;

procedure TModulo.ExecSQLQuery(const aSQL: string);
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    ParamCheck := False;
    SQL.Text := ASQL;
    Connection := DBConnection;
    ExecSQL;
  finally
    Free;
  end;
end;

procedure TModulo.CreateDatabaseIfNotExists;
var
  ResStr: TResourceStream;
begin
  with TZSQLProcessor.Create(nil) do
  try
    Connection := DBConnection;
    ResStr := TResourceStream.Create(HInstance, 'SQLScript', RT_RCDATA);
    try
      Script.LoadFromStream(ResStr);
    finally
      ResStr.Free;
    end;
    Execute;
  finally
    Free;
  end;
end;

function TModulo.DatabaseDirectoy: string;
begin
  Result := IncludeTrailingPathDelimiter(MySQLDataDir) + DBConnection.Database;
end;

function TModulo.SumarCampo(Field: TNumericField): Double;
var
  DataSet: TDataSet;
  Bookmark: TBookmark;
begin
  DataSet := Field.DataSet;
  Bookmark := DataSet.GetBookmark;
  try
    DataSet.DisableControls;
    try
      Result := 0;
      DataSet.First;
      while not DataSet.Eof do
      begin
        if Field is TintegerField then
          Result := Result + Field.AsInteger
        else
          Result := Result + Field.AsFloat;
        DataSet.Next;
      end;
      DataSet.GotoBookmark(Bookmark);
    finally
      DataSet.EnableControls;
    end;
  finally
    DataSet.FreeBookmark(Bookmark);
  end;
end;


function TModulo.CreateNewFact(const Hostname: string): Integer;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    SQL.Text :=  Format('INSERT INTO Facturas VALUES(NULL, ''%s'', ''%s'', ''%s'')',
      [Hostname, Date2SQLDate(Date), Time2SQLTime(Time)]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() as LastId';
    Open;
    Result := FieldByName('LastId').AsInteger;
  finally
    Free;
  end;
end;

end.
