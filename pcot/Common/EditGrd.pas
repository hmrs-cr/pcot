unit EditGrd;

{ $Id: EditGrd.pas,v 1.2 2007/10/18 02:57:38 ranametal Exp $ }

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls, DB, DBGrids, Grids, Menus, IniFiles;

const
    SGrids = 'Grids';

function EditGrid(const AGrid: TDBGrid;
  const ColumnIndex: Integer = -1): Boolean;

procedure LoadGridFromReg(const KeyName: String; Grid: TDBGrid);
procedure SaveGridToReg(const KeyName: String; Grid: TDBGrid);
implementation
uses
  VisualUtils, Registry;


const
  SNoCambiarOpcion = 'No se recomienda cambiar esta opción. ¿Aún así desea cambiarla?';
  SDelColumn = '¿Está seguro que desea borrar la columna %s?';

type
  THMEditGrid = Class(TForm)
  private
    Grid: TDBGrid;
    Columns: TDBGridColumns;
    ColumnasGB, GridGB: TGroupBox;
    Lista: TListBox;
    TitCaption: TEdit;
    TitFont, ColFont: TSpeedButton;
    TitAlign, ColAlign, Campos: TComboBox;
    TitColor, ColColor, GridColor: TPanel;
    SoloLectura, ColVisible, GridTitles,
    Indicador, ColLines, RowLines: TCheckBox;
    AplicarBtn: TButton;
    Agregar, Quitar: TMenuItem;
    Procedure Inicializar(SelectColumn: Integer = -1);
    Procedure Asignar;
    Procedure ListaClick(Sender: TObject = nil);
    Procedure ControlEvent(Sender: TObject);
  public
    Constructor Crear(AGrid: TDBGrid);
    Destructor Destroy; override;
  end;

