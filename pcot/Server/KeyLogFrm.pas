unit KeyLogFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ComCtrls, StdCtrls, Clipbrd; //SIN ESTO NO FUNCIONA EL CLIPBOARD


type
  TKeyLogForm = class(TForm)
    Pad: TMemo;
    StBarra: TStatusBar;
    SaveDlg: TSaveDialog;
    FontDlg: TFontDialog;
    Menu: TMainMenu;
    MenuArchivo: TMenuItem;
    mnGuardarC: TMenuItem;
    mnSalir: TMenuItem;
    MenuEdicion: TMenuItem;
    MenuFormato: TMenuItem;
    MenuVer: TMenuItem;
    mnAyuda: TMenuItem;
    mnRAC: TMenuItem;
    mnSelTodo: TMenuItem;
    mnCopiar: TMenuItem;
    mnReabrir: TMenuItem;
    mnAjusteLin: TMenuItem;
    mnFuente: TMenuItem;
    mnBarra: TMenuItem;
    mnInvColores: TMenuItem;
    ColorDlg: TColorDialog;
    mnColorF: TMenuItem;
    mnColorT: TMenuItem;
    PrintDlg: TPrintDialog;
    PageSetupDlg: TPageSetupDialog;
    mnConfPag: TMenuItem;
    mnImprimir: TMenuItem;
    mnBuscar: TMenuItem;
    FindDlg: TFindDialog;
    procedure FormCreate(Sender: TObject);
    procedure mnSalirClick(Sender: TObject);
    procedure PadChange(Sender: TObject);
    procedure mnGuardarCClick(Sender: TObject);
    procedure mnSelTodoClick(Sender: TObject);
    procedure mnReabrirClick(Sender: TObject);
    procedure mnCopiarClick(Sender: TObject);
    procedure mnAjusteLinClick(Sender: TObject);
    procedure mnFuenteClick(Sender: TObject);
    procedure mnBarraClick(Sender: TObject);
    procedure mnInvColoresClick(Sender: TObject);
    procedure mnColorFClick(Sender: TObject);
    procedure mnColorTClick(Sender: TObject);
    procedure mnFechHoraClick(Sender: TObject);
    procedure mnRACClick(Sender: TObject);
    procedure mnConfPagClick(Sender: TObject);
    procedure mnImprimirClick(Sender: TObject);
    procedure mnBuscarClick(Sender: TObject);
    procedure FindDlgFind(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  KeyLogForm: TKeyLogForm;
  txtArchivo: TextFile;  //el archivo en cuestion
  strNombreArch: String; //el nombre del archivo

implementation

{$R *.dfm}

const
  RAC='RACpad';
  titRAC=' - '+RAC;       //titulo
  aviRAC=RAC+' - Aviso';  //aviso
  
procedure TKeyLogForm.FormCreate(Sender: TObject);
begin
  Self.mnAjusteLin.Checked:=TRUE;
  Self.Pad.WordWrap:=TRUE;
  Self.mnBarra.Checked:=True;
  Self.StBarra.Visible:=True;
end;

procedure TKeyLogForm.PadChange(Sender: TObject);
begin
  Pad.Modified:=TRUE;
end;

//menu archivo

procedure TKeyLogForm.mnReabrirClick(Sender: TObject);
begin
  if strNombreArch<>'' then begin
    Pad.Lines.LoadFromFile(strNombreArch);
    //Self.Caption:=strNombreArch+titRAC; //...
    pad.Modified:=FALSE;
    end;
end;

procedure TKeyLogForm.mnGuardarCClick(Sender: TObject);
begin
  if SaveDlg.Execute then begin
    strNombreArch:=SaveDlg.FileName;
    Pad.Lines.SaveToFile(strNombreArch);
    Pad.Modified:=FALSE;
    end;
end;

procedure TKeyLogForm.mnConfPagClick(Sender: TObject);
begin
  PageSetupDlg.Execute;
end;

procedure TKeyLogForm.mnImprimirClick(Sender: TObject);
begin
  PrintDlg.Execute;
end;

procedure TKeyLogForm.mnSalirClick(Sender: TObject);
begin
  Close();
end;

//fin menu archivo

//menu Edicion

procedure TKeyLogForm.mnSelTodoClick(Sender: TObject);
begin
  Pad.SelectAll;
end;

procedure TKeyLogForm.mnCopiarClick(Sender: TObject);
begin
  Clipboard.AsText:=Pad.SelText;
end;

procedure TKeyLogForm.mnBuscarClick(Sender: TObject);
begin
  FindDlg.Execute;
end;

procedure TKeyLogForm.FindDlgFind(Sender: TObject);
var I, J, PosReturn, SkipChars: Integer;
begin
 for I := 0 to Pad.Lines.Count do
  begin
    PosReturn := Pos(FindDlg.FindText, Pad.Lines[I]);
    if PosReturn <> 0 then {encontrado!}
    begin
      SkipChars := 0;
      for J := 0 to I - 1 do
        SkipChars := SkipChars + Length(Pad.Lines[J]);

      SkipChars := SkipChars + (I*2);
      SkipChars := SkipChars + PosReturn - 1;

      Pad.SetFocus;
      Pad.SelStart := SkipChars;
      Pad.SelLength := Length(FindDlg.FindText);
      Break;
    end
  else if MessageBox(0,'No halle nada...', aviRAC, MB_TASKMODAL or MB_ICONEXCLAMATION or MB_OK)=MB_OK then begin FindDlg.CloseDialog; Abort; end;  //este closeDialog deberia de cerrar el dialogo (obvio) pero.... no lo hace :S
  end;                                                                                                                   // el Abort es una silent exeption, eso es que no da mensaje al usuario
end;

procedure TKeyLogForm.mnFechHoraClick(Sender: TObject);
begin

end;

//fin menu Edicion

//menu formato

procedure TKeyLogForm.mnAjusteLinClick(Sender: TObject);
begin
  if mnAjusteLin.Checked then begin
    mnAjusteLin.Checked:=FALSE;
    self.Pad.WordWrap:=FALSE;
    end
  else begin
    mnAjusteLin.Checked:=TRUE;
    self.Pad.WordWrap:=TRUE;
    end;
end;

procedure TKeyLogForm.mnFuenteClick(Sender: TObject);
begin
  FontDlg.Font:=Pad.Font; //tiene que saber que fuente esta antes!
  if FontDlg.Execute then
    Pad.Font:=FontDlg.Font;
end;

//fin menu formato

//menu ver

procedure TKeyLogForm.mnBarraClick(Sender: TObject);
begin
  if mnBarra.Checked then begin
    mnBarra.Checked:=FALSE;
    StBarra.Visible:=FALSE;
    end
  else begin
    mnBarra.Checked:=TRUE;
    StBarra.Visible:=TRUE;
    end;
end;

procedure TKeyLogForm.mnInvColoresClick(Sender: TObject);
var Color: TColor;
begin
  Color:=Pad.Color;
  Pad.Color:=Pad.Font.Color;
  Pad.Font.Color:=Color;
end;

procedure TKeyLogForm.mnColorFClick(Sender: TObject);
begin
  if ColorDlg.Execute then
    Pad.Color:=ColorDlg.Color;
end;

procedure TKeyLogForm.mnColorTClick(Sender: TObject);
begin
  if ColorDlg.Execute then
    Pad.Font.Color:=ColorDlg.Color;
end;

//fin menu ver

//menu ayuda

procedure TKeyLogForm.mnRACClick(Sender: TObject);
begin
  MessageBox(0,'RACPad creado por Rodrigo Amaya.'+#13+'Ramayac@Gmail.com'
    + sLinebreak + 'Modificado por Hector Mauricio Rodriguez',aviRAC, MB_OK or MB_TASKMODAL);
end;

//fin menu ayuda

end.
