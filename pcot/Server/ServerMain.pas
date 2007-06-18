unit ServerMain;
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
 *
 *  Ventana principal. Contiene la mayor parte del cuerpo del programa.
 *
 *)

{ $Id: ServerMain.pas,v 1.40 2007/02/21 20:48:41 ranametal Exp $ }

interface

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  Windows, Messages,
{$ENDIF}
{$IFDEF PCOT_USE_CLX}
  SysUtils, Variants, Classes, QGraphics, QControls, QForms, QDialogs,
  QComCtrls, QExtCtrls, QMenus, QImgList, QStdCtrls, QGrids, QDBGrids,
  QHMDBGrid, QActnList, QHMDatePicker, QClipbrd, QStyle, QTypes, Qt,
{$ELSE}
  SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, ComCtrls,
  ExtCtrls, ToolWin, Menus, ImgList, StdCtrls, ExtDlgs, Grids, DBGrids,
  HMDBGrid, ActnList, HMDatePicker,
{$ENDIF}
  DB, IniFiles, IdBaseComponent, IdComponent, IdTCPServer, IdRemoteCMDServer,
  IdRexecServer, IdContext, IdTCPClient, SyncObjs, IdAntiFreezeBase,
  IdAntiFreeze, ClientObject, Types, dbf;


const
{$IFDEF PCOT_USE_CLX}
  QEventType_ShowCobrarForm = QEventType(Integer(QEventType_ClxUser) + 3);
  QEventType_UpdateItemsImage = QEventType(Integer(QEventType_ClxUser) + 4);
{$ELSE}
  HM_SHOW_COBRAR_FORM = WM_USER + 1;
  HM_SHOW_WINDOW = WM_USER + 2;
  HM_HALT_APP = WM_USER + 3;
{$ENDIF}

  sMainClassName = 'HMPCOT-Server-ddf4d4b17879d3d18c0275fcfe4d494a';

