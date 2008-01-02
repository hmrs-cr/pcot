unit UModulo;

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
  Windows, SysUtils, Classes, Controls, ZConnection, Dialogs, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ZSqlProcessor, Forms, Types;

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
    procedure DataModuleDestroy(Sender: TObject);
  private
    FGetFactTotalQuery: TZReadOnlyQuery;
  public
    procedure OpenSession;
    {procedure OpenTiemposQuery(const Maquina: string;
      const StartDate: TDateTime = -1; const EndDate: TDateTime = -1);}
    function ExecSQLQuery(const aSQL: string; MultyStatament: Boolean = False): Integer;
    procedure CreateDBProcessorError(Processor: TZSQLProcessor; StatementIndex:
      Integer; E: Exception; var ErrorHandleAction: TZErrorHandleAction);
    procedure CreateDatabaseIfNotExists;
    function DatabaseDirectoy: string;

    function SumarCampo(Field: TNumericField): Double;
    function CreateNewFact(const Hostname: string;
      const Efectivo: Double;  const TarifaName, TarifaCurSymb: string): Integer;
    function IsMySQLEmbedded: Boolean;
    procedure GetRegisteredServers(Strings: TStrings);
    procedure RegisterUnRegisterServer(ARegister: Boolean);
    function AddTimeCanceledEntrie(const HostName, Razon: string;
      const UId, Time: Cardinal): Integer;
    procedure AddNuevoEgreso(Concepto, Moneda, RecibidoPor: string; const Monto: Double);
    function GetProdExistenciaByUser(const ProdId: string;
      const UserId: Integer; const UpdateBy: Integer = 0): Integer;
    function GetFactTotal(const FactId: Integer): Double;
    function GetLastInsertId: Integer;
    procedure GetDatasetIdArray(DataSet: TDataSet; var IntIdArray: TIntegerDynArray);
  end;

var
  Modulo: TModulo;

const
  sZeosDriverMySQLEmbded = 'mysqld-5';
  sZeosDriverMySQL = 'mysql-5';
  sDBConfig = 'MySQLConfig';
  sMySQLEmbeddedArgs = 'EmbeddedArgs';

  sDefaultMySQLEmbededArgs =
    '"--skip-bdb","--skip-innodb","--key_buffer_size=8M"';  

function Date2SQLDate(const Date: TDateTime): string;
function Time2SQLTime(const Date: TDateTime): string;
function DateTime2SQLDateTime(const Date: TDateTime): string; overload;
function DateTime2SQLDateTime(const Date, Time: TDateTime): string; overload;
function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
procedure PostRec(const Ds: TDataSet);
procedure EditRec(const Ds: TDataSet);
implementation

uses
  ServerMain, Utils, VisualUtils, UConfigForm, ServerUtils, ExceptionHandler,
  PreciosYTarifas, UInfoQueriesFrame;

{$R *.dfm}

{ TModulo }

procedure PostRec(const Ds: TDataSet);
begin
  if Ds.State in [dsInsert, dsEdit] then
    Ds.Post;
end;

procedure EditRec(const Ds: TDataSet);
begin
  if (Ds.State <> dsInsert) and (Ds.State <> dsEdit) then
    Ds.Edit;
end;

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

function ReadIniInt(const Section, Ident: string; Default: Integer): Integer;
begin
  Result := StrToIntDef(ReadIniString(Section, Ident, IntToStr(Default)),
    Default);
end;

function ReadIniBool(const Section, Ident: string; Default: Boolean): Boolean;
begin
  Result := ReadIniInt(Section, Ident, Ord(Default)) <> 0;
end;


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

var
  DBName, ErrMsj: string;
begin
  if ReadIniBool(sDBConfig, 'MySQLEmbedded', True) then
  begin
    DBConnection.Protocol := sZeosDriverMySQLEmbded;
    DBConnection.Properties.Text := 'compress=yes' + sLineBreak +
                                        'dbless=no' + sLineBreak +
                                        'useresult=no' + sLineBreak +
                                        'timeout=30';
    ReadMySQLArgs(DBConnection.Properties);
  end else
  begin
    DBConnection.Protocol := sZeosDriverMySQL;
    DBConnection.HostName := ReadIniString(sDBConfig, 'MySQLHostName', 'localhost');
    DBConnection.User :=  ReadIniString(sDBConfig, 'MySQLUserName', 'root');
    DBConnection.Password :=  ReadIniString(sDBConfig, 'MySQLUserPass', '');
    DBConnection.Port :=  ReadIniInt(sDBConfig, 'MySQLPort',  DBConnection.Port);
    DBConnection.Properties.Values['timeout'] := '666';
    DBName := ReadIniString(sDBConfig, 'MySQLDBName', 'pcot');
    if FindCmdLineSwitch('CreateDB') then
    begin
      // se intenta crea la base de datos si no existe
      try
        DBConnection.Database := 'mysql';
        DBConnection.Connect;
        with TZReadOnlyQuery.Create(Self) do
        try
          Connection := DBConnection;
          SQL.Text := Format('CREATE DATABASE IF NOT EXISTS %s', [DBName]);
          ExecSQL;
        finally
          Free;
        end;
        DBConnection.Disconnect;
      except
        DBConnection.Disconnect;
        { nada }
      end;
    end;
    DBConnection.Database := DBName;
  end;

  try
    DBConnection.Connect;
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := DBConnection;
      SQL.Text := 'SET NAMES ''latin2''';
      ExecSQL;
      Close;
      SQL.Text := 'USE pcot';
      ExecSQL;
    finally
      Free;
    end;
  except
    on E: Exception do
    begin
      ErrMsj := E.Message;
      if not DBConnection.Connected then
        ErrMsj := ErrMsj + sLineBreak + sLineBreak +
          'No se pudo conectar a la base de datos por favor verifique la configuración e intentelo de nuevo';
      if QuestionDlg(ErrMsj) = mrYes then
        ShowConfigDialog;
      if not DBConnection.Connected then
      begin
        Application.Terminate;
        Halt(1);
      end;
    end;
  end;
