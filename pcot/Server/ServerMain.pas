unit ServerMain;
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
 *  Ventana principal. Contiene la mayor parte del cuerpo del programa.
 *
 *)

{ $Id: ServerMain.pas,v 1.135 2007/12/08 01:33:16 ranametal Exp $ }

interface

{$I config.inc}

uses
  Windows, Messages,
  SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, ComCtrls,
  ExtCtrls, ToolWin, Menus, ImgList, StdCtrls, ExtDlgs, Grids, DBGrids,
  HMDBGrid, ActnList, HMDatePicker, Clipbrd, DB, IniFiles, IdBaseComponent,
  IdComponent, IdTCPServer, IdRemoteCMDServer,  IdRexecServer, IdContext,
  IdTCPClient, SyncObjs, IdAntiFreezeBase, IdAntiFreeze, ClientObject, Types,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, WinSpool, PrintMonitor, ShellAPI,
  Users, UInfoQueriesFrame, InternalChat, TB97Ctls, TB97,
  TB97Tlbr, TB97Tlwn{$IFDEF USE_CAJA},Caja{$ENDIF};

const
  WM_ICONTRAY = WM_USER + 4;
  HM_SHOW_COBRAR_FORM = WM_USER + 1;
  HM_SHOW_WINDOW = WM_USER + 2;
  HM_HALT_APP = WM_USER + 3;
  HM_CHAT_NOTIFY = WM_USER + 6;
  HM_CHAT_SERV_NOTIFY = WM_USER + 7;

  sMainClassName = 'HMPCOT-Server-ddf4d4b17879d3d18c0275fcfe4d494a';