type
  TServerMainForm = class(TForm)
    MainMenu1: TMainMenu;
    FileMenu: TMenuItem;
    ShowMenu: TMenuItem;
    HelpMenu: TMenuItem;
    ExitMenuItem: TMenuItem;
    AboutMenuItem: TMenuItem;
    SysImageList: TImageList;
    StatusBar: TStatusBar;
    RexecServer: TIdRexecServer;
    IdAntiFreeze1: TIdAntiFreeze;
    N1: TMenuItem;
    RestartAllMenuItem: TMenuItem;
    PowerOffAllMenuItem: TMenuItem;
    SendMsgAllMenuItem: TMenuItem;
    N2: TMenuItem;
    ShowStatusBarMenuItem: TMenuItem;
    SetBackgroundAllMenuItem: TMenuItem;
    DataSet: TDBF;
    DataSource: TDataSource;
    DataSetTiempoUso: TIntegerField;
    DataSetMontoCobrado: TFloatField;
    DataSetTiempoUsoStr: TStringField;
    N3: TMenuItem;
    ShowReportMenuItem: TMenuItem;
    ImageList1: TImageList;
    ImageList32x32: TImageList;
    N4: TMenuItem;
    ShowOptionsMenuItem: TMenuItem;
    ControlActionList: TActionList;
    ModifyTimeCmd: TAction;
    SendMessageCmd: TAction;
    StopLockCmd: TAction;
    RestartCmd: TAction;
    PowerOffCmd: TAction;
    ListViewPopupMenu: TPopupMenu;
    Enviarmensaje1: TMenuItem;
    Detenerybloquear1: TMenuItem;
    Vertipodesistema1: TMenuItem;
    Mostrarreloj1: TMenuItem;
    ShowSistemInfoCmd: TAction;
    ShowTimerCmd: TAction;
    HideTimerCmd: TAction;
    Ocultarreloj1: TMenuItem;
    DataSetFecha: TDateTimeField;
    DataSetHoraStr: TStringField;
    DataSetFechaStr: TStringField;
    GetVersionCmd: TAction;
    Versindelcliente1: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    Modificartiempo1: TMenuItem;
    N7: TMenuItem;
    Reiniciar1: TMenuItem;
    Apagar1: TMenuItem;
    AdDataSetTmp: TDbf;
    AdDataSetTmpCANTIDAD: TSmallintField;
    AdDataSetTmpDESCRIPCIO: TStringField;
    AdDataSetTmpPRECIO: TFloatField;
    AdDataSetTmpTotal: TFloatField;
    AdDataSourceTmp: TDataSource;
    omarpantalla1: TMenuItem;
    N8: TMenuItem;
    Congelarpantalla1: TMenuItem;
    Descongelarpantall1: TMenuItem;
    dsVentas: TDataSource;
    BasePanel: TPanel;
    ClientIdPanel: TPanel;
    Bevel1: TBevel;
    PageControl: TPageControl;
    ControlTabSheet: TTabSheet;
    Splitter2: TSplitter;
    TimePanel: TPanel;
    StartTimeLbl: TLabel;
    ToolBar2: TToolBar;
    ModTimeBtn: TToolButton;
    SendMsgBtn: TToolButton;
    StopBtn: TToolButton;
    ToolButton5: TToolButton;
    RestartBtn: TToolButton;
    PowerOffBtn: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    Splitter3: TSplitter;
    AddDatasetDBGrid: THMDBGrid;
    Panel3: TPanel;
    Label2: TLabel;
    TotalAdicionalLbl: TLabel;
    Memo1: TMemo;
    ScreenShotTabSheet: TTabSheet;
    ScreenShotScrollBox: TScrollBox;
    ScreenShotImage: TImage;
    ToolBar3: TToolBar;
    UpdateSSBtn: TToolButton;
    SaveSSBtn: TToolButton;
    CopySSBtn: TToolButton;
    ToolButton11: TToolButton;
    AdjustSSBtn: TToolButton;
    FullSizeSSBtn: TToolButton;
    FullScreenSSBtn: TToolButton;
    InfoTabSheet: TTabSheet;
    IconViewPanel: TPanel;
    Splitter1: TSplitter;
    tblRegistroVentas: TDbf;
    tblRegistroVentasFECHA: TDateField;
    tblRegistroVentasCANTIDAD: TSmallintField;
    tblRegistroVentasDESCRIPCIO: TStringField;
    tblRegistroVentasPRECIO: TFloatField;
    ShowControlTabCmd: TAction;
    ShowScreenTabCmd: TAction;
    ShowInfoTabCmd: TAction;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    PrintReportBtn: TToolButton;
    ToolButton2: TToolButton;
    FilterInfoChk: TCheckBox;
    DatePicker1: THMDatePicker;
    FilterToLbl: TLabel;
    DatePicker2: THMDatePicker;
    DBGrid: THMDBGrid;
    Panel4: TPanel;
    UsageTimeLbl: TLabel;
    TotalMoneyLbl: TLabel;
    TiempoTotalLbl: TLabel;
    TotalRecaudadoLbl: TLabel;
    Panel5: TPanel;
    Bevel2: TBevel;
    Label3: TLabel;
    OSLabel: TLabel;
    Label4: TLabel;
    UsrLabel: TLabel;
    Label5: TLabel;
    MemLabel: TLabel;
    Label7: TLabel;
    ResourceLabel: TLabel;
    Label6: TLabel;
    ProcLabel: TLabel;
    Button1: TButton;
    SlowUpdateClientStatusCmd: TAction;
    IconViewTabControl: TTabControl;
    TabControlPopupMenu: TPopupMenu;
    TabPositionMenuItem: TMenuItem;
    TabPosTopMenuItem: TMenuItem;
    TabPosBottomMenuItem: TMenuItem;
    TabPosLeftMenuItem: TMenuItem;
    TabPosRightMenuItem: TMenuItem;
    N9: TMenuItem;
    ConfigLabMenuItem: TMenuItem;
    N10: TMenuItem;
    ManualMenuItem: TMenuItem;
    TimeLbl: TLabel;
    PowerOffAllAvaliableMenuItem: TMenuItem;
    N11: TMenuItem;
    SetBackgroundMenuItem: TMenuItem;
    BlockedBackGroundMenuItem: TMenuItem;
    DesktopBackgroundMenuItem: TMenuItem;
    SetDesctopWallpaperAllMenuItem: TMenuItem;
    tblVentas: TDbf;
    SmallintField1: TSmallintField;
    StringField1: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    N12: TMenuItem;
    Keylog1: TMenuItem;
    VerKeylog1: TMenuItem;
    Borrarkeylog1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PageControlChange(Sender: TObject);
    procedure UpdateSSBtnClick(Sender: TObject);
    procedure SaveSSBtnClick(Sender: TObject);
    procedure CopySSBtnClick(Sender: TObject);
    procedure FullSizeSSBtnClick(Sender: TObject);
    procedure AdjustSSBtnClick(Sender: TObject);
    procedure ScreenShotImageMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ScreenShotImageMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure ScreenShotImageMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Splitter1Moved(Sender: TObject);
    procedure RexecServerCommand(AThread: TIdContext;
      AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
    procedure ExitMenuItemClick(Sender: TObject);
    procedure AboutMenuItemClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ShowStatusBarMenuItemClick(Sender: TObject);
    procedure DataSetCalcFields(DataSet: TDataSet);
    procedure DataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure UpdateDataSetFiltered(Sender: TObject);
    procedure PrintReportBtnClick(Sender: TObject);
    procedure SendMsgAllMenuItemClick(Sender: TObject);
    procedure PowerOffAllMenuItemClick(Sender: TObject);
    procedure RestartAllMenuItemClick(Sender: TObject);
    procedure SetBackgroundAllMenuItemClick(Sender: TObject);
    procedure ShowReportMenuItemClick(Sender: TObject);
    procedure FullScreenSSBtnClick(Sender: TObject);
    procedure FilterInfoChkClick(Sender: TObject);
    procedure ShowOptionsMenuItemClick(Sender: TObject);
    procedure ShowMenuClick(Sender: TObject);
    procedure ModifyTimeCmdExecute(Sender: TObject);
    procedure SendMessageCmdExecute(Sender: TObject);
    procedure StopLockCmdExecute(Sender: TObject);
    procedure RestartCmdExecute(Sender: TObject);
    procedure PowerOffCmdExecute(Sender: TObject);
    procedure ShowSistemInfoCmdExecute(Sender: TObject);
    procedure ShowTimerCmdExecute(Sender: TObject);
    procedure ListViewPopupMenuPopup(Sender: TObject);
    procedure HideTimerCmdExecute(Sender: TObject);
    procedure ShowTimerCmdUpdate(Sender: TObject);
    procedure HideTimerCmdUpdate(Sender: TObject);
    procedure GetVersionCmdExecute(Sender: TObject);
    procedure AdDataSetTmpCalcFields(DataSet: TDataSet);
    procedure AdDataSetTmpAfterPost(DataSet: TDataSet);
    procedure AddDatasetDBGridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Memo1Exit(Sender: TObject);
    procedure Congelarpantalla1Click(Sender: TObject);
    procedure Descongelarpantall1Click(Sender: TObject);
    procedure ShowControlTabCmdExecute(Sender: TObject);
    procedure ShowScreenTabCmdExecute(Sender: TObject);
    procedure ShowInfoTabCmdExecute(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SlowUpdateClientStatusCmdExecute(Sender: TObject);
    procedure IconViewTabControlChange(Sender: TObject);
    procedure TabPosMenuItemClick(Sender: TObject);
    procedure ManualMenuItemClick(Sender: TObject);
    procedure StartTimeLblMouseEnter(Sender: TObject);
    procedure BlockedBackGroundMenuItemClick(Sender: TObject);
    procedure VerKeylog1Click(Sender: TObject);
    procedure Borrarkeylog1Click(Sender: TObject);
  private
    FScreenShotImageDragPoint: TPoint;
    CurrentClient: TClient;
    CS: TCriticalSection;
    FSaveStatusFileCount: Integer;
    procedure TimerOnTimer(Sender: TObject);
    procedure UpdateClientScreenShotImage;
{$IFNDEF PCOT_USE_CLX}
    procedure HMShowCobrarForm(var Msg: TMessage); message HM_SHOW_COBRAR_FORM;
    procedure HMShowWindow(var Msg: TMessage); message HM_SHOW_WINDOW;
    procedure HMHaltApp(var Msg: TMessage); message HM_HALT_APP;
{$ENDIF}
    procedure CheckIfYaCobrada(aClient: TClient = nil);
    procedure UpdateInfoPageValues;
    procedure ResetDatePickerValues;
    procedure CheckIfResponde(aClient: TClient = nil);
  protected
{$IFNDEF PCOT_USE_CLX}
    procedure CreateParams(var Params: TCreateParams); override;
{$ENDIF}
  public
    Config: TCustomIniFile;
    UIConfig: TCustomIniFile;
    procedure ListViewDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure ListViewDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ViewLabMenuItemClick(Sender: TObject);
    procedure ListViewDblClick(Sender: TObject);
{$IFDEF PCOT_USE_CLX}
    procedure CambiarEstilo(Sender: TObject);
    procedure ListViewCustomDrawItem(Sender: TCustomIconView;
     Item: TIconViewItem; Canvas: TCanvas; const Rect: TRect;
     State: TCustomDrawState; Stage: TCustomDrawStage; var DefaultDraw: Boolean);
    procedure ListViewSelectItem(Sender: TObject; Item: TIconViewItem;
      Selected: Boolean);
{$ELSE}
    procedure ListViewCustomDrawItem(Sender: TCustomListView;
      Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
    procedure ListViewInfoTip(Sender: TObject; Item: TListItem;
      var InfoTip: String);
    procedure ListViewSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    procedure ListViewCompare(Sender: TObject; Item1, Item2: TListItem;
      Data: Integer; var Compare: Integer);
{$ENDIF}
{$IFDEF PCOT_USE_CLX}
    function EventFilter(Sender: QObjectH; Event: QEventH): Boolean; override;
{$ENDIF}
    procedure UpdateIconImageIndex(Client: TClient);
    procedure AddDatasetEntry(const TiempoUso: Cardinal; const MontoCobrado: Double);
    procedure RepaintClientIcon(Client: TClient; UpdateLeftPanel: Boolean = True);
    { Client eventes }
    procedure ClientStartTimer(Sender: TObject);
    procedure ClientUpdateTimer(Sender: TObject);
    procedure ClientStopTimer(Sender: TObject);
    procedure NotifyInput(Sender: TObject; NotifyInputStage: TNotifyInputStage);
    function CalcularAddTotal: Double;
    procedure ClearAdddataSet;
    function CurrentNotesFileName: string;
    function GetNotesFileName(const HostName: string): string;
    procedure AddDatasetOtrEntries;
    procedure SaveAllClientsStatus;
    procedure ClientSysInfoLabelsSetUknow;
    procedure UpdateClientSysInfoLabels;
  end;

var
  ServerMainForm: TServerMainForm;
  DebugMode: Boolean;

const
  sRecordTableName = 'record.dbf';
  sRecordOtrTableName =  'recordventas.dbf';
  sAdditionalTableName = 'additional.dbf';

procedure OpenDataSet(DataSetObject: TDBF; const SubPath, FileName: string);
function CanNotRun: Boolean;
implementation

uses
{$IFDEF LINUX}
  Libc,
{$ENDIF}
{$IFDEF MSWINDOWS}
  PermUtils, ShellAPI, ShlObj,
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
  Jpeg, ClipBrd, PNGImage,
{$ENDIF}
{$IFDEF PCOT_USE_KASSANDRA}
  kassandra,
{$ENDIF}
  Utils, ULimit, IdStack, Commands,
  UCobrarForm, PrintDBGrid, UEnviarMsgForm, IdStreamVCL, IdCoderMIME,
  UFullScreenSSForm, UReporteGlobalForm, UConfigForm, Threads,
  VisualUtils, ServerUtils, TypInfo, OnlineUpdate, Labs, Math, DateUtils,
  KeyLogFrm;




{$IFNDEF PCOT_USE_CLX}
{$R *.dfm}
{$ELSE}
{$R *.xfm}
{$ENDIF}

{ Utils }

const
  PIDFileName = '/tmp/.hmpcots.pid';

function CanNotRun: Boolean;

  function IsRunning: Boolean;
{$IFDEF MSWINDOWS}
  var
    WinHandle: HWND;
{$ENDIF}
{$IFDEF LINUX}
var
  PIDStr: string;
  PID: __pid_t;
{$ENDIF}
  begin
    if DebugMode or FindCmdLineSwitch('mi') then
    begin
      Result := False;
      Exit;
    end;
{$IFDEF MSWINDOWS}
{$IFNDEF PCOT_USE_CLX}
    WinHandle := FindWindow(sMainClassName, nil);
    Result := IsWindow(WinHandle);
    if Result then
      PostMessage(WinHandle, HM_SHOW_WINDOW, 0, 0);
{$ELSE}
  Result := False;
{$ENDIF}
{$ENDIF}
{$IFDEF LINUX}
    Result := False;
    if FileExists(PIDFileName) then
    begin
      with TFileStream.Create(PIDFileName, fmOpenRead) do
      try
        SetLength(PIDStr, 64);
        SetLength(PIDStr, Read(PChar(PIDStr)^, 64));
        PID := StrToIntDef(PIDStr, 0);
      finally
        Free;
      end;
      if (PID > 0) and (kill(PID, SIGUSR1) = 0) then
      begin
        Writeln('pcots already running.');
        Result := True;
      end;
    end;
{$ENDIF}
  end;

  function CheckParams: Boolean;
  var
    S: string;
  begin
    Result := FindCmdLineSwitch('setupacls');
    if Result then
    begin
      S := ExcludeTrailingPathDelimiter(GetWorkPath);
      if not DirectoryExists(S) then
        ForceDirectories(S);
{$IFDEF MSWINDOWS}
      SetFileACL(S, SPermUserModify);
{$ENDIF}
      Exit;
    end;
{$IFDEF MSWINDOWS}
{$IFDEF PCOT_USE_KASSANDRA}
    Result := CheckKassandraParams;
    if Result then
      Exit;
{$ENDIF}
{$ENDIF}
    Result := FindCmdLineSwitch('CheckUpdate');
    if Result then
    begin
      if CheckForUpdate then
      begin
        { TODO: Implement user notification of new update avaliable }
      end;
      Exit;
    end;
  end;


begin
  DebugMode := FindCmdLineSwitch('DEBUG');
  Result := CheckParams or IsRunning;
end;


function GetDataPath: string;
begin
  Result := GetWorkPath + 'data' + PathDelim;
  ForceDirectories(Result);
end;

procedure OpenDataSet(DataSetObject: TDBF; const SubPath, FileName: string);
begin
  DataSetObject.Close;
  DataSetObject.FilePath := IncludeTrailingPathDelimiter(GetDataPath + SubPath);
  if not DirectoryExists(DataSetObject.FilePath) then
    ForceDirectories(DataSetObject.FilePath);
  DataSetObject.TableName := FileName;
  if not FileExists(DataSetObject.FilePath + DataSetObject.TableName) then
    DataSetObject.CreateTable;
  DataSetObject.Open;
end;


{ TServerMainForm }

procedure TServerMainForm.RepaintClientIcon(Client: TClient;
  UpdateLeftPanel: Boolean = True);
var
  Item: TListItem;
  IconRect: TRect;
  C: Integer;
begin
  Item := nil;
  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
    if Client = ActiveLab.ListView.Items[C].Data then
    begin
      Item := ActiveLab.ListView.Items[C];
      Break;
    end;

   if Item = nil then
     Exit;

  IconRect := Item.DisplayRect(drLabel);
  InvalidateRect(ActiveLab.ListView.Handle, @IconRect, True);

  if UpdateLeftPanel then
  begin
    if ActiveLab.ListView.SelCount = 1 then
    begin
      ActiveLab.ListView.Selected := nil;
      ActiveLab.ListView.Selected := Item;
    end;
    ListViewSelectItem(ActiveLab.ListView, Item, True);
  end;
end;

procedure TServerMainForm.ClientStartTimer(Sender: TObject);
begin
  if TClient(Sender).StartTime = -1 then
    TClient(Sender).StartTime := Now;
  if Sender = CurrentClient then
  begin
    TimePanel.Caption := SecToStr(TClient(Sender).Time);
    TimeLbl.Caption := LangStr('UsageTime');
    StartTimeLbl.Caption := LangStr('StartTime', 'Hora de inicio: ') + TimeToStr(TClient(Sender).StartTime);
  end;
  RepaintClientIcon(TClient(Sender));
  UpdateIconImageIndex(TClient(Sender));
end;

procedure TServerMainForm.ClientStopTimer(Sender: TObject);
begin
  if Sender = CurrentClient then
  begin
    TimePanel.Caption := LangStr('Available');
    TimeLbl.Caption := '';
    StartTimeLbl.Caption := '';
    if CurrentClient.MustCobrar then
    begin
      if Cobrar(CurrentClient.AllowedTime, CurrentClient.GetFullName) then
        CurrentClient.MustCobrar := False;
    end;
  end;
  TClient(Sender).StartTime := -1;
  RepaintClientIcon(TClient(Sender));
  UpdateIconImageIndex(TClient(Sender));
end;

procedure TServerMainForm.ClientUpdateTimer(Sender: TObject);
begin
  if Sender = CurrentClient then
  begin
    if CurrentClient.Status = csCountDown then
      TimePanel.Caption := '-' + SecToStr(TClient(Sender).Time)
    else
      TimePanel.Caption := SecToStr(TClient(Sender).Time);
  end;
end;

procedure TServerMainForm.NotifyInput(Sender: TObject; NotifyInputStage: TNotifyInputStage);
{var
  Client: TClient
  Item: TListItem;
  C: Integer;}
begin
{  if not (Sender is TClient) then
    Exit;
  Client := TClient(Sender);
  for C := 0 to ListView.Items.Count - 1 do
  begin
    Item := ListView.Items[C];
    if TClient(Item.Data) = Client then
    begin
      case NotifyInputStage of
        nisStart: InfoDlg('Movimiento en ' + Client.HostName);
        nisPar:;
        nisNon:;
        nisStop:;
      end;
      ListView.Repaint;
    end;
  end;}
end;

procedure TServerMainForm.FormCreate(Sender: TObject);

  procedure TranslateColumns(DataSet: TDBGrid);
  var
    C: Integer;
  begin
    for C := 0 to DBGrid.Columns.Count - 1 do
    with DBGrid.Columns[C] do
      Title.Caption := LangStr(FieldName, Title.Caption);
  end;

{$IFNDEF PCOT_USE_CLX}
var
  SHInfo: TSHFileInfo;
{$ELSE}
var
  Estilo1: TMenuItem;
  MenuItem: TMenuItem;
{$ENDIF}
var
  S: string;
  C: Integer;
begin
  try
    Config := TIniFile.Create(GetConfigFileName);
    UIConfig := TIniFile.Create(GetUIConfigFileName);
    CS := TCriticalSection.Create;

    RexecServer.Bindings.Items[0].IP := Config.ReadString('Bind', 'IP', GStack.LocalAddress);
    if RexecServer.Bindings.Items[0].IP = '' then
      RexecServer.Bindings.Items[0].IP := GStack.LocalAddress;
    RexecServer.Bindings.Items[0].Port := Config.ReadInteger('Bind', 'Port', 5121);
    RexecServer.DefaultPort := RexecServer.Bindings.Items[0].Port;

    if not DebugMode then
      RexecServer.Active := True;

    LangFileName := GetLangPath + UIConfig.ReadString('Config', 'Language',
      Config.ReadString('GUI', 'DefaultLang', 'Español')) + '.lng';

    with TTimer.Create(Self) do
    begin
      OnTimer := TimerOnTimer;
      Interval := 1000;
      Enabled := True;
    end;

{$IFNDEF PCOT_USE_CLX}
    SysImageList.Handle := SHGetFileInfo('', 0, SHInfo, SizeOf(TSHFileInfo),
      SHGFI_SYSICONINDEX or SHGFI_LARGEICON);
{$ENDIF}

    CreateLabs;
    try
      IconViewTabControl.TabPosition := TTabPosition(UIConfig.ReadInteger('Status',
        'IconViewTabPosition', Ord(tpBottom)));
      for C := 0 to TabPositionMenuItem.Count - 1 do
        if TTabPosition(TabPositionMenuItem.Items[C].Tag) = IconViewTabControl.TabPosition then
        begin
          TabPositionMenuItem.Items[C].Checked := True;
          Break;
        end;
      IconViewTabControl.MultiLine := UIConfig.ReadBool('Status',
        'IconViewTabMultiline', False);
    except
      { NADA }
    end;

    if IconViewTabControl.Tabs.Count = 1 then
    begin
      IconViewPanel.BevelInner := bvNone;
      IconViewTabControl.Visible := False;
      TLab(IconViewTabControl.Tabs.Objects[0]).ListView.Parent := IconViewPanel;
    end;
    IconViewTabControl.TabIndex := 0;
    IconViewTabControlChange(IconViewTabControl);

    IconViewPanel.Width := UIConfig.ReadInteger('Status', 'ListView.Width', IconViewPanel.Width);
    if not UIConfig.ReadBool('Status', 'StatusBar.Visible', StatusBar.Visible) then
      ShowStatusBarMenuItem.Click;

    Top := UIConfig.ReadInteger('Status', 'Top', Top);
    Left := UIConfig.ReadInteger('Status', 'Left', Left);
    Width := UIConfig.ReadInteger('Status', 'Width', Width);
    Height := UIConfig.ReadInteger('Status', 'Height', Height);
    WindowState := TWindowState(UIConfig.ReadInteger('Status', 'WindowState', Ord(WindowState)));

    Memo1.Width := UIConfig.ReadInteger('Status', 'NotesWidth', Memo1.Width);
    Panel1.Height := UIConfig.ReadInteger('Status', 'AddPanelHeight',Panel1.Height);

    Splitter1Moved(Splitter1);

    InitFont(Self);
    TranslateActionList(ControlActionList);
    TranslateTopMenu(MainMenu1);
    TranslePopupMenu(TabControlPopupMenu);
    TranslateControls(Self);
    TranslateColumns(DBGrid);
    Caption := LangStr('MainFormCaption', Caption);
    S := LangStr('CurrencyString', CurrencyString);
    if S <> 'SystemDefault' then
      CurrencyString := S;

{$IFDEF PCOT_USE_CLX}
    Application.Effects := [UIEffect_UI_AnimateMenu, {UIEffect_UI_FadeMenu,}
      UIEffect_UI_AnimateCombo, UIEffect_UI_AnimateTooltip];
      
    Estilo1 := TMenuItem.Create(Self);
    Estilo1.Caption := '-';
    ShowMenu.Add(Estilo1);
    Estilo1 := TMenuItem.Create(Self);
    Estilo1.Caption := 'Estilo';
    ShowMenu.Add(Estilo1);
    for C := Ord(Low(TDefaultStyle)) to Ord(High(TDefaultStyle)) do
    begin
      MenuItem := TMenuItem.Create(Self);
      MenuItem.Caption := cStyles[TDefaultStyle(C)];//GetEnumName(TypeInfo(TDefaultStyle), C);
      MenuItem.Tag := C;
      MenuItem.RadioItem := True;
      MenuItem.OnClick := CambiarEstilo;
      Estilo1.Add(MenuItem);
      if MenuItem.Caption = cStyles[dsSystemDefault] then
        MenuItem.Caption := 'Default';
      if UIConfig.ReadString('Status', 'GUIStyle', 'dsWindows') = MenuItem.Caption then
        CambiarEstilo(MenuItem);
    end;
{$ENDIF}

{$IFDEF LINUX}
    S := IntToStr(getpid);
    with TFileStream.Create(PIDFileName, fmCreate) do
    try
      Write(PChar(S)^, Length(S));
    finally
      Free;
    end;
{$ENDIF}

{$IFDEF PCOT_USE_KASSANDRA}
    try StartKassandraServer; except end;
{$ENDIF}

    ControlTabSheet.TabVisible := Config.ReadBool('GUI', 'ControlButtonVisible', True);
    ScreenShotTabSheet.TabVisible := Config.ReadBool('GUI', 'ScreenButtonVisible', False);
    InfoTabSheet.TabVisible := Config.ReadBool('GUI', 'InfoButtonVisible', True);

    ShowControlTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'ControlButtonHotKey', 'F2'));
    ShowScreenTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'ScreenButtonHotKey', 'Ctrl+F3'));
    ShowInfoTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'InfoButtonHotKey', 'F4'));

    Caption := UIConfig.ReadString('Config', 'MainWindowCaption',
      Config.ReadString('GUI', 'DefaultMainWindowCaption', Caption));
    Application.Title := Caption;

    try CheckForUpdateNewProc except end;
  except
    Application.HandleException(Self);
    Halt(1);
  end;
