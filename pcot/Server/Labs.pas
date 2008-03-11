unit Labs;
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

{ $Id: Labs.pas,v 1.14 2007/10/25 19:28:34 ranametal Exp $ }

interface

{$I config.inc}

uses
  Classes, SysUtils, Controls, IniFiles,
{$IFDEF PCOT_USE_CLX}
  QMenus, QComCtrls,
{$ELSE}
  Menus, ComCtrls
{$ENDIF} ;

type
  TPCOTListView = {$IFDEF PCOT_USE_CLX}TIconView{$ELSE}TListView{$ENDIF};

type
  TLab = class(TObject)
  private
    FListView: TPCOTListView;
    FConfigFile: TIniFile;
    FMustGetStatus: Boolean;
    FLastCoborIndex: Integer;
    FLabName: string;
    FLabViewMenuItem: TMenuItem;
    procedure SetLabName(const Value: string);
  public
    property ListView: TPCOTListView read FListView;
    property LabName: string read FLabName write SetLabName;
    property ConfigFile: TIniFile read FConfigFile;
    property LastCoborIndex: Integer read FLastCoborIndex write FLastCoborIndex;
    procedure GetAdditionalClientNames(Strings: TStrings);
    constructor Create(const ConfigFileName: string);
    destructor Destroy; override;
    procedure GetAllMachinesStatus;
    procedure SetActive;
  end;

var
  LabList: TList = nil;
  ActiveLab: TLab;

const
  sLabNameDefault = 'Default';

  sClientSection = 'Client:';
  sLabConfigFileName = 'config.ini';
  sTabOrderFileName = 'taborder';
  ClientSectionLen = Length(sClientSection);


function FindLab(const LabName: string): TLab;
function GetLabsPAth: string;
procedure CreateLabs;
implementation
uses
  ServerMain, Utils, Threads, ClientObject,
{$IFDEF MSWINDOWS}
   ShellAPI, ShlObj
{$ENDIF} ;


function GetLabsPath: string;
begin
  Result := GetWorkPath + 'Labs' + PathDelim;
end;

var
  gLabViewSeparatorMenuItem: TMenuItem = nil;

function FindLab(const LabName: string): TLab;
var
  C: Integer;
begin
  for C := 0 to LabList.Count - 1 do
  begin
    Result := TLab(LabList[C]);
    if SameText(LabName, Result.LabName) then
      Exit;
  end;
  Result := nil;
end;

procedure CreateLabs;
var
  SR: TSearchRec;
  aResult: Integer;
  WorkPath: string;
begin
  WorkPath := GetLabsPath;
  aResult := FindFirst(WorkPath + '*', faDirectory, SR);
  try
{$IFNDEF PCOT_LIMITED}
    if ServerMainForm.Config.ReadBool('GUI', 'AllowMultyLabs', True) then
    begin
      while aResult = 0 do
      begin
        if (SR.Name <> '.') and (SR.Name <> '..') and DirectoryExists(WorkPath + SR.Name) then
          TLab.Create(IncludeTrailingPathDelimiter(WorkPath + SR.Name) + sLabConfigFileName);
        aResult := FindNext(SR);
      end;
    end;
{$ENDIF}    
    if (LabList = nil) or (LabList.Count = 0) then
      with TLab.Create(GetConfigFileName) do
      begin
        FreeAndNil(FLabViewMenuItem);
        FreeAndNil(gLabViewSeparatorMenuItem);
        LabName := sLabNameDefault;
      end;
  finally
    FindClose(SR);
  end;
end;

{ TLab }

constructor TLab.Create(const ConfigFileName: string);
begin
  if LabList = nil then
    LabList := TList.Create;
  LabList.Add(Self);

  FMustGetStatus := True;
  FConfigFile := TIniFile.Create(ConfigFileName);
  FListView := TPCOTListView.Create(ServerMainForm);
  FListView.Visible := False;
  FListView.MultiSelect := True;

  FListView.Parent := ServerMainForm.IconViewTabControl;
  FListView.Align := alClient;
  //FListView.OwnerDraw := True;
  FListView.DragMode := dmAutomatic;
  FListView.PopupMenu := ServerMainForm.ListViewPopupMenu;
  FListView.LargeImages := ServerMainForm.ListViewImageList;
  FListView.SmallImages := ServerMainForm.ListViewImageList;
  FListView.StateImages := nil;//ServerMainForm.ListViewImageList;
  FListView.ReadOnly := True;
  FListView.SortType := stData;
  FListView.OnCompare := ServerMainForm.ListViewCompare;
  FListView.OnInfoTip := ServerMainForm.ListViewInfoTip;
  FListView.OnCustomDrawItem := ServerMainForm.ListViewCustomDrawItem;
  FListView.HideSelection := False;
  FListView.OnSelectItem := ServerMainForm.ListViewSelectItem;
  FListView.OnDragOver := ServerMainForm.ListViewDragOver;
  FListView.OnDragDrop := ServerMainForm.ListViewDragDrop;
  FListView.OnGetImageIndex := ServerMainForm.ListViewGetImageIndex;
  // Check this ********
  FListView.OnDblClick := ServerMainForm.ListViewDblClick;
  FListView.OnClick := ServerMainForm.ListViewClick;
  FListView.OnKeyDown := ServerMainForm.ListViewKeyDown;

  FLabName := FConfigFile.ReadString('Options', 'LabName',
     ExtractFileName(ExtractFileDir(ConfigFileName)));
  ServerMainForm.IconViewTabControl.Tabs.AddObject(FLabName, Self);
  FListView.Items.Clear;

  if gLabViewSeparatorMenuItem = nil then
  begin
    gLabViewSeparatorMenuItem := TMenuItem.Create(ServerMainForm);
    gLabViewSeparatorMenuItem.Caption := '-';
    ServerMainForm.ShowMenu.Add(gLabViewSeparatorMenuItem);
  end;

  FLabViewMenuItem := TMenuItem.Create(ServerMainForm);
  FLabViewMenuItem.Caption := FLabName;
  FLabViewMenuItem.RadioItem := True;
  FLabViewMenuItem.Tag := Integer(Self);
  FLabViewMenuItem.OnClick := ServerMainForm.ViewLabMenuItemClick;
  ServerMainForm.ShowMenu.Add(FLabViewMenuItem);
