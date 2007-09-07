unit URepOptions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TReportSaveOption = (rsoAsk, rsoNever, rsoAuto);

  TReportOptions = record
    RepSaveOpt: TReportSaveOption;
    AutoSaveDir: string;
    UseDefaultBrowser: Boolean;
  end;

  TRepOptionsFrm = class(TForm)
    OkBtn: TButton;
    CancelBtn: TButton;
    GroupBox1: TGroupBox;
    RepAskChk: TRadioButton;
    RepNoSaveChk: TRadioButton;
    RepAutoSaveChk: TRadioButton;
    RepAutoSaveEdt: TEdit;
    SelDirBtn: TButton;
    GroupBox2: TGroupBox;
    UseDefBrowserChk: TCheckBox;
    Button1: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Button2: TButton;
    Label3: TLabel;
    Button3: TButton;
    procedure SelDirBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure RepAskChkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    procedure AssignRepOptControlVelues;
    procedure ReadRepOptControlValues;
  public
    { Public declarations }
  end;

var
  RepOptionsFrm: TRepOptionsFrm;
  ReportOptions: TReportOptions;

const
  sRepConfSec = 'Reports';
  sReportIndexFileName = 'index.html';

procedure ReadReportOptions;
procedure SaveReportOptions;
function GetReportPath: string;
function GetStyleSheetFileName: string;
function GetHeaderFileName: string;
function GetFooterFileName: string;
implementation

uses
  Utils, VisualUtils, ServerMain, IniFiles, ShellAPI;

{$R *.dfm}

function GetStyleSheetFileName: string;
begin
  Result := GetWorkPath + 'RepStyle.css';
end;

function GetHeaderFileName: string;
begin
  Result := GetWorkPath + 'htmlheader.txt';
end;

function GetFooterFileName: string;
begin
  Result := GetWorkPath + 'htmlfooter.txt';
end;


function GetReportPath: string;
var
  C: Integer;
  Dir: string;
begin
  case ReportOptions.RepSaveOpt of
    rsoAsk:
      begin
        Dir := ReportOptions.AutoSaveDir;
        if SelectDirectory('Seleccione el directorio para guardar el reporte, se ' +
          'recomienda guardar cada reporte en una carpeta diferente', Dir) then
            Result := IncludeTrailingPathDelimiter(Dir)
        else
          Abort;
      end;
    rsoNever: Result := GetWorkPath + 'Reports\';
    rsoAuto:
      begin
        C := 0;
        repeat
          Result := IncludeTrailingPathDelimiter(ReportOptions.AutoSaveDir) +
            Format('report%d\', [C]);
          Inc(C);
        until not DirectoryExists(Result);
    end;
  end;
  ForceDirectories(Result)
end;


procedure ReadReportOptions;
begin
  ReportOptions.RepSaveOpt :=
      TReportSaveOption(ServerMainForm.UIConfig.ReadInteger(sRepConfSec,
         'ReportSaveLocation', Ord(rsoNever)));
  ReportOptions.AutoSaveDir := ServerMainForm.UIConfig.ReadString(sRepConfSec,
    'AutoSaveDir', GetWorkPath + 'Reports');
  ReportOptions.UseDefaultBrowser := ServerMainForm.UIConfig.ReadBool(sRepConfSec,
    'UseDefaultBrowser', True);
end;

procedure SaveReportOptions;
begin
  (ServerMainForm.UIConfig.WriteInteger(sRepConfSec, 'ReportSaveLocation',
    Ord(ReportOptions.RepSaveOpt)));
  ServerMainForm.UIConfig.WriteString(sRepConfSec, 'AutoSaveDir',
    ReportOptions.AutoSaveDir);
  ServerMainForm.UIConfig.WriteBool(sRepConfSec, 'UseDefaultBrowser',
    ReportOptions.UseDefaultBrowser);
end;

procedure TRepOptionsFrm.AssignrepOptControlVelues;
begin
  if RepAskChk.Checked then
    ReportOptions.RepSaveOpt := rsoAsk
  else if RepNoSaveChk.Checked then
    ReportOptions.RepSaveOpt := rsoNever
  else begin
    ReportOptions.RepSaveOpt := rsoAuto;
    ReportOptions.AutoSaveDir := RepAutoSaveEdt.Text;
  end;
  ReportOptions.UseDefaultBrowser := UseDefBrowserChk.Checked;
end;

procedure TRepOptionsFrm.SelDirBtnClick(Sender: TObject);
var
  Dir: string;
begin
  Dir := RepAutoSaveEdt.Text;
  if SelectDirectory('Seleccione el directorio para guardar los reportes automaticamente:',
    Dir) then
      RepAutoSaveEdt.Text := Dir;
end;


procedure TRepOptionsFrm.FormDestroy(Sender: TObject);
begin
  if ModalResult = mrOk then
  begin
    AssignrepOptControlVelues;
    SaveReportOptions;
  end;
end;

procedure TRepOptionsFrm.RepAskChkClick(Sender: TObject);
begin
  SelDirBtn.Enabled := RepAutoSaveChk.Checked;
end;

procedure TRepOptionsFrm.FormCreate(Sender: TObject);
begin
  ReadRepOptControlValues;
  RepAskChkClick(nil);
end;

procedure TRepOptionsFrm.ReadRepOptControlValues;
begin
   RepAskChk.Checked := ReportOptions.RepSaveOpt = rsoAsk;
   RepNoSaveChk.Checked := ReportOptions.RepSaveOpt = rsoNever;
   RepAutoSaveChk.Checked := ReportOptions.RepSaveOpt = rsoAuto;
   RepAutoSaveEdt.Text := ReportOptions.AutoSaveDir;
   UseDefBrowserChk.Checked := ReportOptions.UseDefaultBrowser;
end;

procedure TRepOptionsFrm.Button1Click(Sender: TObject);
begin
  if not FileExists(GetStyleSheetFileName) then
    CreateEmptyFile(GetStyleSheetFileName);
  ShellExecute(0, nil, PChar(GetStyleSheetFileName), nil, nil, SW_NORMAL);
end;

procedure TRepOptionsFrm.Button2Click(Sender: TObject);
begin
  if not FileExists(GetHeaderFileName) then
    CreateEmptyFile(GetHeaderFileName);
  ShellExecute(0, nil, PChar(GetHeaderFileName), nil, nil, SW_NORMAL);
end;

procedure TRepOptionsFrm.Button3Click(Sender: TObject);
begin
  if not FileExists(GetFooterFileName) then
    CreateEmptyFile(GetFooterFileName);
  ShellExecute(0, nil, PChar(GetFooterFileName), nil, nil, SW_NORMAL);
end;

end.
