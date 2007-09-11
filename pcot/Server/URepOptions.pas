unit URepOptions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TReportSaveOption = (rsoAsk, rsoNever, rsoAuto);

  TReportOptions = record
    RepSaveOpt: TReportSaveOption;
    AutoSaveDir: string;
    Profile: string;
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
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Button1: TButton;
    Label2: TLabel;
    Button2: TButton;
    Button3: TButton;
    Label3: TLabel;
    Label4: TLabel;
    RepProfileCombo: TComboBox;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Bevel1: TBevel;
    procedure SelDirBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure RepAskChkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
  private
    procedure AssignRepOptControlVelues;
    procedure ReadRepOptControlValues;
    function GetSelectedProfilePath: string;
  public
    { Public declarations }
  end;

var
  RepOptionsFrm: TRepOptionsFrm;
  ReportOptions: TReportOptions;

const
  sRepConfSec = 'Reports';
  sReportsSubDir = 'Reports';
  sRepStyleSheetFileName = 'RepStyle.css';
  sRepHeaderFileName = 'htmlheader.txt';
  sRepFooterFileName = 'htmlfooter.txt';
  sReportProfilesSubDir = sReportsSubDir + PathDelim + 'profiles';
  sDefaultProfileName = 'Default';
  sReportIndexFileName = 'index.html';

procedure ReadReportOptions;
procedure SaveReportOptions;
function GetReportPath: string;
function GetStyleSheetFileName(const ProfName: string = ''): string;
function GetHeaderFileName(const ProfName: string = ''): string;
function GetFooterFileName(const ProfName: string = ''): string;
function ReadProfileNames(List: TStrings): Integer;
function GetReportProfilePath(const ProfName: string = ''): string;
implementation

uses
  Utils, VisualUtils, ServerMain, IniFiles, ShellAPI;

{$R *.dfm}

function ReadProfileNames(List: TStrings): Integer;
var
  Sr: TSearchRec;
begin
  if FindFirst(ExtractFilePath(ExtractFileDir(GetReportProfilePath(sDefaultProfileName)))
    + '*.*', faDirectory, Sr) = 0 then
  begin
    repeat
      if (Sr.Name <> '.') and (Sr.Name <> '..') then
        List.Add(Sr.Name);
    until FindNext(Sr) <> 0;
  end;
  FindClose(Sr);

  Result := List.IndexOf(ReportOptions.Profile);
end;


function GetReportProfilePath(const ProfName: string = ''): string;
var
  Profile: string;
begin
  if ProfName = '' then
    Profile := ReportOptions.Profile
  else
    Profile := ProfName;

  if (Profile = '') then
    Profile := sDefaultProfileName;

  Result := IncludeTrailingPathDelimiter(GetWorkPath + sReportProfilesSubDir +
    PathDelim + Profile);
 if not DirectoryExists(Result) then
   ForceDirectories(Result);
end;

function GetStyleSheetFileName(const ProfName: string = ''): string;
begin
  Result := GetReportProfilePath(ProfName) + sRepStyleSheetFileName ;
  if not FileExists(Result) then
    CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepStyleSheetFileName , Result, True);
end;

function GetHeaderFileName(const ProfName: string = ''): string;
begin
  Result := GetReportProfilePath(ProfName) + sRepHeaderFileName;
  if not FileExists(Result) then
    CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepHeaderFileName, Result, True);
end;

function GetFooterFileName(const ProfName: string = ''): string;
begin
  Result := GetReportProfilePath(ProfName) + sRepFooterFileName;
  if not FileExists(Result) then
    CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepFooterFileName, Result, True);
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
    rsoNever: Result := GetWorkPath + sReportsSubDir + PathDelim;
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
    'AutoSaveDir', GetWorkPath + sReportsSubDir);
  ReportOptions.UseDefaultBrowser := ServerMainForm.UIConfig.ReadBool(sRepConfSec,
    'UseDefaultBrowser', False);
  ReportOptions.Profile := ServerMainForm.UIConfig.ReadString(sRepConfSec,
    'Profile', sDefaultProfileName);