end;

procedure TServerMainForm.FormDestroy(Sender: TObject);
begin
  CS.Free;

  UIConfig.WriteInteger('Status', 'NotesWidth', Memo1.Width);
  UIConfig.WriteInteger('Status', 'AddPanelHeight',Panel1.Height);

  UIConfig.WriteInteger('Status', 'ListView.Width', IconViewPanel.Width);
  UIConfig.WriteBool('Status', 'StatusBar.Visible', StatusBar.Visible);
  UIConfig.WriteInteger('Status', 'WindowState', Ord(WindowState));
  if WindowState <> wsMaximized then
  begin
    UIConfig.WriteInteger('Status', 'Top', Top);
    UIConfig.WriteInteger('Status', 'Left', Left);
    UIConfig.WriteInteger('Status', 'Width', Width);
    UIConfig.WriteInteger('Status', 'Height', Height);
  end;

  UIConfig.Free;
  Config.Free;
  DeleteFile(PIDFileName);
end;

{$IFNDEF PCOT_USE_CLX}
procedure TServerMainForm.ListViewCompare(Sender: TObject; Item1, Item2: TListItem;
  Data: Integer; var Compare: Integer);
var
  ClientId1, ClientId2: Integer;
begin
  if (Item1.Data = nil) or (Item2.Data = nil) then
    Exit;
  ClientId1 := TClient(Item1.Data).ClientId;
  ClientId2 := TClient(Item2.Data).ClientId;
  Compare := 0;
  if ClientId1 > ClientId2 then
    Compare := 1
  else if ClientId1 < ClientId2 then
    Compare := -1;
