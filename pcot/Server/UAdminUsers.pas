unit UAdminUsers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Menus, Buttons, CheckLst;

type
  TAdminUserFrm = class(TForm)
    GroupBox1: TGroupBox;
    ListBox1: TListBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    UserNameEt: TEdit;
    Button1: TButton;
    Label2: TLabel;
    PassEdt: TEdit;
    Button2: TButton;
    GroupBox3: TGroupBox;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    PopupMenu: TPopupMenu;
    Agregar1: TMenuItem;
    Eliminar1: TMenuItem;
    CheckListBox1: TCheckListBox;
    CheckListBox2: TCheckListBox;
    CheckListBox3: TCheckListBox;
    CheckListBox4: TCheckListBox;
    CheckListBox5: TCheckListBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DelBtn: TSpeedButton;
    InsertBtn: TSpeedButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AdminUserFrm: TAdminUserFrm;

implementation

uses ServerMain;

{$R *.dfm}

procedure TAdminUserFrm.FormCreate(Sender: TObject);
begin
  ServerMainForm.ImageList1.GetBitmap(Agregar1.ImageIndex, InsertBtn.Glyph);
  ServerMainForm.ImageList1.GetBitmap(Eliminar1.ImageIndex, DelBtn.Glyph);
end;

end.