Constructor THMEditGrid.Crear(AGrid: TDBGrid);
Begin
  inherited CreateNew(nil);
  Columns := TDBGridColumns.Create(Grid, TColumn);
  Grid := AGrid;
  BorderStyle := bsDialog;
  BorderWidth := 5;
  Caption := 'Editor de rejillas';
  Width := Width + 85;

  ColumnasGB := TGroupBox.Create(Self);
  With ColumnasGB do
  Begin
    Parent := Self;
    Width := Self.ClientWidth - 80;
    Height := Height + 130;
    Caption := ' Columnas ';
  end;

  GridGB := TGroupBox.Create(Self);
  With GridGB do
  Begin
    Parent := Self;
    Top := ColumnasGB.Height + 5;
    Height := Height - 13;
    Width := ColumnasGB.Width;
    Caption := ' Rejilla ';
  end;

  ClientHeight := GridGB.Height + ColumnasGB.Height + 5;
  Position := poScreenCenter;

  Lista := TListBox.Create(Self);
  With Lista do
  Begin
    Parent := ColumnasGB;
    Top := 14;
    Left := 5;
    Height := Height + 117;
    OnClick := ListaClick;
    PopUpMenu := TPopUpMenu.Create(Self);
  end;

  Agregar := TMenuItem.Create(Self);
  With Agregar do
  Begin
    Caption := 'Agregar';
    OnClick := ControlEvent;
    ShortCut := Menus.ShortCut(VK_INSERT, [ssCtrl]);
  end;

  Quitar := TMenuItem.Create(Self);
  With Quitar do
  Begin
    Caption := 'Quitar';
    OnClick := ControlEvent;
    ShortCut := Menus.ShortCut(VK_DELETE, [ssCtrl]);
  end;

  Lista.PopupMenu.Items.Add(Agregar);
  Lista.PopupMenu.Items.Add(Quitar);

  TitCaption := TEdit.Create(Self);
  With TitCaption do
  Begin
    Parent := ColumnasGB;
    Left := Lista.Width + 10;
    Top := Lista.Top + 20;
    OnChange := ControlEvent;
  end;

  With TLabel.Create(Self) do
  Begin
    Parent := ColumnasGB;
    Top := Lista.Top;
    Left := TitCaption.Left;
    Caption := 'Título:';
  end;

  With TBevel.Create (Self) do
  Begin
    Parent := ColumnasGB;
    Shape := bsTopLine;
    Top := Lista.Top + 7;
    Left := TitCaption.Left + 35;
    Width := 132;
  end;

  TitFont := TSpeedButton.Create(Self);
  With TitFont do
  Begin
    Parent := ColumnasGB;
    Left := Lista.Width + TitCaption.Width + 15;
    Width := 43;
    Top := TitCaption.Top;
    Caption := 'Fuente';
    OnClick := ControlEvent;
  end;

  TitAlign := TComboBox.Create(Self);
  With TitAlign do
  Begin
    Parent := ColumnasGB;
    Left := TitCaption.Left;
    Top := TitCaption.Top + TitCaption.Height + 5;
    Width := TitCaption.Width;
    Style := csDropDownList;
    Items.Text := 'Izquierda'#13'Derecha'#13'Centro';
    OnClick := ControlEvent;
  end;

  TitColor := TPanel.Create(Self);
  With TitColor do
  Begin
    Parent := ColumnasGB;
    Top := TitAlign.Top;
    Left := TitFont.Left;
    Width := 43;
    Height := 21;
    Caption := 'Color';
    OnClick := ControlEvent;
  end;

  With TBevel.Create (Self) do
  Begin
    Parent := ColumnasGB;
    Shape := bsTopLine;
    Top := TitColor.Top + TitColor.Height + 17;
    Left := TitCaption.Left + 35;
    Width := 132;
  end;

  With TLabel.Create(Self) do
  Begin
    Parent := ColumnasGB;
    Top := TitColor.Top + TitColor.Height + 10;
    Left := TitCaption.Left;
    Caption := 'Columna: ';
  end;

  ColFont := TSpeedButton.Create(Self);
  With ColFont do
  Begin
    Parent := ColumnasGB;
    Left := TitFont.Left;//Lista.Width + TitCaption.Width + 15;
    Width := 43;
    Top := TitColor.Top + TitColor.Height + 32;
    Caption := 'Fuente';
    OnClick := ControlEvent;
  end;

  ColAlign := TComboBox.Create(Self);
  With ColAlign do
  Begin
    Parent := ColumnasGB;
    Left := TitAlign.Left;
    Top := ColFont.Top;
    Width := TitAlign.Width;
    Style := csDropDownList;
    Items.Text := 'Izquierda'#13'Derecha'#13'Centro';
    OnClick := ControlEvent;
  end;

  ColColor := TPanel.Create(Self);
  With ColColor do
  Begin
    Parent := ColumnasGB;
    Top := ColAlign.Top + ColAlign.Height + 5;
    Left := TitFont.Left;
    Width := 43;
    Height := 21;
    Caption := 'Color';
    OnClick := ControlEvent;
  end;

  ColVisible := TCheckBox.Create(Self);
  With ColVisible do
  Begin
    Parent := ColumnasGB;
    Left := ColAlign.Left;
    Top := ColAlign.Top + ColAlign.Height + 5;
    Caption := 'Visible';
    OnClick := ControlEvent;
  end;

  SoloLectura := TCheckBox.Create(Self);
  With SoloLectura do
  Begin
    Parent := ColumnasGB;
    Left := ColVisible.Left;
    Top := ColVisible.Top + ColVisible.Height + 2;
    Caption := 'Solo lectura';
    OnClick := ControlEvent;
  end;

  With TBevel.Create (Self) do
  Begin
    Parent := ColumnasGB;
    Shape := bsTopLine;
    Top := ColColor.Top + ColColor.Height + 32;
    Left := TitCaption.Left + 35;
    Width := 132;
  end;

  With TLabel.Create(Self) do
  Begin
    Parent := ColumnasGB;
    Top := ColColor.Top + ColColor.Height + 25;
    Left := TitCaption.Left;
    Caption := 'Campo: ';
  end;

  Campos := TComboBox.Create(Self);
  With Campos do
  Begin
    Parent := Self;
    Top := ColColor.Top + ColColor.Height + 46;
    Left := TitCaption.Left;
    Width := TitCaption.Width;
    Style := csDropDownList;
    OnClick := ControlEvent;
  end;

  GridTitles := TCheckBox.Create(Self);
  With GridTitles do
  Begin
    Parent := GridGB;
    Left := 8;
    Top := 20;
    Width := 150;
    Caption := 'Títulos de columnas';
  end;

  Indicador := TCheckBox.Create(Self);
  With Indicador do
  Begin
    Parent := GridGB;
    Left := 8;
    Top := GridTitles.Top + GridTitles.Height + 3;
    Caption := 'Indicador';
  end;

  ColLines := TCheckBox.Create(Self);
  With ColLines do
  Begin
    Parent := GridGB;
    Top :=  GridTitles.Top;
    Left := GridTitles.Left + GridTitles.Width;
    Width := 120;
    Caption := 'Líneas de columnas';
  end;

  RowLines := TCheckBox.Create(Self);
  With RowLines do
  Begin
    Parent := GridGB;
    Left := ColLines.Left;
    Top := Indicador.Top;
    Width := 120;
    Caption := 'Líneas de filas';
  end;

  GridColor := TPanel.Create(Self);
  With GridColor do
  Begin
    Parent := GridGB;
    Top := RowLines.Top + RowLines.Height + 7;
    Left := 8;
    Width := 43;
    Height := 21;
    Caption := 'Color';
    OnClick := ControlEvent;
  end;

  With TButton.Create(Self) do
  Begin
    Parent := Self;
    Caption := 'Aceptar';
    Default := True;
    ModalResult := mrOK;
    Top := 5;
    Left := ColumnasGB.Width + 5;
  end;

  AplicarBtn := TButton.Create(Self);
  With AplicarBtn do
  Begin
    Parent := Self;
    Caption := 'Aplicar';
    Top := 35;
    Left := ColumnasGB.Width + 5;
    OnClick := ControlEvent;
  end;

  With TButton.Create(Self) do
  Begin
    Parent := Self;
    Caption := 'Cancelar';
    Cancel := True;
    ModalResult := mrCancel;
    Top := 65;
    Left := ColumnasGB.Width + 5;
  end;
