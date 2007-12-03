unit VisualUtils;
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
 *  Utilidades para la VCL/CLX     
 *
 *)

{ $Id: VisualUtils.pas,v 1.8 2007/10/18 02:57:38 ranametal Exp $ }

interface

{$I config.inc}

uses
  Windows, Messages, SysUtils, Classes, Controls, Graphics, Forms, IniFiles,
  Menus, ActnList, PNGImage, ActiveX, ComObj, ShlObj, ShellAPI;

const
{$IFDEF PCOT_USE_CLX}
  drYes = Integer(QForms.smbYes);
  drNo = Integer(QForms.smbNo);
{$ELSE}
  mbQuestion = MB_ICONQUESTION or MB_YESNO;
  mbQuestionCancel = MB_ICONQUESTION or MB_YESNOCANCEL;
  mbQuestionDefBtn2 = mbQuestion or MB_DEFBUTTON2;
  mbError = MB_ICONERROR or MB_OK;
  mbWarning = MB_ICONEXCLAMATION or MB_OK;
  mbWarningQuestion = MB_ICONEXCLAMATION or MB_YESNO;
  mbInfo = MB_ICONINFORMATION or MB_OK;
  mbInfoQuestion = MB_ICONINFORMATION or MB_YESNO;
  drYes = mrYes;
  drNo = mrNo;
{$ENDIF}


const
  UntranslatableControlTag = -666;

function InternalQuestionDlg(const Msg: String): Integer;
function QuestionDlg(const Msg: String): Integer; overload;
function QuestionDlg(const Msg: String; Params: array of const): Integer; overload;

function InternalErrorDlg(const Msg: String; RaiseAbort: Boolean = False): Integer;
function ErrorDlg(const Msg: String; RaiseAbort: Boolean = False): Integer; overload;
function ErrorDlg(const Msg: String; Params: array of const; RaiseAbort: Boolean = False): Integer; overload;

function InternalWarningDlg(const Msg: String): Integer;
function WarningDlg(const Msg: String): Integer; overload;
function WarningDlg(const Msg: String; Params: array of const): Integer; overload;

function InternalInfoDlg(const Msg: String): Integer;
function InfoDlg(const Msg: String): Integer; overload;
function InfoDlg(const Msg: String; Params: array of const): Integer; overload;