end;

procedure TServerMainForm.ListViewInfoTip(Sender: TObject; Item: TListItem;
  var InfoTip: String);
var
  Client: TClient;
const
  ClientStatusStr: array[TClientStatus] of string =
    ('DontRespond', 'InUse', 'InUse', 'Available');
begin
  Client := TClient(Item.Data);
  InfoTip := LangStr(ClientStatusStr[Client.Status]);
end;
{$ENDIF}

procedure TServerMainForm.ListViewSelectItem(Sender: TObject;
  Item: {$IFDEF PCOT_USE_CLX}TIconViewItem{$ELSE}TListItem{$ENDIF}; Selected: Boolean);
begin
  if (Item.Data = nil) or (not Selected) then
    Exit;

  CurrentClient := TClient(Item.Data);
  if DebugMode or IsShiftPressed or (CurrentClient.Status = csUnknow) then
    ClientIdPanel.Caption := CurrentClient.HostName
  else
    ClientIdPanel.Caption := CurrentClient.GetFullName;
  PageControl.Visible := True;
  ClientIdPanel.Visible := True;
  if CurrentClient.Status = csVacant then
  begin
    TimeLbl.Caption := '';
    StartTimeLbl.Caption := '';
    TimePanel.Caption := LangStr('Available');
    if CurrentClient.MustCobrar then
    begin
{$IFDEF PCOT_USE_CLX}
      QApplication_postEvent(Handle,
        QCustomEvent_create(QEventType_ShowCobrarForm, nil));
{$ELSE}
      PostMessage(Handle, HM_SHOW_COBRAR_FORM, 0, 0);
{$ENDIF}
    end;
  end else
  if CurrentClient.Status = csUnknow then
  begin
    TimeLbl.Caption := '';
    StartTimeLbl.Caption := '';
    TimePanel.Caption := LangStr('DontRespond');
  end else
  begin
    ClientUpdateTimer(CurrentClient);
    TimeLbl.Caption := LangStr('UsageTime');
    StartTimeLbl.Caption := LangStr('StartTime', 'Hora de inicio: ') + TimeToStr(CurrentClient.StartTime);
  end;
  if PageControl.ActivePage = ScreenShotTabSheet then
    UpdateClientScreenShotImage
  else if PageControl.ActivePage = InfoTabSheet then
    UpdateClientSysInfoLabels;
//  try
    OpenDataSet(DataSet, CurrentClient.GetFullNameLab(PathDelim), sRecordTableName);
    OpenDataSet(AdDataSetTmp, CurrentClient.GetFullNameLab(PathDelim), sAdditionalTableName);
    try
      Memo1.Lines.LoadFromFile(CurrentNotesFileName);
    except
      Memo1.Clear;
    end;
    CalcularAddTotal;
    ResetDatePickerValues;
//  except
    { DATA }
//  end;
end;

procedure TServerMainForm.PageControlChange(Sender: TObject);
begin
  ScreenShotImage.Picture.Graphic := nil;
  ClientSysInfoLabelsSetUknow;
  if PageControl.ActivePage = ScreenShotTabSheet then
  begin
    Application.ProcessMessages;
    UpdateClientScreenShotImage;
  end else
  if PageControl.ActivePage = InfoTabSheet then
  begin
    PrintReportBtn.Enabled := DataSet.Active;
    FilterInfoChk.Enabled := DataSet.Active;
    DatePicker1.Enabled := DataSet.Active;
    DatePicker2.Enabled := DataSet.Active;
    DBGrid.Enabled := DataSet.Active;
    FilterToLbl.Enabled := DataSet.Active;
    if DataSet.Active then
      UpdateInfoPageValues;
    Application.ProcessMessages;  
    UpdateClientSysInfoLabels;  
  end;
end;

procedure TServerMainForm.UpdateSSBtnClick(Sender: TObject);
begin
  UpdateClientScreenShotImage;
end;

procedure TServerMainForm.SaveSSBtnClick(Sender: TObject);
var
  SavePictureDlg: TOpenDialog;
begin
{$IFDEF PCOT_USE_CLX}
  SavePictureDlg := TSaveDialog.Create(Self);
{$IFDEF LINUX}
  SavePictureDlg.Options := SavePictureDlg.Options + [ofPreview, ofAutoPreview];
{$ENDIF}
{$ELSE}
  SavePictureDlg := TSavePictureDialog.Create(Self);
{$ENDIF}
  try
    SavePictureDlg.Filter := GetLangFileFilter(['PNGFileFilter']);
    SavePictureDlg.Options := SavePictureDlg.Options + [ofOverwritePrompt];
    if SavePictureDlg.Execute then
      CopyFile(CurrentClient.LastScreenShootFileName, SavePictureDlg.FileName, False);
  finally
    SavePictureDlg.Free;
  end;
end;

procedure TServerMainForm.UpdateClientScreenShotImage;
var
  SaveScreenShotFileName: string;
begin
  if CurrentClient.Status = csUnknow then
  begin
    ScreenShotImage.Picture.Graphic := nil;
    ScreenShotImage.Width := 0;
    ScreenShotImage.Height := 0;
    Exit;
  end;

  Screen.Cursor := crHourGlass;
  StatusBar.Panels[1].Text := LangStrFormat('GetingScreenShot', [CurrentClient.GetFullName]);
  Application.ProcessMessages;
  try
    if UIConfig.ReadBool('Config', 'AutoSaveScreenshoots', True) then
      SaveScreenShotFileName := GetScreenShotFileName(CurrentClient.GetFullNameLab(PathDelim))
    else
      SaveScreenShotFileName := '';
    if not CurrentClient.GetScreenShot(ScreenShotImage.Picture.Bitmap, SaveScreenShotFileName) then
    begin
       ScreenShotImage.Picture.Graphic := nil;    
       ErrorDlg('ErrorGetingClientScreenShot');
    end;
  finally
    StatusBar.Panels[1].Text := '';
    Screen.Cursor := crDefault
  end;
end;

procedure TServerMainForm.CopySSBtnClick(Sender: TObject);
begin
  Clipboard.Assign(ScreenShotImage.Picture.Bitmap);
end;

procedure TServerMainForm.FullSizeSSBtnClick(Sender: TObject);
begin
  ScreenShotImage.Stretch := False;
  ScreenShotImage.Align := alNone;
  ScreenShotImage.AutoSize := True;
  FullSizeSSBtn.Down := True;
  AdjustSSBtn.Down := False;
end;

procedure TServerMainForm.AdjustSSBtnClick(Sender: TObject);
begin
  ScreenShotImage.Stretch := True;
  ScreenShotImage.Align := alClient;
  ScreenShotImage.AutoSize := False;
  FullSizeSSBtn.Down := False;
  AdjustSSBtn.Down := True;
end;

procedure TServerMainForm.ScreenShotImageMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if FullSizeSSBtn.Down then
  begin
    FScreenShotImageDragPoint := Mouse.CursorPos;
    Screen.Cursor := crSizeAll;
  end;
end;

procedure TServerMainForm.ScreenShotImageMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  NuevoPunto: TPoint;
begin
 if FullSizeSSBtn.Down and (ssLeft in Shift) then
 begin
    NuevoPunto := Mouse.CursorPos;
    ScreenShotScrollBox.HorzScrollBar.Position := ScreenShotScrollBox.HorzScrollBar.Position +
      (FScreenShotImageDragPoint.X - NuevoPunto.X);
    ScreenShotScrollBox.VertScrollBar.Position := ScreenShotScrollBox.VertScrollBar.Position +
      (FScreenShotImageDragPoint.Y - NuevoPunto.Y);
    FScreenShotImageDragPoint := NuevoPunto;
  end;
end;

procedure TServerMainForm.ScreenShotImageMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Screen.Cursor := crDefault;
end;


