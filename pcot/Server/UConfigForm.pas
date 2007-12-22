unit UConfigForm;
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
 *)

{ $Id: UConfigForm.pas,v 1.29 2007/12/15 16:45:48 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, Messages,
{$ENDIF}
  SysUtils, Variants, Classes,
{$IFDEF PCOT_USE_CLX}
  QGraphics, QControls, QForms, QDialogs, QComCtrls, QExtCtrls, QStdCtrls,
{$ELSE}
  Graphics, Controls, Forms, Dialogs, ComCtrls, ExtCtrls, StdCtrls,
{$ENDIF}
  Types, Buttons, Menus, CheckLst, DB, ZAbstractRODataset, ZDataset;
                      
type
  TConfigForm = class(TForm)
    TreeView: TTreeView;
    OkBtn: TButton;
    CancelBtn: TButton;
    PaintBox: TPaintBox;
    Label9: TLabel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    ClientsConfigTabSheet: TTabSheet;
    TaxesConfigTabSheet: TTabSheet;
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ClientNameFormatLbl: TLabel;
    ClientCountLbl: TLabel;
    ClientPortLbl: TLabel;
    StartClientCountLbl: TLabel;
    HostNameFormatEdit: TEdit;
    ClientCountEdit: TEdit;
    ClientPortEdit: TEdit;
    StartCounterEdit: TEdit;
    ClientsListBox: TListBox;
    InsertBtn: TSpeedButton;
    DelBtn: TSpeedButton;
    IPAddEdt: TEdit;
    Label2: TLabel;
    PortEdt: TEdit;
    PortUpDown: TUpDown;
    DisComunChk: TCheckBox;
    Label1: TLabel;
    PopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    EditBtn: TSpeedButton;
    Editar1: TMenuItem;
    DisableSecNamesChk: TCheckBox;
    Bevel1: TBevel;
    Label3: TLabel;
    PrintMonitorTabSheet: TTabSheet;
    Label10: TLabel;
    PrintersChkListBox: TCheckListBox;
    RemoteImpMonChk: TRadioButton;
    LocalImpMonChk: TRadioButton;
    CajaTikTabSheet: TTabSheet;
    Label4: TLabel;
    AnchoEdt: TEdit;
    AnchoUd: TUpDown;
    Button4: TButton;
    Label5: TLabel;
    PrintList: TComboBox;
    rgPrint: TRadioGroup;
    FactTabControl: TTabControl;
    FactTextEdit: TMemo;
    StaticText1: TLabel;
    TabSheet3: TTabSheet;
    Label6: TLabel;
    Label7: TLabel;
    MACListBox: TListBox;
    Label8: TLabel;
    MACAddrEdt: TEdit;
    Bevel2: TBevel;
    SaveMACBtn: TSpeedButton;
    Label11: TLabel;
    TabSheet4: TTabSheet;
    Notebook: TNotebook;
    Label17: TLabel;
    MySQLEmbeddedArgumentsEdt: TMemo;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    HostNameEdit: TEdit;
    UsuarioEdit: TEdit;
    PassEdit: TEdit;
    DBNameEdit: TEdit;
    Label12: TLabel;
    DataBaseTipeComboBox: TComboBox;
    DBTypeLabel: TLabel;
    PageControl3: TPageControl;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TarifasList: TListView;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    MonedasList: TListView;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    TabSheet7: TTabSheet;
    Label18: TLabel;
    Label19: TLabel;
    MotivosAnularMemo: TMemo;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    procedure PaintBoxPaint(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TreeViewChange(Sender: TObject; Node: TTreeNode);
    procedure TarifaHoraEditKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure TreeViewChanging(Sender: TObject; Node: TTreeNode;
      var AllowChange: Boolean);
    procedure Agregar1Click(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure ClientsListBoxClick(Sender: TObject);
    procedure IPAddEdtChange(Sender: TObject);
    procedure PortUpDownChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure DisComunChkClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Editar1Click(Sender: TObject);
    procedure DisableSecNamesChkClick(Sender: TObject);
    procedure ClientsListBoxDragOver(Sender, Source: TObject; X,
      Y: Integer; State: TDragState; var Accept: Boolean);
    procedure ClientsListBoxDragDrop(Sender, Source: TObject; X,
      Y: Integer);
    procedure LocalImpMonChkClick(Sender: TObject);
    procedure FactTabControlChange(Sender: TObject);
    procedure FactTabControlChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure FactTextEditExit(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure MACListBoxClick(Sender: TObject);
    procedure SaveMACBtnClick(Sender: TObject);
    procedure MACAddrEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button4Click(Sender: TObject);
    procedure DataBaseTipeComboBoxChange(Sender: TObject);
    procedure OkBtnClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    TempClientList: TStrings;
    DefStartCounter, DefClientCount, DefClientPort: Integer;
    FactHeaderStr, FactFooterStr: string;
    FDeletedTarifasId, FDeletedMonedasId: array of Integer;
    procedure UpdateCtrlsEnabled;
    procedure SetActivePageIndex(const Index: Integer);
  public
    procedure ReadTarifas;
    procedure SaveTarifas;

    procedure ReadClientOptions;
    procedure SaveClientOptions;

    procedure ReadOtherOptions;
    procedure SaveOtherOptions;
  end;

var
  ConfigForm: TConfigForm;

const
  ppSiempre = 0;
  ppNunca = 1;
  ppPreguntar = 2;
  ppDefault = ppSiempre;


function ShowConfigDialog(const TabIndex: Integer = -1): Boolean;
function EscapeNewLines(const S: string): string;
function RestoreNewLines(const S: string): string;
implementation
uses
  Utils, VisualUtils, ServerMain, UCobrarForm, EditTarifaFrm, IniFiles, Labs,
  Printers, ClientObject, Threads, UModulo, PreciosYTarifas, UEditMoneda,
  Users, UAnularTiempoFrm;


{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}

function RestoreNewLines(const S: string): string;
begin
  Result := StringReplace(S, '{$lb$}', sLineBreak, [rfReplaceAll]);
end;

function EscapeNewLines(const S: string): string;
begin
  Result := StringReplace(S, sLineBreak, '{$lb$}', [rfReplaceAll]);
end;

function ShowConfigDialog(const TabIndex: Integer = -1): Boolean;
begin
  with TConfigForm.Create(Application) do
  try
    ReadClientOptions;
    ReadTarifas;
    ReadOtherOptions;
    { TODO: REvisar por que PUTAS esta mierda se cambia sola }
    if TabIndex > -1 then
      SetActivePageIndex(TabIndex)
    else
      SetActivePageIndex(0);
    LocalImpMonChkClick(nil);
    Result := ShowModal = mrOk;
    if Result  then
    begin
      SaveClientOptions;
      SaveTarifas;
      SaveOtherOptions;
    end;
  finally
    Free;
  end;
end;

procedure TConfigForm.PaintBoxPaint(Sender: TObject);
// De nuevo codigo tomado de InnoSetup (c) Jordan Russel http://jrsoftware.org/
// esta vez es el codigo para generar gradientes.

  function BlendRGB(const Color1, Color2: TColor; const Blend: Integer): TColor;
  { Blends Color1 and Color2. Blend must be between 0 and 63; 0 = all Color1,
    63 = all Color2. }
  type
    TColorBytes = array[0..3] of Byte;
  var
    I: Integer;
  begin
    Result := 0;
    for I := 0 to 2 do
      TColorBytes(Result)[I] := Integer(TColorBytes(Color1)[I] +
        ((TColorBytes(Color2)[I] - TColorBytes(Color1)[I]) * Blend) div 63);
  end;

var
  C1, C2: TColor;
  CS: TPoint;
  Z: Integer;
begin
  C1 := ColorToRGB(clBlack);
  C2 := ColorToRGB(Self.Color);
  CS := PaintBox.ClientRect.BottomRight;
  with PaintBox.Canvas do
  begin
    for Z := 0 to 63 do begin
      Brush.Color := BlendRGB(C1, C2, Z);
      FillRect(Rect(MulDiv(CS.X, Z, 63), 0, MulDiv(CS.X, Z+1, 63), CS.Y));
    end;
  end;
end;

procedure TConfigForm.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  TranslateControls(Self);
  for I := 0 to PageControl1.PageCount - 1 do
  begin
      with TreeView.Items.Add(nil, PageControl1.Pages[I].Caption) do
        Data := PageControl1.Pages[I];
  end;
  
  InitFont(Self);
  Caption := LangStr('ConfigFormCaption', Caption) + Format(' - [%s]', [ActiveLab.LabName]);
  TempClientList := TStringList.Create;

  ServerMainForm.ImageList1.GetBitmap(Agregar1.ImageIndex, InsertBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(Editar1.ImageIndex, EditBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(Eliminar1.ImageIndex, DelBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(8, SaveMACBtn.Glyph);
                        
  if (ServerMainForm.CurrentUser = nil) or
    (ServerMainForm.CurrentUser.Id > RootUserId) then
    PassEdit.PasswordChar := '*';
end;

procedure TConfigForm.TreeViewChange(Sender: TObject; Node: TTreeNode);
begin
  PageControl1.ActivePage := TTabSheet(Node.Data);
  Label9.Caption := TTabSheet(Node.Data).Caption;
end;

procedure TConfigForm.TarifaHoraEditKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TConfigForm.Button1Click(Sender: TObject);
var
  Tarifa: TTarifaTiempo;
begin
  Tarifa := TTarifaTiempo.Create(0, 0, '', 0, 0, 0, '');
  if EditTarifa(Tarifa) then
  begin
    with TarifasList.Items.Add do
    begin
      Data := Tarifa;
      Caption := Tarifa.Nombre;
      SubItems.Add(Tarifa.MonedaFullName);
      SubItems.Add(FloatToStr(Tarifa.MontoXHora));
      SubItems.Add(Tarifa.RedondeoStr);
    end;
  end else
    Tarifa.Free;
end;

procedure TConfigForm.Button2Click(Sender: TObject);
var
  Tarifa: TTarifaTiempo;
  S: string;
begin
  if TarifasList.Selected = nil then
    Exit;

  Tarifa := TarifasList.Selected.Data;

  if IsShiftPressed then
  begin
    S := Tarifa.RedondeoStr;
    if InputQuery('Redondeo de tarifa', 'escriba la cadena d redonde de tiempos:', S) then
    begin
      Tarifa.RedondeoStr := S;
      TarifasList.Selected.SubItems[2] := Tarifa.RedondeoStr;
    end;
    Exit;
  end;   

  if EditTarifa(Tarifa) then
  begin
    with TarifasList.Selected do
    begin
      Caption := Tarifa.Nombre;
      SubItems[0] := Format('%s (%s)', [Tarifa.NombreMoneda, Tarifa.SimboloMoneda]);
      SubItems[1] := FloatToStr(Tarifa.MontoXHora);
      SubItems[2] := Tarifa.RedondeoStr;
    end;
  end;
end;

procedure TConfigForm.Button3Click(Sender: TObject);
begin
  if TarifasList.Selected = nil then
    Exit;
  if TarifasList.Items.Count = 1 then
  begin
    ErrorDlg('La última tarifa no puede ser eliminada');
    Exit;
  end;
  with TTarifaTiempo(TarifasList.Selected.Data) do
  begin
    SetLength(FDeletedTarifasId, Length(FDeletedTarifasId) + 1);
    FDeletedTarifasId[Length(FDeletedTarifasId) - 1] := Id;
    Free;
  end;
  TarifasList.Selected.Delete;
end;

procedure TConfigForm.ReadTarifas;
var
  C: Integer;
  Tarifas: TStrings;
  Tarifa: TTarifaTiempo;
  Moneda: TTipoMoneda;
begin
  Tarifas := GetTarifasList;
  for C := 0 to Tarifas.Count - 1 do
  begin
    Tarifa := CloneTarifa(TTarifaTiempo(Tarifas.Objects[C]));
    with TarifasList.Items.Add do
    begin
      Data := Tarifa;
      Caption := Tarifa.Nombre;
      SubItems.Add(Format('%s (%s)', [Tarifa.NombreMoneda, Tarifa.SimboloMoneda]));
      SubItems.Add(FloatToStr(Tarifa.MontoXHora));
      SubItems.Add(Tarifa.RedondeoStr);
    end;
  end;
  Tarifas := GetMonedasList;
  for C := 0 to Tarifas.Count - 1 do
  begin
    Moneda := CloneMoneda(TTipoMoneda(Tarifas.Objects[C]));
    with MonedasList.Items.Add do
    begin
      Data := Moneda;
      Caption := Moneda.Nombre;
      SubItems.Add(Moneda.Simbolo);
    end;
  end;
end;

procedure TConfigForm.SaveTarifas;
var
  C: Integer;
  Tarifa: TTarifaTiempo;
  Moneda: TTipoMoneda;
begin
  // Para que recargue la lista 
  FreeObjectsAndList(PreciosYTarifas.TarifasList);
  FreeObjectsAndList(PreciosYTarifas.MonedaList);
  
  for C := 0 to TarifasList.Items.Count - 1 do
  begin
    Tarifa := TarifasList.Items[C].Data;
    Tarifa.PostChanges;
  end;

  for C := 0 to MonedasList.Items.Count - 1 do
  begin
    Moneda := MonedasList.Items[C].Data;
    Moneda.PostChanges;
  end;

  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    for C := 0 to Length(FDeletedTarifasId) - 1 do
    begin
      Close;
      SQL.Text := Format('DELETE FROM Tarifas WHERE Id = %d', [FDeletedTarifasId[C]]);
      ExecSQL;
    end;
    for C := 0 to Length(FDeletedMonedasId) - 1 do
    begin
      Close;
      SQL.Text := Format('DELETE FROM Monedas WHERE Id = %d', [FDeletedMonedasId[C]]);
      ExecSQL;
    end;
  finally
    Free;
   end;
end;

procedure TConfigForm.TreeViewChanging(Sender: TObject; Node: TTreeNode;
  var AllowChange: Boolean);
begin
  {if Node.Data = ClientsConfigTabSheet then
    AllowChange := QuestionDlg('NoConfigDialogMsg', [GetConfigFileName]) = mrYes;}
end;

procedure TConfigForm.ReadClientOptions;
var
  C: Integer;
begin
  DefStartCounter := ActiveLab.ConfigFile.ReadInteger('Clients', 'StartCounter', 1);
  DefClientCount := ActiveLab.ConfigFile.ReadInteger('Clients', 'ClientCount', 4);
  DefClientPort := ActiveLab.ConfigFile.ReadInteger('Clients', 'Port', 5120);
  HostNameFormatEdit.Text := ActiveLab.ConfigFile.ReadString('Clients', 'HostNameFormat', 'Compu%d');
  DisableSecNamesChk.Checked := ActiveLab.ConfigFile.ReadBool('Clients', 'DisableSecNames', False);
  DisableSecNamesChkClick(nil);
  StartCounterEdit.Text := IntToStr(DefStartCounter);
  ClientCountEdit.Text := IntToStr(DefClientCount);
  ClientPortEdit.Text := IntToStr(DefClientPort);

  ActiveLab.GetAdditionalClientNames(ClientsListBox.Items);
  TempClientList.Assign(ClientsListBox.Items);

  UpdateCtrlsEnabled;

  for C := 0 to ClientsListBox.Items.Count - 1 do
  begin
    ClientsListBox.Items.Objects[C] := TStringList.Create;
    Activelab.ConfigFile.ReadSectionValues(sClientSection + ClientsListBox.Items[C],
      TStrings(ClientsListBox.Items.Objects[C]));
  end;

  LocalImpMonChk.Checked := ServerMainForm.Config.ReadBool('Config', 'ImpMonitorLocal', False);
  RemoteImpMonChk.Checked := not LocalImpMonChk.Checked;
  LocalImpMonChkClick(nil);

    PrintersChkListBox.Items.Assign(Printer.Printers);
    if ServerMainForm.PrintersMonitor <> nil then
      for C := 0 to PrintersChkListBox.Items.Count - 1 do
        PrintersChkListBox.Checked[C] :=
          ServerMainForm.PrintersMonitor.IsPrinterMonitored(PrintersChkListBox.Items[C]);
end;

procedure TConfigForm.SaveClientOptions;
var
  C, I: Integer;
  ValsStrings: TStrings;
begin
  if Pos('%', HostNameFormatEdit.Text) = 0 then
    HostNameFormatEdit.Text := HostNameFormatEdit.Text + '%d';
  ActiveLab.ConfigFile.WriteString('Clients', 'HostNameFormat', HostNameFormatEdit.Text);
  ActiveLab.ConfigFile.WriteInteger('Clients', 'StartCounter', StrToIntDef(StartCounterEdit.Text, DefStartCounter));
  ActiveLab.ConfigFile.WriteInteger('Clients', 'ClientCount', StrToIntDef(ClientCountEdit.Text, DefClientCount));
  ActiveLab.ConfigFile.WriteInteger('Clients', 'Port', StrToIntDef(ClientPortEdit.Text, DefClientPort));
  ActiveLab.ConfigFile.WriteBool('Clients', 'DisableSecNames', DisableSecNamesChk.Checked);

  for C := 0 to TempClientList.Count - 1 do
    ActiveLab.ConfigFile.EraseSection(sClientSection + TempClientList[C]);

  for C := 0 to ClientsListBox.Items.Count - 1 do
  begin
    ActiveLab.ConfigFile.WriteString(sClientSection + ClientsListBox.Items[C],
     'HostName', ClientsListBox.Items[C]);
    ValsStrings := TStrings(ClientsListBox.Items.Objects[C]);
    for I := 0 to ValsStrings.Count - 1 do
      if Trim(ValsStrings.Values[ValsStrings.Names[I]]) <> '' then
        ActiveLab.ConfigFile.WriteString(sClientSection + ClientsListBox.Items[C],
           ValsStrings.Names[I], Trim(ValsStrings.Values[ValsStrings.Names[I]]));
  end;

  ServerMainForm.Config.WriteBool('Config', 'ImpMonitorLocal', LocalImpMonChk.Checked);
  with TStringList.Create do
  try
    for C := 0 to PrintersChkListBox.Count - 1 do
      if PrintersChkListBox.Checked[C] then
        Add(PrintersChkListBox.Items[C]);
    ServerMainForm.Config.WriteString('Config', 'PrintersMonitored', '"' + CommaText + '"');
    ServerMainForm.StartMonitoringPrinters;
  finally
    Free;
  end;
end;

procedure TConfigForm.Agregar1Click(Sender: TObject);
var
  S: string;
  I: Integer;
begin
  if InputQuery('Nuevo cliente', 'Escriba el nombre del nuevo cliente:', S) and
    (Trim(S) <> '') then
  begin
    I := ClientsListBox.Items.IndexOf(S);
    if I >= 0 then
    begin
      ClientsListBox.ItemIndex := I;
    end else
    begin
      ClientsListBox.ItemIndex := ClientsListBox.Items.AddObject(S, TStringList.Create);
    end;
    ClientsListBoxClick(nil);
    UpdateCtrlsEnabled;
  end;
end;

procedure TConfigForm.Eliminar1Click(Sender: TObject);
begin
  if ClientsListBox.ItemIndex < 0 then
    Exit;
  if QuestionDlg('¿Está seguro que desea eliminar %s?',
    [ClientsListBox.Items[ClientsListBox.ItemIndex]]) = mrYes then
  begin
     ClientsListBox.Items.Objects[ClientsListBox.ItemIndex].Free;
     ClientsListBox.Items.Delete(ClientsListBox.ItemIndex);
     UpdateCtrlsEnabled;
  end;
end;       

procedure TConfigForm.UpdateCtrlsEnabled;
begin
  IPAddEdt.Enabled := (ClientsListBox.Items.Count > 0) and
    (ClientsListBox.ItemIndex > -1);
  PortEdt.Enabled := IPAddEdt.Enabled;
  DisComunChk.Enabled := IPAddEdt.Enabled;
  Label1.Enabled := PortEdt.Enabled;
  Label2.Enabled := PortEdt.Enabled;
  if not IPAddEdt.Enabled  then
  begin
    IPAddEdt.Text := '';
    PortEdt.Text := '';
  end;
end;

procedure TConfigForm.ClientsListBoxClick(Sender: TObject);
var
  Port: string;
  DisableCom: string;
begin
  UpdateCtrlsEnabled;
  if ClientsListBox.ItemIndex < 0 then
    Exit;

  IPAddEdt.Text := TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['IPAddress'];
  Port := TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['Port'];
  DisableCom := TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['DisableCommandsToClient'];

  PortUpDown.Position := StrToIntDef(Port, 0);
  PortEdt.Text := Port;

  DisComunChk.Checked := DisableCom = '1';
end;

procedure TConfigForm.IPAddEdtChange(Sender: TObject);
begin
  if ClientsListBox.ItemIndex >= 0 then
    TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['IPAddress']
      := IPAddEdt.Text;
end;

procedure TConfigForm.PortUpDownChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
  if ClientsListBox.ItemIndex >= 0 then
    TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['Port']
      := IntToStr(PortUpDown.Position);
end;

procedure TConfigForm.DisComunChkClick(Sender: TObject);
begin
  if ClientsListBox.ItemIndex >= 0 then
    TStrings(ClientsListBox.Items.Objects[ClientsListBox.ItemIndex]).Values['DisableCommandsToClient']
      := IntToStr(Ord(DisComunChk.Checked));
end;

procedure TConfigForm.FormDestroy(Sender: TObject);
var
  C: Integer;
  Tarifa: TTarifaTiempo;
  Moneda: TTipoMoneda;
begin
  TempClientList.Free;
  for C := 0 to ClientsListBox.Items.Count - 1 do
    ClientsListBox.Items.Objects[C].Free;
  for C := 0 to TarifasList.Items.Count - 1 do
  begin
    Tarifa := TarifasList.Items[C].Data;
    Tarifa.Free;
  end;
  for C := 0 to MonedasList.Items.Count - 1 do
  begin
    Moneda := MonedasList.Items[C].Data;
    Moneda.Free;
  end;
end;

procedure TConfigForm.Editar1Click(Sender: TObject);
var
  S: string;
  I: Integer;
begin
  if ClientsListBox.ItemIndex < 0 then
   Exit;
  S := ClientsListBox.Items[ClientsListBox.ItemIndex];
  if InputQuery('Editar nombre', 'Escriba el nuevo nombre del cliente:', S) and
    (Trim(S) <> '') then
  begin
    I := ClientsListBox.Items.IndexOf(S);
    if I = -1 then
    begin
      ClientsListBox.Items[ClientsListBox.ItemIndex] := S;
    end else
    begin
      ClientsListBox.ItemIndex := I;
    end;
    ClientsListBoxClick(nil);
    UpdateCtrlsEnabled;
  end;
end;

procedure TConfigForm.DisableSecNamesChkClick(Sender: TObject);
begin
  ClientNameFormatLbl.Enabled := not DisableSecNamesChk.Checked;
  ClientCountEdit.Enabled := not DisableSecNamesChk.Checked;
  StartClientCountLbl.Enabled := not DisableSecNamesChk.Checked;
  ClientPortLbl.Enabled := not DisableSecNamesChk.Checked;
  ClientCountLbl.Enabled := not DisableSecNamesChk.Checked;
  HostNameFormatEdit.Enabled := not DisableSecNamesChk.Checked;
  ClientCountEdit.Enabled := not DisableSecNamesChk.Checked;
  StartCounterEdit.Enabled := not DisableSecNamesChk.Checked;
  ClientPortEdit.Enabled := not DisableSecNamesChk.Checked;
end;

procedure TConfigForm.ClientsListBoxDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  X := ClientsListBox.ItemAtPos(Point(X, Y), True);
  Y := ClientsListBox.ItemIndex;
  Accept := (ClientsListBox = Source) and (X > -1) and (Y > -1) and (X <> Y);
end;

procedure TConfigForm.ClientsListBoxDragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin
   X := ClientsListBox.ItemAtPos(Point(X, Y), True);
   ClientsListBox.Items.Move(ClientsListBox.ItemIndex, X);
   ClientsListBox.ItemIndex := X;
end;

procedure TConfigForm.SetActivePageIndex(const Index: Integer);
begin
  PageControl1.ActivePageIndex := Index;
  TreeViewChange(TreeView, TreeView.Items[PageControl1.ActivePageIndex]);
end;

procedure TConfigForm.LocalImpMonChkClick(Sender: TObject);
begin
   Label10.Enabled := LocalImpMonChk.Checked;
   PrintersChkListBox.Enabled := Label10.Enabled;
end;

procedure TConfigForm.ReadOtherOptions;
var
  P: string;
begin
  with ServerMainForm.UIConfig do
  begin
    { TODO : Agregar configuracion para la fuente }
    AnchoUd.Position := ReadInteger('TiketeCaja', 'Ancho', 40);
    with PrintList do
    begin
      P := ReadString('TiketeCaja', 'Impresora', Printer.Printers[Printer.PrinterIndex]);
      Items := Printer.Printers;
      Items.Add('Imprimir a archivo de texto');
      if P <> '' then
        ItemIndex := Items.IndexOf(P)  else
      if Items.Count > 0 then
        ItemIndex := 0;
    end;
    rgPrint.ItemIndex := ReadInteger('TiketeCaja', 'PrintPrompt', ppDefault);
    FactHeaderStr := RestoreNewLines(ReadString('TiketeCaja', 'Header', '***'));
    FactFooterStr := RestoreNewLines(ReadString('TiketeCaja', 'Footer', 'Gracias por preferirnos'));
    FactTabControlChange(FactTabControl);
  end;

  with ServerMainForm.Config do
  begin
    if ReadBool(sDBConfig, 'MySQLEmbedded', True) then
      DataBaseTipeComboBox.ItemIndex := 0
    else
      DataBaseTipeComboBox.ItemIndex := 1;
    DataBaseTipeComboBoxChange(DataBaseTipeComboBox);
    MySQLEmbeddedArgumentsEdt.Lines.CommaText := ReadString(sDBConfig, sMySQLEmbeddedArgs,
       sDefaultMySQLEmbededArgs);

    HostNameEdit.Text := ReadString(sDBConfig, 'MySQLHostName', 'localhost');
    UsuarioEdit.Text := ReadString(sDBConfig, 'MySQLUserName', 'root');
    PassEdit.Text := ReadString(sDBConfig, 'MySQLUserPass', '');
    DBNameEdit.Text := ReadString(sDBConfig, 'MySQLDBName', 'pcot');
  end;

  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.text := 'SELECT KeyValue FROM Opciones WHERE KeyName LIKE :KName';
    ParamByName('KName').AsString := sAnularTiempoOpcionesKName;
    Open;
    MotivosAnularMemo.Lines.CommaText := FieldByName('KeyValue').AsString;
  finally
    Free;
  end;
end;

procedure TConfigForm.SaveOtherOptions;
begin
  with ServerMainForm.UIConfig do
  begin
    { TODO : Agregar configuracion para la fuente }
    WriteInteger('TiketeCaja', 'Ancho', AnchoUd.Position);
    WriteString('TiketeCaja', 'Impresora', PrintList.Text);
    WriteInteger('TiketeCaja', 'PrintPrompt', rgPrint.ItemIndex);
    WriteString('TiketeCaja', 'Header', EscapeNewLines(FactHeaderStr));
    WriteString('TiketeCaja', 'Footer', EscapeNewLines(FactFooterStr));

  end;
  with ServerMainForm.Config do
  begin  
    WriteBool(sDBConfig, 'MySQLEmbedded', DataBaseTipeComboBox.ItemIndex = 0);
    WriteString(sDBConfig, sMySQLEmbeddedArgs, '"' + MySQLEmbeddedArgumentsEdt.Lines.CommaText + '"');
    WriteString(sDBConfig, 'MySQLHostName', HostNameEdit.Text);
    WriteString(sDBConfig, 'MySQLUserName', UsuarioEdit.Text);
    WriteString(sDBConfig, 'MySQLUserPass', PassEdit.Text);
    WriteString(sDBConfig, 'MySQLDBName', DBNameEdit.Text);
  end;

  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.text := 'SELECT KeyName, KeyValue FROM Opciones WHERE KeyName LIKE :KName';
    ParamByName('KName').AsString := sAnularTiempoOpcionesKName;
    Open;
    Edit;
    FieldByName('KeyName').AsString := sAnularTiempoOpcionesKName;
    FieldByName('KeyValue').AsString := MotivosAnularMemo.Lines.CommaText;
    Post;
  finally
    Free;
  end;

end;

procedure TConfigForm.FactTabControlChange(Sender: TObject);
begin
  if FactTabControl.TabIndex = 0 then
    FactTextEdit.Text := FactHeaderStr
  else
    FactTextEdit.Text := FactFooterStr;
end;

procedure TConfigForm.FactTabControlChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
  if FactTabControl.TabIndex = 0 then
    FactHeaderStr := FactTextEdit.Text
  else
    FactFooterStr := FactTextEdit.Text;
end;

procedure TConfigForm.FactTextEditExit(Sender: TObject);
begin
  if FactTabControl.TabIndex = 0 then
    FactHeaderStr := FactTextEdit.Text
  else
   FactFooterStr := FactTextEdit.Text;
end;

procedure TConfigForm.PageControl2Change(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  if (PageControl2.ActivePage = TabSheet3) and (MACListBox.Items.Count = 0) then
  begin
    for C := 0 to ClientList.Count - 1 do
    begin
      Client := TClient(ClientList[C]);
      if (not Client.DisableCommandsToClient) then
        MACListBox.Items.AddOBject(Client.HostName, Client);
    end;
  end;
end;

procedure TConfigForm.MACListBoxClick(Sender: TObject);
begin
  MACAddrEdt.Enabled := MACListBox.ItemIndex >= 0;
  SaveMACBtn.Enabled := MACAddrEdt.Enabled;
  if MACAddrEdt.Enabled then
    MACAddrEdt.Text := TClient(MACListBox.Items.Objects[MACListBox.ItemIndex]).GetMACAddress;
end;

procedure TConfigForm.SaveMACBtnClick(Sender: TObject);
begin
  if MACListBox.ItemIndex >= 0 then
    TClient(MACListBox.Items.Objects[MACListBox.ItemIndex]).UpdateMACAddress(MACAddrEdt.Text);
end;

procedure TConfigForm.MACAddrEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: SaveMACBtn.Click;
    VK_ESCAPE: MACListBoxClick(nil);
  end;
end;

procedure TConfigForm.Button4Click(Sender: TObject);
begin
  InitTiketPrinterFont;
  if SeleccionarFuente(Printer.Canvas.Font) then
    SaveTiketPrinterFont(Printer.Canvas.Font);
end;

procedure TConfigForm.DataBaseTipeComboBoxChange(Sender: TObject);
const
  sMySQLServLabel = 'MySQL Servidor remoto es útil para locales ' +
      'con mas de un punto de venta pero requiere la instalación, configuración ' +
      'y puesta a punto de un servidor MySQL,  esto es recomendado que sea ' +
      'realizado por personal técnico capacitado.';
  sMySQLEmbeddedLabel = 'MySQL incrustado es la opción por defecto ' +
      'y es útil para locales con un solo punto de venta. ' +
      'No requiere mayor esfuerzo para su configuracón.';
begin      
  Notebook.PageIndex := DataBaseTipeComboBox.ItemIndex;
  case Notebook.PageIndex of
    0: DBTypeLabel.Caption := sMySQLEmbeddedLabel ;
    1: DBTypeLabel.Caption := sMySQLServLabel;
  end;

end;

procedure TConfigForm.OkBtnClick(Sender: TObject);
begin
  ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanEditProgramOptions);
  ModalResult := mrOk; 
end;

procedure TConfigForm.Button5Click(Sender: TObject);
var
  Moneda: TTipoMoneda;
  Nombre, Simbolo: string; 
begin
  Nombre := '';
  Simbolo := '';
  if EditMoneda(Nombre, Simbolo) then
  begin
    Moneda := TTipoMoneda.Create(0, Nombre, Simbolo);
    with MonedasList.Items.Add do
    begin
      Data := Moneda;
      Caption := Moneda.Nombre;
      SubItems.Add(Moneda.Simbolo);
    end;
  end;
end;

procedure TConfigForm.Button6Click(Sender: TObject);
var
 Moneda: TTipoMoneda;
 Nombre, Simbolo: string;
begin
  if MonedasList.Selected = nil then
    Exit;
  Moneda := MonedasList.Selected.Data;
  Nombre := Moneda.Nombre;
  Simbolo := Moneda.Simbolo;
  if EditMoneda(Nombre, Simbolo) then
  begin
    Moneda.Nombre := Nombre;
    Moneda.Simbolo := Simbolo;
    with MonedasList.Selected do
    begin
      Caption := Moneda.Nombre;
      SubItems[0] := Moneda.Simbolo;
    end;
  end;
end;

procedure TConfigForm.Button7Click(Sender: TObject);
begin
  if MonedasList.Selected = nil then
    Exit;
  if MonedasList.Items.Count = 1 then
  begin
    ErrorDlg('El último tipo de moneda no puede ser eliminado');
    Exit;
  end;
  with TTipoMoneda(MonedasList.Selected.Data) do
  begin
    SetLength(FDeletedMonedasId, Length(FDeletedMonedasId) + 1);
    FDeletedMonedasId[Length(FDeletedMonedasId) - 1] := Id;
    Free;
  end;
  MonedasList.Selected.Delete;
end;

end.