end;

Procedure THMEditGrid.ListaClick(Sender: TObject = nil);
Var
  Columna: TColumn;
Begin
  if Lista.ItemIndex < 0 then Exit;
  Columna := Columns[Lista.ItemIndex];

  Campos.ItemIndex := Campos.Items.IndexOf(Columna.FieldName);
  TitCaption.Text := Columna.Title.Caption;
  TitFont.Font.Assign(Columna.Title.Font);
  TitAlign.ItemIndex := Ord(Columna.Title.Alignment);
  TitColor.Color := Columna.Title.Color;

  ColFont.Font.Assign(Columna.Font);
  ColColor.Color := Columna.Color;
  ColAlign.ItemIndex := Ord(Columna.Alignment);
  SoloLectura.Checked := Columna.ReadOnly;
  ColVisible.Checked := Columna.Visible;
end;

Procedure THMEditGrid.ControlEvent(Sender: TObject);
Var
  AColor: TColor;
Begin
  if Sender = TitCaption then
  Begin
     Lista.Items[Lista.ItemIndex] := TitCaption.Text;
     Columns[Lista.ItemIndex].Title.Caption := TitCaption.Text;
  end else
  if Sender = TitFont then
  Begin
    if SeleccionarFuente(Columns[Lista.ItemIndex].Title.Font) then
      ListaClick;
  end else
  if Sender = ColFont then
  Begin
    if SeleccionarFuente(Columns[Lista.ItemIndex].Font) then
      ListaClick;
  end else
  if Sender = TitAlign then
  Begin
    Columns[Lista.ItemIndex].Title.Alignment := TAlignment(TitAlign.ItemIndex);
    ListaClick;
  end else
  if Sender = ColAlign then
  Begin
    Columns[Lista.ItemIndex].Alignment := TAlignment(ColAlign.ItemIndex);
    ListaClick;
  end else
  if Sender = TitColor then
  Begin
    AColor := Columns[Lista.ItemIndex].Title.Color;
    if SeleccionarColor(AColor) then
    Begin
      Columns[Lista.ItemIndex].Title.Color := AColor;
      ListaClick;
    end;
  end else
  if Sender = ColColor then
  Begin
    AColor := Columns[Lista.ItemIndex].Color;
    if SeleccionarColor(AColor) then
    Begin
      Columns[Lista.ItemIndex].Color := AColor;
      ListaClick;
    end;
  end else
   if Sender = SoloLectura then
   Begin
     Columns[Lista.ItemIndex].ReadOnly := SoloLectura.Checked;
     ListaClick;
   end else
   if Sender = ColVisible then
   Begin
     Columns[Lista.ItemIndex].Visible := ColVisible.Checked;
     ListaClick;
   end else
   if Sender = AplicarBtn then
   Begin
     Asignar;
   end else
   if Sender = Campos then
   Begin
     if (Columns[Lista.ItemIndex].FieldName = '') or
       (QuestionDlg(SNoCambiarOpcion) = mrYes) then
       Begin
          Columns[Lista.ItemIndex].FieldName :=
            Campos.Items[Campos.ItemIndex];
          if Columns[Lista.ItemIndex].Title.Caption = '' then
            Columns[Lista.ItemIndex].RestoreDefaults;
       end;
     ListaClick;
   end else
   if Sender = GridColor then
   Begin
     AColor := GridColor.Color;
     if SeleccionarColor(AColor) then
       GridColor.Color := AColor;
   end else
   if Sender = Quitar then
   Begin
    if (Lista.ItemIndex < 0) or (Lista.Items.Count = 1) or (QuestionDlg(Format(SDelColumn,
     [Columns[Lista.ItemIndex].Title.Caption])) <> mrYes) then Exit;
    AColor := Lista.ItemIndex;
    Columns[AColor].Free;
    Lista.Items.Delete(AColor);
    if Lista.Items.Count > 0 then
      Lista.ItemIndex := AColor;
    ListaClick;
   end else
   if Sender = Agregar then
   Begin
     Lista.Items.Add('');
     With Columns.Add do
     Begin
       Lista.ItemIndex := Index;
       RestoreDefaults;
     end;
     ListaClick;
   end;