{$IFDEF PCOT_USE_CLX}
procedure TServerMainForm.ListViewCustomDrawItem(Sender: TCustomIconView;
  Item: TIconViewItem; Canvas: TCanvas; const Rect: TRect;
  State: TCustomDrawState; Stage: TCustomDrawStage; var DefaultDraw: Boolean);
{$ELSE}
procedure TServerMainForm.ListViewCustomDrawItem(Sender: TCustomListView;
  Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
var
  Canvas: TCanvas;
{$ENDIF}
var
  Client: TClient;
begin
  if Item.Data = nil then
    Exit;
  Client := TClient(Item.Data);
{$IFNDEF PCOT_USE_CLX}
  Canvas := Sender.Canvas;
{$ENDIF}
  case Client.Status of
    csUnknow: Canvas.Font.Color := clRed;
    csCountDown,
    csFreeTime: Canvas.Font.Color := clWindowText;
    csVacant: Canvas.Font.Color := clGreen;
  end;
  if Client.MustCobrar then
    Canvas.Font.Style := Canvas.Font.Style + [fsBold];
end;

procedure TServerMainForm.ListViewDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
  Item: {$IFDEF PCOT_USE_CLX}TIconViewItem{$ELSE}TListItem{$ENDIF};
  Client: TClient;
begin
  Accept := False;
  if (Sender = ActiveLab.ListView) and (Source = ActiveLab.ListView) and (ActiveLab.ListView.SelCount = 1) and
    (TClient(ActiveLab.ListView.Selected.Data).Status in csInUse) then
  begin
{$IFDEF PCOT_USE_CLX}
    Item := ActiveLab.ListView.FindItemByPoint(Point(X, Y));
{$ELSE}
    Item := ActiveLab.ListView.GetItemAt(X, Y);
{$ENDIF}
    if Assigned(Item) and (Item <> ActiveLab.ListView.Selected) then
    begin
      Client := TClient(Item.Data);
      Accept := Client.Status = csVacant;
    end;
  end;
end;

procedure TServerMainForm.ListViewDblClick(Sender: TObject);
{$IFNDEF PCOT_USE_CLX}
var
  Item: TListItem;
  Client: TClient;
  Status: Integer;
{$ENDIF}
begin
{$IFNDEF PCOT_USE_CLX}
  Item := TPCOTListView(Sender).Selected;
  if (Item = nil) or (Item.Data = nil) then
    Exit;
  Client := TClient(Item.Data);
  Client.GetStatus(Status);
{$ENDIF}
end;

procedure TServerMainForm.ListViewDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  Item: {$IFDEF PCOT_USE_CLX}TIconViewItem{$ELSE}TListItem{$ENDIF};
  Client1, Client2: TClient;
  DataSet1, Dataset2: TDbf;
  C: Integer;
begin
  if (Sender = ActiveLab.ListView) and (Source = ActiveLab.ListView) and (ActiveLab.ListView.SelCount = 1) then
  begin
{$IFDEF PCOT_USE_CLX}
    Item := ActiveLab.ListView.FindItemByPoint(Point(X, Y));
{$ELSE}
    Item := ActiveLab.ListView.GetItemAt(X, Y);
{$ENDIF}
    if Assigned(Item) and (Item <> ActiveLab.ListView.Selected) then
    begin
      Client1 := TClient(Item.Data);
      Client2 := TClient(ActiveLab.ListView.Selected.Data);
      if Client1.Status = csVacant then
      begin
        Client1.TranslateData(Client2);
        DeleteFile(GetNotesFileName(Client1.HostName));
        CopyFile(CurrentNotesFileName, GetNotesFileName(Client1.HostName), False);
        DeleteFile(CurrentNotesFileName);
        try
          DataSet1 := TDbf.Create(Self);
          DataSet2 := TDbf.Create(Self);
          OpenDataSet(DataSet2, Client2.GetFullNameLab(PathDelim), sAdditionalTableName);
          if Dataset2.RecordCount > 0 then
          begin
            OpenDataSet(DataSet1, Client1.GetFullNameLab(PathDelim), sAdditionalTableName);
            DataSet1.DisableControls;
            DataSet1.EmptyTable;
            DataSet2.DisableControls;
            DataSet2.First;
            try
              while not DataSet2.Eof do
              begin
                DataSet1.Append;
                for C := 0 to DataSet1.Fields.Count - 1 do
                  DataSet1.Fields[C] := DataSet2.Fields[C];
                DataSet1.Post;
                DataSet2.Next;
              end;
               DataSet2.EmptyTable;
            finally
              DataSet2.EnableControls;
              DataSet1.EnableControls;
            end;
          end;
          DataSet1.Free;
          DataSet2.Free;
        except
          Application.HandleException(Self);
        end;
      end;
    end;
    ActiveLab.ListView.Selected := nil;
    ActiveLab.ListView.Selected := Item;
    ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);
  end;
end;

procedure TServerMainForm.Splitter1Moved(Sender: TObject);
begin
{$IFNDEF PCOT_USE_CLX}
  ActiveLab.ListView.Arrange(arAlignTop);
{$ENDIF}
  StatusBar.Panels[0].Width := IconViewPanel.Width + 2;
end;

