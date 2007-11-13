unit USelectListFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TSelectListFrm = class(TForm)
    ListListBox: TListBox;
    SelectionLbl: TLabel;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    PrompLbl: TLabel;
    procedure ListListBoxClick(Sender: TObject);
    procedure ListListBoxDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SelectListFrm: TSelectListFrm;

function SelectFromList(const ACaption, APrompt: string; List: TStrings;
  var Selection: string): Boolean;
implementation

{$R *.dfm}

function SelectFromList(const ACaption, APrompt: string; List: TStrings;
  var Selection: string): Boolean;
begin
  with TSelectListFrm.Create(nil) do
  try
    Caption := ACaption;
    PrompLbl.Caption := APrompt;
    ListListBox.Items := List;
    ListListBox.ItemIndex := ListListBox.Items.IndexOf(Selection);
    ListListBoxClick(ListListBox);
    Result := ShowModal = mrOk;
    if Result then
    begin
      if ListListBox.ItemIndex >= 0 then
        Selection := ListListBox.Items[ListListBox.ItemIndex]
      else
        Selection := '';
    end;
  finally
    Free;
  end;
end;

procedure TSelectListFrm.ListListBoxClick(Sender: TObject);
begin
  if ListListBox.ItemIndex >= 0 then
    SelectionLbl.Caption := ListListBox.Items[ListListBox.ItemIndex]
  else
    SelectionLbl.Caption := '';
end;

procedure TSelectListFrm.ListListBoxDblClick(Sender: TObject);
begin
  AceptarBtn.Click;  
end;

end.
