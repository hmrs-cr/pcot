unit USendFileFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TSendFileFrm = class(TForm)
    GroupBox1: TGroupBox;
    FileNameCombo: TComboBox;
    Button1: TButton;
    OpenDialog: TOpenDialog;
    SaveLocationRadioGrp: TRadioGroup;
    GroupBox2: TGroupBox;
    ExecFileChk: TCheckBox;
    Button2: TButton;
    Button3: TButton;
    RootHDCombo: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    function GetSaveLocation: string;
  end;

var
  SendFileFrm: TSendFileFrm;

implementation

uses
  Commands, ServerMain, VisualUtils;

{$R *.dfm}

procedure TSendFileFrm.Button1Click(Sender: TObject);
begin
  if OpenDialog.Execute then
    FileNameCombo.Text := OpenDialog.FileName;
end;

procedure TSendFileFrm.FormCreate(Sender: TObject);
begin
  FileNameCombo.Items.CommaText := ServerMainForm.UIConfig.ReadString('Status',
    'SendFileHistory', '');
  SaveLocationRadioGrp.ItemIndex := ServerMainForm.UIConfig.ReadInteger('Status',
    'SendFileLastSaveLoc', 0);
  ExecFileChk.Checked := ServerMainForm.UIConfig.ReadBool('Status',
    'SendFileLastExecFile', True);
  RootHDCombo.ItemIndex := ServerMainForm.UIConfig.ReadInteger('Status',
    'SendFileLastRootDir', 0);
end;

procedure TSendFileFrm.FormDestroy(Sender: TObject);
var
  I: Integer;
begin
  if ModalResult = mrOk then
  begin
    I := FileNameCombo.Items.IndexOf(FileNameCombo.Text);
    if I = -1 then
      FileNameCombo.Items.Insert(0, FileNameCombo.Text)
    else
      FileNameCombo.Items.Exchange(I, 0);
    while FileNameCombo.Items.Count > 25 do
      FileNameCombo.Items.Delete(FileNameCombo.Items.Count - 1);
    ServerMainForm.UIConfig.WriteString('Status', 'SendFileHistory',
      '"' + FileNameCombo.Items.CommaText + '"');
    ServerMainForm.UIConfig.WriteInteger('Status', 'SendFileLastSaveLoc', SaveLocationRadioGrp.ItemIndex);
    ServerMainForm.UIConfig.WriteBool('Status', 'SendFileLastExecFile', ExecFileChk.Checked);
    ServerMainForm.UIConfig.WriteInteger('Status', 'SendFileLastRootDir', RootHDCombo.ItemIndex);
  end;
end;

function TSendFileFrm.GetSaveLocation: string;
begin
  Result := '';
  case SaveLocationRadioGrp.ItemIndex of
    0: Result := cmdSFSLTemp;
    1: Result := cmdSFSLMyDocs;
    2: Result := cmdSFSLSharedDocs;
    3: begin
         Result := RootHDCombo.Text;
         if AnsiLastChar(Result) = '\' then
           SetLength(Result, Length(Result) - 1);
       end;
  end;
end;

procedure TSendFileFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult = mrOk then
  begin
    CanClose := (FileNameCombo.Text <> '') and FileExists(FileNameCombo.Text);
    if not CanClose then
      ErrorDlg('Debe edpecificar un archivo válido');
  end;
end;

end.