type
  TServerMainForm = class(TForm)
    MainMenu1: TMainMenu;
    FileMenu: TMenuItem;
    ShowMenu: TMenuItem;
    HelpMenu: TMenuItem;
    ExitMenuItem: TMenuItem;
    AboutMenuItem: TMenuItem;
    StatusBar: TStatusBar;
    IdAntiFreeze1: TIdAntiFreeze;
    N1: TMenuItem;
    RestartAllMenuItem: TMenuItem;
    PowerOffAllMenuItem: TMenuItem;
    SendMsgAllMenuItem: TMenuItem;
    N2: TMenuItem;
    ShowStatusBarMenuItem: TMenuItem;
    SetBackgroundAllMenuItem: TMenuItem;
    ShowReportDailyMenuItem: TMenuItem;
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
    GetVersionCmd: TAction;
    N5: TMenuItem;
    N6: TMenuItem;
    Modificartiempo1: TMenuItem;
    N7: TMenuItem;
    Reiniciar1: TMenuItem;
    Apagar1: TMenuItem;
    AdDataSourceTmp: TDataSource;
    omarpantalla1: TMenuItem;
    N8: TMenuItem;
    Congelarpantalla1: TMenuItem;
    Descongelarpantall1: TMenuItem;
    Splitter1: TSplitter;
    ShowControlTabCmd: TAction;
    ShowScreenTabCmd: TAction;
    ShowInfoTabCmd: TAction;
    SlowUpdateClientStatusCmd: TAction;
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
    PowerOffAllAvaliableMenuItem: TMenuItem;
    N11: TMenuItem;
    SetBackgroundMenuItem: TMenuItem;
    BlockedBackGroundMenuItem: TMenuItem;
    DesktopBackgroundMenuItem: TMenuItem;
    SetDesctopWallpaperAllMenuItem: TMenuItem;
    N12: TMenuItem;
    Keylog1: TMenuItem;
    VerKeylog1: TMenuItem;
    Borrarkeylog1: TMenuItem;
    Reportes1: TMenuItem;
    Ventasdiarias1: TMenuItem;
    Ventasmensuales1: TMenuItem;
    Ventasanuales1: TMenuItem;
    N13: TMenuItem;
    Opcionesdereportes1: TMenuItem;
    SyncClientCmd: TAction;
    Sincronisar1: TMenuItem;
    Ventasporrangodefechayhora1: TMenuItem;
    GetScreenCmd: TAction;
    FreezyScreenCmd: TAction;
    UnFreezyScreenCmd: TAction;
    ChangeWallpaperCmd: TAction;
    ChangeLockBackgroundCmd: TAction;
    GrindPopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    NuevoLab1: TMenuItem;
    AdminisLabs1: TMenuItem;
    EliminarLab1: TMenuItem;
    N14: TMenuItem;
    dsPrintsDataSet: TDataSource;
    BasePanel: TPanel;
    ClientIdPanel: TPanel;
    Bevel1: TBevel;
    PageControl: TPageControl;
    ControlTabSheet: TTabSheet;
    Splitter2: TSplitter;
    TimePanel: TPanel;
    StartTimeLbl: TLabel;
    TimeLbl: TLabel;
    Panel1: TPanel;
    Splitter3: TSplitter;
    VentasBtn: TLabel;
    NotasLbl: TLabel;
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
    Panel6: TPanel;
    VentasDBGrid: THMDBGrid;
    Splitter4: TSplitter;
    PrintsDBGridPanel: TPanel;
    PrintsDBGrid: THMDBGrid;
    Label11: TLabel;
    ListViewImageList: TImageList;
    Pausar1: TMenuItem;
    PauseUnpauseClientCmd: TAction;
    Tiempodecadamaquina: TMenuItem;
    AnularClientCmd: TAction;
    PopupMenu1: TPopupMenu;
    Anulartiempo1: TMenuItem;
    Detenerycobrar1: TMenuItem;
    StartVNCCmd: TAction;
    Controlarcliente1: TMenuItem;
    EncendertodasWOL1: TMenuItem;
    PowerOnCmd: TAction;
    EncenderWOL1: TMenuItem;
    CommunicatingPanel: TPanel;
    CommunicatingAnimate: TAnimate;
    CommunicatingCancleBtn: TButton;
    CommunicatingLabel: TLabel;
    WaitLbl: TLabel;
    ImageList32x32Dis: TImageList;
    PowerOfScreenCmd: TAction;
    PowerOnScreenCmd: TAction;
    Apagar2: TMenuItem;
    EncenderWOL2: TMenuItem;
    Pantalla1: TMenuItem;
    N3: TMenuItem;
    N15: TMenuItem;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    StatusReportCmd: TAction;
    Inventario1: TMenuItem;
    ProdCodEdtSetFocusCmd: TAction;
    N16: TMenuItem;
    Imprimirreportedeestado1: TMenuItem;
    Cerrar1: TMenuItem;
    TrayIconMenu: TPopupMenu;
    Salir1: TMenuItem;
    Cerrar2: TMenuItem;
    N18: TMenuItem;
    Acercade1: TMenuItem;
    N19: TMenuItem;
    Restaurarventana1: TMenuItem;
    qryVentas: TZQuery;
    qryVentasId: TIntegerField;
    qryVentasMaquina: TStringField;
    qryVentasCajeroId: TIntegerField;
    qryVentasProdId: TStringField;
    qryVentasCantidad: TIntegerField;
    qryVentasDescripcion: TStringField;
    qryVentasTotal: TFloatField;
    Label13: TLabel;
    ClientVerLbl: TLabel;
    SendFileCmd: TAction;
    Enviararchivo1: TMenuItem;
    Administrar1: TMenuItem;
    Usuariosypermisos1: TMenuItem;
    Cambiarcontraseades1: TMenuItem;
    Cambiardeusuario1: TMenuItem;
    qryImpresiones: TZQuery;
    qryImpresionesMaquina: TStringField;
    qryImpresionesCajeroId: TIntegerField;
    qryImpresionesPrintId: TIntegerField;
    qryImpresionesFecha: TDateTimeField;
    qryImpresionesImpresora: TStringField;
    qryImpresionesDocumento: TStringField;
    qryImpresionesCopias: TIntegerField;
    qryImpresionesPaginas: TIntegerField;
    qryImpresionesTotalPaginas: TIntegerField;
    qryImpresionesTotal: TFloatField;
    Controldeenergia1: TMenuItem;
    N20: TMenuItem;
    SuspendClientCmd: TAction;
    HimbernateCmd: TAction;
    Hibernar1: TMenuItem;
    LoggoutCmd: TAction;
    Cerrarsesin1: TMenuItem;
    UndoCmd: TAction;
    qryImpresionesColor: TBooleanField;
    StartChatCmd: TAction;
    Iniciarchat1: TMenuItem;
    Chatinterno1: TMenuItem;
    Iniciarchatconotroadministrador1: TMenuItem;
    N21: TMenuItem;
    Ventanasdechat1: TMenuItem;
    N22: TMenuItem;
    Suspender1: TMenuItem;
    N23: TMenuItem;
    Dock971: TDock97;
    Toolbar971: TToolbar97;
    ToolbarButton971: TToolbarButton97;
    ToolbarButton972: TToolbarButton97;
    PauseTBtn: TToolbarButton97;
    Toolbar972: TToolbar97;
    ToolbarButton973: TToolbarButton97;
    ToolbarButton974: TToolbarButton97;
    ToolbarButton975: TToolbarButton97;
    ToolbarButton976: TToolbarButton97;
    Dock972: TDock97;
    Dock973: TDock97;
    Dock974: TDock97;
    Dock975: TDock97;
    Dock976: TDock97;
    Toolbar973: TToolbar97;
    ToolbarButton977: TToolbarButton97;
    ToolbarButton978: TToolbarButton97;
    ToolbarButton979: TToolbarButton97;
    ToolbarButton9712: TToolbarButton97;
    ToolbarSep971: TToolbarSep97;
    ToolbarSep972: TToolbarSep97;
    ToolbarSep973: TToolbarSep97;
    ToolbarButton9713: TToolbarButton97;
    Barrasdeherramientas1: TMenuItem;
    qryVentasPrecioCalc: TFloatField;
    qryVentasPrecios: TStringField;
    qryImpresionesPrecio: TFloatField;
    qryImpresionesPrecioCalc: TFloatField;
    Aciones1: TMenuItem;
    N24: TMenuItem;
    Caja1: TMenuItem;
    Abrircaja1: TMenuItem;
    Cerrarcaja1: TMenuItem;
    N25: TMenuItem;
    Consultar1: TMenuItem;
    Egresos1: TMenuItem;
    Nuevoegreso1: TMenuItem;
    Consultaregresos1: TMenuItem;
    Dock977: TDock97;
    Toolbar974: TToolbar97;
    ToolbarSep974: TToolbarSep97;
    ShowLookupCodFrmBtn: TButton;
    Toolbar975: TToolbar97;
    TarifaComboBox: TComboBox;
    Dock978: TDock97;
    N17: TMenuItem;
    ProdCodeEdt: TEdit97;
    Dock979: TDock97;
    Toolbar976: TToolbar97;
    Label1: TLabel;
    TiempoTotalLbl: TLabel;
    ToolbarSep975: TToolbarSep97;
    Label8: TLabel;
    TotalVentasLbl: TLabel;
    ToolbarSep976: TToolbarSep97;
    TotalPrintsCapLbl: TLabel;
    TotalPrintsLbl: TLabel;
    ToolbarSep977: TToolbarSep97;
    Label15: TLabel;
    TotalLbl: TLabel;
    IconViewPanel: TPanel;
    IconViewTabControl: TTabControl;
    TotalPaginasLbl: TLabel;
    N26: TMenuItem;
    Ventas1: TMenuItem;
    N27: TMenuItem;
    Cierregeneral1: TMenuItem;
    Ajustesdeinventario1: TMenuItem;
    qryVentasPrecio: TFloatField;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PageControlChange(Sender: TObject);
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
    procedure ExitMenuItemClick(Sender: TObject);
    procedure AboutMenuItemClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ShowStatusBarMenuItemClick(Sender: TObject);
    procedure SendMsgAllMenuItemClick(Sender: TObject);
    procedure PowerOffAllMenuItemClick(Sender: TObject);
    procedure RestartAllMenuItemClick(Sender: TObject);
    procedure SetBackgroundAllMenuItemClick(Sender: TObject);
    procedure ShowReportDailyMenuItemClick(Sender: TObject);
    procedure FullScreenSSBtnClick(Sender: TObject);
    procedure ShowOptionsMenuItemClick(Sender: TObject);
    procedure ModifyTimeCmdExecute(Sender: TObject);
    procedure SendMessageCmdExecute(Sender: TObject);
    procedure StopLockCmdExecute(Sender: TObject);
    procedure RestartCmdExecute(Sender: TObject);
    procedure PowerOffCmdExecute(Sender: TObject);
    procedure ShowSistemInfoCmdExecute(Sender: TObject);
    procedure ShowTimerCmdExecute(Sender: TObject);
    procedure ListViewPopupMenuPopup(Sender: TObject);
    procedure HideTimerCmdExecute(Sender: TObject);
    procedure DataSetChangeUpdateLabels(DataSet: TDataSet);
    procedure DBGridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Memo1Exit(Sender: TObject);
    procedure ShowControlTabCmdExecute(Sender: TObject);
    procedure ShowScreenTabCmdExecute(Sender: TObject);
    procedure ShowInfoTabCmdExecute(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SlowUpdateClientStatusCmdExecute(Sender: TObject);
    procedure IconViewTabControlChange(Sender: TObject);
    procedure TabPosMenuItemClick(Sender: TObject);
    procedure ManualMenuItemClick(Sender: TObject);
    procedure StartTimeLblMouseEnter(Sender: TObject);
    procedure VerKeylog1Click(Sender: TObject);
    procedure Borrarkeylog1Click(Sender: TObject);
    procedure Ventasdiarias1Click(Sender: TObject);
    procedure Ventasmensuales1Click(Sender: TObject);
    procedure Ventasanuales1Click(Sender: TObject);
    procedure Opcionesdereportes1Click(Sender: TObject);
    procedure SyncClientCmdExecute(Sender: TObject);
    procedure ShowReportDateRangeMenuItemClick(Sender: TObject);
    procedure GetScreenCmdExecute(Sender: TObject);
    procedure FreezyScreenCmdExecute(Sender: TObject);
    procedure UnFreezyScreenCmdExecute(Sender: TObject);
    procedure ChangeWallpaperCmdExecute(Sender: TObject);
    procedure UpdateClientCommandAction(Sender: TObject);
    procedure Agregar1Click(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure GrindPopupMenuPopup(Sender: TObject);
    procedure Splitter3Moved(Sender: TObject);
    procedure Splitter3Paint(Sender: TObject);
    procedure NuevoLab1Click(Sender: TObject);
    procedure EliminarLab1Click(Sender: TObject);
    procedure UpdateSSBtnClick(Sender: TObject);
    procedure PauseUnpauseClientCmdUpdate(Sender: TObject);
    procedure PauseUnpauseClientCmdExecute(Sender: TObject);
    procedure TiempodecadamaquinaClick(Sender: TObject);
    procedure Dsiponibles1Click(Sender: TObject);
    procedure AnularClientCmdExecute(Sender: TObject);
    procedure StartVNCCmdUpdate(Sender: TObject);
    procedure StartVNCCmdExecute(Sender: TObject);
    procedure EncendertodasWOL1Click(Sender: TObject);
    procedure PowerOnCmdExecute(Sender: TObject);
    procedure TimePanelResize(Sender: TObject);
    procedure CommunicatingCancleBtnClick(Sender: TObject);
    procedure ModifyTimeCmdUpdate(Sender: TObject);
    procedure PowerOnScreenCmdExecute(Sender: TObject);
    procedure StatusReportCmdExecute(Sender: TObject);
    procedure Inventario1Click(Sender: TObject);
    procedure ShowLookupCodFrmBtnClick(Sender: TObject);
    procedure ProdCodeEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ProdCodEdtSetFocusCmdExecute(Sender: TObject);
    procedure ProdCodEdtSetFocusCmdUpdate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Cerrar1Click(Sender: TObject);
    procedure Restaurarventana1Click(Sender: TObject);
    procedure qryVentasCalcFields(DataSet: TDataSet);
    procedure qryVentasNewRecord(DataSet: TDataSet);
    procedure qryImpresionesCalcFields(DataSet: TDataSet);
    procedure qryImpresionesNewRecord(DataSet: TDataSet);
    procedure SendFileCmdExecute(Sender: TObject);
    procedure qryImpresionesBeforeInsert(DataSet: TDataSet);
    procedure qryImpresionesBeforeDelete(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure Usuariosypermisos1Click(Sender: TObject);
    procedure Cambiarcontraseades1Click(Sender: TObject);
    procedure Administrar1Click(Sender: TObject);
    procedure Cambiardeusuario1Click(Sender: TObject);
    procedure qryVentasBeforeEdit(DataSet: TDataSet);
    procedure qryVentasBeforeInsert(DataSet: TDataSet);
    procedure qryImpresionesBeforeEdit(DataSet: TDataSet);
    procedure HimbernateCmdExecute(Sender: TObject);
    procedure LoggoutCmdExecute(Sender: TObject);
    procedure UndoCmdUpdate(Sender: TObject);
    procedure UndoCmdExecute(Sender: TObject);
    procedure qryImpresionesColorGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure StartChatCmdExecute(Sender: TObject);
    procedure Iniciarchatconotroadministrador1Click(Sender: TObject);
    procedure Chatinterno1Click(Sender: TObject);
    procedure Barrasdeherramientas1Click(Sender: TObject);
    procedure qryVentasFormatCurrField(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure TarifaComboBoxChange(Sender: TObject);
    procedure PrintsDBGridDblClick(Sender: TObject);
    procedure Abrircaja1Click(Sender: TObject);
    procedure Cerrarcaja1Click(Sender: TObject);
    procedure Consultar1Click(Sender: TObject);
    procedure Nuevoegreso1Click(Sender: TObject);
    procedure Consultaregresos1Click(Sender: TObject);
    procedure qryVentasDescripcionGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure qryImpresionesCopiasChange(Sender: TField);
    procedure qryVentasBeforePost(DataSet: TDataSet);
    procedure VentasDBGridDblClick(Sender: TObject);
    procedure qryImpresionesBeforePost(DataSet: TDataSet);
    procedure Ventas1Click(Sender: TObject);
    procedure Cierregeneral1Click(Sender: TObject);
    procedure Ajustesdeinventario1Click(Sender: TObject);
    procedure qryVentasPrecioGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure PrintsDBGridEditButtonClick(Sender: TObject);
  private
    FScreenShotImageDragPoint: TPoint;
    FNotifyIconData: TNotifyIconData;
    FSaveStatusFileCount: Integer;
    FOSInfoShowDialogBox: Boolean;
    FRexecServer: TIdRexecServer;
    FExitProgram: Boolean;
    FSilentExit: Boolean;
    FRegisteredServers: TStrings;
    procedure TimerOnTimer(Sender: TObject);
    procedure UpdateClientScreenShotImage;
    procedure UpdateTotalLabelValues;
    procedure UpdateDataSets;
    procedure HMShowCobrarForm(var Msg: TMessage); message HM_SHOW_COBRAR_FORM;
    procedure HMShowWindow(var Msg: TMessage); message HM_SHOW_WINDOW;
    procedure HMHaltApp(var Msg: TMessage); message HM_HALT_APP;
    procedure WMQueryEndSession(var Msg: TWMQueryEndSession); message WM_QUERYENDSESSION;
    procedure HMChatNotify(var Msg: TMessage); message HM_CHAT_NOTIFY;
    procedure HMChatServNotify(var Msg: TMessage); message HM_CHAT_SERV_NOTIFY;
    procedure CheckIfYaCobrada(aClient: TClient = nil);
    procedure CheckIfResponde(aClient: TClient = nil);
    procedure PrintNotifyLocal(Sender: TOBject; const Params: TPrintNotifyParams);
    procedure CenterCommunicatingPanel;
    procedure ShowCommunicatingPanel(Client: TClient);
    procedure HideCommunicatingPanel;
    procedure ReactivateRexecServer;
    procedure RexecServerCommand(AThread: TIdContext;
      AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
    //procedure RexecServerConnect(AContext: TIdContext);
    procedure AddRemoveNotifyIcon(const Add: Boolean);
    procedure WMIconTray(var Msg: TMessage); message WM_ICONTRAY;
    procedure ShowToolBarMenuItemClick(Sender: TObject);
    procedure InitAccionesMenu;
    procedure UpdateStatusBarUser;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    FLastClientAction: Integer;
    CurrentUser: TUser;
    CurrentClient: TClient;
    Config: TCustomIniFile;
    UIConfig: TCustomIniFile;
    PrintersMonitor: TPrintersMonitor;
    InfoQueryFrame: TInfoQueryFrame;
{$IFDEF USE_CAJA}
    FCaja: TCaja;
{$ENDIF}

    procedure UpdateItemIconCaption(Item: TListItem);
    procedure AppShowHint(var HintStr: string; var CanShow: Boolean; var HintInfo: THintInfo);
    procedure ListViewKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListViewGetImageIndex(Sender: TObject; Item: TListItem);
    procedure ListViewDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure ListViewDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ViewLabMenuItemClick(Sender: TObject);
    procedure ListViewDblClick(Sender: TObject);
    procedure ListViewCustomDrawItem(Sender: TCustomListView;
      Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
    procedure ListViewInfoTip(Sender: TObject; Item: TListItem;
      var InfoTip: String);
    procedure ListViewSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    procedure ListViewCompare(Sender: TObject; Item1, Item2: TListItem;
      Data: Integer; var Compare: Integer);
    procedure ListViewClick(Sender: TObject);
    procedure UpdateIconImageIndex(Client: TClient);
    procedure AddTiemposEntry(const FactId: Integer; const TiempoUso: Cardinal;
      const MontoCobrado: Double; const TarifaName, TarifacurSymb: string;
        HostName: string = '';  Fecha: TDateTime = 0; Hora: TDateTime = 0);
    procedure RepaintClientIcon(Client: TClient; UpdateLeftPanel: Boolean = True);
    { Client eventes }
    procedure ClientStartTimer(Sender: TObject);
    procedure ClientUpdateTimer(Sender: TObject);
    procedure ClientStopTimer(Sender: TObject);
    procedure ClientNotifyPrint(Sender: TObject; const AParams: TClientNotifyPrintParams);
    procedure ClientCommandThreadStart(Sender: TObject);
    procedure ClientCommandThreadFinish(Sender: TObject);
    procedure ShowCommunicatingPanelTimerTimer(Sender: TObject);
    function CalcularTotalTiempo(Client: TClient = nil): Double;
    function CalcularTotalVentas: Double;
    function CalcularTotalImpresiones: Double;
    procedure ClearVentasDataSet(Maquina: string = '');
    procedure ClearPrintsDataSet;
    function CurrentNotesFileName: string;
    function GetNotesFileName(const HostName: string): string;
    procedure AddVentasEntries(const FactId: Integer;
      const TarifaName, TarifaCurSymb: string; VentasQuery: TZQuery = nil);
    procedure CheckCantidadProdCorrecta(VentasQuery: TZQuery = nil);
    procedure AddPrintEntries(const FactId: Integer;
      const TarifaName, TarifaCurSymb: string);
    procedure SaveAllClientsStatus;
    procedure ClientSysInfoLabelsSetUknow;
    procedure UpdateClientSysInfoLabels; overload;
    procedure UpdateClientSysInfoLabels(S: string); overload;

    procedure StartMonitoringPrinters;
    function GetBasePanelRect: TRect;
    procedure ProsessThreadCommandResponse(Client: TClient;
      const Command, Response: string);
    function RexecServerPort: Integer;
    function GetRegisteredServers: TStrings;
    function InitUser: Boolean;
    procedure CheckUserPerm(Perm: Boolean);
    procedure ReloadUserData;
    procedure ActivateRexecServer;
    procedure InitDefaultUser;
    procedure ChatFromClient(Client: TClient; ChatStr: string);
    procedure ChatFromServ(ChatStr: string);
    procedure PostChatFromClient(Client: TClient; const ChatStr: string);
    procedure PostChatFromServ(const ChatStr: string);
    function GetServHostPort(const HostName: string): Integer;
    procedure LoadTarifasList;
{$IFDEF USE_CAJA}
    function OpenCajaDialog: Boolean;
{$ENDIF}
    procedure AddClientData2Client(Source, Dest: TClient);
{$IFDEF USE_INV}
    procedure AddProductoTolist(const Cod: string;
      VentasQuery: TZQuery = nil);
{$ENDIF}
    procedure CreateInfoQueryFrame;
    procedure CheckCierreGeneral;
  end;

var
  ServerMainForm: TServerMainForm;
  DebugMode: Boolean;

const
  sVentasTableName = 'VentasTmp';
  sPrintsTableName = 'ImpresionesTmp';

procedure OpenTmpQuery(Query: TZQuery; const TableName, Maquina: string);
function CanNotRun: Boolean;
implementation

uses
  PermUtils, ShlObj,
{$IFDEF PCOT_USE_KASSANDRA}
  kassandra,
{$ENDIF}
  Utils, ULimit, IdStack, Commands,
  UCobrarForm, PrintDBGrid, UEnviarMsgForm, IdStreamVCL, IdCoderMIME,
  UFullScreenSSForm, UConfigForm, Threads, VisualUtils, ServerUtils, TypInfo,
  OnlineUpdate, Labs, Math, DateUtils, UModulo, UReporteMaquina, Reportes,
  USelectDateRange, URepOptions, ExceptionHandler, URemoteDesktopFFrm,
  {$IFDEF USE_INV}UProdInventFrm,{$ENDIF} USendFileFrm, ULogginFrm, UAdminUsers,
  UChangePasswordFrm, UServChatFrm, USelectListFrm, PreciosYTarifas,
  {$IFDEF USE_CAJA}UAbrirCajaFrm, UCerrarCajaFrm, UNuevoEgresoFrm, UConsultarCajaMov,
  UConsultarEgresosFrm, UCierreGeneral,{$ENDIF}UVentasFrame, UVentasFrm,
  UInvAjuste, UAnularTiempoFrm;


{$R *.dfm}                                                      

{ Utils }

function CanNotRun: Boolean;

  function IsRunning: Boolean;
  var
    WinHandle: HWND;
  begin
    if FindCmdLineSwitch('multinst') then
    begin
      Result := False;
      Exit;
    end;

    if DebugMode or FindCmdLineSwitch('mi') then
    begin
      Result := False;
      Exit;
    end;
    WinHandle := FindWindow(sMainClassName, nil);
    Result := IsWindow(WinHandle);
    if Result then
      PostMessage(WinHandle, HM_SHOW_WINDOW, 0, 0);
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
      SetFileACL(S, SPermUserModify);
      Exit;
    end;
    Result := FindCmdLineSwitch('CheckUpdate');
    if Result then
    begin
       if CheckForUpdate then
      begin
        { TODO: Implement user notification of new update avaliable }
      end;
      Exit;
    end;
    Result := FindCmdLineSwitch('CreateDB');
    if Result then
    begin
      with TModulo.Create(nil) do
      try
        CreateDatabaseIfNotExists;
      finally
        Free;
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

procedure OpenTmpQuery(Query: TZQuery; const TableName, Maquina: string);
begin
  Query.Close;
  Query.SQL.Text := Format('SELECT * FROM %s ' +
    'WHERE Maquina like ''%s'' ORDER BY Id', [TableName, Maquina]);
  Query.Open;
end;


{ TServerMainForm }

procedure TServerMainForm.RepaintClientIcon(Client: TClient;
  UpdateLeftPanel: Boolean = True);
var
  Item: TListItem;
  IconRect: TRect;
begin
  Item := TListItem(Client.Data);
   if Item = nil then
     Exit;

  IconRect := Item.DisplayRect(drBounds);
  InvalidateRect(ActiveLab.ListView.Handle, @IconRect, True);

  if UpdateLeftPanel then
  begin
    {if ActiveLab.ListView.SelCount = 1 then
    begin
      ActiveLab.ListView.Selected := nil;
      ActiveLab.ListView.Selected := Item;
    end;
    ListViewSelectItem(ActiveLab.ListView, Item, True);}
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
  RepaintClientIcon(TClient(Sender), Sender = CurrentClient);
  UpdateIconImageIndex(TClient(Sender));
  UpdateItemIconCaption(TClient(Sender).Data);
end;

procedure TServerMainForm.ClientStopTimer(Sender: TObject);
{var
  Dummy: Integer;}
begin
  if Sender = CurrentClient then
  begin
    TimePanel.Caption := LangStr('Available');
    TimeLbl.Caption := '';
    StartTimeLbl.Caption := '';
    {if CurrentClient.MustCobrar then
    begin
      if Cobrar(CurrentClient, CurrentClient.AllowedTime, FLastClientAction, Dummy) then
      begin
        CurrentClient.MustCobrar := False;
      end;
    end;}
  end;
  TClient(Sender).StartTime := -1;
  RepaintClientIcon(TClient(Sender), Sender = CurrentClient);
  UpdateIconImageIndex(TClient(Sender));
  UpdateItemIconCaption(TClient(Sender).Data);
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

procedure TServerMainForm.FormCreate(Sender: TObject);

  procedure TranslateColumns(DBGrid: TDBGrid);
  var
    C: Integer;
  begin
    for C := 0 to DBGrid.Columns.Count - 1 do
    with DBGrid.Columns[C] do
      Title.Caption := LangStr(FieldName, Title.Caption);
  end;

var
  S: string;
  C: Integer;
  MenuItem: TMenuItem;
  ToolBar: TToolbar97;
begin
{$IFNDEF USE_INV}
  FreeAndNil(Toolbar974);
{$ENDIF}
  ButtonsStayDown := False;
{$IF  sSpecialBuild = sConitecBuild}
  FLastClientAction := 2;
{$IFEND}
  try
    Config := TIniFile.Create(GetConfigFileName);

    if not Config.ReadBool('Config', 'EnableUsersSystem', False) then
      Application.ShowMainForm := not FindCmdLineSwitch('smtt');

    UIConfig := TIniFile.Create(GetUIConfigFileName);
    ReadReportOptions;
    Tiempodecadamaquina.Checked := UIConfig.ReadBool('Config', 'ShowTimeLabel', True);

    //ActivateRexecServer;
    {LangFileName := GetLangPath + UIConfig.ReadString('Config', 'Language',
      Config.ReadString('GUI', 'DefaultLang', 'Español')) + '.lng'; }

    with TTimer.Create(Self) do
    begin
      OnTimer := TimerOnTimer;
      Interval := 1000;
      Enabled := True;
    end;

    {SysImageList.Handle := SHGetFileInfo('', 0, SHInfo, SizeOf(TSHFileInfo),
      SHGFI_SYSICONINDEX or SHGFI_LARGEICON);}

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
    PrintsDBGridPanel.Height := UIConfig.ReadInteger('Status', 'PrintsDBGrid.Height', PrintsDBGridPanel.Height);

    Panel1.Height := UIConfig.ReadInteger('Status', 'AddPanelHeight',Panel1.Height);
    //Label1.Left := Panel1.Width - Memo1.Width;
    Splitter3Moved(nil);

    InitFont(Self);
    TranslateActionList(ControlActionList);
    TranslateTopMenu(MainMenu1);
    TranslePopupMenu(TabControlPopupMenu);
    TranslateControls(Self);
    //TranslateColumns(InfoDBGrid);
    Caption := LangStr('MainFormCaption', Caption);
    S := LangStr('CurrencyString', CurrencyString);
    if S <> 'SystemDefault' then
      CurrencyString := S;

    ControlTabSheet.TabVisible := Config.ReadBool('GUI', 'ControlButtonVisible', True);
    ScreenShotTabSheet.TabVisible := Config.ReadBool('GUI', 'ScreenButtonVisible', False);
    InfoTabSheet.TabVisible := Config.ReadBool('GUI', 'InfoButtonVisible', True);

    ShowControlTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'ControlButtonHotKey', 'F2'));
    ShowScreenTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'ScreenButtonHotKey', 'Ctrl+F3'));
    ShowInfoTabCmd.ShortCut := TextToShortCut(Config.ReadString('GUI', 'InfoButtonHotKey', 'F4'));

    Caption := UIConfig.ReadString('Config', 'MainWindowCaption',
      Config.ReadString('GUI', 'DefaultMainWindowCaption', Caption));

{$IF Declared(sSpecialBuild)}
    Caption := Caption + ' - ' + sSpecialBuild;
{$IFEND}

    Application.Title := Caption;
    Application.OnShowHint := AppShowHint;

    try CheckForUpdateNewProc except end;
  except
    Application.HandleException(Self);
    Halt(1);
  end;

  {if not TotalPrintsCapLbl.Visible then
  begin
    TotalCapLbl.Left := TotalPrintsCapLbl.Left;
    TotalLbl.Left := TotalCapLbl.Left + 52;
  end;}

  ///StartMonitoringPrinters;

  VentasDBGrid.LoadOptions;
  PrintsDBGrid.LoadOptions;

  CommunicatingPanel.Font := Font;
  AddRemoveNotifyIcon(True);
  RegLoadToolbarPositions(Self, 'Software\HM Software\pcot\toolbars');

  for C := 0 to ComponentCount - 1 do
    if Components[C] is TToolbar97 then
    begin
      ToolBar := TToolbar97(Components[C]);
      MenuItem := TMenuItem.Create(Self);
      MenuItem.Caption := ToolBar.Caption;
      MenuItem.OnClick := ShowToolBarMenuItemClick;
      MenuItem.Tag := Integer(ToolBar);
      Barrasdeherramientas1.Add(MenuItem);
    end;
  IconViewTabControl.Left := ClientWidth;
  InitAccionesMenu;

{$IFNDEF USE_CAJA}
  Caja1.Visible := False;
  Egresos1.Visible := False;
  N26.Visible := False;
{$ENDIF}
{$IFNDEF USE_INV}
  Ajustesdeinventario1.Visible := False;
  Inventario1.Visible := False;
  N24.Visible := False;
  Ventas1.Visible := False;
  N17.Visible := False;
{$ENDIF}
end;

procedure TServerMainForm.FormDestroy(Sender: TObject);
var
  C: Integer;
  VNCviewerWinHandle: HWND;
begin
  RegSaveToolbarPositions(Self, 'Software\HM Software\pcot\toolbars');
  FreeAndNil(InfoQueryFrame);

  if ClientList <> nil then
    for C := 0 to ClientList.Count - 1 do
    // Se cierran todas las ventanas del VNCViewer que esten abiertas
    begin
      VNCviewerWinHandle := FindVNCViewerWindow(TClient(ClientList[C]));
      if IsWindow(VNCviewerWinHandle) then
        PostMessage(VNCviewerWinHandle, WM_CLOSE, 0, 0);
    end;

  PrintsDBGrid.SaveOptions;
  VentasDBGrid.SaveOptions;

  UIConfig.WriteInteger('Status', 'NotesWidth', Memo1.Width);
  UIConfig.WriteInteger('Status', 'AddPanelHeight',Panel1.Height);
  UIConfig.WriteInteger('Status', 'PrintsDBGrid.Height', PrintsDBGridPanel.Height);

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
  PrintersMonitor.Free;
  FRegisteredServers.Free;

  while LabList <> nil do
    TLab(LabList[0]).Free;
  AddRemoveNotifyIcon(False);
  FreeAndNil(CurrentUser);
{$IFDEF USE_CAJA}
  FreeAndNil(FCaja);
{$ENDIF}
end;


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
    ('DontRespond', 'Communicating', 'Disabled', 'InUse', 'InUse', 'Available');
begin
  Client := TClient(Item.Data);
  InfoTip := LangStr(ClientStatusStr[Client.Status]);
end;

procedure TServerMainForm.ListViewSelectItem(Sender: TObject;
  Item: TListItem; Selected: Boolean);
begin
  if Item = nil then
    Exit;

  if (Item.Data = nil) or (not Selected) then
  begin
    HideCommunicatingPanel;
    Exit;
  end;

  CurrentClient := TClient(Item.Data);
  if DebugMode or IsShiftPressed or (CurrentClient.Status in [csUnknow, csDisabled]) then
    ClientIdPanel.Caption := CurrentClient.HostName
  else
    ClientIdPanel.Caption := CurrentClient.GetFullName;
  PageControl.Visible := True;
  ClientIdPanel.Visible := True;
  case CurrentClient.Status of
    csCommunicating:
        if CurrentClient.IsCommandTimeOut then
          ShowCommunicatingPanel(CurrentClient);
    csVacant:
      begin
        TimeLbl.Caption := '';
        StartTimeLbl.Caption := ''; 
        TimePanel.Caption := LangStr('Available');
        if CurrentClient.MustCobrar then
        begin
          PostMessage(Handle, HM_SHOW_COBRAR_FORM, 0, 0);
        end;
      end;
    csUnknow:
      begin
        TimeLbl.Caption := '';
        StartTimeLbl.Caption := '';
        TimePanel.Caption := LangStr('DontRespond');
      end;
    csDisabled:
      begin
        TimeLbl.Caption := '';
        StartTimeLbl.Caption := '';
        TimePanel.Caption := LangStr('Disabled', 'Inactivo');
      end

    else begin
      ClientUpdateTimer(CurrentClient);
      TimeLbl.Caption := LangStr('UsageTime');
      StartTimeLbl.Caption := LangStr('StartTime', 'Hora de inicio: ') + TimeToStr(CurrentClient.StartTime);
    end;
  end;

  if PageControl.ActivePage = ScreenShotTabSheet then
    UpdateClientScreenShotImage
  else if PageControl.ActivePage = InfoTabSheet then
  begin
    UpdateClientSysInfoLabels;
    if (InfoQueryFrame <> nil) and (InfoQueryFrame.FilterByHostInfoChk.Checked) then
      InfoQueryFrame.OpenQueries;
  end;
//  try
    if PageControl.ActivePage = InfoTabSheet then
      ;

    OpenTmpQuery(qryVentas, sVentasTableName, CurrentClient.HostName);
    OpenTmpQuery(qryImpresiones, sPrintsTableName, CurrentClient.HostName);
    //OpenDataSet(VentasDataSet, CurrentClient.GetFullNameLab(PathDelim), sVentasTableName);
    //OpenDataSet(PrintsDataSet, CurrentClient.GetFullNameLab(PathDelim), sPrintsTableName);
    try
      if FileExists(CurrentNotesFileName) then
        Memo1.Lines.LoadFromFile(CurrentNotesFileName)
      else
        Memo1.Clear;
    except
      Memo1.Clear;
    end;
    UpdateTotalLabelValues;
    {if InfoQueryFrame <> nil then
      InfoQueryFrame.ResetDatePickerValues;}
//  except
    { DATA }
//  end;
  UpdateItemIconCaption(Item);
end;

procedure TServerMainForm.PageControlChange(Sender: TObject);
begin
  ScreenShotImage.Picture.Graphic := nil;
  if InfoQueryFrame <> nil then
    InfoQueryFrame.CloseDataSets;
  ClientSysInfoLabelsSetUknow;
  if PageControl.ActivePage = ScreenShotTabSheet then
  begin
    if ShowScreenTabCmd.Enabled then
      UpdateClientScreenShotImage
    else
      PageControl.ActivePage := ControlTabSheet;
  end else
  if PageControl.ActivePage = InfoTabSheet then
  begin
    CreateInfoQueryFrame;
    InfoQueryFrame.OpenQueries;
    InfoQueryFrame.UpdateEnabledControls;
    Application.ProcessMessages;
    UpdateClientSysInfoLabels;
  end;
end;

procedure TServerMainForm.SaveSSBtnClick(Sender: TObject);
var
  SavePictureDlg: TOpenDialog;
begin
  SavePictureDlg := TSavePictureDialog.Create(Self);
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
begin
  CheckUserPerm(CurrentUser.CanTakeClientScreenshots);
  if (CurrentClient.Status in [csUnknow, csCommunicating]) or
    (CurrentClient.DisableCommandsToClient) then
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
      CurrentClient.LastScreenShootFileName := GetScreenShotFileName(CurrentClient.GetFullNameLab(PathDelim))
    else
      CurrentClient.LastScreenShootFileName := '';

    if CurrentClient.UseThreadCommand then
      CurrentClient.GetScreenShotStream
    else if not CurrentClient.GetScreenShot(ScreenShotImage.Picture.Bitmap,
      CurrentClient.LastScreenShootFileName) then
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


procedure TServerMainForm.ListViewCustomDrawItem(Sender: TCustomListView;
  Item: TListItem; State: TCustomDrawState; var DefaultDraw: Boolean);
var
  Canvas: TCanvas;
  Client: TClient;
begin
  if Item.Data = nil then
    Exit;
  Client := TClient(Item.Data);
  Canvas := Sender.Canvas;
  case Client.Status of        
    csUnknow: Canvas.Font.Color := clRed;
    csDisabled: Canvas.Font.Color := clBlue;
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
  Item: TListItem;
  Client: TClient;
begin
  Accept := False;
  if (Sender = ActiveLab.ListView) and (Source = ActiveLab.ListView) and (ActiveLab.ListView.SelCount = 1) and
    (TClient(ActiveLab.ListView.Selected.Data).Status in csInUse) then
  begin
    Item := ActiveLab.ListView.GetItemAt(X, Y);
    if Assigned(Item) and (Item <> ActiveLab.ListView.Selected) then
    begin
      Client := TClient(Item.Data);
      Accept := Client.Status in [csVacant, csDisabled] + csInUse;
    end;
  end;
end;

procedure TServerMainForm.ListViewDblClick(Sender: TObject);
begin
   case CurrentClient.Status of
     csVacant, csDisabled: ModifyTimeCmd.Execute;
     csFreeTime, csCountdown: StopLockCmd.Execute;
     csUnknow: SyncClientCmd.Execute;
   end;
end;

const
  sPCTimeSp = ':';
  sPCTime = '{_PC-TIME_}';


procedure GetAddTimeValues(S: string; var HostName: string;
  var TiempoUso: Cardinal; var Fecha, Hora: TDateTime);
begin
  { HostName:TiempoUso:Fecha:Hora }
  HostName := ExtractStr(S, sPCTimeSp);
  TiempoUso := StrToInt(ExtractStr(S, sPCTimeSp));
  Fecha := Trunc(StrToFloat(ExtractStr(S, sPCTimeSp)));
  Hora :=  Frac(StrToFloat(ExtractStr(S, sPCTimeSp)));
end;

procedure TransalateDataSets(const TableName, Host1, Host2: string);
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('UPDATE %s SET Maquina = ''%s'' WHERE Maquina like ''%s''',
      [TableName, Host1, Host2]);
    ExecSQL;
  finally
    Free;
  end;
end;

procedure TServerMainForm.ListViewDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  Item: TListItem;
  Client1, Client2: TClient;
begin
  if (Sender = ActiveLab.ListView) and (Source = ActiveLab.ListView) and (ActiveLab.ListView.SelCount = 1) then
  begin
    Item := ActiveLab.ListView.GetItemAt(X, Y);
    if Assigned(Item) and (Item <> ActiveLab.ListView.Selected) then
    begin
      Client1 := TClient(Item.Data);
      Client2 := TClient(ActiveLab.ListView.Selected.Data);
      if Client1.Status in [csVacant, csDisabled] then
      begin
        Client1.TranslateData(Client2);
        { TODO : Revisar por que PUTAS??!!!!! el archivo de notas no se traslada }
        DeleteFile(GetNotesFileName(Client1.HostName));
        CopyFile(GetNotesFileName(Client2.HostName), GetNotesFileName(Client1.HostName), False);
        DeleteFile(GetNotesFileName(Client2.HostName));
        try
          TransalateDataSets(sVentasTableName, Client1.HostName, Client2.HostName);
          TransalateDataSets(sPrintsTableName, Client1.HostName, Client2.HostName);
        except
          Application.HandleException(Self);
        end;
        Client1.NotifyUpdateServers;
        Client2.NotifyUpdateServers;
      end else
      if Client1.Status in csInUse then
      begin
        if QuestionDlg('¿Seguro que desea agregar la cuenta de la %s a la ' +
          'cuenta de %s', [Client2.HostName, Client1.HostName]) <> mrYes then
            Exit;
        AddClientData2Client(Client2, Client1);
      end;
    end;
    ActiveLab.ListView.Selected := nil;
    ActiveLab.ListView.Selected := Item;
    ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);
  end;
end;

procedure TServerMainForm.Splitter1Moved(Sender: TObject);
begin
  ActiveLab.ListView.Arrange(arAlignTop);
  StatusBar.Panels[0].Width := IconViewPanel.Width + 2;
end;

procedure TServerMainForm.RexecServerCommand(AThread: TIdContext;
  AStdError: TIdTCPClient; AUserName, APassword, ACommand: String);
begin
  RexecServerProcessCommand(FRexecServer, AThread, AStdError, AUserName,
    APassword, ACommand);
end;

procedure TServerMainForm.ExitMenuItemClick(Sender: TObject);
begin
  FExitProgram := True;
  Close;
end;

procedure TServerMainForm.AboutMenuItemClick(Sender: TObject);
begin
  InfoDlg(sAcercade);
end;

procedure TServerMainForm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  C: Integer;
begin
{$IF sSpecialBuild = sConitecBuild}
  FExitProgram := True;        
{$IFEND}

  CanClose := True;
  if FExitProgram then
  begin
    if not FSilentExit and UIConfig.ReadBool('Config', 'ExitPrompt', True) then
    begin
      CanClose := QuestionDlg('ExitPromt') = drYes;
      if not CanClose then
        FExitProgram := False;
    end;
    if CanClose and not FSilentExit then
      for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        if TClient(ActiveLab.ListView.Items[C].Data).MustCobrar then
        begin
          CanClose := QuestionDlg('MustTax') = drYes;
          Break;
        end;
  end;
end;

procedure TServerMainForm.ShowStatusBarMenuItemClick(Sender: TObject);
begin
  StatusBar.Visible := ShowStatusBarMenuItem.Checked;
  StatusBar.Top := ClientHeight;
end;

procedure TServerMainForm.HMShowCobrarForm(var Msg: TMessage);
var
  Dummy: Integer;
begin
  if Cobrar(CurrentClient, CurrentClient.AllowedTime, FLastClientAction, Dummy) then
  begin
    CurrentClient.MustCobrar := False;
    RepaintClientIcon(CurrentClient);
    UpdateIconImageIndex(CurrentClient);
  end;
end;

procedure TServerMainForm.UpdateIconImageIndex(Client: TClient);
begin
  ActiveLab.ListView.Arrange(arAlignTop);
  ActiveLab.ListView.CustomSort(nil, 0);
end;

procedure TServerMainForm.CheckIfYaCobrada(aClient: TClient = nil);
var
  Dummy: Integer;
begin
  if aClient = nil then
    aClient := CurrentClient;
  if aClient.MustCobrar then
    if not Cobrar(aClient, aClient.AllowedTime, FLastClientAction, Dummy) then
      SysUtils.Abort;
   
  aClient.MustCobrar := False;
  RepaintClientIcon(aClient);
  UpdateIconImageIndex(aClient);
end;

procedure TServerMainForm.AddTiemposEntry(const FactId: Integer; const TiempoUso: Cardinal;
  const MontoCobrado: Double; const TarifaName, TarifacurSymb: string;
    HostName: string = ''; Fecha: TDateTime = 0; Hora: TDateTime = 0);
begin
  if Fecha = 0 then
    Fecha := Date;
  if Hora = 0 then
    Hora := Time;
  if HostName = '' then
    HostName := CurrentClient.HostName;
  Modulo.ExecSQLQuery(Format('INSERT INTO Tiempos VALUES(NULL, %d, ''%s'', ''%s'', ''%s'', ''%s'', %d, ''%s'', ''%s'', %d, ''%s'')',
    [CurrentUser.Id, HostName, {$IFDEF USE_CAJA}FCaja.CajaName{$ELSE}MyGetHostName{$ENDIF},
    TarifaName, TarifacurSymb, FactId, Date2SQLDate(Fecha), Time2SQLTime(Hora),
    TiempoUso, MyFloat2Str(MontoCobrado)]));
end;

procedure TServerMainForm.AddVentasEntries(const FactId: Integer;
  const TarifaName, TarifaCurSymb: string; VentasQuery: TZQuery = nil);
var
  Cod, TempSQL, DescripcionStr: string;
  ExecInsert: Boolean;

  HostName: string;
  Tiempo: Cardinal;
  Fecha, Hora: TDateTime;
begin
  if VentasQuery = nil then
    VentasQuery := qryVentas;

  if VentasQuery.RecordCount = 0 then
    Exit;

  ExecInsert := False;
  VentasQuery.DisableControls;
  try
    TempSQL := 'INSERT INTO Ventas VALUES ';
    VentasQuery.First;
    while not VentasQuery.Eof do
    begin
      if  VentasQuery.FieldByName('Total').AsFloat > 0 then
      begin
        if VentasQuery.FieldByName('ProdId').AsString = sPCTime then
        begin
          GetAddTimeValues(VentasQuery.FieldByName('Descripcion').AsString, HostName, Tiempo, Fecha, Hora);
          AddTiemposEntry(FactId, Tiempo, VentasQuery.FieldByName('Precio').AsFloat, TarifaName,
            TarifaCurSymb, HostName, Fecha, Hora);
        end else
        begin
          ExecInsert := True;
          DescripcionStr := StringReplace(VentasQuery.FieldByName('Descripcion').AsString, '''', '''''', [rfReplaceAll]);
          Cod := StringReplace(VentasQuery.FieldByName('ProdId').AsString, '''', '''''', [rfReplaceAll]);
          if DescripcionStr = '' then
            DescripcionStr := 'N/E';
          TempSQL := TempSQL + Format('(NULL, %d, %d, ''%s'', ''%s'', ''%s'', ''%s'', %d, ''%s'', ''%s'', %d, ''%s'',''%s'', %s),',
            [CurrentUser.Id, VentasQuery.FieldByName('CajeroId').AsInteger, CurrentClient.HostName,
            {$IFDEF USE_CAJA}FCaja.CajaName{$ELSE}MyGetHostName{$ENDIF},
            TarifaName, TarifaCurSymb, FactId, Date2SQLDate(Date), Time2SQLTime(Time),
            VentasQuery.FieldByName('Cantidad').AsInteger, Cod, DescripcionStr,
            MyFloat2Str(VentasQuery.FieldByName('Precio').AsFloat)]);
          Modulo.ExecSQLQuery(Format('UPDATE ProductosByUser SET Existencia = Existencia - %d ' +
            'WHERE ProdId=''%s'' AND UserId = %d',
              [VentasQuery.FieldByName('Cantidad').AsInteger,
               VentasQuery.FieldByName('ProdId').AsString,
               VentasQuery.FieldByName('CajeroId').AsInteger]));
        end;
      end;
      VentasQuery.Next;
    end;
    if ExecInsert then
    begin
      SetLength(TempSQL, Length(TempSQL) - 1);
      try
        Modulo.ExecSQLQuery(TempSQL);
      except
        Application.HandleException(Self);
      end;
    end;
  finally
    VentasQuery.EnableControls;
  end;
end;

procedure TServerMainForm.AddPrintEntries(const FactId: Integer;
  const TarifaName, TarifaCurSymb: string);
var
  TempSQL, PrinterStr, DocumentStr: string;
  PrintDate, PrintTime: TDateTime;
  ExecInsert: Boolean;
const
  SQLBoolStrs: array[Boolean] of string = ('N', 'Y');
begin
  if qryImpresiones.RecordCount = 0 then
    Exit;

  ExecInsert := False;
  qryImpresiones.DisableControls;
  try
    TempSQL := 'INSERT INTO Impresiones VALUES ';
    qryImpresiones.First;
    while not qryImpresiones.Eof do
    begin
      if qryImpresionesTotalPaginas.Value > 0 then
      begin
        ExecInsert := True;

        PrinterStr := StringReplace(qryImpresionesImpresora.Value, '''', '''''', [rfReplaceAll]);
        DocumentStr := StringReplace(qryImpresionesDocumento.Value, '''', '''''', [rfReplaceAll]);
        if PrinterStr = '' then
          PrinterStr := 'N/E';
        if DocumentStr = '' then
          DocumentStr := 'N/E';

        PrintTime := Frac(qryImpresionesFecha.Value);
        PrintDate := Trunc(qryImpresionesFecha.Value);
        if PrintTime = 0 then
          PrintTime := Time;
        if PrintDate = 0 then
          PrintDate := Date;
        
        TempSQL := TempSQL + Format('(NULL, %d, ''%s'', ''%s'', ''%s'', ''%s'', %d, ''%s'', ''%s'', ''%s'', ''%s'', ''%s'', %d, %d, ''%s''),',
          [CurrentUser.Id,  CurrentClient.HostName, {$IFDEF USE_CAJA}FCaja.CajaName{$ELSE}MyGetHostName{$ENDIF},
            TarifaName, TarifaCurSymb, FactId, Date2SQLDate(PrintDate),
            Time2SQLTime(PrintTime),
            PrinterStr, DocumentStr, SQLBoolStrs[qryImpresionesColor.Value],
            qryImpresionesCopias.Value,
            qryImpresionesPaginas.Value,
            MyFloat2Str(qryImpresionesPrecioCalc.Value)]);
      end;
      qryImpresiones.Next;
    end;
    if ExecInsert then
    begin
      SetLength(TempSQL, Length(TempSQL) - 1);
      try
        Modulo.ExecSQLQuery(TempSQL);
      except
        Application.HandleException(Self);
      end;
    end;
  finally
    qryImpresiones.EnableControls;
  end;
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
          if not (Client.Status in [csUnknow, csCommunicating]) then
          begin
            StatusBar.Panels[1].Text := LangStrFormat('SendingMsgTo', [Client.GetFullName]);
            Application.ProcessMessages;
            if Client.Status <> csCommunicating then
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
      CStatus := CStatus + [csCommunicating];
      Screen.Cursor := crHourGlass;
      try
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        begin
          try
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            if (not Client.DisableCommandsToClient) and (not (Client.Status in CStatus)) then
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
            if not (Client.Status in [csUnknow, csCommunicating]) then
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
  OpenPictureDlg := TOpenPictureDialog.Create(Self);
  try
    if Sender = SetDesctopWallpaperAllMenuItem then
      OpenPictureDlg.Title := LangStr('SetAllDesktopWallpaperTitle', 'Cambiar fondo de escritorio a todas las máquinas')
    else
      OpenPictureDlg.Title := LangStr('SetAllBackgroundTitle', 'Cambiar fondo bloqueado a todas las máquinas');
    OpenPictureDlg.Filter := GetLangFileFilter(['AllImagesFilter', 'JPGFilter', 'PNGFileFilter']) ;
    if OpenPictureDlg.Execute then
    begin
      Screen.Cursor := crHourGlass;
      try
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        begin
          try
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            if not (Client.Status in [csUnknow, csCommunicating]) then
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

procedure TServerMainForm.ShowReportDailyMenuItemClick(Sender: TObject);
begin
  CheckUserPerm(CurrentUser.CanPrintByMachinesReport);
  with TReporteMaquinaFrm.Create(Self) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TServerMainForm.CheckIfResponde(aClient: TClient = nil);
{var
  aStatus: Integer;
  aPaused: Boolean;}
begin
{ if IsShiftPressed then
    Exit;
  if aClient = nil then
    aClient := CurrentClient;
  if aClient.Status = csUnknow then
  begin
    if not aClient.GetStatus(aStatus, aPaused) then
    begin
      ErrorDlg('DontRespond2', [aClient.HostName]);
      if UIConfig.ReadBool('Config', 'AbortOnNoResponce', False) then
        SysUtils.Abort;
    end;
  end;}
end;

procedure TServerMainForm.FullScreenSSBtnClick(Sender: TObject);
begin
  if ScreenShotImage.Picture.Graphic <> nil then
    with TFullScreenSSForm.Create(Self) do Show;
end;

procedure TServerMainForm.ShowOptionsMenuItemClick(Sender: TObject);
begin
  if IsShiftPressed then
  begin
    ShellExecute(Handle, nil, PChar(GetConfigFileName), nil, nil, SW_SHOW);
    Exit;
  end;

  if ShowConfigDialog then
    LoadTarifasList;
end;

procedure TServerMainForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.WinClassName := sMainClassName;
end;

procedure RestoreAndShowApplication;
begin
  if IsIconic(Application.Handle) then
    Application.Restore
  else begin
    Application.MainForm.Show;
    Application.BringToFront;
    ForceForegroundWindow(Application.Handle);
  end;
end;

procedure TServerMainForm.HMShowWindow(var Msg: TMessage);
begin
  if LogginForm <> nil then
    ShowLogginDialog
  else
    RestoreAndShowApplication;
end;

procedure TServerMainForm.HMHaltApp(var Msg: TMessage);
begin
  FExitProgram := True;
  FSilentExit := True;
  Close;
end;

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
  CheckCierreGeneral;
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CheckIfResponde;
    CheckIfYaCobrada;
    Time := GetTime(ClientIdPanel.Caption);
    if (Time <> LimitFrmCanceled) and CheckIfAlreadyInUse then
    begin
      if CurrentClient.TimerPaused then
        CurrentClient.ReanudeClient
      else begin
        CurrentClient.ClearAllowedTimeClient;
        CurrentClient.StartTimer(Time);
        CurrentClient.NotifyUpdateServers;
      end;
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
            if Client.TimerPaused then
              Client.ReanudeClient
            else begin
              Client.ClearAllowedTimeClient;
              Client.StartTimer(Time);
              Client.NotifyUpdateServers;
            end;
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
  C, Id: Integer;
  Client: TClient;
  PauseWhileCobrando: Boolean;
  ElapsedTime, Time: Cardinal;
begin
  if IsShiftPressed then
  begin
    if UIConfig.ReadBool('Config', 'BloquearSinCobrar', False) then
    begin
      for C := 0 to ActiveLab.ListView.Items.Count - 1 do
        if ActiveLab.ListView.Items[C].Selected then
        try
          Client := TClient(ActiveLab.ListView.Items[C].Data);
          StatusBar.Panels[1].Text := LangStr('StopingTimeOf',
            'Deteniendo tiempo de ' + Client.HostName);
          Application.ProcessMessages;
          if Client.Status <> csUnknow then
          begin
            Time := Client.ElapsedTime;
            Client.StopTimer(FLastClientAction);
            Client.NotifyUpdateServers;
            Id := Modulo.AddTimeCanceledEntrie(Client.HostName, '',
              CurrentUser.Id, Time);
            Client.SetUndoCancelIdFactId(0, Id);
          end;
        except
          Application.HandleException(Self);
        end;
      StatusBar.Panels[1].Text := '';
      Exit;
    end else
    begin
      AnularClientCmd.Execute;
      Exit;
    end;  
  end;

  CheckCierreGeneral;

  { nada que cobrar ??? }
  if CalcularTotalTiempo + CalcularTotalVentas + CalcularTotalImpresiones = 0 then
    Exit;

  Client := CurrentClient;
{$IFDEF USE_CAJA}
  FCaja.AbortIfCloseAndPromptToOpen;
{$ENDIF}

  {qryImpresiones.DisableControls;
  try
    qryImpresiones.First;
    while not qryImpresiones.Eof do
    begin
      if qryImpresionesColor.Value and (qryImpresionesPrecio.Value = 0) then
      begin
        ErrorDlg('Falta establecer el precio de impreciones a color');
        Exit;
      end;
      qryImpresiones.Next;
    end;
    qryImpresiones.First;
  finally
    qryImpresiones.EnableControls;
  end;}

  ServerMainForm.CheckCantidadProdCorrecta;

  CheckIfResponde;

  PauseWhileCobrando := (Client.Status in csInUse) and UIConfig.ReadBool('Config', 'PausarTiempoAlCobrar',
     PauseWhileCobrandoDefault);

  ElapsedTime := Client.ElapsedTime;
  if ElapsedTime < 60 then
    ElapsedTime := 60;

  if PauseWhileCobrando then
    Client.PauseClient(True);

  if not Modulo.IsMySQLEmbedded then
    UpdateDataSets;

  if Cobrar(Client, ElapsedTime, FLastClientAction, Id) then
  begin
    // Espera a que el comando pause termine de ejecutarse
    if PauseWhileCobrando then
      Client.WaitForThread;
    Client.StopTimer(FLastClientAction);
    Client.SetUndoCancelIdFactId(Id, 0);
    Client.NotifyUpdateServers;
  end else
  if PauseWhileCobrando then
    Client.ReanudeClient;

  UpdateTotalLabelValues;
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
      CheckIfInUse then
      begin
        CurrentClient.RestartClient;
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
        //RepaintClientIcon(Client, Client = CurrentClient);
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
    if (not CurrentClient.DisableCommandsToClient) and
      (QuestionDlg('PowerOffPrompt', [CurrentClient.HostName]) = drYes) and
      CheckIfInUse  then
      begin
        CurrentClient.PowerOffClient;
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
      if (not Client.DisableCommandsToClient) and (Client.Status <> csUnknow) and
        CheckIfInUse(Client) then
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
var
  Result: string;
begin
  CheckIfResponde;
  FOSInfoShowDialogBox := True;
  Result := CurrentClient.GetOSInfo;
  if Result <> cmdCmdThreadExecuted then
    InfoDlg('SystemInfo', [CurrentClient.HostName, Result]);
end;

procedure TServerMainForm.ShowTimerCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  CurrentClient.ShowTimerForm;
end;

procedure TServerMainForm.ListViewPopupMenuPopup(Sender: TObject);
begin
  if (CurrentClient = nil) or (ActiveLab.ListView.SelCount = 0) then
   SysUtils.Abort;

   N12.Visible := IsShiftPressed;
   Keylog1.Visible := N12.Visible;
end;

procedure TServerMainForm.HideTimerCmdExecute(Sender: TObject);
begin
  CheckIfResponde;
  CurrentClient.HideTimerForm;
end;

procedure TServerMainForm.DataSetChangeUpdateLabels(DataSet: TDataSet);
begin
  UpdateTotalLabelValues;
end;

function TServerMainForm.CalcularTotalVentas: Double;
begin
  { TODO : Usar SQL }
  Result := Modulo.SumarCampo(qryVentasTotal);
end;

procedure TServerMainForm.DBGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  DataSet: TDataSet;
begin
  DataSet := TDBGrid(Sender).DataSource.DataSet;
  if (Key = VK_RETURN) and (DataSet.State in [dsInsert, dsEdit]) then
    DataSet.Post;
end;

procedure TServerMainForm.ClearVentasDataSet(Maquina: string = '');
begin
  if Maquina = '' then
    Maquina := CurrentClient.HostName;
  Modulo.ExecSQLQuery(Format('DELETE FROM VentasTmp WHERE Maquina LIKE ''%s''',
      [Maquina]));
  OpenTmpQuery(qryVentas, sVentasTableName, CurrentClient.HostName);