function GetLangFileFilter(const Strs: Array of String): String;
procedure InitFont(Form: TForm);
function InternalInputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean;
function InputQuery(const ACaption, Prompt: String; ACaptionParams,
  PromptParams: array of const; var S: String;
     const PasswordChar: Char = #0): Boolean; overload;
function InputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean; overload;

function SaveBitmapAsJPEG(Bitmap: TBitmap; const JPEGFileName: string): string; overload;
function SaveBitmapAsJPEG(Bitmap: TBitmap; Stream: TStream): string; overload;

function SaveBitmapAsPNG(Bitmap: TBitmap; const PNGFileName: string): string; overload;
function SaveBitmapAsPNG(Bitmap: TBitmap; Stream: TStream): string; overload


procedure TranslateActionList(ActionList: TActionList);
procedure TranslateMenuItem(MenuItem: TMenuItem);
procedure TranslateTopMenu(Menu: TMenu);
procedure TranslePopupMenu(Menu: TPopupMenu);
procedure TranslateControls(AOwner: TWinControl);

function IsShiftPressed: Boolean;
function SelectDirectory(const Caption: string; var Directory: string): Boolean;
function FileOperation(const From, _To: String; const Operation: UINT; const
  Flags: FILEOP_FLAGS = 0): Boolean;
function SeleccionarFuente(const Fuente: TFont): Boolean;
Function SeleccionarColor(Var AColor: TColor): Boolean;
implementation
uses
  UInputQuery, Utils, Jpeg, Dialogs;


function SeleccionarFuente(const Fuente: TFont): Boolean;
begin
  with TFontDialog.Create(nil) do
  try
    Font.Assign(Fuente);
    Result := Execute;
    if Result then Fuente.Assign(Font);
  finally
    Free;
  end;
end;

Function SeleccionarColor(Var AColor: TColor): Boolean;
Begin
  With TColorDialog.Create(nil) do
  Try
    Color := AColor;
    Result := Execute;
    if Result then AColor := Color;
  Finally
    Free;
  end;
end;

function FileOperation(const From, _To: String; const Operation: UINT; const
  Flags: FILEOP_FLAGS = 0): Boolean;
var
  FileOp: TSHFileOpStruct;
begin
    EnableWindow(Application.Handle, False);
    try
      FillChar(FileOp, SizeOf(TSHFileOpStruct), 0);
      if Screen.ActiveCustomForm <> nil then
        FileOp.Wnd := Screen.ActiveCustomForm.Handle
      else
        FileOp.Wnd := Application.Handle;
      FileOp.fFlags := Flags;
      FileOp.wFunc := Operation;
      FileOp.pFrom := PChar(From+#0);
      FileOp.pTo := PChar(_To+#0);
      Result := (ShellAPI.SHFileOperation(FileOp) = 0) and (not FileOp.fAnyOperationsAborted);
    finally
      EnableWindow(Application.Handle, True);
    end;
end;

function SelectDirCB(Wnd: HWND; uMsg: UINT; lParam, lpData: LPARAM): Integer stdcall;
begin
  if (uMsg = BFFM_INITIALIZED) and (lpData <> 0) then
    SendMessage(Wnd, BFFM_SETSELECTION, Integer(True), lpdata);
  result := 0;
end;

function SelectDirectory(const Caption: string; var Directory: string): Boolean;
const
  BIF_UAHINT = $100;
  BIF_NONEWFOLDERBUTTON = $200;
  BIF_NEWDIALOGSTYLE = $0040;
var
  WindowList: Pointer;
  BrowseInfo: TBrowseInfo;
  Buffer: PChar;
  ItemIDList: PItemIDList;
  ShellMalloc: IMalloc;
  CurFrm: TForm;
begin
  Result := False;
  if not DirectoryExists(Directory) then
    Directory := '';
  FillChar(BrowseInfo, SizeOf(BrowseInfo), 0);
  if (ShGetMalloc(ShellMalloc) = S_OK) and (ShellMalloc <> nil) then
  begin
    Buffer := ShellMalloc.Alloc(MAX_PATH);
    try
      with BrowseInfo do
      begin
        CurFrm := Screen.ActiveForm;
        if Assigned(CurFrm) then
          hwndOwner := CurFrm.Handle
        else
          hwndOwner := Application.Handle;
        pidlRoot := nil;
        pszDisplayName := Buffer;
        lpszTitle := PChar(Caption);
        ulFlags := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE or BIF_UAHINT;
        if Directory <> '' then
        begin
          lpfn := SelectDirCB;
          lParam := Integer(PChar(Directory));
        end;
      end;
      WindowList := DisableTaskWindows(0);
      try
        ItemIDList := ShBrowseForFolder(BrowseInfo);
      finally
        EnableTaskWindows(WindowList);
      end;
      Result :=  ItemIDList <> nil;
      if Result then
      begin
        ShGetPathFromIDList(ItemIDList, Buffer);
        ShellMalloc.Free(ItemIDList);
        Directory := Buffer;
      end;
    finally
      ShellMalloc.Free(Buffer);
    end;
  end;
end;


function IsShiftPressed: Boolean;
begin
{$IFDEF PCOT_USE_CLX}
  Result := ssShift in Application.KeyState;
{$ELSE}
  Result := (not (GetKeyState(VK_SHIFT) >= 0))
{$ENDIF}
end;

function InternalQuestionDlg(const Msg: String): Integer;
begin
{$IFDEF PCOT_USE_CLX}
  Result := Integer(Application.MessageBox(AddPeriod(Msg),
    LangStr('QuestionDlgCaption'), [smbYes, smbNo]));
{$ELSE}
  Result := Application.MessageBox(PChar(AddPeriod(Msg)),
    PChar(LangStr('QuestionDlgCaption')), mbQuestion);
{$ENDIF}
end;

function QuestionDlg(const Msg: String): Integer; overload;
begin
  Result := InternalQuestionDlg(LangStr(Msg));
end;

function QuestionDlg(const Msg: String; Params: array of const): Integer; overload;
begin
  Result := InternalQuestionDlg(Format(LangStr(Msg), Params));
end;

function InternalErrorDlg(const Msg: String; RaiseAbort: Boolean = False): Integer;
begin
{$IFDEF PCOT_USE_CLX}
  Result := Integer(Application.MessageBox(AddPeriod(Msg),
    LangStr('ErrorDlgCaption'), [smbOK], smsCritical));
{$ELSE}
  Result := Application.MessageBox(PChar(AddPeriod(Msg)),
    PChar(LangStr('ErrorDlgCaption')), mbError);
{$ENDIF}
  if RaiseAbort then
    SysUtils.Abort;
end;

function ErrorDlg(const Msg: String; RaiseAbort: Boolean = False): Integer; overload;
begin
  Result := InternalErrorDlg(LangStr(Msg), RaiseAbort);
end;

function ErrorDlg(const Msg: String; Params: array of const; RaiseAbort: Boolean = False): Integer; overload;
begin
  Result := InternalErrorDlg(Format(LangStr(Msg), Params), RaiseAbort);
end;

function InternalWarningDlg(const Msg: String): Integer;
begin
{$IFDEF PCOT_USE_CLX}
  Result := Integer(Application.MessageBox(AddPeriod(Msg),
    LangStr('WarningDlgCaption'), [smbOK], smsWarning));
{$ELSE}
  Result := Application.MessageBox(PChar(AddPeriod(Msg)),
    PChar(LangStr('WarningDlgCaption')), mbWarning);
{$ENDIF}
end;

function WarningDlg(const Msg: String): Integer; overload;
begin
  Result := InternalWarningDlg(LangStr(Msg));
end;

function WarningDlg(const Msg: String; Params: array of const): Integer; overload;
begin
  Result := InternalWarningDlg(Format(LangStr(Msg), Params));
end;

function InternalInfoDlg(const Msg: String): Integer;
begin
{$IFDEF PCOT_USE_CLX}
  Result := Integer(Application.MessageBox(AddPeriod(Msg),
    LangStr('InformationDlgCaption'), [smbOK]));
{$ELSE}
  Result := Application.MessageBox(PChar(AddPeriod(Msg)),
    PChar(LangStr('InformationDlgCaption')), mbInfo);
{$ENDIF}
end;

function InfoDlg(const Msg: String): Integer; overload;
begin
  Result := InternalInfoDlg(LangStr(Msg));
end;

function InfoDlg(const Msg: String; Params: array of const): Integer; overload;
begin
  Result := InternalInfoDlg(Format(LangStr(Msg), Params));
end;

function GetLangFileFilter(const Strs: Array of String): String;
var
  C: Integer;
begin
  Result := '';
  for C := Low(Strs) to High(Strs) do
  begin
    if Strs[C] = '' then Break;
    Result := Result + LangStr(Strs[C]);
    if AnsiLastChar(Result)^ <> '|' then
      Result := Result + '|';
  end;
  Result :=  Result + LangStr('AllFileFilter');
end;

type
  TAccesControl = class(TControl);
procedure InitFont(Form: TForm);
var
  C: Integer;
begin
  CreateLangIfNil;
  { Thanks to Romain Petges (www.petges.com) for this routine }
  for C := 0 to Form.ControlCount - 1 do
    with TAccesControl(Form.Controls[C]).Font do
    begin
{$IFDEF PCOT_USE_CLX}
      Name := Application.Font.Name;
      Size := Application.Font.Size;
{$ELSE}
      Name := LangIni.ReadString('Fonts', 'DialogFontName', 'MS Shell Dlg');
      Size := LangIni.ReadInteger('Fonts', 'DialogFontSize', 8);
{$ENDIF}
    end;
end;

function InternalInputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean; overload;
begin
  with TInputQueryFrm.Create(Application) do
  try
    Edit1.Text := S;
{$IFNDEF PCOT_USE_CLX}
    Edit1.PasswordChar := PasswordChar;
{$ENDIF}
    Caption := ACaption;
    Label1.Caption := Prompt;
    Result := ShowModal = mrOK;
    if Result then S := Edit1.Text;
  finally
    Free;
  end;
end;

function InputQuery(const ACaption, Prompt: String; ACaptionParams,
  PromptParams: array of const; var S: String;
     const PasswordChar: Char = #0): Boolean; overload;
begin
  Result := InternalInputQuery(LangStrFormat(ACaption, ACaptionParams),
    Format(LangStr(Prompt), PromptParams), S, PasswordChar);
end;

function InputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean; overload;
begin
  Result := InternalInputQuery(LangStr(ACaption), LangStr(Prompt),
    S, PasswordChar);
end;

type
  TControlAccess = class(TControl);

procedure TranslateControls(AOwner: TWinControl);
var
  C: Integer;
  Control: TControl;
  TempStr, DefaultText: string;
begin
  for C := 0 to AOwner.ControlCount - 1 do
  begin
    Control := AOwner.Controls[C];
    if Control.Action = nil then
    begin
      DefaultText := TControlAccess(Control).Caption;
      if DefaultText = '' then
        DefaultText := ' ';
      TempStr := LangStr(Control.Name, DefaultText);
      with TControlAccess(Control) do
        if Tag <> UntranslatableControlTag then
        begin
          Caption := ExtractStr(TempStr, '|');
          if (TempStr <> '') and (Caption <> '') then
            Hint := Caption + '|' + ExtractStr(TempStr, '|');
        end;
    end;
    if Control is TWinControl then
      TranslateControls(TWinControl(Control));
  end;
end;

procedure TranslateMenuItem(MenuItem: TMenuItem);
var
  C: Integer;
  STmp: string;
begin
  if not MenuItem.IsLine and (MenuItem.Action = nil) then
  begin
    sTmp := LangStr(MenuItem.Name, MenuItem.Caption);
    MenuItem.Caption := ExtractStr(sTmp, '|');
    MenuItem.ShortCut := TextToShortCut(ExtractStr(sTmp, '|'));
    MenuItem.Hint := ExtractStr(sTmp, '|');
  end;
  for C := 0 to MenuItem.Count - 1 do
    TranslateMenuItem(MenuItem.Items[C]);
end;

procedure TranslateTopMenu(Menu: TMenu);
var
  C: Integer;
begin
  for C := 0 to Menu.Items.Count - 1 do
    TranslateMenuItem(Menu.Items[C]);
end;

procedure TranslePopupMenu(Menu: TPopupMenu);
begin
  TranslateMenuItem(Menu.Items);
end;

procedure TranslateActionList(ActionList: TActionList);

  procedure AssignActionText(Action: TCustomAction);
  var
    I: Integer;
    Temp, aCaption, aShortCut: String;
  begin
    Temp := LangStr(Action.Name, Action.Caption);
    aCaption := ExtractStr(Temp, '|');
    Action.Caption := aCaption;
    I := AnsiPos('&', aCaption);
    aShortCut := Trim(ExtractStr(Temp, '|'));
    if aShortCut <> '' then
      Action.ShortCut := TextToShortCut(aShortCut);
    if I > 0 then Delete(aCaption, I, 1);
    Action.Hint := aCaption + '|' + ExtractStr(Temp, '|');
  end;

var
  C: Integer;
begin
  for C := 0 to ActionList.ActionCount - 1 do
    AssignActionText(TCustomAction(ActionList.Actions[C]));
end;

function SaveBitmapAsPNG(Bitmap: TBitmap; Stream: TStream): string; overload
var
{$IFDEF PCOT_USE_CLX}
  SaveBitmapFormat: string;
{$ELSE}
  Png: TPNGObject;
{$ENDIF}
begin
  Result := 'png';
{$IFDEF PCOT_USE_CLX}
  SaveBitmapFormat := Bitmap.Format;
  Bitmap.Format := 'PNG';
  Bitmap.SaveToStream(Stream);
  Bitmap.Format := SaveBitmapFormat;
{$ELSE}
  Png := TPNGObject.Create;
  try
    Png.Assign(Bitmap);
    Png.SaveToStream(Stream);
  finally
    Png.Free;
  end;
{$ENDIF}
end;

function SaveBitmapAsPNG(Bitmap: TBitmap; const PNGFileName: string): string;
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(PNGFileName, fmCreate);
  try
    SaveBitmapAsPNG(Bitmap, Stream)
  finally
    Stream.Free;
  end;
end;

function SaveBitmapAsJPEG(Bitmap: TBitmap; Stream: TStream): string; overload;
var
{$IFDEF PCOT_USE_CLX}
  SaveBitmapFormat: string;
{$ELSE}
  Jpeg: TJPEGImage;
{$ENDIF}
begin
  Result := 'jpg';
{$IFDEF PCOT_USE_CLX}
  SaveBitmapFormat := Bitmap.Format;
  Bitmap.Format := 'JPG';
  try
    Bitmap.SaveToStream(Stream);
  except
    Bitmap.Format := 'PNG';
    Bitmap.SaveToStream(Stream);
    Result := 'png';
  end;
  Bitmap.Format := SaveBitmapFormat;
{$ELSE}
  Jpeg := TJPEGImage.Create;
  try
    Jpeg.CompressionQuality := 100;
    Jpeg.Assign(Bitmap);
    Jpeg.SaveToStream(Stream);
  finally
    Jpeg.Free;
  end;
{$ENDIF}
end;

function SaveBitmapAsJPEG(Bitmap: TBitmap; const JPEGFileName: string): string;
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(JPEGFileName, fmCreate);
  try
    SaveBitmapAsJPEG(Bitmap, Stream)
  finally
    Stream.Free;
  end;
end;

  
end.