end;

procedure SaveReportOptions;
begin
  (ServerMainForm.UIConfig.WriteInteger(sRepConfSec, 'ReportSaveLocation',
    Ord(ReportOptions.RepSaveOpt)));
  ServerMainForm.UIConfig.WriteString(sRepConfSec, 'AutoSaveDir',
    ReportOptions.AutoSaveDir);
  ServerMainForm.UIConfig.WriteBool(sRepConfSec, 'UseDefaultBrowser',
    ReportOptions.UseDefaultBrowser);
  ServerMainForm.UIConfig.WriteString(sRepConfSec, 'Profile',
  ReportOptions.Profile);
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
  ReportOptions.Profile := RepProfileCombo.Items[RepProfileCombo.ItemIndex];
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
var
  I: Integer;
begin
   RepAskChk.Checked := ReportOptions.RepSaveOpt = rsoAsk;
   RepNoSaveChk.Checked := ReportOptions.RepSaveOpt = rsoNever;
   RepAutoSaveChk.Checked := ReportOptions.RepSaveOpt = rsoAuto;
   RepAutoSaveEdt.Text := ReportOptions.AutoSaveDir;
   UseDefBrowserChk.Checked := ReportOptions.UseDefaultBrowser;

   ReadProfileNames(RepProfileCombo.Items);
   I := RepProfileCombo.Items.IndexOf(ReportOptions.Profile);
   if I < 0 then
     I := RepProfileCombo.Items.IndexOf(sDefaultProfileName);
   RepProfileCombo.ItemIndex := I;
end;

procedure TRepOptionsFrm.Button1Click(Sender: TObject);
begin
  if not FileExists(GetSelectedProfilePath + sRepStyleSheetFileName ) then
    CreateEmptyFile(GetSelectedProfilePath + sRepStyleSheetFileName );
  ShellExecute(0, nil, PChar(GetSelectedProfilePath + sRepStyleSheetFileName ), nil, nil, SW_NORMAL);
end;

procedure TRepOptionsFrm.Button2Click(Sender: TObject);
begin
  if not FileExists(GetSelectedProfilePath + sRepHeaderFileName) then
    CreateEmptyFile(GetSelectedProfilePath + sRepHeaderFileName);
  ShellExecute(0, nil, PChar(GetSelectedProfilePath + sRepHeaderFileName), nil, nil, SW_NORMAL);
end;

procedure TRepOptionsFrm.Button3Click(Sender: TObject);
begin
  if not FileExists(GetSelectedProfilePath + sRepFooterFileName) then
    CreateEmptyFile(GetSelectedProfilePath + sRepFooterFileName);
  ShellExecute(0, nil, PChar(GetSelectedProfilePath + sRepFooterFileName), nil, nil, SW_NORMAL);
end;

const
  InvalidFileNameCharsCount = 8;
  InvalidFileNameChars: array[0..InvalidFileNameCharsCount] of Char = ('\','/',
    ':','?','*','"','<','>','|');

function CheckInvalidFileNameChars(const S: string): Boolean;
var
  C: Integer;
begin
  for C := 0 to InvalidFileNameCharsCount do
  begin
    Result := Pos(InvalidFileNameChars[C], S) > 0;
    if Result then
      Break;
  end;
end;

procedure CheckValidProfileName(const S: string);
begin
  if (S = '') or (S = '.') or (S = '..') then
    Abort;
  if CheckInvalidFileNameChars(S) then
  begin
    ErrorDlg('Un nombre de perfil no puede contener ninguno de los siguientes caracteres: %s',
      [InvalidFileNameChars]);
    Abort;
  end;
end;

procedure TRepOptionsFrm.Button4Click(Sender: TObject);
var
  S: string;
  SaveItemIndex, I: Integer;
