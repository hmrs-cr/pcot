unit PreciosYTarifas;

interface
uses
  SysUtils, Classes;

type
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
    function GetMonedaFullName: string;
  public
    constructor Create(const AId, AMonedaId: Integer; const ANombre: string;
      const AMontoXHora: Double; const ARedondeoStr: string);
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
  end;


var
  TarifasList: TStrings = nil;
  MonedaList: TStrings = nil;

function GetTarifasList(Reload: Boolean = False): TStrings;
function GetMonedasList(Reload: Boolean = False): TStrings;
function CloneTarifa(Tarifa: TTarifaTiempo): TTarifaTiempo;
implementation
uses
  ZAbstractRODataset, ZAbstractDataset, ZDataset, UModulo, Utils, DB;

function CloneTarifa(Tarifa: TTarifaTiempo): TTarifaTiempo;
begin
  Result := TTarifaTiempo.Create(0, 0, '', 0, '');
  Result.Assign(Tarifa);
end;

function GetTarifasList(Reload: Boolean = False): TStrings;
var
  Tarifa: TTarifaTiempo;
begin
  if Reload then
    FreeAndNil(TarifasList);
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
          FieldByName('Name').AsString, FieldByName('MontoXHora').AsFloat,
           FieldByName('Redondeo').AsString);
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
        300, '1-16=100;17-31=150;32-46=200;47-62=300;63-76=350');
      TarifasList.AddObject(Tarifa.Nombre, Tarifa);
    end;
  end;
  Result := TarifasList;
end;

function GetMonedasList(Reload: Boolean = False): TStrings;
begin
  if Reload then
    FreeAndNil(MonedaList);
  if MonedaList = nil then
  begin
    MonedaList := TStringList.Create;
    // Se agrega la moneda local (por defecto)
    MonedaList.AddObject(Format('Local (%s)', [CurrencyString]), TObject(0));
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := 'SELECT * FROM Monedas';
      Open;
      First;
      while not Eof do
      begin
        MonedaList.AddObject(Format('%d (%s)', [FieldByName('Nombre').AsString,
          FieldByName('Simbolo').AsString]), TObject(FieldByName('Id').AsInteger));
        Next;
      end;
    finally
      Free;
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
end;

function TTarifaTiempo.CalcularCobro(const Segundos: Cardinal): Double;
var
  S: String;
  MontoXHora: Double;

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
  const AMontoXHora: Double; const ARedondeoStr: string);
begin
  FId := AId;
  FNombre := ANombre;
  FMontoXHora := AMontoXHora;
  FRedondeoStr := ARedondeoStr;
  FMonedaId := AMonedaId;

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
      Post;
    end;
  finally
    Free;
  end;
end;

initialization
finalization
  TarifasList.Free;
  MonedaList.Free;
end.
