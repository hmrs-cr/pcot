unit Caja;

interface
uses
  SysUtils, Classes, Controls, Reportes;

type
  TCajaReg = record
    CurrSymb: string;
    Monto: Double;
  end;

  TArrayOfTCajaReg = array of TCajaReg;

  TCajaStatus = (csClosed, csOpened);
  
  TCaja = class(TObject)
  private
    FId: Integer;
    FUId: Integer;
    FStatus: TCajaStatus;
    FFecha: TDateTime;
    FHora: TDateTime;

    // Montos solo validos si FStatus = csClosed
    FMontossApertura: TArrayOfTCajaReg;
    FMontosEgresos: TArrayOfTCajaReg;
    FMontosRegistrado: TArrayOfTCajaReg;
    // Montos validos siempre
    FMontos: TArrayOfTCajaReg;

    FCajaName: string;
  public
    property Id: Integer read FId;
    property UId: Integer read FUId;
    property Status: TCajaStatus read FStatus;
    property CajaName: string read FCajaName;
    property Fecha: TDateTime read FFecha;
    property Hora: TDateTime read FHora;
    property Montos: TArrayOfTCajaReg read FMontos;

    procedure Abrir(Montos: TArrayOfTCajaReg);
    procedure Cerrar(MontosApertura, MontosEgresos, MontosRegistrados,
      MontosCierre: TArrayOfTCajaReg);
    procedure AbortIfOpen(S: string = '');
    procedure AbortIfClose(S: string = '');
    procedure AbortIfCloseAndPromptToOpen;
    constructor Create(const AUId: Integer = 0);
    procedure LoadData;
  end;

   TCajaReport = class(TPCOTReport)
   private
     FUserName: string;
     FCaja: string;
     FFecha: TDateTime;
     FHora: TDateTime;
     FMontos: TArrayOfTCajaReg;
   public
     constructor Create(const AUserName, ACaja: string; const AFecha, AHora: TDateTime;
       const AMontos: TArrayOfTCajaReg); reintroduce;
   end;

   TAbrirCajaReport = class(TCajaReport)
   public
     procedure Generate(const Title: string = ''); override;
   end;

   TCerrarCajaReport = class(TCajaReport)
   private
     FMontosApertura: TArrayOfTCajaReg;
     FMontosEgresos: TArrayOfTCajaReg;
     FMontosRegistrado: TArrayOfTCajaReg;
     FMontosCierre: TArrayOfTCajaReg;
   public
     procedure Generate(const Title: string = ''); override;
     constructor Create(const AUserName, ACaja: string; const AFecha, AHora: TDateTime;
       const AMontosApertura, AMontosEgresos, AMontosRegistrado, AMontosCierre: TArrayOfTCajaReg); reintroduce;
   end;

implementation
uses
  DB, ZAbstractRODataset, ZAbstractDataset, ZDataset, UModulo, ServerUtils,
  ServerMain, VisualUtils, Utils, PreciosYTarifas, Users;

{ TCaja }

procedure TCaja.AbortIfClose(S: string = '');
begin
{$IF sSpecialBuild  = sConitecBuild}
  if FStatus = csClosed then
  begin
    if S = '' then
      S :='La caja se encuentra cerrada';
    ErrorDlg(S);
    Abort;
  end;
{$IFEND}
end;

procedure TCaja.AbortIfCloseAndPromptToOpen;
begin
{$IF sSpecialBuild  = sConitecBuild}
  if FStatus = csClosed then
  begin
    if QuestionDlg('La caja se encuentra cerrada. Antes de cobrar de de ser ' +
        'abierta. ¿Desea abrirla ahora?') = mrYes then
           ServerMainForm.OpenCajaDialog;
    Abort;
  end;
{$IFEND}
end;

procedure TCaja.AbortIfOpen(S: string = '');
begin
{$IF sSpecialBuild  = sConitecBuild}
  if FStatus = csOpened then
  begin
    if S = '' then
      S := 'La caja se encuentra abierta';
    ErrorDlg(S);
    Abort;
  end;
{$IFEND}
end;

procedure TCaja.Abrir(Montos: TArrayOfTCajaReg);
var
  C: Integer;