end;

Destructor THMEditGrid.Destroy;
Begin
  Columns.Free;
  inherited Destroy;
end;

Procedure THMEditGrid.Inicializar(SelectColumn: Integer = -1);
Var
  C: Integer;
  Columna: TColumn;
Begin
  Columns.Assign(Grid.Columns);
  Campos.Clear;
  Grid.DataSource.DataSet.GetFieldNames(Campos.Items);
  Lista.Items.Clear;

  For C := 0 to Columns.Count - 1 do
  With Columns[C] do
  Begin
    Columna := Self.Grid.Columns[C];
    With Title do
    Begin
      Caption := Columna.Title.Caption;
      Lista.Items.Add(Caption);
      Font.Assign(Columna.Title.Font);
      Alignment := Columna.Title.Alignment;
      Color := Columna.Title.Color;
    end;
    Font.Assign(Columna.Font);
    Alignment := Columna.Alignment;
    Color := Columna.Color;
  end;

  if Lista.Items.Count > 0 then
  Begin
    if SelectColumn > -1 then
      Lista.ItemIndex := SelectColumn
    else
      Lista.ItemIndex := Grid.SelectedIndex;
    ListaClick;
  end;

  GridColor.Color := Grid.Color;
  GridTitles.Checked := dgTitles in Grid.Options;
  Indicador.Checked := dgIndicator in Grid.Options;
  ColLines.Checked := dgColLines in Grid.Options;
  RowLines.Checked := dgRowLines in Grid.Options;
