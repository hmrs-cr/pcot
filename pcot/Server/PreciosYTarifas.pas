unit PreciosYTarifas;

interface
uses
  SysUtils, Classes;

type
  TTipoMoneda = class(TObject)
  private
    FId: Integer;
    FNombre: string;
    FSimbolo: string;
    function GetFullName: string;
  public
    constructor Create(AId: Integer; const ANombre, ASimbolo: string);
    procedure PostChanges;
    procedure Assign(Moneda: TTipoMoneda);

    function CodeSimbol(const S: string): string;
    function DecodeSimbol(S: string): string;
    function FormatCurr(const F: Double): string;

    property Id: Integer read FId;
    property Nombre: string read FNombre write FNombre;
    property Simbolo: string read FSimbolo write FSimbolo;
    property FullName: string read GetFullName;
  end;

  TMinRangs = class(TObject)
  private
    _Start: Cardinal;
    _End: Cardinal;
    Monto: Double;
  public
    constructor Create(Str: string);
    function IsInRange(Mins: Cardinal): Boolean;
    function GetMonto: Double;
  end;

  TTarifaTiempo = class(TObject)
  private
    FId: Integer;
    FMonedaId: Integer;
    FNombreMoneda: string;
    FSimboloMoneda: string;
    FNombre: string;
    FMontoXHora: Double;
    FRedondeoStr: string;
    FMontoImprecionBN: Double;
    FMontoImprecionColor: Double;
    function GetMonedaFullName: string;
  public
    constructor Create(const AId, AMonedaId: Integer; const ANombre: string;
      const AMontoXHora, AMontoImprecionBN, AMontoImprecionColor: Double; const ARedondeoStr: string);
    destructor Destroy; override;
    function CalcularCobro(const Segundos: Cardinal): Double;

    procedure Assign(Tarifa: TTarifaTiempo);
    procedure PostChanges;
    function FormatCurr(const F: Double): string;


    property Id: Integer read FId;
    property MonedaId: Integer read FMonedaId write FMonedaId;
    property NombreMoneda: string read FNombreMoneda;
    property SimboloMoneda: string read FSimboloMoneda;
    property MonedaFullName: string read GetMonedaFullName;
    property Nombre: string read FNombre write FNombre;
    property MontoXHora: Double read FMontoXHora write FMontoXHora;
    property RedondeoStr: string read FRedondeoStr write FRedondeoStr;
    property MontoImprecionBN: Double read FMontoImprecionBN write FMontoImprecionBN;
    property MontoImprecionColor: Double read FMontoImprecionColor write FMontoImprecionColor;
  end;


var
  TarifasList: TStrings = nil;
  MonedaList: TStrings = nil;

function GetTarifasList(Reload: Boolean = False): TStrings;
function GetMonedasList(Reload: Boolean = False): TStrings;
function CloneTarifa(Tarifa: TTarifaTiempo): TTarifaTiempo;
function CloneMoneda(Moneda: TTipoMoneda): TTipoMoneda;
procedure FreeObjectsAndList(var List: TStrings);
function GetMonedaById(Id: Integer): TTipoMoneda;
function GetTarifaById(Id: Integer): TTarifaTiempo;
function CurrSymbToCurrName(const Symb: string): string;
implementation
uses
  ZAbstractRODataset, ZAbstractDataset, ZDataset, UModulo, Utils, DB;

function CurrSymbToCurrName(const Symb: string): string;
var
  C: Integer;
  Moneda: TTipoMoneda;
begin
  GetMonedasList;
  for C := 0 to MonedaList.Count - 1 do
  begin
    Moneda := TTipoMoneda(MonedaList.Objects[C]);
    if SameText(Symb, Moneda.FSimbolo) then
    begin
      Result := Moneda.FNombre;
      Exit;
    end;
  end;
  Result := Symb;
end;

function GetMonedaById(Id: Integer): TTipoMoneda;
var
  C: Integer;
begin
  GetMonedasList;
  for C := 0 to MonedaList.Count - 1 do
  begin
    Result := TTipoMoneda(MonedaList.Objects[C]);
    if Id = Result.Id then
      Exit;
  end;
  Result := nil;
end;

function GetTarifaById(Id: Integer): TTarifaTiempo;
var
  C: Integer;
begin
  GetTarifasList;
  for C := 0 to TarifasList.Count - 1 do
  begin
    Result := TTarifaTiempo(TarifasList.Objects[C]);
    if Id = Result.Id then
      Exit;
  end;
  Result := nil;
end;

procedure FreeObjectsAndList(var List: TStrings);
var
  C: Integer;
begin
  if List <> nil then
  begin
    for C := 0 to List.Count - 1 do
      List.Objects[C].Free;
     FreeAndNil(List);
  end;
end;

function CloneMoneda(Moneda: TTipoMoneda): TTipoMoneda;
begin
  Result := TTipoMoneda.Create(0, '', '');
  Result.Assign(Moneda);