begin
  AbortIfOpen;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('INSERT INTO CajaMov VALUES(NULL, ''%s'', ''%s'', %d, ''%s'', ''Open'')',
      [Date2SQLDate(Date), Time2SQLTime(Time), FUId, MyGetHostName]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() AS Id';
    Open;
    FId := FieldByName('Id').AsInteger;
    FFecha := Date;
    FHora := Time;
    FStatus := csOpened;
    FMontossApertura := nil;
    FMontosEgresos := nil;
    FMontosRegistrado := nil;


    SetLength(FMontos, Length(Montos));
    for C := 0 to Length(Montos) - 1 do
    begin
      FMontos[C].CurrSymb := Montos[C].CurrSymb;
      FMontos[C].Monto := Montos[C].Monto;
      Close;
      SQL.Text := Format('INSERT INTO CajaMovMontos VALUES(NULL, %d, ''%s'', ''%s'')',
        [FId, Montos[C].CurrSymb, MyFloat2Str(Montos[C].Monto)]);
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

procedure TCaja.Cerrar(MontosApertura, MontosEgresos, MontosRegistrados,
      MontosCierre: TArrayOfTCajaReg);
var
  C: Integer;
begin
  AbortIfClose;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('INSERT INTO CajaMov VALUES(NULL, ''%s'', ''%s'', %d, ''%s'', ''Close'')',
      [Date2SQLDate(Date), Time2SQLTime(Time), FUId, MyGetHostName]);
    ExecSQL;
    Close;
    SQL.Text := 'SELECT LAST_INSERT_ID() AS Id';
    Open;
    FId := FieldByName('Id').AsInteger;
    FFecha := Date;
    FHora := Time;
    FStatus := csClosed;

    SetLength(FMontossApertura, Length(MontosApertura));
    SetLength(FMontosEgresos, Length(MontosEgresos));
    SetLength(FMontosRegistrado, Length(MontosRegistrados));
    SetLength(FMontos, Length(MontosCierre));

    for C := 0 to Length(Montos) - 1 do
    begin
      FMontossApertura[C] := MontosApertura[C];
      FMontosEgresos[C] := MontosEgresos[C];
      FMontosRegistrado[C] := MontosRegistrados[C];
      FMontos[C] := MontosCierre[C];

      Close;
      SQL.Text := Format('INSERT INTO CajaMovMontos VALUES(NULL, %d, ''%s'', ''%s'')',
        [FId, Montos[C].CurrSymb, MyFloat2Str(Montos[C].Monto)]);
      ExecSQL;  
      Close;
      SQL.Text := Format('INSERT INTO CajaCierreMontos VALUES(NULL, %d, ''%s'', ' +
        '''%s'', ''%s'', ''%s'') ', [FId, Montos[C].CurrSymb,
          MyFloat2Str(MontosApertura[C].Monto), MyFloat2Str(MontosEgresos[C].Monto),
            MyFloat2Str(FMontosRegistrado[C].Monto)]);
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

constructor TCaja.Create(const AUId: Integer = 0);
begin
  FId := -1;
  if AUId = 0 then
    FUId := ServerMainForm.CurrentUser.Id
  else
    FUId := AUId;
  FFecha := Date;
  FHora := Time;
  FCajaName := MyGetHostName;
  LoadData;
end;

procedure TCaja.LoadData;
begin
  FStatus := csClosed;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('SELECT * FROM CajaMov WHERE UserId = %d ORDER By Id DESC LIMIT 1',
      [FUId]);
    Open;
    if RecordCount > 0 then
    begin
      FId := FieldByName('Id').AsInteger;
      FCajaName := FieldByName('Caja').AsString;
      if SameText(FieldByName('TipoMov').AsString, 'Open') then
        FStatus := csOpened;
      FFecha := FieldByName('Fecha').AsDateTime;
      FHora :=  FieldByName('Hora').AsDateTime;
    end;
    Close;
    SQL.Text := Format('SELECT * FROM CajaMovMontos WHERE CajaMovId = %d', [FId]);
    Open;
    SetLength(FMontos, RecordCount);
    while not Eof do
    begin
      with FMontos[RecNo - 1] do
      begin
        CurrSymb := FieldByName('CurSymb').AsString;
        Monto := FieldByName('Monto').AsFloat;
      end;
      Next;
    end;
    if FStatus = csClosed then
    begin
      { No se ocupa tener esto en memoria al menos por ahora }
    end;
  finally
    Free;
  end;
end;

{ TCajaReport }


constructor TCajaReport.Create(const AUserName, ACaja: string; const AFecha,
  AHora: TDateTime; const AMontos: TArrayOfTCajaReg);
begin
   inherited Create('');
   FUserName := AUserName;
   FFecha := AFecha;
   FHora := AHora;
   FMontos := AMontos;
   FCaja := ACaja;
end;

{ TAbrirCajaReport }

procedure TAbrirCajaReport.Generate(const Title: string);
var
  C: Integer;
begin
  WriteHeader(Format('Apertura de caja para la fecha %s a las %s',
    [DateToStr(FFecha), TimeToStr(FHora)]));

  WriteToFile('<p><b>Fecha:</b> %s<br><b>Hora:</b> %s<br><b>Cajero:</b> %s<br><b>Caja:</b> %s',
    [FormatDateTime(LongDateFormat, FFecha), TimeToStr(FHora), FUserName, FCaja]);

  WriteToFile('<h3>Montos de apertura de caja:</h3>');

  WriteToFile('<table>');

  WriteToFile('<tr><th>Tipo moneda</th><th>Monto</th></tr>');
  for C := 0 to Length(FMontos) - 1 do
  begin
    WriteToFile('<tr><td>%s</td><td>%s</td></tr>', [CurrSymbToCurrName(FMontos[C].CurrSymb),
      MyFormatCurr(FMontos[C].Monto, FMontos[C].CurrSymb)]);
  end;

  WriteToFile('</table>');

  WriteFooter;
end;


{ TCerrarCajaReport }

constructor TCerrarCajaReport.Create(const AUserName, ACaja: string;
  const AFecha, AHora: TDateTime; const AMontosApertura, AMontosEgresos,
  AMontosRegistrado, AMontosCierre: TArrayOfTCajaReg);
begin
  inherited Create(AUserName, ACaja, AFecha, AHora, nil);
  FMontosApertura := AMontosApertura;
  FMontosEgresos := AMontosEgresos;
  FMontosRegistrado := AMontosRegistrado;
  FMontosCierre := AMontosCierre;
end;

procedure TCerrarCajaReport.Generate(const Title: string);
var
  C: Integer;
  CurrSymb: string;
begin
  WriteHeader(Format('Cierre de caja para la fecha %s a las %s',
    [DateToStr(FFecha), TimeToStr(FHora)]));

  WriteToFile('<p><b>Fecha:</b> %s<br><b>Hora:</b> %s<br><b>Cajero:</b> %s<br><b>Caja:</b> %s',
    [FormatDateTime(LongDateFormat, FFecha), TimeToStr(FHora), FUserName, FCaja]);

  WriteToFile('<h3>Montos de cierre de caja:</h3>');

  WriteToFile('<table>');

  WriteToFile('<tr><th>Tipo moneda</th><th>Monto apertura</th><th>Monto egresos</th><th>Monto registrado</th><th>Monto cierre</th><th>Diferencia</th></tr>');
  for C := 0 to Length(FMontosCierre) - 1 do
  begin
    CurrSymb := FMontosCierre[C].CurrSymb;
    WriteToFile('<tr><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td><td>%s</td></tr>',
      [CurrSymbToCurrName(CurrSymb),
      MyFormatCurr(FMontosApertura[C].Monto, CurrSymb),
      MyFormatCurr(FMontosEgresos[C].Monto, CurrSymb),
      MyFormatCurr(FMontosRegistrado[C].Monto, CurrSymb),
      MyFormatCurr(FMontosCierre[C].Monto, CurrSymb),
      MyFormatCurr(FMontosCierre[C].Monto - ((FMontosApertura[C].Monto - FMontosEgresos[C].Monto) + FMontosRegistrado[C].Monto), CurrSymb)]);
  end;

  WriteToFile('</table>');

  WriteFooter;
end;

end.