end;

procedure TServerMainForm.ClearPrintsDataSet;
begin
  Modulo.ExecSQLQuery(Format('DELETE FROM ImpresionesTmp WHERE Maquina LIKE ''%s''',
      [CurrentClient.HostName]));
  OpenTmpQuery(qryImpresiones, sPrintsTableName, CurrentClient.HostName);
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
  ForceDirectories(ExtractFileDir(CurrentNotesFileName));
  Memo1.Lines.SaveToFile(CurrentNotesFileName);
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
//  ShowTimeLabel: Boolean;
begin
  Inc(FSaveStatusFileCount);

  if ClientList <> nil then
    for C := 0 to ClientList.Count - 1 do
    begin
      Client := TClient(ClientList[C]);
      if (Client = CurrentClient) and (Client.Status in csInUse) then
      begin
        Client.UpdateTimer;
        if FSaveStatusFileCount = 60 then
        begin
          if not Modulo.IsMySQLEmbedded then
            UpdateDataSets;
          UpdateTotalLabelValues;
        end else
          if not (Tiempodecadamaquina.Checked and (FSaveStatusFileCount = 60)) then
            Exit;
      end;

    if FSaveStatusFileCount = 60 then
    begin
      if Tiempodecadamaquina.Checked then
        UpdateItemIconCaption(Client.Data);
      SaveStatusFile(Client);
    end;
  end;

  if FSaveStatusFileCount = 60 then
    FSaveStatusFileCount := 0;

  ReactivateRexecServer;  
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
  ClientVerLbl.Caption := OSLabel.Caption;