end;

function CloneTarifa(Tarifa: TTarifaTiempo): TTarifaTiempo;
begin
  Result := TTarifaTiempo.Create(0, 0, '', 0, 0, 0, '');
  Result.Assign(Tarifa);
end;

function GetTarifasList(Reload: Boolean = False): TStrings;
var
  Tarifa: TTarifaTiempo;
begin
  if Reload then
    FreeObjectsAndList(TarifasList);
  if TarifasList = nil then
  begin
    TarifasList := TStringList.Create;
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT * FROM Tarifas';
      Open;
      First;
      while not Eof do
      begin
        Tarifa := TTarifaTiempo.Create(FieldByName('Id').AsInteger, FieldByName('MonedaId').AsInteger,
          FieldByName('Name').AsString, FieldByName('MontoXHora').AsFloat, FieldByName('MontoImprecionBN').AsFloat,
           FieldByName('MontoImprecionColor').AsFloat, FieldByName('Redondeo').AsString);
        TarifasList.AddObject(Tarifa.Nombre + ': ' + Tarifa.FormatCurr(Tarifa.MontoXHora), Tarifa);
        Next;
      end;
    finally
      Free;
    end;

    // Se crea una tarida por defecto en caso que hayan tarifas establesidas
    if TarifasList.Count = 0 then
    begin
      Tarifa := TTarifaTiempo.Create(0, 0, Format('Default', [CurrencyString]),
        300, 25, 100, '1-16=100;17-31=150;32-46=200;47-62=300;63-76=350');
      TarifasList.AddObject(Tarifa.Nombre, Tarifa);
    end;
  end;
  Result := TarifasList;
end;

function GetMonedasList(Reload: Boolean = False): TStrings;
var
  Moneda: TTipoMoneda;
begin
  if Reload then
    FreeObjectsAndList(MonedaList);
  if MonedaList = nil then
  begin
    MonedaList := TStringList.Create;
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT * FROM Monedas';
      Open;
      First;
      while not Eof do
      begin
        Moneda := TTipoMoneda.Create(FieldByName('Id').AsInteger,
          FieldByName('Nombre').AsString, FieldByName('Simbolo').AsString);
        MonedaList.AddObject(Moneda.FullName, Moneda);
        Next;
      end;
    finally
      Free;
    end;
    if MonedaList.Count = 0 then
    begin
      // Se agrega la moneda local (por defecto)
      Moneda := TTipoMoneda.Create(0, 'Moneda local', CurrencyString);
      MonedaList.AddObject(Moneda.FullName, Moneda);
    end;
  end;
  Result := MonedaList;
end;


{ TMinRangs }

constructor TMinRangs.Create(Str: string);
var
  S, S1: string;
begin
   S := ExtractStr(Str, '-');
   S1 := ExtractStr(Str, '=');
  _Start := StrToIntDef(S, 0);
  _End := StrToIntDef(S1, 0);
  Monto := StrToFloatDef(Str, 0);
end;

function TMinRangs.GetMonto: Double;
begin
  Result := Monto;
end;

function TMinRangs.IsInRange(Mins: Cardinal): Boolean;
begin
  Result := (Mins <= _End) and (Mins >= _Start);
end;

{ TTarifaTiempo }


procedure TTarifaTiempo.Assign(Tarifa: TTarifaTiempo);
begin
  FId := Tarifa.FId;
  FNombre := Tarifa.FNombre;
  FMontoXHora := Tarifa.FMontoXHora;
  FRedondeoStr := Tarifa.FRedondeoStr;
  FMonedaId := Tarifa.FMonedaId;
  FNombreMoneda := Tarifa.FNombreMoneda;
  FSimboloMoneda := Tarifa.FSimboloMoneda;
  FMontoImprecionBN := Tarifa.FMontoImprecionBN;
  FMontoImprecionColor := Tarifa.FMontoImprecionColor;
end;

function TTarifaTiempo.CalcularCobro(const Segundos: Cardinal): Double;
var
  S: String;

  function CalcularSinRedondeo(const Mins: Cardinal): Double;
  begin
    Result := ((Mins / 60) * MontoXHora);
  end;

var
  MinRangs: TMinRangs;
  Horas: Cardinal;
  Minutos: Cardinal;
  MinsAH: Cardinal;
  S2: String;
begin
  Horas := HorasEsactas(Segundos);
  Minutos := Segundos div 60;
  Result := MontoXHora * Horas;

  S := FRedondeoStr;
  if S = '' then
    Result := CalcularSinRedondeo(Minutos)
  else begin
    while S <> '' do
    begin
      S2 := ExtractStr(S, ';');
      MinRangs := TMinRangs.Create(S2);
      try
        if MinRangs.IsInRange(Minutos) then
        begin
          Result := MinRangs.GetMonto;
          Exit;
        end;
      finally
        MinRangs.Free;
      end;
    end;
  end;

  MinsAH := SecToMinutos(Segundos);
  // Se repite la misma pus....
  S := FRedondeoStr;
  if S <> '' then
  begin
    while S <> '' do
    begin
      S2 := ExtractStr(S, ';');
      MinRangs := TMinRangs.Create(S2);
      try
        if MinRangs.IsInRange(MinsAH) then
        begin
          Result := Result + MinRangs.GetMonto;
          Exit;
        end;
      finally
        MinRangs.Free;
      end;
    end;
    Result := Result + CalcularSinRedondeo(MinsAH);
  end else
    Result := Result + CalcularSinRedondeo(MinsAH);
