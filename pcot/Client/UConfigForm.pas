unit UConfigForm;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2006  Hector Mauricio Rodríguez Segura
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
 *   Interfase gráfica para la configuración del cliente.
 *   Actualmente solo se usa para Windows.
 *)

{ $Id: UConfigForm.pas,v 1.10 2007/12/22 22:17:33 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, Messages,
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
  SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, StdCtrls,
{$ELSE}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms,
  QDialogs, QComCtrls, QExtCtrls, QStdCtrls,
{$ENDIF}
  Types, CheckLst;

type
  TConfigForm = class(TForm)
    TreeView: TTreeView;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    PaintBox: TPaintBox;
    Label9: TLabel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    ServerHostEdit: TEdit;
    ServerPortEdit: TEdit;
    Label2: TLabel;
    TabSheet2: TTabSheet;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ClaveActualEdit: TEdit;
    NuevaClaveEdit: TEdit;
    ConfirNuevaClaveEdit: TEdit;
    GroupBox2: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    ClaveActualBlqEdit: TEdit;
    NuevaClaveBlqEdit: TEdit;
    ConfirNuevaClaveBlqEdit: TEdit;
    PrintersChkListBox: TCheckListBox;
    Label10: TLabel;
    PrintMonitorTabSheet: TTabSheet;
    MAllPrnBtn: TButton;
    MNotPrnBtn: TButton;
    TabSheet3: TTabSheet;
    StartChatChk: TCheckBox;
    NoHaltChk: TCheckBox;
    Button1: TButton;
    Label11: TLabel;
    Edit1: TEdit;
    RetryTimeOutUpDown: TUpDown;
    procedure PaintBoxPaint(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TreeViewChange(Sender: TObject; Node: TTreeNode);
    procedure TarifaHoraEditKeyPress(Sender: TObject; var Key: Char);
    procedure AceptarBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure MAllPrnBtnClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    FNewAdminPass: string;
    FNewBlqPass: string;
  public
    { Public declarations }
  end;

var
  ConfigForm: TConfigForm;


{

Agregar a UMain.pas linea 1453 debajo de MD5AdminPass:

function TClientMainForm.MD5BloqPass: string;
begin
  Result := Config.ReadString('Misc', 'PwdBlqMD5', sDefualtPassword);
end;

Cambiar en Umain.pas linea 1317 en evento PasswordEdtKeyDown:
M6AdminPass por MD5BloqPass

}

function ConfigureDialog: Boolean;
implementation

{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}

uses
  Utils, VisualUtils, ULockScreenFrm, PrintMonitor, Printers, Commands, IdException,
  IdStack;

function ConfigureDialog: Boolean;
var
  DefaultServPort: Integer;
  C: Integer;
begin
  Result := False;
  if ConfigForm <> nil then
  begin
    ConfigForm.BringToFront;
    Exit;
  end;
  ConfigForm := TConfigForm.Create(Application);
  try
    ConfigForm.ServerHostEdit.Text := LockScreenFrm.Config.ReadString('Server', 'Host', '192.168.0.1');
    DefaultServPort := LockScreenFrm.Config.ReadInteger('Server', 'Port', 5121);
    ConfigForm.ServerPortEdit.Text := IntToStr(DefaultServPort);
    Result := ConfigForm.ShowModal = mrOK;
    if Result then
    begin
      LockScreenFrm.Config.WriteString('Server', 'Host', ConfigForm.ServerHostEdit.Text);
      LockScreenFrm.Config.WriteInteger('Server', 'Port',
        StrToIntDef(ConfigForm.ServerPortEdit.Text, DefaultServPort));
      with TStringList.Create do
      try
        for C := 0 to ConfigForm.PrintersChkListBox.Count - 1 do
          if ConfigForm.PrintersChkListBox.Checked[C] then
            Add(ConfigForm.PrintersChkListBox.Items[C]);
        LockScreenFrm.Config.WriteString('Misc', 'PrintersMonitored', '"' + CommaText + '"');
        LockScreenFrm.StartMonitoringPrinters;
      finally
        Free;
      end;
    end;
  finally
    FreeAndNil(ConfigForm);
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
  for I := 0 to PageControl1.PageCount - 1 do
  begin
      with TreeView.Items.Add(nil, PageControl1.Pages[I].Caption) do
        Data := PageControl1.Pages[I];
  end;
  PageControl1.ActivePageIndex := 0;
  TreeViewChange(TreeView, TreeView.Items[PageControl1.ActivePageIndex]);

  PrintersChkListBox.Items.Assign(Printer.Printers);
  if LockScreenFrm.PrintersMonitor <> nil then
    for I := 0 to PrintersChkListBox.Items.Count - 1 do
      PrintersChkListBox.Checked[I] :=
      LockScreenFrm.PrintersMonitor.IsPrinterMonitored(PrintersChkListBox.Items[I]);
  NoHaltChk.Checked := LockScreenFrm.Config.ReadBool('Misc', 'BlockManualHalt', True);
  StartChatChk.Checked := LockScreenFrm.Config.ReadBool('Misc', 'UserCanStartChat', True);
  RetryTimeOutUpDown.Position := LockScreenFrm.Config.ReadInteger('Misc', 'GetStatusRetryTimeOut', 4);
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

procedure TConfigForm.AceptarBtnClick(Sender: TObject);

  function CheckPasswords(PassEdit, NewPassEdit, ConfirmNewPassEdit: TEdit;
    const Pass: string): string;
  begin
    if (NewPassEdit.Text <> '') and (ConfirmNewPassEdit.Text <> '') and
      (PassEdit.Text <> '') then
    begin
      if NewPassEdit.Text <> ConfirmNewPassEdit.Text then
      begin
        ErrorDlg('Las claves escritas no coinciden. Escriba y confirme la clave de nuevo.');
        NewPassEdit.Show;
        NewPassEdit.SetFocus;
        SysUtils.Abort;
      end else
      if MD5OfString(PassEdit.Text) <> Pass then
      begin
        ErrorDlg('InvalidPassword');
        PassEdit.Show;
        PassEdit.SetFocus;
        SysUtils.Abort;
      end else
        Result := MD5OfString(NewPassEdit.Text);
    end;
  end;

begin
  FNewAdminPass := CheckPasswords(ClaveActualEdit, NuevaClaveEdit, ConfirNuevaClaveEdit,
       LockScreenFrm.MD5AdminPass);
  FNewBlqPass := CheckPasswords(ClaveActualBlqEdit, NuevaClaveBlqEdit, ConfirNuevaClaveBlqEdit,
    LockScreenFrm.MD5BloqPass);
  ModalResult := mrOk;
end;

procedure TConfigForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if ModalResult = mrOk then
  begin
    if FNewAdminPass <> '' then
      LockScreenFrm.Config.WriteString('Misc','PwdMD5', FNewAdminPass);
    if FNewBlqPass <> '' then
      LockScreenFrm.Config.WriteString('Misc','PwdBlqMD5', FNewBlqPass);
    LockScreenFrm.Config.WriteBool('Misc', 'BlockManualHalt', NoHaltChk.Checked);
    LockScreenFrm.Config.WriteBool('Misc', 'UserCanStartChat', StartChatChk.Checked);
    LockScreenFrm.Config.WriteInteger('Misc', 'GetStatusRetryTimeOut', RetryTimeOutUpDown.Position);
  end;
end;

procedure TConfigForm.MAllPrnBtnClick(Sender: TObject);
var
  C: Integer;
begin
  for C := 0 to PrintersChkListBox.Items.Count - 1 do
    PrintersChkListBox.Checked[C] := Sender =  MAllPrnBtn;
end;

procedure TConfigForm.Button1Click(Sender: TObject);
var
  Res: string;
begin
  try
    Application.ProcessMessages;
    Screen.Cursor := crHourGlass;
    try
      Res := LockScreenFrm.InternalExecCommand(ServerHostEdit.Text, StrToInt(ServerPortEdit.Text),
        cmdTestConnection + GStack.HostName);
    finally
      Screen.Cursor := crDefault;
    end;

    if IsCommand(Res, cmdTestConnectionOK) then
    begin
      InfoDlg(GetCommandParams(cmdTestConnectionOK, Res));
      Exit;
    end;

    if Res = '' then
     Res := LockScreenFrm.LastRexecError;
    if Res = '' then
      Res := Format('Ocurrió un error al comunicarse con %s:%s',
        [ServerHostEdit.Text, ServerPortEdit.Text]);
    ErrorDlg(Res);
  except
    on E: EIdException do
      ErrorDlg('Ocurrió un error al comunicarse con %s:%s el error fue:%s%s',
        [ServerHostEdit.Text, ServerPortEdit.Text, sLineBreak + sLineBreak,
          E.Message]);
    else
      raise
  end;
end;

end.
