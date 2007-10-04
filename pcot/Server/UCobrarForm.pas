unit UCobrarForm;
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

{ $Id: UCobrarForm.pas,v 1.14 2007/10/03 19:27:02 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFNDEF PCOT_USE_CLX}
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, {$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms,
  QDialogs, QStdCtrls, QExtCtrls, QNewGroupBox,
{$ENDIF}
  Types, Labs, ClientObject;


type
  TCobrarForm = class(TForm)
    OkBtn: TButton;
    CancelBtn: TButton;
    CobrarGroupBox: TGroupBox;
    TaxPerHourLbl: TLabel;
    PayWith: TLabel;
    CurrencyStrLbl2: TLabel;
    PagaConEdit: TEdit;
    ChangeLbl: TLabel;
    CambioLbl: TLabel;
    StopWithoutCash: TButton;
    Label1: TLabel;
    CurrencyStrLbl3: TLabel;
    MontoPCEdt: TEdit;
    Label3: TLabel;
    CurrencyStrLbl4: TLabel;
    MontoExtrasEdt: TEdit;
    TarifasCombo: TComboBox;
    TotalToPayLbl: TLabel;
    TotalPagarLbl: TLabel;
    TiempoUsoLbl: TLabel;
    UsageLbl: TLabel;
    Bevel1: TBevel;
    MontoHoraLbl: TLabel;
    Label2: TLabel;
    CurrencyStrLbl5: TLabel;
    MontoPrintsEdt: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure TotalPagarEditKeyPress(Sender: TObject; var Key: Char);
    procedure CalcularCambio(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure TarifasComboChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FTiempoUso: Cardinal;
    FTarifa: Double;
    FTotalAPagar: Double;
    procedure ReadTarifas;
    procedure DestroyTarifas;
    function RoundTimeUso: Cardinal;
  public
    procedure CalcularCobro;
    function GetTarifa: Double;
    procedure SumarCobros;
  end;

var
  CobrarForm: TCobrarForm;

const
  sTarifas1 = 'Tarifas1';
  sMontoXHora = 'MontoXHora';
  sRedondeo = 'Redondeo';
  
function Cobrar(AClient: TClient; const TiempoUso: Cardinal): Boolean;
function GetTarifasConfigFile(Lab: TLab): string;
function CalculateActiveLabDefaultCobro(const Time: Cardinal): Double;
implementation

uses
  Utils, VisualUtils, ServerMain, IniFiles, UModulo;


{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}


function GetTarifasConfigFile(Lab: TLab): string;
begin
  if Lab = nil then
    Result := ExtractFilePath(GetConfigFileName) + 'tarifas.ini'
  else
    Result := ExtractFilePath(Lab.ConfigFile.FileName) + 'tarifas.ini';
end;

function Cobrar(AClient: TClient; const TiempoUso: Cardinal): Boolean;
var
  FactId: Integer;
begin
  CobrarForm := TCobrarForm.Create(Application);
  try
    CobrarForm.Caption := Format(CobrarForm.Caption, [AClient.GetFullName]);
    CobrarForm.FTiempoUso := TiempoUso;
    CobrarForm.ReadTarifas;
    CobrarForm.TarifasCombo.ItemIndex := ActiveLab.LastCoborIndex;
    CobrarForm.CalcularCobro;
    Result := CobrarForm.ShowModal in [mrYes, mrOk];
    if Result then
    begin
      FactId := Modulo.CreateNewFact(AClient.HostName);
      ServerMainForm.AddTiemposEntry(FactId, TiempoUso, CobrarForm.GetTarifa);
      if CobrarForm.ModalResult = mrOk then
      begin
        ServerMainForm.AddVentasEntries(FactId);
        ServerMainForm.AddPrintEntries(FactId);
      end;
      ServerMainForm.ClearVentasDataSet;
      ServerMainForm.ClearPrintsDataSet;
    end;
  finally
    FreeAndNil(CobrarForm);
  end;
end;

type
  TTarifasObject = class(TObject)
  private
    FTarifaId: string;
    Config: TIniFile;
  public
    constructor Create(const TarifaId: string);
    destructor Destroy; override;
    function CalcularCobro(const Segundos: Cardinal): Double;
    function RoundToEndRange(const Time: Cardinal): Cardinal;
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


{ TTarifasObject }

function TTarifasObject.CalcularCobro(const Segundos: Cardinal): Double;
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
  MontoXHora := Config.ReadFloat(FTarifaId, sMontoXHora, 300);
  Horas := HorasEsactas(Segundos);
  Minutos := Segundos div 60;
  Result := MontoXHora * Horas;

  S := Config.ReadString(FTarifaId, sRedondeo, '');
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
  S := Config.ReadString(FTarifaId, sRedondeo, '');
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

constructor TTarifasObject.Create(const TarifaId: string);
begin
  Config := TIniFile.Create(GetTarifasConfigFile(ActiveLab));
  FTarifaId := TarifaId;
end;

destructor TTarifasObject.Destroy;
begin
  Config.Free;
  inherited Destroy;
end;


function TTarifasObject.RoundToEndRange(const Time: Cardinal): Cardinal;
var
  S, S2: string;
  MinRangs: TMinRangs;
begin
  Result := Time;
  S := Config.ReadString(FTarifaId, sRedondeo, '');
  while S <> '' do
  begin
    S2 := ExtractStr(S, ';');
    MinRangs := TMinRangs.Create(S2);
    try
      if MinRangs.IsInRange(Time div 60) then
      begin
        Result := MinRangs._End * 60;
        Exit;
      end;
    finally
      MinRangs.Free;
    end;
  end;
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

function CalculateActiveLabDefaultCobro(const Time: Cardinal): Double;
var
  TarifaObj: TTarifasObject;
  Sections: TStrings;
begin
  TarifaObj := TTarifasObject.Create('');
  try
    Sections := TStringList.Create;
    try
      TarifaObj.Config.ReadSections(Sections);
      TarifaObj.FTarifaId := Sections[ActiveLab.LastCoborIndex];
      Result := TarifaObj.CalcularCobro(Time);
    finally
      Sections.Free;
    end;
  finally
    TarifaObj.Free;
  end;
end;

procedure TCobrarForm.CalcularCobro;
var
  Tarifa: Double;
  TarifaObj: TTarifasObject;
begin
  TarifaObj := TTarifasObject(TarifasCombo.Items.Objects[TarifasCombo.ItemIndex]);
  Tarifa := TarifaObj.CalcularCobro(FTiempoUso);
  TiempoUsoLbl.Caption := SecToStr(RoundTimeUso);
  MontoPCEdt.Text := FloatToStr(Tarifa);
  MontoPrintsEdt.Text := FloatToStr(ServerMainForm.CalcularTotalImpresiones);
  MontoExtrasEdt.Text := IntToStr(Round(ServerMainForm.CalcularTotalVentas));
  SumarCobros;
end;

procedure TCobrarForm.FormCreate(Sender: TObject);
begin
  CurrencyStrLbl2.Caption := CurrencyString;
  CurrencyStrLbl3.Caption := CurrencyString;
  CurrencyStrLbl4.Caption := CurrencyString;
  CurrencyStrLbl5.Caption := CurrencyString;
  FTarifa := ServerMainForm.Config.ReadFloat('Tarifas', 'Hora', 300);
  StopWithoutCash.Visible := ServerMainForm.UIConfig.ReadBool('Config', 'BloquearSinCobrar', False);
  MontoHoraLbl.Caption := FormatCurr(FTarifa);
  InitFont(Self);
  Caption := LangStr('StopFormCaption', Caption);
  TranslateControls(Self);

  if ServerMainForm.PrintMonitorDisabled then
  begin
    Label2.Visible := False;
    CurrencyStrLbl5.Visible := False;
    MontoPrintsEdt.Visible := False;

    MontoExtrasEdt.Top :=  MontoExtrasEdt.Top - 32 div 2;
    CurrencyStrLbl4.Top := MontoExtrasEdt.Top;
    Label3.Top := MontoExtrasEdt.Top;
  end;
end;

function TCobrarForm.GetTarifa: Double;
begin
  if ModalResult = mrYes then
    Result := 0
  else
    Result := StrToFloat(MontoPCEdt.Text);
end;

procedure TCobrarForm.TotalPagarEditKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TCobrarForm.CalcularCambio(Sender: TObject);
var
  PagaCon, Cambio: Double;
begin
  SumarCobros;
  PagaCon := StrToFloatDef(PagaConEdit.Text, 0);
  Cambio := PagaCon - FTotalAPagar;
  CambioLbl.Visible := PagaCon > FTotalAPagar ;
  ChangeLbl.Visible := CambioLbl.Visible;
  CambioLbl.Caption := FormatCurr(Cambio);
end;

procedure TCobrarForm.OkBtnClick(Sender: TObject);
begin
  if ServerMainForm.UIConfig.ReadBool('Config', 'ErrorOnNoCash', False) then
  begin
    if StrToFloatDef(PagaConEdit.Text, 0) < FTotalAPagar then
    begin
      ErrorDlg('NoMoney');
      PagaConEdit.SetFocus;
      Exit;
    end;
  end;
  if FTotalAPagar = 0 then
  begin
    ErrorDlg('El total a pagar no puede ser cero');
    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TCobrarForm.SumarCobros;
var
  MontoPC, MontoPrints, MontoExtra: Double;
begin
  MontoPC := StrToFloatDef(MontoPCEdt.Text, 0);
  MontoExtra := StrToFloatDef(MontoExtrasEdt.Text, 0);
  MontoPrints := StrToFloatDef(MontoPrintsEdt.Text, 0);
  FTotalAPagar := MontoPC + MontoExtra + MontoPrints;
  TotalPagarLbl.Caption := FormatCurr(FTotalAPagar);
end;


procedure TCobrarForm.ReadTarifas;
var
  Config: TCustomIniFile;
  Sections: TStrings;
  C: Integer;
begin
  Config := TIniFile.Create(GetTarifasConfigFile(ActiveLab));
  TarifasCombo.Items.Clear;
  Sections := TStringList.Create;
  try
    Config.ReadSections(Sections);
    for C := 0 to Sections.Count - 1 do
      TarifasCombo.Items.AddObject(Config.ReadString(Sections[C], sMontoXHora, '') +
        ' - ' + Sections[C], TTarifasObject.Create(Sections[C]));
    if TarifasCombo.Items.Count = 0 then
       TarifasCombo.Items.AddObject('300 - tarifa predeterminada', TTarifasObject.Create('default'));
  finally
    Sections.Free;
  end;
  Config.Free;
end;

procedure TCobrarForm.DestroyTarifas;
var
  C: Integer;
begin
  for C := 0 to TarifasCombo.Items.Count - 1 do
    TarifasCombo.Items.Objects[C].Free
end;

procedure TCobrarForm.FormDestroy(Sender: TObject);
begin
  DestroyTarifas;
end;

procedure TCobrarForm.TarifasComboChange(Sender: TObject);
begin
  CalcularCobro;
  ActiveLab.LastCoborIndex := TarifasCombo.ItemIndex;
end;

{ TTarifasObject }



procedure TCobrarForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Shift = [ssShift] then
      StopWithoutCash.Enabled := True;
end;

procedure TCobrarForm.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    StopWithoutCash.Enabled := False;
end;

function TCobrarForm.RoundTimeUso: Cardinal;
var
  TarifaObj: TTarifasObject;
begin
  Result := FTiempoUso;
  if ServerMainForm.UIConfig.ReadBool('Config', 'RoundTime', False) then
  begin
    TarifaObj := TTarifasObject(TarifasCombo.Items.Objects[TarifasCombo.ItemIndex]);
    Result := TarifaObj.RoundToEndRange(FTiempoUso);
  end;
end;

end.