begin
  S := '';
  if InputQuery('Nuevo perfil de estilo', 'Escriba el nombre del nuevo perfil:',
    S) then
  begin
      CheckValidProfileName(S);
      I := RepProfileCombo.Items.IndexOf(S);
      if I < 0 then
      begin
       SaveItemIndex := RepProfileCombo.ItemIndex;
       RepProfileCombo.ItemIndex := RepProfileCombo.Items.Add(S);
       if not DirectoryExists(GetSelectedProfilePath) then
       begin
         ErrorDlg('No se pudo crear el perfil %s', [S]);
         RepProfileCombo.Items.Delete(RepProfileCombo.ItemIndex);
         RepProfileCombo.ItemIndex := SaveItemIndex;
         Exit;
       end;
       CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepStyleSheetFileName ,
         GetSelectedProfilePath + sRepStyleSheetFileName , True);
       CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepHeaderFileName,
         GetSelectedProfilePath + sRepHeaderFileName, True);
       CopyFile(GetReportProfilePath(sDefaultProfileName) + sRepFooterFileName,
         GetSelectedProfilePath + sRepFooterFileName, True);
      end else
        RepProfileCombo.ItemIndex := I;
  end;
end;

function TRepOptionsFrm.GetSelectedProfilePath: string;
begin
  Result := IncludeTrailingPathDelimiter(GetWorkPath + sReportProfilesSubDir +
    PathDelim + RepProfileCombo.Items[RepProfileCombo.ItemIndex]);
 if not DirectoryExists(Result) then
   ForceDirectories(Result);
end;

procedure TRepOptionsFrm.Button5Click(Sender: TObject);
var
  I: Integer;
begin
  I := RepProfileCombo.ItemIndex;
  if I <> RepProfileCombo.Items.IndexOf(sDefaultProfileName) then
  begin
    if QuestionDlg('¿Seuro que desea borrar el perfil %s?',
      [RepProfileCombo.Items[I]]) = mrYes then
     begin
        FileOperation(ExcludeTrailingPathDelimiter(GetSelectedProfilePath),
           '', FO_DELETE, FOF_SILENT or FOF_NOCONFIRMATION);
        RepProfileCombo.Items.Delete(I);
        try
          if I in [0..RepProfileCombo.Items.Count - 1] then
            RepProfileCombo.ItemIndex := I
          else
            RepProfileCombo.ItemIndex := 0;
        except
          RepProfileCombo.ItemIndex := 0;
        end;
     end;
  end else
     ErrorDlg('No se permite borrar el perfil por defecto');
end;

procedure TRepOptionsFrm.Button6Click(Sender: TObject);
var
  S: string;
  I: Integer;
begin
  if RepProfileCombo.ItemIndex = RepProfileCombo.Items.IndexOf(sDefaultProfileName) then
  begin
    ErrorDlg('No se puede cambiar el nombre del perfil por defecto');
    Exit;
  end;

  S := RepProfileCombo.Items[RepProfileCombo.ItemIndex];
  if InputQuery('Cambiar nombre de perfil de estilo', 'Escriba el nuevo nombre del perfil:',
    S) then
  begin
    CheckValidProfileName(S);
    I := RepProfileCombo.Items.IndexOf(S);
    if I < 0 then
    begin
      if RenameFile(ExcludeTrailingPathDelimiter(GetSelectedProfilePath),
       ExtractFilePath(ExcludeTrailingPathDelimiter(GetSelectedProfilePath)) + S) then
      begin
        RepProfileCombo.Items[RepProfileCombo.ItemIndex] := S;
        RepProfileCombo.ItemIndex := RepProfileCombo.Items.IndexOf(S);
      end else
        ErrorDlg('Error al cambiar el nombre del perfil');
    end else if I <> RepProfileCombo.ItemIndex then
      ErrorDlg('Ya existe un perfil con el nombre %s', [S]);
  end;
end;

end.
