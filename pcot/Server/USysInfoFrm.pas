unit USysInfoFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls;

type
  TSysInfoFrm = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    RichEdit: TRichEdit;
    SaveDialog: TSaveDialog;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button3Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    FMustClearChat: Boolean;
  public
    procedure AddSysInfo(const HostName: string; Info: string);
  end;

var
  SysInfoFrm: TSysInfoFrm;

implementation
uses
  Utils, Commands;

{$R *.dfm}

procedure TSysInfoFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TSysInfoFrm.Button3Click(Sender: TObject);
begin
  Close;
end;

procedure TSysInfoFrm.FormDestroy(Sender: TObject);
begin
  SysInfoFrm := nil;
end;

procedure TSysInfoFrm.AddSysInfo(const HostName: string; Info: string);

  procedure AddText(const AText: string; AColor: TColor; AStyle: TFontStyles;
    ASize: Integer);
  begin
    with RichEdit.DefAttributes do
    begin
      Color := AColor;
      Style := AStyle;
      Size := ASize;
    end;
    with RichEdit.SelAttributes do
    begin
      Color := AColor;
      Style := AStyle;
      Size := ASize;
    end;
    RichEdit.SelText := AText;
    RichEdit.SelStart := Length(RichEdit.Text);
  end;


  procedure AddLabel(const LabelStr, InfoStr: string);
  begin
    AddText(LabelStr + '  ', clMaroon, [fsBold], 10);
    AddText(InfoStr + sLineBreak, clBlack, [], 10);
  end;

var
  S1, S2: string;
begin
  if FMustClearChat then
  begin
    RichEdit.SelectAll;
    FMustClearChat := False;
  end else
    RichEdit.SelStart := Length(RichEdit.Text);

  RichEdit.SelAttributes.Name := 'Verdana';
  RichEdit.DefAttributes.Name := 'Verdana';

  AddText(HostName + ':' + sLineBreak, clBlack, [fsBold,fsUnderline], 14);
  if Info = cmdNoResponce then
  begin
    AddText('No responde ' , clRed, [fsBold], 12);
    AddText(Format('Si %s no responde verifique que la PC este funcionando y que algún ' +
      'usuario haya iniciado sesión de Windows y que el programa cliente esté ' +
      'cargado. Si todo esto esta correcto y aún así %:0s sigue sin responder ' +
      'intente reiniciar el programa cliente, para esto haga clic derecho ' +
      'mientras mantiene la tecla "Shift" presionada sobre la pantalla ' +
      'bloqueada, esto si la pantalla se encuentra bloqueada, o sobre el reloj ' +
      'si la pantalla se encuentra desbloqueada y seleccione del menú la ' +
      'opción "Reiniciar cliente"', [HostName])  + sLineBreak, clBlack, [], 8);
  end else
  if Info = cmdOk then
  begin
    AddText('Inactivo ' , clBlue, [fsBold], 12);
    AddText(Format('%s se encuentra inactivo. Los clientes configurados de esta ' +
      'manera no envian comandos a la estación de trabajo y se usan mas que todo ' +
      ' con propositos de pruebas', [HostName])  + sLineBreak, clBlack, [], 8);
  end else
  begin
    AddLabel('Sistema operativo:', ExtractStr(Info, #13));
    S1 := ExtractStr(Info, #13);
    S2 := ExtractStr(Info, #13);
    if (S2 <> '') and (S2[1] = 'Y') then
      S1 := S1 + ' (Admin)';
    AddLabel('Usuario:', S1);
    AddLabel('Memoria disponible:', ExtractStr(Info, #13));
    AddLabel('Recursos usados:', ExtractStr(Info, #13));
    AddLabel('Procesador:', ExtractStr(Info, #13));
    AddLabel('Versión del cliente:', ExtractStr(Info, #13));
    AddLabel('Dirección IP:', ExtractStr(Info, #13));
  end;
  
  AddText(sLineBreak, clBlack, [], 14);
end;

procedure TSysInfoFrm.FormCreate(Sender: TObject);
begin
  FMustClearChat := True;
end;

procedure TSysInfoFrm.Button2Click(Sender: TObject);
begin
  RichEdit.Print('HM-PCOT - Información de sistema');
end;

procedure TSysInfoFrm.Button1Click(Sender: TObject);
begin
  if SaveDialog.Execute then
    RichEdit.Lines.SaveToFile(SaveDialog.FileName);
end;

end.
