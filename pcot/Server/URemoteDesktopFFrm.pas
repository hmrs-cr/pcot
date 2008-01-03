unit URemoteDesktopFFrm;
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
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ClientObject;

type
  TRemoteDesktopFrm = class(TForm)
    Button1: TButton;
    Button2: TButton;
    GroupBox1: TGroupBox;
    FullScreenChk: TCheckBox;
    ViewOnluChk: TCheckBox;
    PowerOfMonitorChk: TCheckBox;
    LocalInputsDisabledChk: TCheckBox;
    HintLabel: TLabel;
    procedure AssignHint(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure GroupBox1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
  private
  public
    { Public declarations }
  end;

  TPCOTVNCOptions = record
    FullScreen: Boolean;
    ViewOnly: Boolean;
    PowerOfMonitor: Boolean;
    LocalInputsDisabled: Boolean;
    RemoveWallpaper: Boolean;
  end;

const
  DefaultVNCOptions: TPCOTVNCOptions =
    (FullScreen: False; ViewOnly: True; PowerOfMonitor: False;
     LocalInputsDisabled: False; RemoveWallpaper: False);

var
  RemoteDesktopFrm: TRemoteDesktopFrm;

procedure SaveVNCOptions(const Name: string; const Options: TPCOTVNCOptions);
procedure ReadVNCOptions(const Name: string; var Options: TPCOTVNCOptions);
function FindVNCViewerWindow(Client: TClient): HWND;
function GetVNCOptionsDialog(const ACaption: string;
  var Options: TPCOTVNCOptions): Boolean;
procedure StartVNCViewer(Client: TClient; const Options: TPCOTVNCOptions);
implementation
uses
  Utils, IniFiles, ServerMain;

{$R *.dfm}

const
  sVNCViewerClass = 'VNCviewer';
  sVNCOpt = 'VNCOptions\';

procedure SaveVNCOptions(const Name: string; const Options: TPCOTVNCOptions);
begin
  with ServerMainForm.UIConfig do
  begin
    WriteBool(sVNCOpt + Name, 'FullScreen', Options.FullScreen);
    WriteBool(sVNCOpt + Name, 'ViewOnly', Options.ViewOnly);
    WriteBool(sVNCOpt + Name, 'PowerOfMonitor', Options.PowerOfMonitor);
    WriteBool(sVNCOpt + Name, 'LocalInputsDisabled', Options.LocalInputsDisabled);
    WriteBool(sVNCOpt + Name, 'RemoveWallpaper', Options.RemoveWallpaper);
  end;
end;

procedure ReadVNCOptions(const Name: string; var Options: TPCOTVNCOptions);
begin
  with ServerMainForm.UIConfig do
  begin
    Options.FullScreen := ReadBool(sVNCOpt + Name, 'FullScreen', Options.FullScreen);
    Options.ViewOnly := ReadBool(sVNCOpt + Name, 'ViewOnly', Options.ViewOnly);
    Options.PowerOfMonitor := ReadBool(sVNCOpt + Name, 'PowerOfMonitor', Options.PowerOfMonitor);
    Options.LocalInputsDisabled := ReadBool(sVNCOpt + Name, 'LocalInputsDisabled', Options.LocalInputsDisabled);
    Options.RemoveWallpaper := ReadBool(sVNCOpt + Name, 'RemoveWallpaper', Options.RemoveWallpaper);
  end;
end;

function GetVNCOptionsDialog(const ACaption: string;
  var Options: TPCOTVNCOptions): Boolean;
begin
  with TRemoteDesktopFrm.Create(nil) do
  try
    Caption := ACaption;
    FullScreenChk.Checked := Options.FullScreen;
    ViewOnluChk.Checked := Options.ViewOnly;
    PowerOfMonitorChk.Checked := Options.PowerOfMonitor;
    LocalInputsDisabledChk.Checked := Options.LocalInputsDisabled;
    //NoWallpaperChk.Checked := Options.RemoveWallpaper;
    Result := ShowModal = mrOk;
    if Result then
    begin
      Options.FullScreen := FullScreenChk.Checked;
      Options.ViewOnly := ViewOnluChk.Checked;
      Options.PowerOfMonitor := PowerOfMonitorChk.Checked;
      Options.LocalInputsDisabled := LocalInputsDisabledChk.Checked;
      //Options.RemoveWallpaper := NoWallpaperChk.Checked;
    end;
  finally
    Free;
  end;
end;

procedure StartVNCViewer(Client: TClient; const Options: TPCOTVNCOptions);
const
  sVNCViewerDefaultOptions =
  '[connection]' + sLineBreak +
  'host=hostname' + sLineBreak +
  'port=5900' + sLineBreak +
  'password=5302e2706819e393' + sLineBreak +
  '[options]' + sLineBreak +
  'use_encoding_0=1' + sLineBreak +
  'use_encoding_1=1' + sLineBreak +
  'use_encoding_2=1' + sLineBreak +
  'use_encoding_3=0' + sLineBreak +
  'use_encoding_4=1' + sLineBreak +
  'use_encoding_5=1' + sLineBreak +
  'use_encoding_6=1' + sLineBreak +
  'use_encoding_7=1' + sLineBreak +
  'use_encoding_8=1' + sLineBreak +
  'preferred_encoding=5' + sLineBreak +
  'restricted=0' + sLineBreak +
  'viewonly=0' + sLineBreak +
  'fullscreen=0' + sLineBreak +
  '8bit=0' + sLineBreak +
  'shared=1' + sLineBreak +
  'swapmouse=0' + sLineBreak +
  'belldeiconify=0' + sLineBreak +
  'emulate3=1' + sLineBreak +
  'emulate3timeout=100' + sLineBreak +
  'emulate3fuzz=4' + sLineBreak +
  'disableclipboard=0' + sLineBreak +
  'localcursor=1' + sLineBreak +
  'fitwindow=1' + sLineBreak +
  'scale_den=28' + sLineBreak +
  'scale_num=25' + sLineBreak +
  'cursorshape=1' + sLineBreak +
  'noremotecursor=0' + sLineBreak +
  'compresslevel=-1' + sLineBreak +
  'quality=6';

  VNCOptionNames = 'BlankScreen,LocalInputsDisabled';

var
  TempVNCConfig: string;
  DefaultSettings, RealSettings: TStrings;
  C: Integer;
  VNCOptionValues: array[0..1] of Integer;
begin
  DefaultSettings := nil;
  RealSettings := TStringList.Create;
  try
    RealSettings.Text := sVNCViewerDefaultOptions;

    TempVNCConfig := GetWorkPath + 'default.vnc';
    if FileExists(TempVNCConfig) then
    begin
      DefaultSettings := TStringList.Create;
      try
         DefaultSettings.LoadFromFile(TempVNCConfig);
      except
        { nada }
      end;
      for C := 0 to DefaultSettings.Count - 1 do
        RealSettings.Values[DefaultSettings.Names[C]] :=
          DefaultSettings.Values[DefaultSettings.Names[C]];
    end;

    RealSettings.Values['host'] := Client.HostName;
    RealSettings.Values['fullscreen'] := IntToStr(Ord(Options.FullScreen));
    RealSettings.Values['viewonly'] := IntToStr(Ord(Options.ViewOnly));
    TempVNCConfig := GetWorkPath + 'tempvncconfig.pcotvcn';
    RealSettings.SaveToFile(TempVNCConfig);
  finally
    DefaultSettings.Free;
    RealSettings.Free;
  end;

  if Client.Status <> csUnknow then
  begin
    VNCOptionValues[0] := Ord(Options.PowerOfMonitor);
    VNCOptionValues[1] := Ord(Options.LocalInputsDisabled);
    //VNCOptionValues[2] := Ord(Options.RemoveWallpaper);

    Client.SilentCommandError := True;
    try Client.SetVNCOptions(VNCOptionNames, VNCOptionValues); except end;
    if Client.UseThreadCommand then
      Client.WaitForThread;
  end;

  Client.VNCViewerProcessHandle := ExecAndWait(Format('"%s" -notoolbar -config "%s"',
      [ExtractFilePath(ParamStr(0)) + 'vncviewer.exe', TempVNCConfig]),
         SW_NORMAL, ServerMainForm.GetBasePanelRect, False);
end;

function FindVNCViewerWindow(Client: TClient): HWND;
begin
  Result := FindWindow(sVNCViewerClass, PChar(Client.HostName));
end;

procedure TRemoteDesktopFrm.AssignHint(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  HintLabel.Caption := TCheckBox(Sender).Hint;
end;

procedure TRemoteDesktopFrm.GroupBox1MouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  HintLabel.Caption := '';
end;

end.