end;

procedure TServerMainForm.UpdateClientSysInfoLabels;
var
  S: String;
begin
  if (CurrentClient = nil) or (CurrentClient.Status = csUnknow) then
  begin
    ClientSysInfoLabelsSetUknow;
    Exit;
  end;
  try
    if CurrentClient.Status <> csCommunicating then
    begin
      ClientSysInfoLabelsSetUknow;
      FOSInfoShowDialogBox := False;
      S := CurrentClient.GetOSInfo;
      if (S <> cmdCmdThreadExecuted) or (S <> cmdCmdThreadRunning) then
        UpdateClientSysInfoLabels(S);
    end;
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
  aPaused: Boolean;
begin
  for C := 0 to ClientList.Count - 1 do
    with TClient(ClientList[C]) do
    begin
      StatusBar.Panels[1].Text := LangStr('GetingStatusClient', 'Geting status on ' + HostName);
      Application.ProcessMessages;
      GetStatus(aStatus, aPaused);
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

procedure TServerMainForm.VerKeylog1Click(Sender: TObject);
begin
{  with TKeyLogForm.Create(Self) do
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
  end;}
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

procedure TServerMainForm.Ventasdiarias1Click(Sender: TObject);
var
  aTitle: string;
  aStartDate, aEndDate: TDateTime;
begin
  CheckUserPerm(CurrentUser.CanPrintByDayReport);
  aStartDate := -1;
  aEndDate := -1;
  if SeletDateRange(stDay, aStartDate, aEndDate) then
    with TDailyReport.Create(GetReportUniqueTempPath + sReportIndexFileName) do
    try
      StartDate := aStartDate;
      EndDate := aEndDate;
      {TarifaName := SelectDateRangeLastSelectedTarifa.Nombre;
      CurrencyStr := SelectDateRangeLastSelectedTarifa.SimboloMoneda;}

      aTitle := Format('Reporte diario para las fechas del %s al %s',
        [DateToStr(StartDate), DateToStr(EndDate)]);

      StyleProfile := SelectDateRangeLastSelectedProfile;
      Generate(aTitle);
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

procedure TServerMainForm.Ventasmensuales1Click(Sender: TObject);
var
  aTitle: string;
  aStartDate, aEndDate: TDateTime;
begin
  CheckUserPerm(CurrentUser.CanPrintByMonthReport);
  if SeletDateRange(stMonth, aStartDate, aEndDate) then
    with TMonthlyReport.Create(GetReportUniqueTempPath + sReportIndexFileName) do
    try
      StartDate := aStartDate;
      EndDate := aEndDate;
      {TarifaName := SelectDateRangeLastSelectedTarifa.Nombre;
      CurrencyStr := SelectDateRangeLastSelectedTarifa.SimboloMoneda;}

      aTitle := Format('Reporte mensual para los meses de %s a %s',
        [FormatDateTime('mmmm yyyy', StartDate), FormatDateTime('mmmm yyyy', EndDate)]);

      StyleProfile := SelectDateRangeLastSelectedProfile;
      Generate(aTitle);
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

procedure TServerMainForm.Ventasanuales1Click(Sender: TObject);
var
  aTitle: string;
  aStartDate, aEndDate: TDateTime;
begin
  CheckUserPerm(CurrentUser.CanPrintByYearReport);
  if SeletDateRange(stYear, aStartDate, aEndDate) then
    with TYearlyReport.Create(GetReportUniqueTempPath + sReportIndexFileName) do
    try
      StartDate := aStartDate;
      EndDate := aEndDate;
      {TarifaName := SelectDateRangeLastSelectedTarifa.Nombre;
      CurrencyStr := SelectDateRangeLastSelectedTarifa.SimboloMoneda;}

      aTitle := Format('Reporte anual para los a&ntilde;os de %d a %d',
        [YearOf(StartDate), YearOf(EndDate)]);

      StyleProfile := SelectDateRangeLastSelectedProfile;
      Generate(aTitle);
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

procedure TServerMainForm.Opcionesdereportes1Click(Sender: TObject);
begin
  CheckUserPerm(CurrentUser.CanEditReportOptions);
  with TRepOptionsFrm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TServerMainForm.SyncClientCmdExecute(Sender: TObject);
var
  Item: TListItem;
  Client: TClient;
  Status: Integer;
  OldStatus: TClientStatus;
  Paused: Boolean;
begin
  Item := ActiveLab.ListView.Selected;
  if (Item = nil) or (Item.Data = nil) then
    Exit;
  Client := TClient(Item.Data);
  OldStatus := Client.Status;
  Client.GetStatus(Status, Paused);
  if (Client.Status = csVacant) and (OldStatus in csInUse) then
    Client.SyncClientWithServer(OldStatus);
end;

procedure TServerMainForm.ShowReportDateRangeMenuItemClick(
  Sender: TObject);
var
  aTitle: string;
  aStartDate, aEndDate: TDateTime;
begin
  CheckUserPerm(CurrentUser.CanPrintByHourReport);
  if SeletDateRange(stHour, aStartDate, aEndDate) then
    with THourlyReport.Create(GetReportUniqueTempPath + sReportIndexFileName) do
    try
      StartDate := aStartDate;
      EndDate := aEndDate;
      {TarifaName := SelectDateRangeLastSelectedTarifa.Nombre;
      CurrencyStr := SelectDateRangeLastSelectedTarifa.SimboloMoneda;}

      if SameDate(StartDate, EndDate) then
        aTitle := Format('Reporte por horas para el d&iacute;a %s ',
          [DateToStr(StartDate)])
      else
        aTitle := Format('Reporte por horas desde el %s  ' +
          'hasta el %s', [DateToStr(StartDate), DateToStr(EndDate)]);
            
      StyleProfile := SelectDateRangeLastSelectedProfile;
      Generate(aTitle);
      CloseFileStream;
      Show;
    finally
      Free;
    end;
end;

procedure TServerMainForm.GetScreenCmdExecute(Sender: TObject);
begin
  UpdateClientScreenShotImage;
end;

procedure TServerMainForm.FreezyScreenCmdExecute(Sender: TObject);
begin
  CheckUserPerm(CurrentUser.CanFreezyScreen);
  CurrentClient.FreezyScreen(True);
end;

procedure TServerMainForm.UnFreezyScreenCmdExecute(Sender: TObject);
begin
  CurrentClient.FreezyScreen(False);
end;

procedure TServerMainForm.ChangeWallpaperCmdExecute(Sender: TObject);
var
  OpenPictureDlg: TOpenPictureDialog;
  C: Integer;
  Client: TClient;
  TitleMachine: string;
begin
  OpenPictureDlg := TOpenPictureDialog.Create(Self);
  try
    if ActiveLab.ListView.SelCount = 1 then
      TitleMachine := CurrentClient.HostName
    else
      TitleMachine := LangStrFormat('SelectedMachines', [ActiveLab.ListView.SelCount], '%d máquinas seleccionadas');
    if Sender = ChangeWallpaperCmd then
      OpenPictureDlg.Title := LangStrFormat('SetDesktopWallpaperTitle', [TitleMachine],
        'Cambiar fondo de escritorio a %s')
    else
      OpenPictureDlg.Title := LangStrFormat('SetBackgroundTitle', [TitleMachine],
        'Cambiar fondo bloqueado a %s');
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
            if Sender = ChangeWallpaperCmd then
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