end;

Procedure THMEditGrid.Asignar;
Var
  GridOptions: TDBGridOptions;

  Procedure AgregarQuitar(Const OpcionCtrl: TCheckBox; Const Opcion: TDBGridOption);
  Begin
    if OpcionCtrl.Checked then Include(GridOptions, Opcion) else
     Exclude(GridOptions, Opcion);
  end;

Begin
  Grid.Columns.Assign(Columns);

  Grid.Color := GridColor.Color;
  GridOptions := Grid.Options;
  AgregarQuitar(GridTitles, dgTitles);
  AgregarQuitar(Indicador, dgIndicator);
  AgregarQuitar(ColLines, dgColLines);
  AgregarQuitar(RowLines, dgRowLines);
  Grid.Options := GridOptions;
end;

Function EditGrid(const AGrid: TDBGrid;
  const ColumnIndex: Integer = -1): Boolean;
Begin
  With THMEditGrid.Crear(AGrid) do
  Try
    Inicializar(ColumnIndex);
    Result := ShowModal = mrOK;
    if Result then Asignar;
  Finally
    Free;
  end;
end;

type
  TGridProps = Record
    Color: TColor;
    Opciones: TDBGridOptions;
  end;


procedure SaveGridToReg(const KeyName: String; Grid: TDBGrid);
var
  Stream: TMemoryStream;
  GridProps: TGridProps;
begin
  GridProps.Color := Grid.Color;
  GridProps.Opciones := Grid.Options;
  Stream := TMemoryStream.Create;
  try
    Grid.Columns.SaveToStream(Stream);
    Stream.Write(GridProps, SizeOf(TGridProps));
    with TRegistryIniFile.Create(KeyName) do
    try
      Stream.Position := 0;
      WriteBinaryStream('Grids', Grid.Name, Stream);
    finally
      Free;
    end;
  finally
    Stream.Free;
  end;
end;

procedure LoadGridFromReg(const KeyName: String; Grid: TDBGrid);
var
  Stream: TStream;
  GridProps: TGridProps;
begin
  Stream := TMemoryStream.Create;
  try
    with TRegistryIniFile.Create(KeyName) do
    try
      ReadBinaryStream('Grids', Grid.Name, Stream);
    finally
      Free;
    end;
    Stream.Position := 0;
    Grid.Columns.LoadFromStream(Stream);
    Stream.Read(GridProps, SizeOf(TGridProps));
  finally
    Stream.Free;
  end;
end;

{procedure SaveGridToFile(const FileName: String; Grid: TDBGrid);
var
  FileStream: TFileStream;
  GridProps: TGridProps;
begin
  GridProps.Color := Grid.Color;
  GridProps.Opciones := Grid.Options;
  FileStream := TFileStream.Create(FileName, fmCreate);
  try
    Grid.Columns.SaveToStream(FileStream);
    FileStream.Write(GridProps, SizeOf(TGridProps));
  finally
    FileStream.Free;
  end;
end;

procedure LoadGridFromFile(const FileName: String; Grid: TDBGrid);
var
  FileStream: TFileStream;
  GridProps: TGridProps;
begin
  FileStream := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  try
    Grid.Columns.LoadFromStream(FileStream);
    FileStream.Read(GridProps, SizeOf(TGridProps));
  finally
    FileStream.Free;
  end;
  Grid.Color := GridProps.Color;
  Grid.Options := GridProps.Opciones;
end;}

end.