end;

procedure TModulo.DataModuleCreate(Sender: TObject);
begin
  if not DirectoryExists(DatabaseDirectoy) then
    ForceDirectories(DatabaseDirectoy);
  OpenSession;
  if ServerMainForm <> nil then
    ServerMainForm.LoadTarifasList;
end;

{procedure TModulo.OpenTiemposQuery(const Maquina: string;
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
end;}

function TModulo.ExecSQLQuery(const aSQL: string; MultyStatament: Boolean = False): Integer;
begin
  if MultyStatament then
  begin
    with TZSQLProcessor.Create(nil) do
    try
      ParamCheck := False;
      Script.Text := ASQL;
      Connection := DBConnection;
      Execute;
    finally
      Free;
    end;
    Result := 0;
  end else
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      ParamCheck := False;
      SQL.Text := ASQL;
      Connection := DBConnection;
      ExecSQL;
      Result := RowsAffected;
    finally
      Free;
    end;
  end;
end;

procedure TModulo.CreateDatabaseIfNotExists;
var
  ResStr: TResourceStream;
begin
  with TZSQLProcessor.Create(nil) do
  try
    Connection := DBConnection;
    OnError := CreateDBProcessorError;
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


function TModulo.CreateNewFact(const Hostname: string;
  const Efectivo: Double;  const TarifaName, TarifaCurSymb: string): Integer;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := DBConnection;
    SQL.Text :=  Format('INSERT INTO Facturas VALUES(NULL, %d, ''%s'', ''%s'', ''%s'', ''%s'', ''%s'', ''%s'', ''%s'')',
      [ServerMainForm.CurrentUser.Id, Hostname, {$IFDEF USE_CAJA}ServerMainForm.FCaja.CajaName{$ELSE}MyGetHostName{$ENDIF},
       TarifaName, TarifaCurSymb, Date2SQLDate(Date), Time2SQLTime(Time), MyFloat2Str(Efectivo)]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() as LastId';
    Open;
    Result := FieldByName('LastId').AsInteger;
  finally
    Free;
  end;
end;

function TModulo.IsMySQLEmbedded: Boolean;
begin
  Result := DBConnection.Protocol = sZeosDriverMySQLEmbded;
end;

procedure TModulo.GetRegisteredServers(Strings: TStrings);
begin
  Strings.Clear;
  if not IsMySQLEmbedded then
    with TZReadOnlyQuery.Create(Self) do
    try
      Connection := DBConnection;
      SQL.Text := 'SELECT ServName, Running, Port FROM RegisteredServers WHERE Running = ''Y''';
      Open;
      if RecordCount = 0 then
        Exit;
      First;
      while not Eof do
      begin
        if FieldByName('Running').AsBoolean then
          Strings.Add(FieldByName('ServName').AsString + ':' +
            FieldByName('Port').AsString);
        Next;
      end;
    finally
      Free;
    end;
end;

procedure TModulo.RegisterUnRegisterServer(ARegister: Boolean);
var
  ServName: string;
begin
  // El registro de los servidores solo es util cuando se usa MySQL en un
  // servidor remoto
  if IsMySQLEmbedded or (ServerMainForm = nil) then
    Exit;

  ServName := MyGetHostName;
  with TZQuery.Create(Self) do
  try
    Connection := DBConnection;
    SQL.Text := Format('SELECT ServName, Port, Running FROM RegisteredServers ' +
      'WHERE ServName like ''%s''', [ServName]);
    Open;

    if RecordCount = 0 then
    begin
      Append;
      FieldByName('ServName').AsString := ServName;
    end else
      Edit;

    FieldByName('Port').AsInteger := ServerMainForm.RexecServerPort;
    FieldByName('Running').AsBoolean := ARegister;

    Post;
  finally
    Free;
  end;
end;

procedure TModulo.DataModuleDestroy(Sender: TObject);
begin
  RegisterUnRegisterServer(False);
end;

procedure TModulo.CreateDBProcessorError(Processor: TZSQLProcessor;
  StatementIndex: Integer; E: Exception;
  var ErrorHandleAction: TZErrorHandleAction);
begin
  ErrorHandleAction := eaSkip;
  HandleException(Processor, E, True);
end;

function TModulo.AddTimeCanceledEntrie(const HostName, Razon: string;
  const UId, Time: Cardinal): Integer;
begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := DBConnection;
      SQL.Text := Format('INSERT INTO TimeCanceled VALUES ' +
        '(NULL, ''%s'', %d, ''%s'', ''%s'', %d)', [DateTime2SQLDateTime(Now), UId,
            HostName, StringReplace(Razon, '''', '''''', [rfReplaceAll]), Time] );
      ExecSQL;
      Close;
      SQL.Text := 'SELECT LAST_INSERT_ID() as LastId';
      Open;
      Result := FieldByName('LastId').AsInteger;
    finally
      Free;
    end;
end;

procedure TModulo.AddNuevoEgreso(Concepto, Moneda, RecibidoPor: string;
  const Monto: Double);
begin
  Concepto := StringReplace(Concepto, '''', '''''', [rfReplaceAll]);
  Moneda := StringReplace(Moneda, '''', '''''', [rfReplaceAll]);
  RecibidoPor := StringReplace(RecibidoPor, '''', '''''', [rfReplaceAll]);
  ExecSQLQuery(Format('INSERT INTO Egresos VALUES (NULL, ''%s'', ''%s'', %d, ' +
    '''%s'', ''%s'', ''%s'', ''%s'', ''%s'')', [Date2SQLDate(Date), Time2SQLTime(Time),
      ServerMainForm.CurrentUser.Id, Moneda, Concepto, RecibidoPor,
      {$IFDEF USE_CAJA}ServerMainForm.FCaja.CajaName{$ELSE}MyGetHostName{$ENDIF},
        MyFloat2Str(Monto)]));

end;

function TModulo.GetProdExistenciaByUser(const ProdId: string;
  const UserId: Integer; const UpdateBy: Integer = 0): Integer;
var
  Ingen: Integer;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT Existencia FROM ProductosByUser WHERE ProdId = :Prod AND UserId = :UID';
    ParamByName('Prod').AsString := ProdId;
    ParamByName('UID').AsInteger := UserId;
    Open;
    Result := FieldByName('Existencia').AsInteger;
    if UpdateBy <> 0 then
    begin
      Close;
      if Result + UpdateBy < 0 then
      begin
        Beep;
        Abort;
      end;
      SQL.Text := 'SELECT Existencia FROM Productos WHERE Id = :Prod';
      ParamByName('Prod').AsString := ProdId;
      Open;
      Ingen := FieldByName('Existencia').AsInteger;
      Close;
      if Ingen - UpdateBy < 0 then
      begin
        Beep;
        Abort;
      end;


      SQL.Text := 'UPDATE ProductosByUser SET Existencia = Existencia + :Cantidad WHERE ProdId = :Prod AND UserId = :UID';
      ParamByName('Prod').AsString := ProdId;
      ParamByName('UID').AsInteger := UserId;
      ParamByName('Cantidad').AsInteger := UpdateBy;
      ExecSQL;

      Close;
      SQL.Text := 'UPDATE Productos SET Existencia = Existencia - :Cantidad WHERE Id = :Prod';
      ParamByName('Prod').AsString := ProdId;
      ParamByName('Cantidad').AsInteger := UpdateBy;
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

function TModulo.GetFactTotal(const FactId: Integer): Double;
begin
  if FGetFactTotalQuery = nil then
  begin
    FGetFactTotalQuery := TZReadOnlyQuery.Create(Self);
    FGetFactTotalQuery.Connection := Modulo.DBConnection;
    FGetFactTotalQuery.SQL.Text := 'SELECT SUM(Total) AS Total From  ( ' +
      sDetailFactSQL +' ) AS FactTotal';
  end;
  FGetFactTotalQuery.Close;
  FGetFactTotalQuery.Params.ParamByName('Id').AsInteger := FactId;
  FGetFactTotalQuery.Open;
  Result := FGetFactTotalQuery.FieldByName('Total').AsFloat;
  FGetFactTotalQuery.Close;
end;

function TModulo.GetLastInsertId: Integer;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := DBConnection;
    SQL.Text := 'SELECT LAST_INSERT_ID() as LastId';
    Open;
    Result := FieldByName('LastId').AsInteger;
  finally
    Free;
  end;
end;

procedure TModulo.GetDatasetIdArray(DataSet: TDataSet;
  var IntIdArray: TIntegerDynArray);
var
  Bookmark: TBookmark;
  C: Integer;
begin
  C := 0;
  Bookmark := DataSet.GetBookmark;
  try
    DataSet.DisableControls;
    try
      DataSet.First;
      while not DataSet.Eof do
      begin
        Inc(C);
        SetLength(IntIdArray, C);
        IntIdArray[C - 1] := DataSet.FieldByName('Id').AsInteger;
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

end.