procedure TServerMainForm.UpdateClientCommandAction(Sender: TObject);
begin
  if Sender is TAction then
    with TAction(Sender) do
      Enabled := (CurrentClient <> nil) and (not CurrentClient.DisableCommandsToClient)
        and (CurrentClient.Status <> csCommunicating) and (ActiveLab.ListView.SelCount > 0);
end;

procedure TServerMainForm.Agregar1Click(Sender: TObject);
begin
  TDBGrid(GrindPopupMenu.PopupComponent).DataSource.DataSet.Append;
end;

procedure TServerMainForm.Eliminar1Click(Sender: TObject);
begin
  if (TDBGrid(GrindPopupMenu.PopupComponent).DataSource.DataSet.RecordCount > 0) and
    (QuestionDlg('¿Está seguro que desea eliminar el registro seleccionado?') = mrYes) then
      TDBGrid(GrindPopupMenu.PopupComponent).DataSource.DataSet.Delete;
end;

procedure TServerMainForm.GrindPopupMenuPopup(Sender: TObject);
begin
  Agregar1.Visible := not (GrindPopupMenu.PopupComponent = PrintsDBGrid);
  Eliminar1.Enabled := TDBGrid(GrindPopupMenu.PopupComponent).DataSource.DataSet.RecordCount > 0;
end;

procedure TServerMainForm.Splitter3Moved(Sender: TObject);
begin
  NotasLbl.Left := Memo1.Left;
end;

procedure TServerMainForm.Splitter3Paint(Sender: TObject);
begin
   Splitter3Moved(Sender);
end;

procedure TServerMainForm.NuevoLab1Click(Sender: TObject);
var
  S: string;
  Lab: TLab;
begin
  if InputQuery('Nuevo Lab', 'Escriba el nombre del nuevo Lab:', S) and
    (S <> '') then
  begin
    Lab := FindLab(S);
    if Lab = nil then
    begin
      if not CreateDir(GetLabsPath + S) then
        ErrorDlg('No se pudo crear el Lab %s', [S])
      else begin
        Lab := TLab.Create(IncludeTrailingPathDelimiter(GetLabsPath + S) + sLabConfigFileName);
        IconViewTabControl.TabIndex := IconViewTabControl.Tabs.IndexOf(Lab.LabName);
        IconViewTabControlChange(IconViewTabControl);
        ShowConfigDialog;
      end;
    end else
      ErrorDlg('Ya exsiste un Lab con nombre %s', [S]);
  end;
end;

procedure TServerMainForm.EliminarLab1Click(Sender: TObject);
var
  LabDel: TLab;
begin
  if IconViewTabControl.Tabs.Count = 1 then
  begin
    ErrorDlg('El último Lab no puede ser eliminado');
    Exit;
  end;

  if QuestionDlg('¿Está seguro que desea eliminar el Lab %s y TODA su configuración?',
    [ActiveLab.LabName]) = mrYes then
  begin
    LabDel := ActiveLab;
    if FileOperation(ExtractFileDir(LabDel.ConfigFile.FileName), '',
     FO_DELETE, FOF_SILENT or FOF_NOCONFIRMATION) then
    begin
       if IconViewTabControl.Tabs.IndexOf(LabDel.LabName) = 0 then
         IconViewTabControl.TabIndex := 1
       else
         IconViewTabControl.TabIndex := 0;
       IconViewTabControlChange(IconViewTabControl);
       LabDel.Free;
    end;
  end;
end;

procedure TServerMainForm.ClientNotifyPrint(Sender: TObject;
  const AParams: TClientNotifyPrintParams);
var
  Client: TClient;
  Id: Cardinal;
  Paginas: Cardinal;
  Copias: ShortInt;
begin
  Client := TClient(Sender);

  {LogToFile(Format('%s %s %s %d %d', [Client.HostName, Params.PrinterName,
    Params.DocName, Params.PagesPrinted, Params.TotalPages]),
      GetWorkPath + 'print.log');}

  with TZQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    Id := AParams.JobId;
    Paginas := AParams.PagesPrinted;
    if Paginas = 0 then
      Paginas := AParams.TotalPages;
    Copias := AParams.Copies;
    if Copias = 0 then
      Copias := 1;
    SQL.Text := Format('SELECT * FROM ImpresionesTmp WHERE (Maquina like ''%s'') AND ' +
      '(PrintId = %d)', [Client.HostName, Id]);
    Open;
    if RecordCount > 0 then
      Edit
    else
      Append;
    FieldByName('PrintId').AsInteger := Id;
    FieldByName('Maquina').AsString := Client.HostName;
    FieldByName('CajeroId').AsInteger := CurrentUser.Id;
    FieldByName('Fecha').AsDateTime := Now;
    FieldByName('Impresora').AsString := AParams.PrinterName;
    FieldByName('Documento').AsString := AParams.DocName;
    FieldByName('Copias').AsInteger := Copias;
    FieldByName('Paginas').AsInteger := Paginas;
    FieldByName('Color').AsBoolean := AParams.Color;
    FieldByName('Precio').AsFloat := 0;    
    Post;
  finally
    Free;
  end;
  if CurrentClient = Client then
    OpenTmpQuery(qryImpresiones, sPrintsTableName, CurrentClient.HostName);
end;

procedure TServerMainForm.UpdateSSBtnClick(Sender: TObject);
begin
  UpdateClientScreenShotImage
end;

procedure TServerMainForm.StartMonitoringPrinters;
var
  C: Integer;
begin
  try
    FreeAndNil(PrintersMonitor);
  except
    Application.HandleException(Self);
  end;
  if Config.ReadBool('Config', 'ImpMonitorLocal', False) then
  begin  
    try
      with TStringList.Create do
      try
        CommaText := Config.ReadString('Config', 'PrintersMonitored', '');
        if Count > 0 then
        begin
          PrintersMonitor := TPrintersMonitor.Create;
          PrintersMonitor.OnPrintNotify := PrintNotifyLocal;
          for C := 0 to Count - 1 do
            if PrinterExists(Strings[C]) then
              PrintersMonitor.StartMonitorPrinter(Strings[C]);
        end;
      finally
        Free;
      end;
    except
      Application.HandleException(Self);
    end;
  end;
end;

function PrintNotifyParamsToClientPrintNotifyParams
  (const Params: TPrintNotifyParams): TClientNotifyPrintParams;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.JobId := Params.JobId;
  Result.PrinterName := Params.PrinterName;
  Result.DocName := Params.Document;
  Result.Copies := Params.Copies;
  Result.Color := Params.Color;
  Result.PagesPrinted := Params.PagesPrinted;
  Result.TotalPages := Params.TotalPages;
end;

procedure TServerMainForm.PrintNotifyLocal(Sender: TOBject;
  const Params: TPrintNotifyParams);
var
  Client: TClient;
  PMachineName: PChar;
begin
  PMachineName := PChar(Params.MachineName);
  while PMachineName^ = '\' do
    Inc(PMachineName);
  Client := FindHostName(PMachineName);
  if (Client <> nil) and ((Params.PagesPrinted > 0) or (Params.TotalPages > 0)) then
    Client.NotifyPrint(PrintNotifyParamsToClientPrintNotifyParams(Params));
end;

const
  sSep = '    ';

procedure TServerMainForm.UpdateTotalLabelValues;
var
  Tiempo, Ventas, Impresiones: Double;
  Tarifa: TTarifaTiempo;
begin
  Tiempo := CalcularTotalTiempo;
  Ventas := CalcularTotalVentas;
  Impresiones := CalcularTotalImpresiones;
  Tarifa := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]);
  TiempoTotalLbl.Caption := Tarifa.FormatCurr(Tiempo) + sSep;
  TotalVentasLbl.Caption := Tarifa.FormatCurr(Ventas) + sSep;
  TotalPrintsLbl.Caption := Tarifa.FormatCurr(Impresiones) + sSep;
  TotalLbl.Caption := Tarifa.FormatCurr(Tiempo + Ventas + Impresiones);
  TotalPaginasLbl.Caption := Format(' (%d) ', [Trunc(Modulo.SumarCampo(qryImpresionesTotalPaginas))]);
end;

function TServerMainForm.CalcularTotalImpresiones: Double;
begin
    Result := Modulo.SumarCampo(qryImpresionesTotal);
end;

procedure TServerMainForm.ListViewClick(Sender: TObject);
begin
  if (TListView(Sender).Selected = nil) or
    (TListView(Sender).Selected.Data = nil) then
  begin
    PageControl.Visible := False;
    ClientIdPanel.Visible := False;
  end;
end;

procedure TServerMainForm.AppShowHint(var HintStr: string;
  var CanShow: Boolean; var HintInfo: THintInfo);
var
  Cell: TGridCoord;
  Grid: THMDBGrid;
begin
  if (HintInfo.HintControl is THMDBGrid) then
  begin
    Grid := THMDBGrid(HintInfo.HintControl);
    HintInfo.HideTimeout := 30;
    HintInfo.ReshowTimeout := 1;
    Cell := Grid.GetDataCellUnderMouse;
    if (Cell.X >= 0) and (Cell.Y >= 0) then
      HintStr := Grid.GetCellText(Cell.X, Cell.Y);
  end;                          
end;

procedure TServerMainForm.UpdateItemIconCaption(Item: TListItem);
var
  Client: TClient;
begin
  if (Item = nil) or (Item.Data = nil) then
    Exit;
  Client := TClient(Item.Data);
  if Tiempodecadamaquina.Checked and (Client.Status in csInUse) then
    Item.Caption := Client.HostName + sLineBreak + SecToStr(Client.Time, False)
  else
    Item.Caption := Client.HostName;
end;

procedure TServerMainForm.ListViewGetImageIndex(Sender: TObject;
  Item: TListItem);
var
  Client: TClient;
begin
  if Item.Data = nil then
    Exit;
  Client := TClient(Item.Data);
  case Client.Status of
    csUnknow: Item.ImageIndex := 0;
    csDisabled, csVacant: Item.ImageIndex := 1;
    csFreeTime, csCountDown:
      if Client.TimerPaused then
        Item.ImageIndex := 3
      else
        Item.ImageIndex := 2;
    csCommunicating: if Client.IsCommandTimeOut then
                       Item.ImageIndex := 4;
  end;
end;

procedure TServerMainForm.PauseUnpauseClientCmdUpdate(Sender: TObject);
begin
  if CurrentClient = nil then
    Exit;
   PauseUnpauseClientCmd.Enabled :=  CurrentClient.Status in csInUse;
   if CurrentClient.TimerPaused then
   begin
     PauseUnpauseClientCmd.Caption := LangStr('UnPauseClientCmd', 'Reaunadar');
     PauseUnpauseClientCmd.ImageIndex := 19;
     PauseTBtn.ImageIndex := 3;
   end  else
   begin
     PauseUnpauseClientCmd.Caption := LangStr('UnPauseClientCmd', 'Pausar');
     PauseUnpauseClientCmd.ImageIndex := 20;
     PauseTBtn.ImageIndex := 2;
   end;
end;

procedure TServerMainForm.PauseUnpauseClientCmdExecute(Sender: TObject);
begin
  if CurrentClient.TimerPaused then
    CurrentClient.ReanudeClient
  else
    CurrentClient.PauseClient(False);
  CurrentClient.NotifyUpdateServers;  
end;

procedure TServerMainForm.TiempodecadamaquinaClick(Sender: TObject);
var
  C: Integer;
begin
  Tiempodecadamaquina.Checked := not Tiempodecadamaquina.Checked;
  UIConfig.WriteBool('Config', 'ShowTimeLabel', Tiempodecadamaquina.Checked);
  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
    UpdateItemIconCaption(ActiveLab.ListView.Items[C]);
end;

procedure TServerMainForm.Dsiponibles1Click(Sender: TObject);
begin
  TMenuItem(Sender).Checked := not TMenuItem(Sender).Checked;
//  ActiveLab.ListView.Items[C].
end;

procedure TServerMainForm.AnularClientCmdExecute(Sender: TObject);

   procedure AnularClientTime(Client: TClient; const Motivo: string);
   var
    Time: Cardinal;
    Id: Integer;
   begin
     Time := 0;
     try
       Time := Client.ElapsedTime;
       Client.StopTimer(FLastClientAction);
       Client.NotifyUpdateServers;
     except
       Application.HandleException(Self);
     end;
     Id := Modulo.AddTimeCanceledEntrie(Client.HostName, Motivo,
       CurrentUser.Id, Time);
     Client.SetUndoCancelIdFactId(0, Id);
   end;

var
  S, Cap: string;
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount > 1 then
    Cap := NStations(ActiveLab.ListView.SelCount)
  else
  if ActiveLab.ListView.SelCount = 1 then
  begin
    if CurrentClient.Status in [csVacant, csUnknow] then
      Exit;
    Cap := CurrentClient.HostName;
  end else
    Exit;

  S := AnularTiempoDialog(Cap);
  if (S <> '') then
  begin
    if ActiveLab.ListView.SelCount = 1 then
      AnularClientTime(CurrentClient, S)
    else for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      begin
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        if not (Client.Status in [csVacant, csUnknow]) then
          AnularClientTime(Client, S);
      end;
  end;
end;

procedure TServerMainForm.StartVNCCmdUpdate(Sender: TObject);
begin
  StartVNCCmd.Visible := FileExists(ExtractFilePath(ParamStr(0)) + 'vncviewer.exe');
  StartVNCCmd.Enabled := StartVNCCmd.Visible and (CurrentClient <> nil) and
    not CurrentClient.DisableCommandsToClient and (ActiveLab.ListView.SelCount > 0);
end;

procedure TServerMainForm.StartVNCCmdExecute(Sender: TObject);
var
  Options: TPCOTVNCOptions;
  VNCDlgCaption: string;
  C, SelCount: Integer;
  VNCviewerWinHandle: HWND;

  procedure AcomodateVNCWindow(Client: TClient);
  var
    I: Integer;
    {I, W, H, X, Y: Integer;
    Cuadros: Integer;}
  begin
    I := 4; // no se espera mas de 2 segundos
    while not IsWindow(VNCviewerWinHandle) do
    begin
      Sleep(500); // Para que de tiempo de optener un handle valido
      VNCviewerWinHandle := FindVNCViewerWindow(Client);
      Dec(I);
      if I = 0 then
        Break;
    end;
    if IsWindow(VNCviewerWinHandle) then
    begin
    {  //if SelCount = 1 then
        wth GetBasePanelRect do
          SetWindowPos(VNCviewerWinHandle, 0, Left, Top, Right, Bottom, SWP_SHOWWINDOW);
      else begin
        Cuadros := Selcount;
        if not Cuadros mod 2 = 0 then
          Inc(Cuadros);

        W := Screen.DesktopWidth div Cuadros;
        H := Screen.DesktopHeight div Cuadros;
        if (Cuadros > 2) then
        begin
          if ((Cuadros div 2) mod 2 = 0) then
          begin
            W := W * Cuadros div 2;
            H := H * Cuadros div 2;
          end else
          begin
            W := W * Cuadros;
            H := H * Cuadros;
          end;
        end;

        X := 0;
        Y := 0;
        SetWindowPos(VNCviewerWinHandle, 0,  X, Y, W, H, SWP_SHOWWINDOW);
      end;}
    end;
  end;

  procedure StarVNCViewerAndAcomodateWindow(Client: TClient);
  begin
    VNCviewerWinHandle := FindVNCViewerWindow(Client);
    if IsWindow(VNCviewerWinHandle) then
    begin
      AcomodateVNCWindow(Client);
      ForceForegroundWindow(VNCviewerWinHandle);
    end else
    begin
      StartVNCViewer(Client, Options);
      VNCviewerWinHandle := FindVNCViewerWindow(Client);
      AcomodateVNCWindow(Client)
    end;
  end;

var
  Client: TClient;
begin
  CheckUserPerm(CurrentUser.CanUseRemoteDesktop);
  if PageControl.ActivePage = ScreenShotTabSheet then
  begin
    StarVNCViewerAndAcomodateWindow(CurrentClient);
    if IsWindow(VNCviewerWinHandle) then
    with GetBasePanelRect do
      SetWindowPos(VNCviewerWinHandle, 0, Left, Top, Right, Bottom, SWP_SHOWWINDOW);
  end else
  begin
    SelCount := ActiveLab.ListView.SelCount;

    if SelCount = 1 then
    begin
      VNCviewerWinHandle := FindVNCViewerWindow(CurrentClient);
      if IsWindow(VNCviewerWinHandle) then
      begin
        AcomodateVNCWindow(CurrentClient);
        ForceForegroundWindow(VNCviewerWinHandle);
        Exit;
      end;
    end;

    Options := DefaultVNCOptions;
    if SelCount = 1 then
    begin
      VNCDlgCaption := CurrentClient.HostName;
      ReadVNCOptions(CurrentClient.HostName, Options);
    end else
      VNCDlgCaption := NStations(SelCount);

    if GetVNCOptionsDialog(LangStrFormat('ConnectToVNCCaption', [VNCDlgCaption],
        'Conectar a escritorio remoto en %s'), Options) then
    begin
      if SelCount = 1 then
      begin
        StarVNCViewerAndAcomodateWindow(CurrentClient);
        SaveVNCOptions(CurrentClient.HostName, Options);
      end else
      begin
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
          if ActiveLab.ListView.Items[C].Selected then
          begin
            Client := TClient(ActiveLab.ListView.Items[C].Data);
            StarVNCViewerAndAcomodateWindow(Client);
          end;
      end;
    end;
  end;
end;