procedure TServerMainForm.RexecServerCommand(AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
begin
  CS.Enter;
  try
    RexecServerProcessCommand(RexecServer, AThread, AStdError, AUserName,
      APassword, ACommand);
  finally
    CS.Leave;
  end;
end;

procedure TServerMainForm.ExitMenuItemClick(Sender: TObject);
begin
  Close;
end;

procedure TServerMainForm.AboutMenuItemClick(Sender: TObject);
var
  S: string;
begin
  S := sVersionStr + ' (c) 2004-2006 Hector Mauricio Rodriguez Segura';
{$IFDEF PCOT_USE_KASSANDRA}
  S := S + #13 + 'Build with kASS debug technology';
{$ENDIF}
  ShowMessage(S);
end;

procedure TServerMainForm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  C: Integer;
begin
  CanClose := True;
  if UIConfig.ReadBool('Config', 'ExitPrompt', True) then
    CanClose := QuestionDlg('ExitPromt') = drYes;
  if CanClose then
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if TClient(ActiveLab.ListView.Items[C].Data).MustCobrar then
      begin
        CanClose := QuestionDlg('MustTax') = drYes;
        Break;
      end;
end;

procedure TServerMainForm.ShowStatusBarMenuItemClick(Sender: TObject);
begin
{$IFDEF PCOT_USE_CLX}
  ShowStatusBarMenuItem.Checked := not ShowStatusBarMenuItem.Checked;
{$ENDIF}
  StatusBar.Visible := ShowStatusBarMenuItem.Checked;
end;

{$IFNDEF PCOT_USE_CLX}
procedure TServerMainForm.HMShowCobrarForm(var Msg: TMessage);
begin
  if Cobrar(CurrentClient.AllowedTime, CurrentClient.GetFullName) then
  begin
    CurrentClient.MustCobrar := False;
    RepaintClientIcon(CurrentClient);
    UpdateIconImageIndex(CurrentClient);
  end;
end;
{$ELSE}
function TServerMainForm.EventFilter(Sender: QObjectH; Event: QEventH): Boolean;
var
  EventType: QEventType;
  EventData: Pointer;
  Client: TClient;
  Item: {$IFDEF PCOT_USE_CLX}TIconViewItem{$ELSE}TListItem{$ENDIF};
  C: Integer;
begin
  EventType := QEvent_type(Event);
  if EventType = QEventType_ShowCobrarForm then
  begin
    if Cobrar(CurrentClient.AllowedTime, CurrentClient.GetFullName) then
    begin
      CurrentClient.MustCobrar := False;
      RepaintClientIcon(CurrentClient);
      UpdateIconImageIndex(CurrentClient);
    end;
    Result := True;
    Exit;
  end else
  if EventType = QEventType_UpdateItemsImage then
  begin
    EventData := QCustomEvent_data(QCustomEventH(Event));
    if EventData <> nil then
    begin
      Client := TClient(EventData);
      for C := 0 to ListView.Items.Count - 1 do
      begin
        Item := ListView.Items[C];
        if Item.Data = Client then
        begin
          case Client.Status of
            csUnknow: Item.ImageIndex := 1;
            csFreeTime,
            csCountDown: Item.ImageIndex := 0;
            csVacant: Item.ImageIndex := 2;
          end;
          Break;
        end;
      end;
    end;
    Result := True;
    Exit;
  end;
  Result := inherited EventFilter(Sender, Event);
end;

procedure TServerMainForm.CambiarEstilo(Sender: TObject);
begin
  Application.Style.DefaultStyle := TDefaultStyle(TMenuItem(Sender).Tag);
  TMenuItem(Sender).Checked := True;
  UIConfig.WriteString('Status', 'GUIStyle', TMenuItem(Sender).Caption)
end;

{$ENDIF}

procedure TServerMainForm.UpdateIconImageIndex(Client: TClient);
begin
{$IFDEF PCOT_USE_CLX}
  QApplication_postEvent(Handle,
    QCustomEvent_create(QEventType_UpdateItemsImage, Client));
{$ENDIF}
{$IFNDEF PCOT_USE_CLX}
  ActiveLab.ListView.Arrange(arAlignTop);
  ActiveLab.ListView.CustomSort(nil, 0);
{$ENDIF}
end;

procedure TServerMainForm.CheckIfYaCobrada(aClient: TClient = nil);
begin
  if aClient = nil then
    aClient := CurrentClient;
  if aClient.MustCobrar then
    if not Cobrar(aClient.AllowedTime, aClient.GetFullName) then
      SysUtils.Abort;
  aClient.MustCobrar := False;
  RepaintClientIcon(aClient);
  UpdateIconImageIndex(aClient);
end;

procedure TServerMainForm.DataSetCalcFields(DataSet: TDataSet);
begin
  DataSetTiempoUsoStr.Value := SecToStr(DataSetTiempoUso.Value);
  DataSetFechaStr.Value := DateToStr(DataSetFecha.Value);
  DataSetHoraStr.Value := TimeToStr(DataSetFecha.Value);
end;

procedure TServerMainForm.AddDatasetEntry(const TiempoUso: Cardinal;
  const MontoCobrado: Double);
begin
  if DataSet.Active then
  begin
    DataSet.Append;
    DataSetFecha.Value := Now;
    DataSetTiempoUso.Value := TiempoUso;
    DataSetMontoCobrado.Value := MontoCobrado;
    DataSet.Post;
  end;
end;

procedure TServerMainForm.AddDatasetOtrEntries;
begin
  AdDataSetTmp.DisableControls;
  try
    AdDataSetTmp.First;
    OpenDataSet(tblRegistroVentas, CurrentClient.GetFullNameLab(PathDelim), sRecordOtrTableName);
    while not AdDataSetTmp.Eof do
    begin
      tblRegistroVentas.Append;
      tblRegistroVentasFECHA.Value := Date;
      tblRegistroVentasCANTIDAD.Value := AdDataSetTmpCANTIDAD.Value;
      tblRegistroVentasDESCRIPCIO.Value := AdDataSetTmpDESCRIPCIO.Value;
      tblRegistroVentasPRECIO.Value := AdDataSetTmpPRECIO.Value;
      AdDataSetTmp.Next;
    end;
    try tblRegistroVentas.Post; except end;
    tblRegistroVentas.Close;
  finally
    AdDataSetTmp.EnableControls;
  end;
end;

procedure TServerMainForm.UpdateInfoPageValues;
var
  TotalUso: Int64;
  MontoTotal: Double;
  BookMark: TBookmark;
begin
  DataSet.DisableControls;
  BookMark := DataSet.GetBookmark;
  try
    DataSet.First;
    TotalUso := 0;
    MontoTotal := 0;
    while not DataSet.Eof do
    begin
      TotalUso := TotalUso + Cardinal(DataSetTiempoUso.Value);
      MontoTotal := MontoTotal + DataSetMontoCobrado.Value;
      DataSet.Next;
    end;
  finally
    DataSet.GotoBookmark(BookMark);
    DataSet.FreeBookmark(BookMark);
    DataSet.EnableControls;
  end;
  TiempoTotalLbl.Caption := SecToStr(TotalUso);
  TotalRecaudadoLbl.Caption := FormatCurr(MontoTotal);
end;

procedure TServerMainForm.DataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  D1, D2, D3: Integer;
begin
  D1 := DateTimeToTimeStamp(DataSetFecha.Value).Date;
  D2 := DateTimeToTimeStamp(DatePicker1.Date).Date;
  D3 := DateTimeToTimeStamp(DatePicker2.Date).Date;
  Accept := (D1 >= D2) and (D1 <= D3);
end;

procedure TServerMainForm.UpdateDataSetFiltered(Sender: TObject);
begin
  DataSet.DisableControls;
  try
    DataSet.Filtered := not DataSet.Filtered;
    DataSet.Filtered := not DataSet.Filtered;
  finally
    DataSet.EnableControls;
  end;
  UpdateInfoPageValues;
end;

procedure TServerMainForm.ResetDatePickerValues;
begin
  DatePicker1.Date := Date;
  DatePicker2.Date := Date;
  UpdateDataSetFiltered(nil);
end;

procedure TServerMainForm.PrintReportBtnClick(Sender: TObject);
var
  Title: string;
begin
  if FilterInfoChk.Checked then
  begin
    if Trunc(DatePicker1.Date) = Trunc(DatePicker2.Date) then
      Title := CurrentClient.HostName + ' - ' + DateToStr(DatePicker1.Date)
    else
      Title := CurrentClient.HostName + ' - ' + LangStr('From') + ' ' + DateToStr(DatePicker1.Date) +
        ' ' + LangStr('To') + ' ' + DateToStr(DatePicker2.Date);
  end else
    Title := CurrentClient.HostName;
  PrintGrid(DBGrid, Title, TiempoTotalLbl.Caption, TotalRecaudadoLbl.Caption);
end;


procedure TServerMainForm.SendMsgAllMenuItemClick(Sender: TObject);
var
  S: string;
  Client: TClient;
  C: Integer;
begin
  S := '';
  if EnviarMensaje(LangStr('AllMachines'), S) and (S <> '') then
  begin
    Screen.Cursor := crHourGlass;
    try
      for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      begin
        try
          Client := TClient(ActiveLab.ListView.Items[C].Data);
          if Client.Status <> csUnknow then
          begin
            StatusBar.Panels[1].Text := LangStrFormat('SendingMsgTo', [Client.GetFullName]);
            Application.ProcessMessages;
            Client.SendMessage(S);
          end;
        except
          Application.HandleException(Self);
        end;
      end;
    finally
      StatusBar.Panels[1].Text := '';
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TServerMainForm.PowerOffAllMenuItemClick(Sender: TObject);
var
  Client: TClient;
  C: Integer;
  PowerOffAvaliable: Boolean;
  CStatus: Set of TClientStatus;
begin
  PowerOffAvaliable := Sender = PowerOffAllAvaliableMenuItem;
  if (QuestionDlg('PowerOffAllPrompt') = drYes) and
    (PowerOffAvaliable or (QuestionDlg('PowerOffAllWarning') = drYes)) then
    begin
      if PowerOffAvaliable then
        CStatus := [csUnknow] + csInUse
      else
        CStatus := [csUnknow];
      Screen.Cursor := crHourGlass;
      try
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        begin
          try
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            if not (Client.Status in CStatus) then
            begin
              StatusBar.Panels[1].Text := LangStrFormat('PowerOffing', [Client.GetFullName]);
              Application.ProcessMessages;
              Client.PowerOffClient;
              RepaintClientIcon(Client, Client = CurrentClient);
            end;
          except
            Application.HandleException(Self);
          end;
        end;
      finally
        StatusBar.Panels[1].Text := '';
        Screen.Cursor := crDefault;
      end;
    end;
end;

procedure TServerMainForm.RestartAllMenuItemClick(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  if (QuestionDlg('RestartAllPrompt') = drYes) and
    (QuestionDlg('RestartAllWarning') = drYes) then
    begin
      Screen.Cursor := crHourGlass;
      try
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        begin
          try
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            if Client.Status <> csUnknow then
            begin
              StatusBar.Panels[1].Text := LangStrFormat('Restarting', [Client.GetFullName]);
              Application.ProcessMessages;
              Client.RestartClient;
              RepaintClientIcon(Client, Client = CurrentClient);
            end;
          except
            Application.HandleException(Self);
          end;
        end;
      finally
        StatusBar.Panels[1].Text := '';
        Screen.Cursor := crDefault;
      end;
    end;
end;

procedure TServerMainForm.SetBackgroundAllMenuItemClick(Sender: TObject);
var
  C: Integer;
  Client: TClient;
  OpenPictureDlg: TOpenDialog;
begin
{$IFDEF PCOT_USE_CLX}
  OpenPictureDlg := TOpenDialog.Create(Self);
{$IFDEF LINUX}
  OpenPictureDlg.Options := OpenPictureDlg.Options + [ofPreview, ofAutoPreview];
{$ENDIF}
{$ELSE}
  OpenPictureDlg := TOpenPictureDialog.Create(Self);
{$ENDIF}
  try
    OpenPictureDlg.Filter := GetLangFileFilter(['AllImagesFilter', 'JPGFilter', 'PNGFileFilter']) ;
    if OpenPictureDlg.Execute then
    begin
      Screen.Cursor := crHourGlass;
      try
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        begin
          try
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            if Client.Status <> csUnknow then
            begin
              StatusBar.Panels[1].Text := LangStrFormat('ChangingBackground', [Client.GetFullName]);
              Application.ProcessMessages;
              if Sender = SetDesctopWallpaperAllMenuItem then
                Client.SetDesktopWallpaper(OpenPictureDlg.FileName)
              else
                Client.SetBackGrount(OpenPictureDlg.FileName);
            end;
          except
            Application.HandleException(Self);
          end;
        end;
      finally
        StatusBar.Panels[1].Text := '';
        Screen.Cursor := crDefault;
      end;
    end;
  finally
    OpenPictureDlg.Free;
  end;
end;

procedure TServerMainForm.ShowReportMenuItemClick(Sender: TObject);
begin
  with TReporteGlobalForm.Create(Self) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TServerMainForm.CheckIfResponde(aClient: TClient = nil);
var
  aStatus: Integer;
begin
  if IsShiftPressed then
    Exit;
  if aClient = nil then
    aClient := CurrentClient;
  if aClient.Status = csUnknow then
  begin
    if not aClient.GetStatus(aStatus) then
    begin
      ErrorDlg('DontRespond2', [aClient.HostName]);
      if UIConfig.ReadBool('Config', 'AbortOnNoResponce', False) then
        SysUtils.Abort;
    end;
  end;
end;

procedure TServerMainForm.FullScreenSSBtnClick(Sender: TObject);
begin
  if ScreenShotImage.Picture.Graphic <> nil then
    with TFullScreenSSForm.Create(Self) do Show;
end;

procedure TServerMainForm.FilterInfoChkClick(Sender: TObject);
begin
  DataSet.Filtered := FilterInfoChk.Checked;
  DatePicker1.Enabled := FilterInfoChk.Checked;
  DatePicker2.Enabled := FilterInfoChk.Checked;
  UpdateInfoPageValues;
end;

procedure TServerMainForm.ShowOptionsMenuItemClick(Sender: TObject);
var
  DefStartCounter, DefClientCount, DefClientPort: Integer;
begin
  if Config.ReadBool('GUI', 'NoConfigDialog', True) then
  begin
    if QuestionDlg('NoConfigDialogMsg', [GetConfigFileName]) = drNo then
    begin
{$IFDEF MSWINDOWS}
      if IsShiftPressed then
        ShellExecute(Handle, nil, PChar(GetConfigFileName), nil, nil, SW_SHOW);
{$ENDIF}
      Abort;
    end;
  end;
  with TConfigForm.Create(Self) do
  try
    DefStartCounter := ActiveLab.ConfigFile.ReadInteger('Clients', 'StartCounter', 1);
    DefClientCount := ActiveLab.ConfigFile.ReadInteger('Clients', 'ClientCount', 4);
    DefClientPort := ActiveLab.ConfigFile.ReadInteger('Clients', 'Port', 5120);
    HostNameFormatEdit.Text := ActiveLab.ConfigFile.ReadString('Clients', 'HostNameFormat', 'Compu%d');
    StartCounterEdit.Text := IntToStr(DefStartCounter);
    ClientCountEdit.Text := IntToStr(DefClientCount);
    ClientPortEdit.Text := IntToStr(DefClientPort);
    ReadTarifas;
    if ShowModal = mrOk then
    begin
      ActiveLab.ConfigFile.WriteString('Clients', 'HostNameFormat', HostNameFormatEdit.Text);
      ActiveLab.ConfigFile.WriteInteger('Clients', 'StartCounter', StrToIntDef(StartCounterEdit.Text, DefStartCounter));
      ActiveLab.ConfigFile.WriteInteger('Clients', 'ClientCount', StrToIntDef(ClientCountEdit.Text, DefClientCount));
      ActiveLab.ConfigFile.WriteInteger('Clients', 'Port', StrToIntDef(ClientPortEdit.Text, DefClientPort));
      SaveTarifas;
    end;
  finally
    Free;
  end;
end;

procedure TServerMainForm.ShowMenuClick(Sender: TObject);
begin
  ShowReportMenuItem.Enabled := DataSet.Active;
end;

{$IFNDEF PCOT_USE_CLX}
procedure TServerMainForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.WinClassName := sMainClassName;
end;

procedure TServerMainForm.HMShowWindow(var Msg: TMessage);
begin
  if IsIconic(Application.Handle) then
    Application.Restore
  else begin
    Application.BringToFront;
    ForceForegroundWindow(Application.Handle);
  end;
end;

procedure TServerMainForm.HMHaltApp(var Msg: TMessage);
begin
  Halt(6);
end;
{$ENDIF}

function NStations(const NSt: Integer): string;
begin
  Result := Format('%d estaciones', [Nst]);
end;

procedure TServerMainForm.ModifyTimeCmdExecute(Sender: TObject);

  function CheckIfAlreadyInUse(aClient: TClient = nil): Boolean;
  begin
    if aClient = nil then
      aClient := CurrentClient;
    Result := (not (aClient.Status in csInUse)) or ((aClient.Status in csInUse) and
      (QuestionDlg('AlreadyInUsePrompt', [aClient.HostName]) = drYes));
  end;

var
  Time: Cardinal;
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CheckIfResponde;
    CheckIfYaCobrada;
    Time := GetTime(ClientIdPanel.Caption);
    if (Time <> LimitFrmCanceled) and CheckIfAlreadyInUse then
    begin
      CurrentClient.ClearAllowedTimeClient;
      CurrentClient.StartTimer(Time);
    end;
    Exit;
  end;

  Time := GetTime(NStations(ActiveLab.ListView.SelCount));
  if (Time <> LimitFrmCanceled) then
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      try
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        if Client.Status <> csUnknow then
        begin
          CheckIfYaCobrada(Client);
          StatusBar.Panels[1].Text := LangStr('SettingTime',
            'Cambiando tiempo de ' + Client.HostName);
          Application.ProcessMessages;
          if CheckIfAlreadyInUse(Client) then
          begin
            Client.ClearAllowedTimeClient;
            Client.StartTimer(Time);
          end;
        end;
      except
        Application.HandleException(Self);
      end;
  StatusBar.Panels[1].Text := '';
end;

procedure TServerMainForm.SendMessageCmdExecute(Sender: TObject);
var
  S: string;
  C: Integer;
  Client: TClient;
begin
  S := '';
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CheckIfResponde;
    if EnviarMensaje(CurrentClient.GetFullName, S) and (S <> '') then
        CurrentClient.SendMessage(S);
    Exit;
  end;

  if EnviarMensaje(NStations(ActiveLab.ListView.SelCount), S) and (S <> '') then
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      try
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        StatusBar.Panels[1].Text := LangStr('SendingMessageTo',
          'Enviando mensaje a ' + Client.HostName);
        Application.ProcessMessages;
        if Client.Status <> csUnknow then
          Client.SendMessage(S);
      except
        Application.HandleException(Self);
      end;
  StatusBar.Panels[1].Text := '';
end;

procedure TServerMainForm.StopLockCmdExecute(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  if UIConfig.ReadBool('Config', 'BloquearSinCobrar', False) then
    if IsShiftPressed then
    begin
      for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        if ActiveLab.ListView.Items[C].Selected then
        try
          Client := TClient(ActiveLab.ListView.Items[C].Data);
          StatusBar.Panels[1].Text := LangStr('StopingTimeOf',
            'Deteniendo tiempo de ' + Client.HostName);
          Application.ProcessMessages;
          if Client.Status <> csUnknow then
            Client.StopTimer;
        except
          Application.HandleException(Self);
        end;
      StatusBar.Panels[1].Text := '';
      Exit;
    end;

  if CurrentClient.Status = csVacant then
    Exit;
  CheckIfResponde;
  if Cobrar(CurrentClient.ElapsedTime, CurrentClient.GetFullName) then
    CurrentClient.StopTimer;
end;

procedure TServerMainForm.RestartCmdExecute(Sender: TObject);

  function CheckIfInUse(aClient: TClient = nil): Boolean;
  begin
     Result := True;
     if aClient = nil then
       aClient := CurrentClient;
     if (aClient.Status in csInUse) then
       Result := (QuestionDlg(aClient.HostName + ' se encuentra en uso. ¿Está seguro que desea reiniciar ' +
         aClient.HostName + '?') = drYes);
  end;

var
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CheckIfResponde;
    if (QuestionDlg('RestartPrompt', [CurrentClient.HostName]) = drYes) and
      CheckIfInUse and CurrentClient.RestartClient then
      begin
        RepaintClientIcon(CurrentClient);
        UpdateIconImageIndex(CurrentClient);
      end;
    Exit;
  end;

  if (QuestionDlg('¿Está seguro que desea reiniciar ' +
    NStations(ActiveLab.ListView.SelCount) + '?') = drYes) then
  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
    if ActiveLab.ListView.Items[C].Selected then
    try
      Client := TClient(ActiveLab.ListView.Items[C].Data);
      StatusBar.Panels[1].Text := LangStr('Restarting',
        'Reiniciando ' + Client.HostName);
      Application.ProcessMessages;
      if (Client.Status <> csUnknow) and CheckIfInUse(Client) then
      begin
        Client.RestartClient;
        RepaintClientIcon(Client, Client = CurrentClient);
      end;
    except
      Application.HandleException(Self);
    end;

  StatusBar.Panels[1].Text := '';
  RepaintClientIcon(CurrentClient);
  UpdateIconImageIndex(CurrentClient);
end;

procedure TServerMainForm.PowerOffCmdExecute(Sender: TObject);

  function CheckIfInUse(aClient: TClient = nil): Boolean;
  begin
     Result := True;
     if aClient = nil then
       aClient := CurrentClient;
     if (aClient.Status in csInUse) then
       Result := (QuestionDlg(aClient.HostName + ' se encuentra en uso. ¿Está seguro que desea apagar ' +
         aClient.HostName + '?') = drYes);
  end;

var
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CheckIfResponde;
    if (QuestionDlg('PowerOffPrompt', [CurrentClient.HostName]) = drYes) and
      CheckIfInUse and CurrentClient.PowerOffClient then
      begin
        RepaintClientIcon(CurrentClient);
        UpdateIconImageIndex(CurrentClient);
      end;
    Exit;
  end;

  if (QuestionDlg('¿Está seguro que desea apagar ' +
    NStations(ActiveLab.ListView.SelCount) + '?') = drYes) then
  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
    if ActiveLab.ListView.Items[C].Selected then
    try
      Client := TClient(ActiveLab.ListView.Items[C].Data);
      StatusBar.Panels[1].Text := LangStr('Powerofing',
        'Apagando ' + Client.HostName);
      Application.ProcessMessages;
      if (Client.Status <> csUnknow) and CheckIfInUse(Client) then
      begin
        Client.PowerOffClient;
        RepaintClientIcon(Client, Client = CurrentClient);
      end;
    except
      Application.HandleException(Self);
    end;

  StatusBar.Panels[1].Text := '';
  RepaintClientIcon(CurrentClient);
  UpdateIconImageIndex(CurrentClient);
end;

procedure TServerMainForm.ShowSistemInfoCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  InfoDlg('SystemInfo', [CurrentClient.HostName, CurrentClient.GetOSInfo]);
end;

procedure TServerMainForm.ShowTimerCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  CurrentClient.ShowTimerForm;
end;

procedure TServerMainForm.ListViewPopupMenuPopup(Sender: TObject);
begin
  if CurrentClient = nil then
   SysUtils.Abort;

   N12.Visible := IsShiftPressed;
   Keylog1.Visible := N12.Visible;
end;

procedure TServerMainForm.HideTimerCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  CurrentClient.HideTimerForm;
end;

procedure TServerMainForm.ShowTimerCmdUpdate(Sender: TObject);
begin
  ShowTimerCmd.Enabled := (CurrentClient <> nil) and
    (CurrentClient.Status in csInUse);
end;

procedure TServerMainForm.HideTimerCmdUpdate(Sender: TObject);
begin
  HideTimerCmd.Enabled := (CurrentClient <> nil) and
    (CurrentClient.Status in csInUse);
end;

procedure TServerMainForm.GetVersionCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  InfoDlg('ClientVersion', [CurrentClient.HostName, CurrentClient.GetVersion]);
end;

procedure TServerMainForm.AdDataSetTmpCalcFields(DataSet: TDataSet);
begin
  AdDataSetTmpTotal.Value := AdDataSetTmpPRECIO.Value * AdDataSetTmpCANTIDAD.Value;
end;

procedure TServerMainForm.AdDataSetTmpAfterPost(DataSet: TDataSet);
begin
  CalcularAddTotal;
end;

function TServerMainForm.CalcularAddTotal: Double;
var
  Bookmark: TBookmark;
begin
  Result := 0;
  Bookmark := AdDataSetTmp.GetBookmark;
  AdDataSetTmp.DisableControls;
  try
    AdDataSetTmp.First;
    while not AdDataSetTmp.Eof do
    begin
      Result := Result + AdDataSetTmpTotal.Value;
      AdDataSetTmp.Next;
    end;
    AdDataSetTmp.GotoBookmark(Bookmark);
  finally
    AdDataSetTmp.EnableControls;
    AdDataSetTmp.FreeBookmark(Bookmark);
  end;
  TotalAdicionalLbl.Caption := FormatCurr(Result);
end;

procedure TServerMainForm.AddDatasetDBGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{$IFNDEF PCOT_USE_CLX}
  if (Key = VK_RETURN) and (AdDataSetTmp.State in [dsInsert, dsEdit]) then
    AdDataSetTmp.Post;
{$ENDIF}
end;

procedure TServerMainForm.ClearAdddataSet;
var
  DataSet: TDBF;
begin
  DataSet := TDBf(AddDatasetDBGrid.DataSource.DataSet);
  DataSet.EmptyTable;
  DataSet.Close;
  DataSet.Open;
end;

function TServerMainForm.GetNotesFileName(const HostName: string): string;
begin
  Result := IncludeTrailingPathDelimiter(GetDataPath + HostName) +
    'notes.txt';
end;

function TServerMainForm.CurrentNotesFileName: string;
begin
  Result := GetNotesFileName(CurrentClient.GetFullNameLab(PathDelim));
end;

procedure TServerMainForm.Memo1Exit(Sender: TObject);
begin
  Memo1.Lines.SaveToFile(CurrentNotesFileName);
end;

procedure TServerMainForm.Congelarpantalla1Click(Sender: TObject);
begin
  CurrentClient.FreezyScreen(True);
end;

procedure TServerMainForm.Descongelarpantall1Click(Sender: TObject);
begin
  CurrentClient.FreezyScreen(False);
end;

procedure TServerMainForm.SaveAllClientsStatus;
var
  C: Integer;
begin
  for C := 0 to ClientList.Count - 1 do
    SaveStatusFile(TClient(ClientList[C]));
end;

procedure TServerMainForm.TimerOnTimer(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  for C := 0 to ClientList.Count - 1 do
  begin
    Client := TClient(ClientList[C]);
    if ((Client = CurrentClient) and (Client.Status in csInUse)) or
      (Client.Status = csCountDown) then
        Client.UpdateTimer;
  end;
  Inc(FSaveStatusFileCount);
  if FSaveStatusFileCount = 60 then
  begin
    FSaveStatusFileCount := 0;
    SaveAllClientsStatus;
  end;
end;


procedure TServerMainForm.ShowControlTabCmdExecute(Sender: TObject);
begin
  PageControl.ActivePage := ControlTabSheet;
  PageControlChange(PageControl);
end;

procedure TServerMainForm.ShowScreenTabCmdExecute(Sender: TObject);
begin
  PageControl.ActivePage := ScreenShotTabSheet;
  PageControlChange(PageControl);
end;


procedure TServerMainForm.ShowInfoTabCmdExecute(Sender: TObject);
begin
  PageControl.ActivePage := InfoTabSheet;
  PageControlChange(PageControl);
end;

procedure TServerMainForm.ClientSysInfoLabelsSetUknow;
begin
  OSLabel.Caption := LangStr('Unknow');
  UsrLabel.Caption := OSLabel.Caption;
  Memlabel.Caption := OSLabel.Caption;
  ResourceLabel.Caption := OSLabel.Caption;
  ProcLabel.Caption := OSLabel.Caption;
end;

procedure TServerMainForm.UpdateClientSysInfoLabels;
var
  S, S2: String;
begin
  if (CurrentClient = nil) or (CurrentClient.Status = csUnknow) then
  begin
    ClientSysInfoLabelsSetUknow;
    Exit;
  end;
  try
    S := CurrentClient.GetOSInfo;
    OSLabel.Caption := ExtractStr(S, #13);
    OSLabel.Hint := OSLabel.Caption;
    UsrLabel.Caption := ExtractStr(S, #13);
    S2 := ExtractStr(S, #13);
    if S2[1] = 'Y' then
      UsrLabel.Caption := UsrLabel.Caption + ' (Admin)';
    UsrLabel.Hint := UsrLabel.Caption;
    MemLabel.Caption := ExtractStr(S, #13);
    MemLabel.Hint := MemLabel.Caption;
    ResourceLabel.Caption := ExtractStr(S, #13);
    ResourceLabel.Hint := ResourceLabel.Caption;
    ProcLabel.Caption := ExtractStr(S, #13);
    ProcLabel.Hint := ProcLabel.Caption;
  except
    ClientSysInfoLabelsSetUknow;
  end;
end;

procedure TServerMainForm.Button1Click(Sender: TObject);
begin
  UpdateClientSysInfoLabels;
end;

procedure TServerMainForm.SlowUpdateClientStatusCmdExecute(
  Sender: TObject);
var
  C: Integer;
  aStatus: Integer;
begin
  for C := 0 to ClientList.Count - 1 do
    with TClient(ClientList[C]) do
    begin
      StatusBar.Panels[1].Text := LangStr('GetingStatusClient', 'Geting status on ' + HostName);
      Application.ProcessMessages;
      GetStatus(aStatus);
      RepaintClientIcon(TClient(ClientList[C]));
    end;
  StatusBar.Panels[1].Text := '';
end;

procedure TServerMainForm.IconViewTabControlChange(Sender: TObject);
begin
  ActiveLab := FindLab(IconViewTabControl.Tabs[IconViewTabControl.TabIndex]);
  if ActiveLab.ListView.Selected <> nil then
    ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);
  ActiveLab.SetActive;
end;

procedure TServerMainForm.TabPosMenuItemClick(Sender: TObject);
begin
  with TMenuItem(Sender) do
  begin
    Checked := True;
    IconViewTabControl.TabPosition := TTabPosition(Tag);
    UIConfig.WriteInteger('Status', 'IconViewTabPosition', Tag);
  end;
end;

procedure TServerMainForm.ViewLabMenuItemClick(Sender: TObject);
begin
  IconViewTabControl.TabIndex :=IconViewTabControl.Tabs.IndexOf(TLab(TMenuItem(Sender).Tag).LabName);
  IconViewTabControlChange(IconViewTabControl);
end;

procedure TServerMainForm.ManualMenuItemClick(Sender: TObject);
begin
{$IFDEF MSWINDOWS}
  ShellExecute(Handle, nil, PChar(ExtractFilePath(ParamStr(0)) +
    'manual-pdf.pdf'), nil, nil, SW_NORMAL);
{$ENDIF}
end;

procedure TServerMainForm.StartTimeLblMouseEnter(Sender: TObject);
begin
  StartTimeLbl.Hint := 'Tiempo de uso real: ' +
    SecToStr(SecondsBetween(Now, CurrentClient.StartTime));
end;

procedure TServerMainForm.BlockedBackGroundMenuItemClick(Sender: TObject);
var
  OpenPictureDlg: TOpenPictureDialog;
  C: Integer;
  Client: TClient;
begin
{$IFDEF PCOT_USE_CLX}
  OpenPictureDlg := TOpenDialog.Create(Self);
{$IFDEF LINUX}
  OpenPictureDlg.Options := OpenPictureDlg.Options + [ofPreview, ofAutoPreview];
{$ENDIF}
{$ELSE}
  OpenPictureDlg := TOpenPictureDialog.Create(Self);
{$ENDIF}
  try
    OpenPictureDlg.Filter := GetLangFileFilter(['AllImagesFilter', 'JPGFilter', 'PNGFileFilter']) ;
    if OpenPictureDlg.Execute then
    begin
      for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      try
        if ActiveLab.ListView.Items[C].Selected then
        begin
          Client := TClient(ActiveLab.ListView.Items[C].Data);
          if Client.Status <> csUnknow then
          begin
            StatusBar.Panels[1].Text := LangStrFormat('ChangingBackground', [Client.GetFullName]);
            Application.ProcessMessages;
            if Sender = DesktopBackgroundMenuItem then
              Client.SetDesktopWallpaper(OpenPictureDlg.FileName)
            else
              Client.SetBackGrount(OpenPictureDlg.FileName);
          end;
        end;
      except
        Application.HandleException(Self);
      end;
      StatusBar.Panels[1].Text := '';
    end;
  finally
    OpenPictureDlg.Free;
  end;
end;

procedure TServerMainForm.VerKeylog1Click(Sender: TObject);
begin
  with TKeyLogForm.Create(Self) do
  try
    if not CurrentClient.GetKeylog(Pad.Lines) then
    begin
      ErrorDlg('Error al obtener el Keylog de ' + CurrentClient.HostName);
      Abort;
    end;
    Caption := Caption + ' - ' + CurrentClient.HostName;
    ShowModal;
  finally
    Free;
  end;
end;

procedure TServerMainForm.Borrarkeylog1Click(Sender: TObject);
var
  C, I: Integer;
  Errors: String;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    if QuestionDlg('¿Seguro que desea borrar el Keylog de ' +
      CurrentClient.HostName + '?') = drYes then
        if CurrentClient.DeleteKeyLog then
          InfoDlg('Keylog de ' + CurrentClient.HostName + ' borrado con exito')
        else
          ErrorDlg('Error al borrar el Keylog de ' + CurrentClient.HostName);
  end else
  if QuestionDlg('¿Seguro que desea borrar el Keylog de las maquinas seleccionadas?') = drYes then
  begin
    Errors := '';
    I := 0;
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      begin
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        if Client.Status <> csUnknow then
        try
          if Client.DeleteKeyLog then
            Inc(I)
          else
            Errors := Errors + '    ' + Client.HostName  + sLineBreak;
        except
          Errors := Errors + '    ' +  Client.HostName  + sLineBreak;
        end;
      end;
    if Errors <> '' then
      ErrorDlg('Error al borrar el Keylog de las siguientes maquinas:' +
        sLineBreak + sLineBreak + Errors)
    else
      InfoDlg('Borrado con exito el Keylog de ' + IntToStr(I) + ' maquinas');
  end;
end;



{$IFDEF LINUX}
var
  OldSignalHandler: Integer;

procedure TestSignal(SigNum: Integer); cdecl;
begin
  try
    if (Application <> nil) then
    begin
      Application.BringToFront;
      if ServerMainForm <> nil then
      begin
        ServerMainForm.BringToFront;
        ServerMainForm.Show;
      end;
    end;
  except
    { NADA }
  end;
  if (OldSignalHandler <> 0) and (OldSignalHandler <> SIG_ERR) then
      TSignalHandler(OldSignalHandler)(SigNum);
end;

initialization
  OldSignalHandler := Integer(signal(SIGUSR1, TestSignal));
{$ENDIF}
end.
