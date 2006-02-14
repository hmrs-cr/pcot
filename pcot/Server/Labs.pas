unit Labs;

interface

{$I config.inc}

uses
  Classes, SysUtils, Controls, IniFiles,
{$IFDEF PCOT_USE_CLX}
  QComCtrls,
{$ELSE}
  ComCtrls
{$ENDIF} ;

type
  TPCOTListView = {$IFDEF PCOT_USE_CLX}TIconView{$ELSE}TListView{$ENDIF};

type
  TLab = class(TObject)
  private
    FListView: TPCOTListView;
    FConfigFile: TIniFile;
    FMustGetStatus: Boolean;
    FLabName: string;
  public
    property ListView: TPCOTListView read FListView;
    property LabName: string read FLabName;
    property ConfigFile: TIniFile read FConfigFile;
    constructor Create(const ConfigFileName: string);
    destructor Destroy; override;
    procedure GetAllMachinesStatus;
    procedure SetActive;
  end;

var
  LabList: TList = nil;
  ActiveLab: TLab;

function FindLab(const LabName: string): TLab;
procedure CreateLabs;
implementation
uses
  ServerMain, Utils, Threads, ClientObject,
{$IFDEF MSWINDOWS}
   ShellAPI, ShlObj
{$ENDIF} ;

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
  WorkPath := GetWorkPath + 'Labs' + PathDelim;
  aResult := FindFirst(WorkPath + '*', faDirectory, SR);
  try
    while aResult = 0 do
    begin
      if (SR.Name <> '.') and (SR.Name <> '..') and DirectoryExists(WorkPath + SR.Name) then
        TLab.Create(IncludeTrailingPathDelimiter(WorkPath + SR.Name) + 'config.ini');
      aResult := FindNext(SR);
    end;
    if (LabList = nil) or (LabList.Count = 0) then
      TLab.Create(GetConfigFileName);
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

  FListView.Parent := ServerMainForm.IconViewTabControl;
  FListView.Align := alClient;
  FListView.DragMode := dmAutomatic;
  FListView.PopupMenu := ServerMainForm.ListViewPopupMenu;
{$IFDEF PCOT_USE_CLX}
  FListView.Images := ServerMainForm.SysImageList;
  FListView.Spacing := 16;
{$ELSE}
  FListView.LargeImages := ServerMainForm.SysImageList;
  FListView.SmallImages := ServerMainForm.SysImageList;
  FListView.StateImages := ServerMainForm.SysImageList;
  FListView.ReadOnly := True;
  FListView.SortType := stData;
  FListView.OnCompare := ServerMainForm.ListViewCompare;
  FListView.OnInfoTip := ServerMainForm.ListViewInfoTip;
  FListView.OnCustomDrawItem := ServerMainForm.ListViewCustomDrawItem;
{$ENDIF}
  FListView.OnSelectItem := ServerMainForm.ListViewSelectItem;
  FListView.OnDragOver := ServerMainForm.ListViewDragOver;
  FListView.OnDragDrop := ServerMainForm.ListViewDragDrop;
{$IFNDEF PCOT_USE_CLX}
  // Check this ********
  FListView.OnDblClick := ServerMainForm.ListViewDblClick;
{$ENDIF}
  FLabName := FConfigFile.ReadString('Options', 'LabName',
     ExtractFileName(ExtractFileDir(ConfigFileName)));
  ServerMainForm.IconViewTabControl.Tabs.AddObject(FLabName, Self);
  FListView.Items.Clear;
end;

destructor TLab.Destroy;
{var
  FCountDownList: string;
  C: Integer;}
begin
  FConfigFile.Free;
  LabList.Remove(Self);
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
var
  StartCounter, ClientCount: Integer;
  C: Integer;
begin
  StartCounter := FConfigFile.ReadInteger('Clients', 'StartCounter', 1);
  ClientCount := FConfigFile.ReadInteger('Clients', 'ClientCount', 4);
  for C := StartCounter to ClientCount do
    with TAddClientThread.CreateClient(Self, C) do
    begin
{$IFDEF PCOT_USE_CLX}
      ClientImageIndex := 0;
{$ELSE}
      SHGetSpecialFolderLocation(0, CSIDL_DRIVES, MyComputer);
      ClientImageIndex := GetShellImage(MyComputer, True, False);
{$ENDIF}
      Resume;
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
{$IFNDEF PCOT_USE_CLX}
  ListView.Arrange(arAlignTop);
  ListView.CustomSort(nil, 0);
{$ENDIF}
end;

initialization
finalization
  while LabList <> nil do
    TLab(LabList[0]).Free;
end.
