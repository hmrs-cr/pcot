unit UAnularTiempoFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ZAbstractRODataset, ZDataset;

type
  TAnularTiempoFrm = class(TForm)
    ComboBox1: TComboBox;
    Memo: TMemo;
    MemoRadioButton: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    ListRadioButton: TRadioButton;
    ReadOnlyQuery: TZReadOnlyQuery;
    procedure ListRadioButtonClick(Sender: TObject);
    procedure MemoRadioButtonClick(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AnularTiempoFrm: TAnularTiempoFrm;

const
  sAnularTiempoOpcionesKName = 'AnularTiempoMotivos';

function AnularTiempoDialog(const ACaption: string): string;
implementation

uses UModulo;

{$R *.dfm}

function AnularTiempoDialog(const ACaption: string): string;
begin
  with TAnularTiempoFrm.Create(nil) do
  try
    Result := '';
    Caption := Format(Caption,  [ACaption]);
    if ShowModal = mrOk then
    begin
      if ListRadioButton.Checked then
        Result := Trim(ComboBox1.Items[ComboBox1.ItemIndex]);
      if MemoRadioButton.Checked then
        Result := Trim(Memo.Text);
    end;
  finally
    Free;
  end;
end;

procedure TAnularTiempoFrm.ListRadioButtonClick(Sender: TObject);
begin
  ComboBox1.Enabled := True;
  ComboBox1.Color := clWindow;
  Memo.Enabled := False;
  Memo.ParentColor := True;
end;

procedure TAnularTiempoFrm.MemoRadioButtonClick(Sender: TObject);
begin
  ComboBox1.Enabled := False;
  ComboBox1.ParentColor := True;
  Memo.Enabled := True;
  Memo.Color := clWindow;
  Memo.SetFocus;
end;

procedure TAnularTiempoFrm.ComboBox1Change(Sender: TObject);
begin
  ComboBox1.Hint := ComboBox1.Text;
end;

procedure TAnularTiempoFrm.FormCreate(Sender: TObject);
begin
  ReadOnlyQuery.Connection := Modulo.DBConnection;
  ReadOnlyQuery.SQL.Text := 'SELECT KeyValue FROM Opciones WHERE KeyName LIKE :KName';
  ReadOnlyQuery.ParamByName('KName').AsString := sAnularTiempoOpcionesKName;
  ReadOnlyQuery.Open;
  ComboBox1.Items.CommaText := ReadOnlyQuery.FieldByName('KeyValue').AsString;
  ReadOnlyQuery.Close;
  if ComboBox1.Items.Count > 0 then
  begin
    ComboBox1.ItemIndex := 0;
    ComboBox1Change(nil);
    ListRadioButton.Checked := True;
    ListRadioButtonClick(nil);
  end else
  begin
    MemoRadioButton.Checked := True;
    MemoRadioButtonClick(nil);
  end;
end;

procedure TAnularTiempoFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult <> mrOk then
    Exit;
  if ListRadioButton.Checked and (ComboBox1.ItemIndex = -1) then
  begin
    MemoRadioButton.Checked := True;
    MemoRadioButtonClick(nil);
    Memo.SetFocus;
    Canclose := False;
    Beep;
    Exit;
  end;
  if MemoRadioButton.Checked and (Length(Trim(Memo.Text)) < 5) then
  begin
    Beep;
    Memo.SetFocus;
    CanClose := False;
  end;
end;

end.