procedure TServerMainForm.EncendertodasWOL1Click(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
  begin
    Client := TClient(ActiveLab.ListView.Items[C].Data);
    if (not Client.DisableCommandsToClient) and (not (Client.Status in [csCommunicating])) then
      TPowerOnClientThread.Create(Client, IsShiftPressed);
  end;
end;

procedure TServerMainForm.PowerOnCmdExecute(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    TPowerOnClientThread.Create(CurrentClient);
    Exit;
  end;

  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
  begin
    if ActiveLab.ListView.Items[C].Selected then
    begin
      Client := TClient(ActiveLab.ListView.Items[C].Data);
      TPowerOnClientThread.Create(Client);
    end;
  end;
end;

procedure TServerMainForm.ClientCommandThreadFinish(Sender: TObject);
var
  Client: TClient;
  Thread: TExecuteCommandThread;
begin
 if Sender = CurrentClient then
    HideCommunicatingPanel;

  if Sender is TClient then
  begin
    Client := TClient(Sender);
    RepaintClientIcon(Client, False);
    ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);

    if Client.Thread is TExecuteCommandThread then
    begin
      Thread := TExecuteCommandThread(Client.Thread);
      ProsessThreadCommandResponse(Client, Thread.Command, Thread.CommandResult);
    end;
  end;
end;

procedure TServerMainForm.ClientCommandThreadStart(Sender: TObject);
begin
{  if Sender is TClient then
    RepaintClientIcon(TClient(Sender), False);}
end;

procedure TServerMainForm.CenterCommunicatingPanel;
begin
  if CommunicatingPanel.Visible then
  begin
    CommunicatingPanel.Left := (CommunicatingPanel.Parent.Width - CommunicatingPanel.Width) div 2;
    CommunicatingPanel.Top := (CommunicatingPanel.Parent.Height - CommunicatingPanel.Height) div 2;
  end
end;

procedure TServerMainForm.TimePanelResize(Sender: TObject);
begin
  CenterCommunicatingPanel;
end;

procedure TServerMainForm.HideCommunicatingPanel;
begin
  CommunicatingPanel.Visible := False;
  CommunicatingAnimate.Active := False;
  CommunicatingCancleBtn.Enabled := False;
end;

procedure TServerMainForm.ShowCommunicatingPanel(Client: TClient);
begin
  TimeLbl.Caption := '';
  StartTimeLbl.Caption := '';
  TimePanel.Caption := '';
  CommunicatingLabel.Caption := Format('Estableciendo comunicación con %s', [Client.HostName]);
  CommunicatingPanel.Visible := True;
  CommunicatingAnimate.Active := True;
  CommunicatingCancleBtn.Enabled := True;
  CenterCommunicatingPanel;
end;

procedure TServerMainForm.CommunicatingCancleBtnClick(Sender: TObject);
begin
  CurrentClient.CancelCommandThread;
  HideCommunicatingPanel;
  ListViewSelectItem(ActiveLab.ListView, ActiveLab.ListView.Selected, True);
end;

procedure TServerMainForm.ShowCommunicatingPanelTimerTimer(
  Sender: TObject);
begin
  if CurrentClient = Sender then
    ShowCommunicatingPanel(CurrentClient);
  RepaintClientIcon(TClient(Sender), False);
end;

procedure TServerMainForm.ModifyTimeCmdUpdate(Sender: TObject);
begin
  TAction(Sender).Enabled := (CurrentClient <> nil) and
    (CurrentClient.Status <> csCommunicating) and (ActiveLab.ListView.SelCount > 0);
end;

procedure TServerMainForm.ProsessThreadCommandResponse(Client: TClient;
  const Command, Response: string);
var
  ShowNoResponseDialog: Boolean;
begin
  if Response = '' then
    Exit;

  ShowNoResponseDialog := ((not IsCommand(cmdGetOSInfo, Command) or FOSInfoShowDialogBox) and
    (not IsCommand(cmdPauseClient, Command))) or Client.SilentCommandError;


  if Response = cmdNoResponce then
  begin
    ScreenShotImage.Picture.Graphic := nil;  
    if ShowNoResponseDialog then
      ErrorDlg('DontRespondFmt', [Client.HostName]);
    Exit;
  end;
  if IsCommand(cmdError, Response) then
  begin
    ErrorDlg(GetCommandParams(cmdError, Response));
    Exit;
  end;

  if IsCommand(cmdGetVersion, Command) then
    InfoDlg('ClientVersion', [Client.HostName, Response])
  else if IsCommand(cmdGetOSInfo, Command) then
  begin
    if FOSInfoShowDialogBox then
      InfoDlg('SystemInfo', [CurrentClient.HostName, Response])
    else
      UpdateClientSysInfoLabels(Response);
  end else if IsCommand(cmdGetScreenShoot, Command) then
  begin
    if (Response = cmdGetScreenShootError) or (Response = '') then
    begin
      ScreenShotImage.Picture.Graphic := nil;    
      ErrorDlg('Error al obtener la pantalla de %s', [Client.HostName])
    end else if (Response = cmdGetScreenShootDisabled) then
    begin
      ScreenShotImage.Picture.Graphic := nil;
      ErrorDlg('Las capturas de pantalla de %s han sido deshabilitadas por el usuario',
        [Client.HostName])
    end else
    begin
      SaveBase64StreamToImageFile(Response, ScreenShotImage.Picture.Bitmap,
        Client.LastScreenShootFileName);
    end;
    Client.CommandThreadData := nil;
    Client.CommandThreadDataStr := '';
  end;
end;

procedure TServerMainForm.UpdateClientSysInfoLabels(S: string);
var
  S2: string;
begin
  OSLabel.Caption := ExtractStr(S, #13);
  OSLabel.Hint := OSLabel.Caption;
  UsrLabel.Caption := ExtractStr(S, #13);
  S2 := ExtractStr(S, #13);
  if (S2 <> '') and (S2[1] = 'Y') then
    UsrLabel.Caption := UsrLabel.Caption + ' (Admin)';
  UsrLabel.Hint := UsrLabel.Caption;
  MemLabel.Caption := ExtractStr(S, #13);
  MemLabel.Hint := MemLabel.Caption;
  ResourceLabel.Caption := ExtractStr(S, #13);
  ResourceLabel.Hint := ResourceLabel.Caption;
  ProcLabel.Caption := ExtractStr(S, #13);
  ProcLabel.Hint := ProcLabel.Caption;
  ClientVerLbl.Caption := ExtractStr(S, #13);
  ClientVerLbl.Hint := ClientVerLbl.Caption;
end;

procedure TServerMainForm.ListViewKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_RETURN) and (CurrentClient <> nil) then
 begin
   ListViewDblClick(nil);
 end;
end;

procedure TServerMainForm.PowerOnScreenCmdExecute(Sender: TObject);
var
  C: Integer;
  Client: TClient;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    CurrentClient.PowerOnOffScreen(Sender = PowerOnScreenCmd);
    Exit;
  end;

  for C := 0 to ActiveLab.ListView.Items.Count - 1 do
  begin
    if ActiveLab.ListView.Items[C].Selected then
    begin
      Client := TClient(ActiveLab.ListView.Items[C].Data);
      Client.PowerOnOffScreen(Sender = PowerOnScreenCmd);
    end;
  end;
end;

function TServerMainForm.GetBasePanelRect: TRect;
begin
  Result.TopLeft := BasePanel.ClientOrigin;
  Result.Right := BasePanel.ClientWidth;
  Result.Bottom := BasEPanel.ClientHeight;
end;

procedure TServerMainForm.StatusReportCmdExecute(Sender: TObject);
const
  TableLenght = 81;
var
  C: Integer;
  Client: TClient;
  ReportLines: TStrings;
  TotalTiempo, TotalVentas, TotalImpresiones: Double;
  TitleStr, SaveFileName, TimeStr: string;
  Font: TFont;
begin
  with TPrintDialog.Create(Self) do
  try
    Options := [poPrintToFile];
    //Title := LangStr('PrintStatusReport', 'Imprimir reporte de estado');
    if Execute then
    begin
      ReportLines := TStringList.Create;
      try
        ReportLines.Add('');

        TitleStr := Caption + ' reporte de estado - ' +
          FormatDateTime(ShortTimeFormat + ' ' + ShortDateFormat, Now);

        ReportLines.Add(StringOfChar(' ', (TableLenght - Length(TitleStr)) div 2) +
          TitleStr);

        ReportLines.Add(StringOfChar('-', TableLenght));
        ReportLines.Add(Format('  %-17s %10s %10s %10s %4s %10s %10s',
          ['Máquina', 'Tiempo', 'Mnt/Tiempo', 'Ventas', 'Imps', 'Mnt/Imp', 'Total']));
        ReportLines.Add(StringOfChar('-', TableLenght));
        qryVentas.DisableControls;
        qryImpresiones.DisableControls;
        try
          for C := 0 to ClientList.Count - 1 do
          begin
            Client  := TClient(ClientList[C]);
            case Client.Status of
              csUnknow: TimeStr := '[UNK]';
              csCommunicating: TimeStr := '[CM]';
              csDisabled: TimeStr := '[DIS]';
              csFreeTime, csCountDown: TimeStr := SecToStr(Client.Time);
              csVacant: TimeStr := '[AVAL]';
            end;

            OpenTmpQuery(qryVentas, sVentasTableName, Client.HostName);
            OpenTmpQuery(qryImpresiones, sPrintsTableName, Client.HostName);
            TotalTiempo := CalcularTotalTiempo(Client);
            TotalVentas := Modulo.SumarCampo(qryVentasTotal);
            TotalImpresiones := Modulo.SumarCampo(qryImpresionesTotal);
            ReportLines.Add(Format('  %-16s: %10s %10s %10s %4d %10s %10s',
              [Client.HostName,
              TimeStr,
              FormatCurr(TotalTiempo),
              FormatCurr(TotalVentas),
              Trunc(Modulo.SumarCampo(qryImpresionesTotalPaginas)),
              FormatCurr(TotalImpresiones),
              FormatCurr(TotalTiempo + TotalVentas + TotalImpresiones)]));
          end;
          ReportLines.Add(StringOfChar('-', TableLenght));
        finally
          if CurrentClient <> nil then
          begin
            OpenTmpQuery(qryVentas, sVentasTableName, CurrentClient.HostName);
            OpenTmpQuery(qryImpresiones, sPrintsTableName, CurrentClient.HostName);
          end;
          qryVentas.EnableControls;
          qryImpresiones.EnableControls;
        end;

        SaveFileName := '';
        if PrintToFile then
        begin
          with TSaveDialog.Create(Self) do
          try
            Options := Options + [ofOverwritePrompt];
            Filter := 'Archivos de texto (*.txt)|*.txt';
            DefaultExt := 'txt';
            if Execute then
              SaveFileName := FileName
            else
              Exit;
          finally
            Free;
          end;
        end;

        Font := TFont.Create;
        try
          Font.Name := 'Courier New';
          Font.Size := 10;
          PrintStrings(ReportLines, Font, SaveFileName);
        finally
          Font.Free;
        end;
      finally
        ReportLines.Free;
      end;
    end;
  finally
    Free;
  end;
//
end;

procedure TServerMainForm.Inventario1Click(Sender: TObject);
begin
{$IFDEF USE_INV}
  CheckUserPerm(CurrentUser.CanEditStock);
  ShowProdInventFrm;
{$ENDIF}
end;

procedure TServerMainForm.ShowLookupCodFrmBtnClick(Sender: TObject);
var
  CodStr: string;
begin
{$IFDEF USE_INV}
  CodStr := LookupProdCod;
  if CodStr <> '' then
  begin
    AddProductoTolist(CodStr);
    ProdCodeEdt.Text := '';
  end;
{$ENDIF}
end;

{$IFDEF USE_INV}
procedure TServerMainForm.AddProductoTolist(const Cod: string;
  VentasQuery: TZQuery = nil);

  function GetPreciosStr: string;
  begin
    Result := '';
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('SELECT TarifaId, Precio FROM PreciosProductos ' +
        'WHERE ProdId =''%s''', [Cod]);
      Open;
      First;
      while not Eof do
      begin
        Result := Result + IntToStr(FieldByName('TarifaId').AsInteger) + '=' +
          FloatToStr(FieldByName('Precio').AsFloat) + ';';
        Next;
      end;
    finally
      Free;
    end;
    if AnsiLastChar(Result) = ';' then
      SetLength(Result, Length(Result) - 1);
  end;
  
var
  Descripcion: string;
  Exist: Integer;
begin
  if VentasQuery = nil then
    VentasQuery := qryVentas;
    
  with TZReadOnlyQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('SELECT * FROM Productos WHERE Id = ''%s''',
      [Cod, CurrentUser.Id]);
    Open;
    if RecordCount = 0 then
    begin
      ErrorDlg('Ningún producto con código %s', [Cod]);
      Abort;
    end;
    Exist := Modulo.GetProdExistenciaByUser(Cod, CurrentUser.Id);
    Descripcion := FieldByName('Descripcion').AsString;
    if Exist = 0 then
    begin
      ErrorDlg('Se agotaron las existencia de %s', [Descripcion]);
      Abort;
    end;
    Close;
  finally
    Free;
  end;

  {if VentasDataSet.Locate(VentasDataSetId.FieldName, Cod, [loCaseInsensitive]) then
    EditRec(VentasDataSet)
  else}
  if VentasQuery.Locate('ProdId', Cod, []) then
    EditRec(VentasQuery)
  else
    VentasQuery.Append;
  VentasQuery.FieldByName('ProdId').AsString := Cod;
  VentasQuery.FieldByName('CajeroId').AsInteger := CurrentUser.Id;
  VentasQuery.FieldByName('Cantidad').AsInteger := VentasQuery.FieldByName('Cantidad').AsInteger + 1;
  VentasQuery.FieldByName('Descripcion').AsString := Descripcion;
  VentasQuery.FieldByName('Precios').AsString := GetPreciosStr;

  PostRec(VentasQuery);
end;
{$ENDIF}

procedure TServerMainForm.ProdCodeEdtKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
{$IFDEF USE_INV}
  if Key = VK_RETURN then
  begin
    AddProductoTolist(Trim(ProdCodeEdt.Text));
    ProdCodeEdt.Text := '';
  end;
{$ENDIF}
end;

procedure TServerMainForm.ProdCodEdtSetFocusCmdExecute(Sender: TObject);
begin
  if IsShiftPressed then
    ShowLookupCodFrmBtn.Click
  else begin
    ProdCodeEdt.Show;
    ProdCodeEdt.SetFocus;
    ProdCodeEdt.SelectAll;
  end;
end;

procedure TServerMainForm.ProdCodEdtSetFocusCmdUpdate(Sender: TObject);
begin
  ProdCodEdtSetFocusCmd.Enabled :=  (CurrentClient <> nil);
end;

procedure TServerMainForm.ActivateRexecServer;
begin
  FreeAndNil(FRexecServer);

  if FindCmdLineSwitch('nobind') then
    Exit;

  FRexecServer := TIdRexecServer.Create(Self);
  
  with Config do
  begin
    if (ReadString('Bind', 'IP', GStack.LocalAddress) = '127.0.0.1')  and
      ReadBool('Bind', 'DontAllowLocalBind', True) then
        Exit;

    FRexecServer.Bindings.Clear;       

    with FRexecServer.Bindings.Add do
    begin
      IP :=  ReadString('Bind', 'IP', GStack.LocalAddress);
      if IP = '' then
        IP := GStack.LocalAddress;

      Port := ReadInteger('Bind', 'Port', 5121);
      FRexecServer.DefaultPort := Port;
    end;
  end;
  
  FRexecServer.OnCommand := RexecServerCommand;
  //FRexecServer.OnConnect := RexecServerConnect;
  FRexecServer.Active := True;
end;

procedure TServerMainForm.ReactivateRexecServer;
var
  Ip: string;
begin
  // Checkea que el socket que esta en una interface que no sea local
  // (si es que existe) este escuchando peticiones en una IP valida
  Ip := '';
  if (FRexecServer <> nil) and (FRexecServer.Active) then
    Ip := FRexecServer.Bindings.Items[0].IP;
  if (Ip = '') or (not GStack.IsIP(Ip)) then
    ActivateRexecServer;
end;

procedure TServerMainForm.AddRemoveNotifyIcon(const Add: Boolean);
begin
  if Add then
  begin
    with FNotifyIconData do
    begin
      cbSize := SizeOf(TNotifyIconData);
      hIcon := Application.Icon.Handle;
      StrPCopy(szTip, sVersionStr + ' (client)');
      StrCopy(szTip, PChar(Caption));
      Wnd := Handle;
      uCallbackMessage := WM_ICONTRAY;
      uID := 1;
      uFlags := NIF_MESSAGE + NIF_ICON + NIF_TIP;
    end;
    Shell_NotifyIcon(NIM_ADD, @FNotifyIconData);
  end else
    Shell_NotifyIcon(NIM_DELETE, @FNotifyIconData);
end;

procedure TServerMainForm.WMIconTray(var Msg: TMessage);
begin
  case Msg.lParam of
    WM_RBUTTONDOWN:
      with Mouse.CursorPos do
        TrayIconMenu.Popup(X, Y);
        
    WM_LBUTTONDBLCLK:
      if Visible then
      begin
        Application.Restore;
        Hide;
      end else
        Restaurarventana1.Click;
  end;
end;

procedure TServerMainForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if not FExitProgram then
  begin
    Action := Forms.caNone;
    Application.Restore;
    Hide;
  end;
end;

procedure TServerMainForm.Cerrar1Click(Sender: TObject);
begin
  if LogginForm <> nil then
    LogginForm.Close
  else begin
    Application.Restore;
    Hide;
  end;
end;

procedure TServerMainForm.Restaurarventana1Click(Sender: TObject);
begin
  if LogginForm <> nil then
    ShowLogginDialog
  else
    RestoreAndShowApplication
end;

procedure TServerMainForm.WMQueryEndSession(var Msg: TWMQueryEndSession);
begin
  FExitProgram := True;
  FSilentExit := True;
  Msg.Result := Ord(True);
  Close;
end;

procedure TServerMainForm.qryVentasCalcFields(DataSet: TDataSet);
var
  Precio: Double;
begin
  if Trim(qryVentasPrecios.Value) <> '' then
  begin
    Precio := StrToFloatDef(qryVentasPrecios.Value, -1);
    if Precio > 0 then
      qryVentasPrecioCalc.Value := Precio
    else
      qryVentasPrecioCalc.Value := GetPrecioByTarifa(qryVentasPrecios.Value,
         TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).Id);
  end else
    qryVentasPrecioCalc.Value := qryVentasPrecio.Value;
  qryVentasTotal.Value := qryVentasPrecioCalc.Value * qryVentasCantidad.Value;
end;

procedure TServerMainForm.qryVentasNewRecord(DataSet: TDataSet);
begin
  qryVentasMaquina.Value := CurrentClient.HostName;
  qryVentasCantidad.Value := 0;
  qryVentasPrecioCalc.Value := 0;
  qryVentasDescripcion.Value := '';
end;

procedure TServerMainForm.qryImpresionesCalcFields(DataSet: TDataSet);
begin
  if qryImpresionesPrecio.Value > 0 then
    qryImpresionesPrecioCalc.Value := qryImpresionesPrecio.Value
  else begin
    if qryImpresionesColor.Value then
      qryImpresionesPrecioCalc.Value := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).MontoImprecionColor
    else
      qryImpresionesPrecioCalc.Value := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).MontoImprecionBN;
  end;
  qryImpresionesTotalPaginas.Value := qryImpresionesPaginas.Value * qryImpresionesCopias.Value;
  qryImpresionesTotal.Value :=  qryImpresionesTotalPaginas.Value * qryImpresionesPrecioCalc.Value;
end;

procedure TServerMainForm.qryImpresionesNewRecord(DataSet: TDataSet);
begin
  qryImpresionesFecha.Value := Now;
  qryImpresionesMaquina.Value := CurrentClient.HostName;
end;

{procedure TServerMainForm.RexecServerConnect(AContext: TIdContext);
begin
  //AContext.Connection.IOHandler.MaxLineLength := 0;
end;}

procedure TServerMainForm.SendFileCmdExecute(Sender: TObject);
var
  SelCount: Integer;
  Clients: TClientArray;
  C: Integer;
begin
  CheckUserPerm(CurrentUser.CanSendFiles);
  with TSendFileFrm.Create(Self) do
  try
    SelCount := ActiveLab.ListView.SelCount;
    if SelCount = 1 then
      Caption := Format(Caption, [CurrentClient.HostName])
    else
      Caption := Format(Caption, [NStations(SelCount)]);


    if ShowModal = mrOk then
    begin
      if SelCount = 1 then
        CurrentClient.SendFile(FileNameCombo.Text, GetSaveLocation,
          ExecFileChk.Checked)
      else begin
        Clients := nil;
        for C := 0 to ActiveLab.ListView.Items.Count - 1 do
          if ActiveLab.ListView.Items[C].Selected then
          begin
            SetLength(Clients, Length(Clients) + 1);
            Clients[Length(Clients) - 1] := ActiveLab.ListView.Items[C].Data;
          end;

        TSendMultyClientFile.Create(Clients, FileNameCombo.Text, GetSaveLocation, ExecFileChk.Checked);
      end;
    end;
  finally
    Free;
  end;
end;

procedure TServerMainForm.UpdateDataSets;
begin
  qryVentas.Refresh;
  qryImpresiones.Refresh;
end;

function TServerMainForm.RexecServerPort: Integer;
begin
  Result := 0;
  if (FRexecServer <> nil) and (FRexecServer.Bindings.Count > 0) then
    Result := FRexecServer.Bindings[0].Port;
end;

function TServerMainForm.GetRegisteredServers: TStrings;
begin
  if FRegisteredServers = nil then
    FRegisteredServers := TStringList.Create;
  Result := FRegisteredServers;
  Modulo.GetRegisteredServers(Result);
end;

procedure TServerMainForm.qryImpresionesBeforeInsert(DataSet: TDataSet);
begin
  //Abort;
  qryImpresionesCopias.ReadOnly := False;
  qryImpresionesPaginas.ReadOnly := False;
end;

function TServerMainForm.InitUser: Boolean;
var
  UserName, Pass: string;
  DontShowLoginDialog: Boolean;
  User: TUser;
begin
  if not Config.ReadBool('Config', 'EnableUsersSystem', False) then
  begin
    Result := True;
    if CurrentUser = nil then
      CurrentUser := TUser.Create(RootUserId);
    Exit;
  end;

  Result := False;
  User := nil;
  try
    UserName := UIConfig.ReadString('Status', 'LastUserLogged', sRootUserName);
    DontShowLoginDialog := FindCmdLineSwitch('smtt');
    repeat
      try
        Result := LogginDialog(UserName, Pass, True, DontShowLoginDialog);
        DontShowLoginDialog := False;
        if Result then
        begin
          User := GetUser(UserName, Pass);
          if User = nil then
            ErrorDlg('Nombre de usuario o contraseña incorrectos')
          else begin
            CurrentUser.Free;
            CurrentUser := User;
{$IFDEF USE_CAJA}
            FCaja.Free;
            FCaja := TCaja.Create;
{$ENDIF}
            UIConfig.WriteString('Status', 'LastUserLogged', CurrentUser.UserName);
            UpdateStatusBarUser;
          end;
        end else
          Exit;
      except
        Application.HandleException(Self);
      end;
    until (User <> nil) or Application.Terminated;
  except
    Application.HandleException(Self);
  end;
end;

procedure TServerMainForm.CheckUserPerm(Perm: Boolean);
begin
  if (CurrentUser <> nil) and (CurrentUser.Id <> RootUserId) then
    CheckOptionTrue(CurrentUser,
        Perm);
end;

procedure TServerMainForm.qryImpresionesBeforeDelete(DataSet: TDataSet);
begin
  CheckUserPerm(CurrentUser.CanDeleteFromPrints);
end;

procedure TServerMainForm.FormShow(Sender: TObject);
begin
//
end;

procedure TServerMainForm.Usuariosypermisos1Click(Sender: TObject);
begin
  CheckUserPerm(CurrentUser.CanModifyUsers);
  AdminUserFrm := TAdminUserFrm.Create(Self);
  try
    if (AdminUserFrm.ShowModal = mrOk) and
      (CurrentUser.Id <> RootUserId) then
    begin
      ReloadUserData;
      SendServerNotifyCommand(CurrentClient, cmdServNotifyReloadUserData);
    end;
  finally
    FreeAndNil(AdminUserFrm);
  end;
end;

procedure TServerMainForm.Cambiarcontraseades1Click(Sender: TObject);
var
  NewPass: string;
begin
  if ChangePasswordDialog(CurrentUser.UserName, CurrentUser.Password, NewPass) then
  begin
    CurrentUser.Password := NewPass;
    CurrentUser.PostChanges;
  end;
end;

procedure TServerMainForm.Administrar1Click(Sender: TObject);
begin
  Cambiarcontraseades1.Caption := Format('Cambiar contraseña de %s...',
    [CurrentUser.UserName]);
end;

procedure TServerMainForm.Cambiardeusuario1Click(Sender: TObject);
var
  UserName, Pass: string;
  User: TUser;
begin
  UserName := UIConfig.ReadString('Status', 'LastUserLogged', sRootUserName);
  if LogginDialog(UserName, Pass) then
  begin
    User := GetUser(UserName, Pass);
    if User <> nil then
    begin
      CurrentUser.Free;
      CurrentUser := User;
{$IFDEF USE_CAJA}
      FCaja.Free;
      FCaja := TCaja.Create;
{$ENDIF}
      UpdateStatusBarUser;
    end else
      ErrorDlg('Nombre de usuario o contraseña incorrectos');
  end;
end;

procedure TServerMainForm.qryVentasBeforeEdit(DataSet: TDataSet);
begin
  qryVentasCantidad.ReadOnly := (qryVentasCantidad.Value > 0) and
    (not CurrentUser.CanSetVentasCantidad) and (qryVentasProdId.Value <> '');
  {qryVentasPrecio.ReadOnly := (qryVentasPrecio.Value > 0) and
    (not CurrentUser.CansetVentasPrecio) and (qryVentasProdId.Value <> '');;}
end;

procedure TServerMainForm.qryVentasBeforeInsert(DataSet: TDataSet);
begin
  qryVentasCantidad.ReadOnly := False;
  //qryVentasPrecio.ReadOnly := False;
end;

procedure TServerMainForm.qryImpresionesBeforeEdit(DataSet: TDataSet);
begin
  qryImpresionesCopias.ReadOnly := (qryImpresionesCopias.Value > 0) and
    (not CurrentUser.CanSetPrintCopies);
  qryImpresionesPaginas.ReadOnly := (qryImpresionesPaginas.Value > 0) and
     (not CurrentUser.CanSetPrintPages);
end;

procedure TServerMainForm.ReloadUserData;
begin
  if CurrentUser <> nil then
    CurrentUser.LoadUserData;
end;

procedure TServerMainForm.HimbernateCmdExecute(Sender: TObject);
var
  Client: TClient;
  C: Integer;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    if QuestionDlg('¿Está seguro que desea ' + TAction(Sender).Caption +
      ' a ' + CurrentClient.HostName + '?') = mrOk then
      CurrentClient.SetSuspendState(Sender = HimbernateCmd);
    Exit;  
  end;

 if QuestionDlg('¿Está seguro que desea ' + TAction(Sender).Caption +
      'a ' + NStations(ActiveLab.ListView.SelCount) + '?') = mrOk then
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      try
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        if (Client.Status <> csUnknow)  then
          Client.SetSuspendState(Sender = HimbernateCmd);
      except
        Application.HandleException(Self);
      end;
end;

procedure TServerMainForm.LoggoutCmdExecute(Sender: TObject);

  function CheckIfInUse(aClient: TClient = nil): Boolean;
  begin
     Result := True;
     if aClient = nil then
       aClient := CurrentClient;
     if (aClient.Status in csInUse) then
       Result := (QuestionDlg(aClient.HostName + ' se encuentra en uso. ' +
         '¿Está seguro que desea cerrar la sesión de ' +
         aClient.HostName + '?') = drYes);
  end;

var
  Client: TClient;
  C: Integer;
begin
  if ActiveLab.ListView.SelCount = 1 then
  begin
    if (QuestionDlg('¿Está seguro que desea cerrar la sesíon de %s',
      [CurrentClient.HostName]) = drYes) and CheckIfInUse then
         CurrentClient.LoggoutUserClient;
    Exit;
  end;

  if (QuestionDlg('¿Está seguro que desea cerrar sesión de ' +
    NStations(ActiveLab.ListView.SelCount) + '?') = drYes) then
    for C := 0 to ActiveLab.ListView.Items.Count - 1 do
      if ActiveLab.ListView.Items[C].Selected then
      try
        Client := TClient(ActiveLab.ListView.Items[C].Data);
        if (Client.Status <> csUnknow) and CheckIfInUse(Client)  then
          Client.LoggoutUserClient;
      except
        Application.HandleException(Self);
      end;
end;

procedure TServerMainForm.UndoCmdUpdate(Sender: TObject);
begin
  UndoCmd.Enabled := (CurrentClient <> nil) and
    (CurrentClient.Status <> csCommunicating) and
      (ActiveLab.ListView.SelCount > 0) and
        (ActiveControl = ActiveLab.ListView) and 
          CurrentClient.CanPerformUndo;
end;

procedure TServerMainForm.UndoCmdExecute(Sender: TObject);
begin
  if CurrentClient.UndoInfo.CancelId <> 0 then
  begin
    with TZReadOnlyQuery.Create(Self) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format('DELETE FROM TimeCanceled WHERE Id = %d',
        [CurrentClient.UndoInfo.CancelId]);
      ExecSQL;
    finally
      Free;
    end;
  end;
  if CurrentClient.UndoInfo.FactId <> 0 then
  begin
    with TZReadOnlyQuery.Create(Self) do
    try
      Connection := Modulo.DBConnection;
      { TODO : Si hay mas tiemposde otra maquinas asociados a esta factura
        se deben de agregar a la cuenta antes de eliminarse }
      SQL.Text := Format('DELETE FROM Tiempos WHERE FactId = %d',
        [CurrentClient.UndoInfo.FactId]);
      ExecSQL;
      Close;
      SQL.Text := Format('SELECT * FROM Impresiones WHERE FactId = %d',
        [CurrentClient.UndoInfo.FactId]);
      Open;
      First;
      while not Eof do
      begin
        qryImpresiones.Append;
        qryImpresionesMaquina.Value := FieldByName('Maquina').AsString;
        qryImpresionesCajeroId.Value := CurrentUser.Id;
        qryImpresionesPrintId.Value := 0;
        qryImpresionesFecha.Value := FieldByName('Fecha').AsDateTime + Time;
        qryImpresionesImpresora.Value := FieldByName('Impresora').AsString;
        qryImpresionesDocumento.Value := FieldByName('Documento').AsString;
        qryImpresionesCopias.Value := FieldByName('Copias').AsInteger;
        qryImpresionesPaginas.Value := FieldByName('Paginas').AsInteger;
        qryImpresionesPrecioCalc.Value := FieldByName('Precio').AsFloat;
        qryImpresiones.Post;
        Next
      end;
      Close;
      SQL.Text := Format('DELETE FROM Impresiones WHERE FactId = %d',
        [CurrentClient.UndoInfo.FactId]);
      ExecSQL;
      Close;
      SQL.Text := Format('SELECT * FROM Ventas WHERE FactId = %d',
        [CurrentClient.UndoInfo.FactId]);
      Open;
      First;
      while not Eof do
      begin
        qryVentas.Append;
        qryVentasMaquina.Value := FieldByName('Maquina').AsString;
        qryVentasCajeroId.Value := CurrentUser.Id;
        qryVentasProdId.Value := ''; { TODO : Encontrar la manera de restaurar el codigo del producto }
        qryVentasCantidad.Value := FieldByName('Cantidad').AsInteger;
        qryVentasDescripcion.Value := FieldByName('Descripcion').AsString;
        qryVentasPrecio.Value := FieldByName('Precio').AsFloat;
        qryVentas.Post;
        Next;
      end;
      Close;
      SQL.Text := Format('DELETE FROM Ventas WHERE FactId = %d',
        [CurrentClient.UndoInfo.FactId]);
      ExecSQL;
      Close;
      SQL.Text := Format('DELETE FROM Facturas WHERE Id = %d',
        [CurrentClient.UndoInfo.FactId]);
      ExecSQL;
    finally
      Free;
    end;
  end;
  CurrentClient.UndoLastStopTime;
  CurrentClient.NotifyUpdateServers;
end;

procedure TServerMainForm.qryImpresionesColorGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if Sender.AsBoolean then
    Text := 'Si'
  else
    Text := 'No';
end;

procedure TServerMainForm.InitDefaultUser;
begin
  // En todo momento debe haber un usuario activo, si no se a "logeado" nadie
  // todas las acciones son tomadas como si fuera "Admin" el usuario activo
  if CurrentUser = nil then
    CurrentUser := TUser.Create(RootUserId);
{$IFDEF USE_CAJA}
  if FCaja = nil then
    FCaja := TCaja.Create;
{$ENDIF}
  UpdateStatusBarUser;
end;

procedure TServerMainForm.StartChatCmdExecute(Sender: TObject);
var
  ChatForm: TServChatForm;
begin
  ChatForm := FindClientChatForm(CurrentClient);
  if ChatForm = nil then
  begin
    ChatForm := TServChatForm.Create(Self);
    ChatForm.AddClient(CurrentClient);
 end;
  ChatForm.ShowChat;
end;


procedure TServerMainForm.ChatFromClient(Client: TClient;
  ChatStr: string);
var
  ChatForm: TServChatForm;
begin
  ChatForm := FindClientChatForm(Client);
  if ChatForm = nil then
  begin
    ChatForm := TServChatForm.Create(Self);
    ChatForm.AddClient(Client);
  end;
  ChatForm.AddChatLine(ExtractStr(ChatStr, '|'), ChatStr, clNavy);
  if IsIconic(ChatForm.Handle) then
    DefWindowProc(ChatForm.Handle, WM_SYSCOMMAND, SC_RESTORE, 0);
  ChatForm.ShowChat;
end;

procedure TServerMainForm.HMChatNotify(var Msg: TMessage);
var
  P: PChar;
begin
  P := nil;
  try
    P := PChar(Msg.LParam);
    ChatFromClient(TClient(Msg.WParam), P);
  finally
    if  P <> nil then
      FreeMem(P, Length(P) + 1);
  end;
end;

procedure TServerMainForm.PostChatFromClient(Client: TClient;
  const ChatStr: string);
var
  P: PChar;
begin
  GetMem(P, Length(ChatStr) + 1);
  StrPCopy(P, ChatStr);
  PostMessage(Handle, HM_CHAT_NOTIFY, Integer(Client), Integer(P));
end;

function TServerMainForm.GetServHostPort(const HostName: string): Integer;
var
  C: Integer;
  S: string;
begin
  S := '';
  for C := 0 to FRegisteredServers.Count - 1 do
  begin
    S := GetFirstStr(FRegisteredServers[C], ':');
    if SameText(S, HostName) then
      Break;
  end;
  Result := StrToIntDef(Copy(FRegisteredServers[C],
    AnsiPos(':', FRegisteredServers[C]) + 1, MAXINT), 5121);
end;

procedure TServerMainForm.Iniciarchatconotroadministrador1Click(
  Sender: TObject);
var
  AdminSelection, S: string;
  ServList: TStringList;
  C: Integer;

  function CheckNotAutoChat: Boolean;
  begin
    Result := not SameText(AdminSelection, MyGetHostName);
    if not Result then
      ErrorDlg('No se puede iniciar una sesión de chat con uno mismo');
  end;

  procedure StartChat;
  var
    ChatForm: TServ2ServChatForm;
  begin
    ChatForm := FindServ2ServCharForm(AdminSelection);
    if ChatForm = nil then
    begin
      ChatForm := TServ2ServChatForm.Create(Self);
      ChatForm.HostName := AdminSelection;
      ChatForm.Port := GetServHostPort(AdminSelection);
      ChatForm.Initcaption;
    end;
    ChatForm.ShowChat;
  end;

begin
  AdminSelection := '';
  ServList := TStringList.Create;
  try
    GetRegisteredServers;
    for C := 0 to FRegisteredServers.Count - 1 do
    begin
      S := GetFirstStr(FRegisteredServers[C], ':');
      if not SameText(S, MyGetHostName) then
        ServList.Add(S);
    end;

    if ServList.Count = 0 then
    begin
      ErrorDlg('No hay otros administradores registrados');
      Exit;
    end;

    if ServList.Count = 1 then
    begin
      AdminSelection := ServList[0];
      StartChat;
    end else
    begin
      if SelectFromList('Seleccione el administrador', 'Seleccione el ' +
        'administrador con el cual desea iniciar sesión de chat:', ServList,
          AdminSelection) and (AdminSelection <> '') and CheckNotAutoChat then
      begin
        StartChat;
      end;
    end;
  finally
    ServList.Free;
  end;
end;

procedure TServerMainForm.Chatinterno1Click(Sender: TObject);
begin
  Ventanasdechat1.Enabled := Ventanasdechat1.Count > 0;
end;

procedure TServerMainForm.ChatFromServ(ChatStr: string);
var
  ChatForm: TServ2ServChatForm;
  HostName: string;
begin
  HostName := ExtractStr(ChatStr, '|');
  ChatForm := FindServ2ServCharForm(HostName);
  if ChatForm = nil then
  begin
    ChatForm := TServ2ServChatForm.Create(Self);
    ChatForm.HostName := HostName;
    ChatForm.Port := GetServHostPort(HostName);
  end;
  ChatForm.AddChatLine(HostName, ChatStr, clNavy);
  if IsIconic(ChatForm.Handle) then
    DefWindowProc(ChatForm.Handle, WM_SYSCOMMAND, SC_RESTORE, 0);
  ChatForm.ShowChat;
end;

procedure TServerMainForm.PostChatFromServ(const ChatStr: string);
var
  P: PChar;
begin
  GetMem(P, Length(ChatStr) + 1);
  StrPCopy(P, ChatStr);
  PostMessage(Handle, HM_CHAT_SERV_NOTIFY, Integer(P), 0);
end;

procedure TServerMainForm.HMChatServNotify(var Msg: TMessage);
var
  P: PChar;
begin
  P := nil;
  try
    P := PChar(Msg.WParam);
    ChatFromServ(P);
  finally
    if  P <> nil then
      FreeMem(P, Length(P) + 1);
  end;
end;

procedure TServerMainForm.ShowToolBarMenuItemClick(Sender: TObject);
begin
  with TToolWindow97(TMenuItem(Sender).Tag) do
    Visible := not Visible;
end;

procedure TServerMainForm.Barrasdeherramientas1Click(Sender: TObject);
var
  C: Integer;
  MenuItem: TMenuItem;
begin
  for C := 0 to Barrasdeherramientas1.Count - 1 do
  begin
    MenuItem := Barrasdeherramientas1.Items[C];
    MenuItem.Checked := TToolWindow97(MenuItem.Tag).Visible;
  end;
end;

procedure TServerMainForm.qryVentasFormatCurrField(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  if DisplayText then
    Text := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).FormatCurr(Sender.AsFloat)
  else
    Text := Sender.AsString;
end;

procedure TServerMainForm.TarifaComboBoxChange(Sender: TObject);
begin
  UpdateTotalLabelValues;
end;

procedure TServerMainForm.PrintsDBGridDblClick(Sender: TObject);
var
  Precio: string;
begin
  //if qryImpresionesColor.Value then
  //begin
    Precio := FloatToStr(qryImpresionesPrecio.Value);
    if InputQuery('Precio de página', 'Por favor escriba el precio de la página:',
      Precio) then
    begin
      EditRec(qryImpresiones);
      qryImpresionesPrecio.Value := StrToFloatDef(Precio, qryImpresionesPrecio.Value);
      PostRec(qryImpresiones);
    end;
  //end;
end;

procedure TServerMainForm.LoadTarifasList;

  procedure ReloadTarifasCombo(Combo: TComboBox);
  begin
    Combo.Items.Clear;
    Combo.Items := GetTarifasList;
    if Combo.Items.Count > 0 then
      Combo.ItemIndex := 0;
  end;
  
begin
  ReloadTarifasCombo(TarifaComboBox);
  if InfoQueryFrame <> nil then
    ReloadTarifasCombo(InfoQueryFrame.TarifaComboBox);
end;

procedure TServerMainForm.InitAccionesMenu;

  procedure AddItem(Item1, Item2: TMenuItem);
  var
    C: Integer;
    TempItem: TMenuItem;
  begin
    for C := 0 to Item2.Count - 1 do
    begin
      if Item2[C].Tag <> -1 then
      begin
        TempItem := TMenuItem.Create(Self);
        TempItem.Action := Item2[C].Action;
        TempItem.Caption := Item2[C].Caption;
        TempItem.OnClick := Item2[C].OnClick;
        TempItem.ShortCut := Item2[C].ShortCut;
        Item1.Add(TempItem);
        AddItem(TempItem, Item2[C]);
      end;
    end;
  end;

begin
  if Aciones1.Count = 0 then
  begin
    Aciones1.SubMenuImages := ListViewPopupMenu.Images;
    AddItem(Aciones1,  ListViewPopupMenu.Items)
  end;
end;

procedure TServerMainForm.Abrircaja1Click(Sender: TObject);
begin
{$IFDEF USE_CAJA}
  OpenCajaDialog;
{$ENDIF}
end;

procedure TServerMainForm.Cerrarcaja1Click(Sender: TObject);
begin
{$IFDEF USE_CAJA}
  CheckCierreGeneral;
  with TCerrarCajaFrm.Create(Self) do
  try
    InitCajas;
    if ShowModal = mrOk then
    begin
      InitMontos;
      CloseCurrCaja;
      if ImpRepChk.Checked then
        PrintReport;
      UpdateStatusBarUser;
    end;
  finally
    Free;
  end;
{$ENDIF}
end;

procedure TServerMainForm.Consultar1Click(Sender: TObject);
begin
{$IFDEF USE_CAJA}
  CheckUserPerm(CurrentUser.CanQueryCaja);
  with TConsultaCajaMovFrm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
{$ENDIF}
end;

procedure TServerMainForm.Nuevoegreso1Click(Sender: TObject);
{$IFDEF USE_CAJA}
var
  Concepto, Moneda, Recibido: string;
  Monto: Double;
{$ENDIF}
begin
{$IFDEF USE_CAJA}
  CheckCierreGeneral;
  FCaja.AbortIfCloseAndPromptToOpen;
  if NuevoEgreso(Concepto, Moneda, Recibido, Monto) then
  begin
    Modulo.AddNuevoEgreso(Concepto, Moneda, Recibido, Monto);
    PrintEgreso(Concepto, Moneda, Recibido, Monto);
  end;
{$ENDIF}
end;

procedure TServerMainForm.Consultaregresos1Click(Sender: TObject);
begin
{$IFDEF USE_CAJA}
  CheckUserPerm(CurrentUser.CanQueryEgresos);
  with TConsultarEgresosFrm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
{$ENDIF}
end;

{$IFDEF USE_CAJA}
function TServerMainForm.OpenCajaDialog: Boolean;
begin
  CheckCierreGeneral;
  with TAbrirCajaFrm.Create(Self) do
  try
    InitCajas;
    Result := ShowModal = mrOk;
    if Result then
    begin
      OpenCurrCaja;
      if ImpRepChk.Checked then
        PrintReport;
      UpdateStatusBarUser;
    end;
  finally
    Free;
  end;
end;
{$ENDIF}

procedure TServerMainForm.AddClientData2Client(Source, Dest: TClient);
var
  TimeDescStr: string;

  function GetPreciosStr: string;
  var
    C: Integer;
    Tarifa: TTarifaTiempo;
  begin
    GetTarifasList;
    Result := '';
    for C := 0 to TarifasList.Count - 1 do
    begin
      Tarifa := TTarifaTiempo(TarifasList.Objects[C]);
      Result := Result + IntToStr(Tarifa.Id) + '=' + FloatToStr(Tarifa.CalcularCobro(Source.ElapsedTime)) + ';';
    end;
    if AnsiLastChar(Result) = ';' then
      SetLength(Result, Length(Result) - 1);    
  end;

var
  SQL: string;
begin
  try
    { _PC-TIME_:HostName:TiempoUso:Fecha:Hora }
    TimeDescStr := Source.HostName + sPCTimeSp + IntToStr(Source.ElapsedTime) +
      sPCTimeSp + FloatToStr(Date) + sPCTimeSp + FloatToStr(Time);
    SQL := Format('INSERT INTO VentasTmp VALUES(NULL, ''%s'', %d, ''%s'', 1, ''%s'', ''%s'', ''0'')',
      [Dest.HostName, CurrentUser.Id, sPCTime, TimeDescStr, GetPreciosStr]);
    Modulo.ExecSQLQuery(SQL);
    TransalateDataSets(sVentasTableName, Dest.HostName, Source.HostName);
    TransalateDataSets(sPrintsTableName, Dest.HostName, Source.HostName);
  except
    Application.HandleException(Self);
  end;
  Source.StopTimer;
  Source.NotifyUpdateServers;
end;

procedure TServerMainForm.qryVentasDescripcionGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
var
  HostName: string;
  Tiempo: Cardinal;
  Fecha, Hora: TDateTime;
begin
  Text := Sender.AsString;
  if qryVentasProdId.Value = sPCTime then
  begin
    GetAddTimeValues(Text, HostName, Tiempo, Fecha, Hora);
    Text := SecToStr(Tiempo, False) + ' tiempo de uso ' + HostName;
  end;
end;

procedure TServerMainForm.qryImpresionesCopiasChange(Sender: TField);
begin
  if Sender.AsInteger <= 0 then
    Sender.AsInteger := 1;
end;

procedure TServerMainForm.qryVentasBeforePost(DataSet: TDataSet);
var
  Exist: Integer;
begin
  if (qryVentas.State = dsEdit) then
  begin
    if (Trim(qryVentasProdId.Value) <> '') then
    begin
      if ((qryVentasCantidad.Value < 0) or (Trim(qryVentasProdId.Value) = sPCTime)) then
      begin
        Beep;
        qryVentas.Cancel;
        Abort;
      end;
      Exist := Modulo.GetProdExistenciaByUser(qryVentasProdId.Value, CurrentUser.Id);
      if Exist - qryVentasCantidad.Value < 0 then
      begin
        ErrorDlg('A ingresado una cantidad de artículos mayor a la que hay disponible');
        qryVentas.Cancel;
        Abort;
      end;
    end;
  end;
end;

procedure TServerMainForm.VentasDBGridDblClick(Sender: TObject);
{var
  ProdName, Precio: string;}
begin
{  if Trim(qryVentasProdId.Value) = '' then
  begin
    Precio := qryVentasPrecios.Value;
    if Precio = '' then
      Precio := '0';
    ProdName := qryVentasDescripcion.Value;
    if ProdName = '' then
      ProdName := 'producto fuera de inventario';
    if InputQuery('Precio de %s', 'Por favor escriba el precio de %s:',
      [ProdName], [ProdName], Precio) and (StrToFloatDef(Precio, -1) > 0) then
    begin
      EditRec(qryVentas);
      qryVentasPrecios.Value := Precio;
      PostRec(qryVentas);
    end;
  end;}
end;

procedure TServerMainForm.qryImpresionesBeforePost(DataSet: TDataSet);
begin
  if (qryImpresionesPrintId.Value = 0) and (qryImpresionesImpresora.Value = '')
    and (qryImpresionesDocumento.Value = '') and (qryImpresionesPaginas.Value = 0) then
  begin
    qryImpresiones.Cancel;
    Abort;
  end;
end;

procedure TServerMainForm.UpdateStatusBarUser;
begin
  if CurrentUser = nil then
    StatusBar.Panels[1].Text := ''
  else
    StatusBar.Panels[1].Text := CurrentUser.UserName;
{$IF sSpecialBuild  = sConitecBuild}
  if FCaja = nil then
    StatusBar.Panels[2].Text := ''
  else
    case FCaja.Status of
      csClosed: StatusBar.Panels[2].Text := 'Caja cerrada';
      csOpened: StatusBar.Panels[2].Text := 'Caja abierta';
    end
{$IFEND}
end;

procedure TServerMainForm.Ventas1Click(Sender: TObject);
begin
{$IFDEF USE_INV}
  CheckCierreGeneral;
  ShowVentasForm;
{$ENDIF}
end;

function TServerMainForm.CalcularTotalTiempo(Client: TClient = nil): Double;
var
  Elapsed: Integer;
begin
  if Client = nil then
    Client := CurrentClient;
  if (Client.Status in csInUse) then
  begin
    Elapsed := Client.ElapsedTime;
    if Elapsed < 60 then
      Elapsed := 61; 
    Result := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).CalcularCobro(Elapsed);
  end else
    Result := 0;
end;

procedure TServerMainForm.CreateInfoQueryFrame;
begin
  if InfoQueryFrame = nil then
  begin
    InfoQueryFrame := TInfoQueryFrame.Create(Self);
    InfoQueryFrame.Align := alClient;
    InfoQueryFrame.Parent := InfoTabSheet;
  end;
end;

procedure TServerMainForm.Cierregeneral1Click(Sender: TObject);
begin
{$IFDEF USE_CAJA}
  CheckUserPerm(CurrentUser.CanCloseCajaGeneral);
  if IsShiftPressed then
  begin
    if CierreGenaralDone and (QuestionDlg('¿Seguro que desea deshacer el ' +
      'cierre general del día de hoy?') = mrYes) then
        UndoCierreGeneral;
    Exit;
  end;
  CheckCierreGeneral;
  CheckCajasCerradas;
  with TCierreGeneralFrm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
{$ENDIF}
end;

procedure TServerMainForm.CheckCierreGeneral;
begin
{$IFDEF USE_CAJA}
  AbortIfCierreGenaralDone;
{$ENDIF}
end;

procedure TServerMainForm.Ajustesdeinventario1Click(Sender: TObject);
const
  sKeyInvAdjustEdit = 'InvAdjustEdit';
  sTrue = 'True';
  sFalse = 'False';
begin
{$IFDEF USE_INV}
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT KeyName, KeyValue FROM Opciones WHERE KeyName LIKE :KName';
    ParamByName('KName').AsString := sKeyInvAdjustEdit;
    Open;

    if SameText(FieldByName('KeyValue').AsString, sTrue) then
    begin
      ErrorDlg('Otro usuario está realizadon ajustes de inventario');
      Exit;
    end;

    Edit;
    FieldByName('KeyName').AsString := sKeyInvAdjustEdit;
    FieldByName('KeyValue').AsString := sTrue;
    Post;
    try
      with TInvAjusteFrm.Create(nil) do
      try
        ShowModal;
      finally
        Free;
      end;
    finally
      Edit;
      FieldByName('KeyName').AsString := sKeyInvAdjustEdit;
      FieldByName('KeyValue').AsString := sFalse;
      Post;
    end;
  finally
    Free;
  end;
{$ENDIF}
end;

procedure TServerMainForm.CheckCantidadProdCorrecta(VentasQuery: TZQuery = nil);
var
  Exist: Integer;
begin
  if VentasQuery = nil then
    VentasQuery := qryVentas;

  // checkea por cantidades de productos que al restarse del inventario lo
  // dejen en nuemros negativos
  VentasQuery.DisableControls;
  try
    VentasQuery.First;
    while not VentasQuery.Eof do
    begin
      if (VentasQuery.FieldByName('Total').AsFloat > 0) and
        (Trim(VentasQuery.FieldByName('ProdId').AsString) <> '') and
       (Trim(VentasQuery.FieldByName('ProdId').AsString) <> sPCTime) then
      begin
        Exist := Modulo.GetProdExistenciaByUser(VentasQuery.FieldByName('ProdId').AsString,
           CurrentUser.Id);
        if (Exist - VentasQuery.FieldByName('Cantidad').AsInteger < 0) then
        begin
          ErrorDlg('Está intentando vender %d %s cuando el inventario dice que en existencia hay %d',
            [VentasQuery.FieldByName('Cantidad').AsInteger, VentasQuery.FieldByName('Descripcion').AsString, Exist]);
          Abort;
        end;
      end;
      VentasQuery.Next;
    end;
  finally
   VentasQuery.EnableControls;
  end;
end;

procedure TServerMainForm.qryVentasPrecioGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
  { TODO: Arreglar }
  if (Sender.AsFloat = 0) and (Trim(qryVentasPrecios.Value) <> '') then
  begin
    if DisplayText then
      Text := qryVentasPrecioCalc.DisplayText
    else
      Text := qryVentasPrecioCalc.AsString;
  end else
  begin
    if DisplayText then
      Text := TTarifaTiempo(TarifaComboBox.Items.Objects[TarifaComboBox.ItemIndex]).FormatCurr(Sender.AsFloat)
    else
      Text := Sender.AsString;
  end;
end;

procedure TServerMainForm.PrintsDBGridEditButtonClick(Sender: TObject);
begin
  if PrintsDBGrid.SelectedField = qryImpresionesPrecioCalc then
    PrintsDBGridDblClick(nil);
end;

initialization
end.