end;

constructor TTarifaTiempo.Create(const AId, AMonedaId: Integer; const ANombre: string;
  const AMontoXHora, AMontoImprecionBN, AMontoImprecionColor: Double; const ARedondeoStr: string);
begin
  FId := AId;
  FNombre := ANombre;
  FMontoXHora := AMontoXHora;
  FRedondeoStr := ARedondeoStr;
  FMonedaId := AMonedaId;
  FMontoImprecionBN := AMontoImprecionBN;
  FMontoImprecionColor := AMontoImprecionColor;

  if FId > 0 then
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT Nombre, Simbolo FROM Monedas WHERE Id = %d',
        [AMonedaId]);
      Open;
      FSimboloMoneda := FieldByName('Simbolo').AsString;
      FNombreMoneda :=  FieldByName('Nombre').AsString;
    finally
      Free;
    end;
end;

destructor TTarifaTiempo.Destroy;
begin
  inherited Destroy;
end;


function TTarifaTiempo.FormatCurr(const F: Double): string;
var
  SaveCurrStr: string;
begin
  SaveCurrStr := CurrencyString;
  try
    CurrencyString := FSimboloMoneda;
    Result := Utils.FormatCurr(F);
  finally
    CurrencyString := SaveCurrStr;
  end;
end;

function TTarifaTiempo.GetMonedaFullName: string;
begin
    Result := Format('%s (%s)', [FNombreMoneda, FSimboloMoneda]);
end;

procedure TTarifaTiempo.PostChanges;
begin
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    if FId >= 0 then
    begin
      SQL.Text := Format('SELECT * FROM Tarifas WHERE Id = %d', [FId]);
      Open;
      if RecordCount > 0 then
        Edit
      else
        Append;
      FieldByName('MonedaId').AsInteger := FMonedaId;
      FieldByName('Name').AsString := FNombre;
      FieldByName('MontoXHora').AsFloat := FMontoXHora;
      FieldByName('Redondeo').AsString := FRedondeoStr;
      FieldByName('MontoImprecionBN').AsFloat := FMontoImprecionBN;
      FieldByName('MontoImprecionColor').AsFloat := FMontoImprecionColor;
      Post;
    end;
  finally
    Free;
  end;
end;

{ TTipoMoneda }

procedure TTipoMoneda.Assign(Moneda: TTipoMoneda);
begin
  FId := Moneda.FId;
  FNombre := Moneda.FNombre;
  FSimbolo := Moneda.FSimbolo;
end;

function TTipoMoneda.CodeSimbol(const S: string): string;
var
  C: Integer;
begin
  Result := '';
  for C := 0 to Length(S) do
   Result := Result + IntToStr(Ord(S[C])) + ':';
end;

constructor TTipoMoneda.Create(AId: Integer; const ANombre,
  ASimbolo: string);
const
  sCod = 'COD:';
begin
  FId := AId;
  FNombre := ANombre;
  if Copy(ASimbolo, 1, Length(sCod)) = sCod then
  else
    FSimbolo := ASimbolo;
end;

function TTipoMoneda.GetFullName: string;
begin
  Result := Format('%s (%s)', [FNombre, FSimbolo]);
end;

procedure TTipoMoneda.PostChanges;
begin
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('SELECT * FROM Monedas WHERE Id = %d', [FId]);
    Open;
    if RecordCount > 0 then
      Edit
    else
      Append;
    FieldByName('Nombre').AsString := FNombre;
    FieldByName('Simbolo').AsString := FSimbolo;
    Post;
  finally
    Free;
  end;
end;

function TTipoMoneda.DecodeSimbol(S: string): string;
var
  ChrStr: string;
begin
  Result := '';
  while S <> '' do
  begin
    ChrStr := ExtractStr(S, ':');
    Result := Result + Chr(Ord(StrToInt(ChrStr)));
  end;
end;

function TTipoMoneda.FormatCurr(const F: Double): string;
var
  SaveCurrStr: string;
begin
  SaveCurrStr := CurrencyString;
  try
    CurrencyString := FSimbolo;
    Result := Utils.FormatCurr(F);
  finally
    CurrencyString := SaveCurrStr;
  end;
end;

initialization
  DecimalSeparator := '.';
finalization
  FreeObjectsAndList(TarifasList);
  FreeObjectsAndList(MonedaList);
end.