end;

destructor TLab.Destroy;
{var
  FCountDownList: string;
  C: Integer;}
begin
  FConfigFile.Free;
  LabList.Remove(Self);

  FLabViewMenuItem.Free;
  FListView.Free;
  if ServerMainForm <> nil then
    ServerMainForm.IconViewTabControl.Tabs.Delete(ServerMainForm.IconViewTabControl.Tabs.IndexOf(LabName));
  
{******}
 { FCountDownList := '';
  for C := 0 to ListView.Items.Count - 1 do
    with TClient(ListView.Items[C].Data) do
      if Status = csCountDown then
        FCountDownList := FCountDownList + HostName + ';';}
{******}
  if LabList.Count = 0 then
    FreeAndNil(LabList);
end;

procedure TLab.GetAdditionalClientNames(Strings: TStrings);
var
  C: Integer;
begin
  Strings.BeginUpdate;
  try
    Strings.Clear;
    FConfigFile.ReadSections(Strings);
    C := 0;
    while C < Strings.Count do
    begin
      if Pos(sClientSection, Strings[C]) = 1 then
      begin
        Strings[C] := Copy(Strings[C], ClientSectionLen + 1, MAXINT);
        Inc(C);
      end else
        Strings.Delete(C);
    end;
  finally
    Strings.EndUpdate;
  end;
end;

procedure TLab.GetAllMachinesStatus;


{$IFNDEF PCOT_USE_CLX}
  function GetShellImage(PIDL: PItemIDList; Large, Open: Boolean): Integer;
  var
    FileInfo: TSHFileInfo;
    Flags: Integer;
  begin
    Flags := SHGFI_PIDL or SHGFI_SYSICONINDEX;
    if Open then Flags := Flags or SHGFI_OPENICON;
    if Large then Flags := Flags or SHGFI_LARGEICON
    else Flags := Flags or SHGFI_SMALLICON;
    SHGetFileInfo(PChar(PIDL),
                  0,
                  FileInfo,
                  SizeOf(FileInfo),
                  Flags);
    Result := FileInfo.iIcon;
  end;
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
var
  MyComputer: PItemIDList;
{$ENDIF}
{$IFDEF PCOT_LIMITED}
const
  MaxClients = 3;
  MaxClientsInd = 1;
var
  MaxCount: Integer;
{$ENDIF}
var
  StartCounter, ClientCount: Integer;
  C: Integer;
  AddClientsList: TStringList;
begin
  ClientCount := 0;

{$IF Declared(MaxCount) }
  MaxCount := 0;
{$IFEND}

  if not FConfigFile.ReadBool('Clients', 'DisableSecNames', False) then
  begin
    StartCounter := FConfigFile.ReadInteger('Clients', 'StartCounter', 1);
    ClientCount := FConfigFile.ReadInteger('Clients', 'ClientCount', 4);
    for C := StartCounter to ClientCount do
    begin
      with TAddClientThread.CreateClient(Self, C) do
      begin
        SHGetSpecialFolderLocation(0, CSIDL_DRIVES, MyComputer);
        ClientImageIndex := GetShellImage(MyComputer, True, False);
        Resume;
      end;
{$IF Declared(MaxCount) }
      Inc(MaxCount);
      if MaxCount >= MaxClients then
        Break;
{$IFEND}
    end;
  end;

{$IF Declared(MaxCount) }
  MaxCount := 0;
{$IFEND}

  AddClientsList := TStringList.Create;
  try
    GetAdditionalClientNames(AddClientsList);
    for C := 0 to AddClientsList.Count - 1 do
    begin
      with TAddClientThread.CreateClient(Self, AddClientsList[C], C + ClientCount + 1) do
      begin
        SHGetSpecialFolderLocation(0, CSIDL_DRIVES, MyComputer);
        ClientImageIndex := GetShellImage(MyComputer, True, False);
        Resume;
      end;
{$IF Declared(MaxCount) }
      Inc(MaxCount);
      if MaxCount >= MaxClientsInd then
        Break;
{$IFEND}
    end;
  finally
    AddClientsList.Free;
  end;

  FMustGetStatus := False;
end;

procedure TLab.SetActive;
var
  C: Integer;
begin
  for C := 0 to LabList.Count - 1 do
  with TLab(LabList[C]) do
    ListView.Visible := False;
  ListView.Visible := True;
  if FMustGetStatus then
  begin
    GetAllMachinesStatus;
    FMustGetStatus := False;
  end;
  if FLabViewMenuItem <> nil then
    FLabViewMenuItem.Checked := True;
{$IFNDEF PCOT_USE_CLX}
  ListView.Arrange(arAlignTop);
  ListView.CustomSort(nil, 0);
{$ENDIF}
end;

procedure TLab.SetLabName(const Value: string);
var
  I: Integer;
begin
  if Value <> FLabName then
  begin
    I := ServerMainForm.IconViewTabControl.Tabs.IndexOf(FLabName);
    if I <> -1 then
      ServerMainForm.IconViewTabControl.Tabs[I] := Value;
    if FLabViewMenuItem <> nil then
      FLabViewMenuItem.Caption := Value;  
    FLabName := Value;
  end;
end;

initialization
finalization
end.
