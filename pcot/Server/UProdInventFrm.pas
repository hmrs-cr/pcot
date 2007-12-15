unit UProdInventFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, DBCtrls, ComCtrls, Grids, DBGrids, HMDBGrid, DB,
  ZAbstractRODataset, ZAbstractDataset, ZDataset, ZAbstractTable, StdCtrls,
  Mask;

type
  TProdInventFrm = class(TForm)
    DBGrid: THMDBGrid;
    StatusBar1: TStatusBar;
    DBNavigator: TDBNavigator;
    tblProductos: TZQuery;
    tblProductosId: TStringField;
    tblProductosDescripcion: TStringField;
    tblProductosExistencia: TIntegerField;
    dsProductos: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    FindCodEdt: TEdit;
    Label6: TLabel;
    FindDescEdt: TEdit;
    Button1: TButton;
    PreciosDBGrid: THMDBGrid;
    Label4: TLabel;
    dsPrecios: TDataSource;
    qryPrecios: TZQuery;
    qryPreciosPrecio: TFloatField;
    qryPreciosProdId: TStringField;
    qryPreciosTarifaId: TIntegerField;
    qryPreciosTarifaStr: TStringField;
    Button2: TButton;
    Label7: TLabel;
    HMDBGrid1: THMDBGrid;
    qryCantidades: TZQuery;
    dsCantidades: TDataSource;
    qryCantidadesProdId: TStringField;
    qryCantidadesUserId: TIntegerField;
    qryCantidadesUsuario: TStringField;
    qryCantidadesExistencia: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FindCodEdtChange(Sender: TObject);
    procedure FindDescEdtChange(Sender: TObject);
    procedure FindDescEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridDblClick(Sender: TObject);
    procedure DBGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure tblProductosBeforeInsert(DataSet: TDataSet);
    procedure tblProductosBeforeDelete(DataSet: TDataSet);
    procedure tblProductosIdValidate(Sender: TField);
    procedure tblProductosDescripcionValidate(Sender: TField);
    procedure tblProductosExistenciaValidate(Sender: TField);
    procedure tblProductosPrecioValidate(Sender: TField);
    procedure tblProductosBeforeEdit(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure qryPreciosCalcFields(DataSet: TDataSet);
    procedure qryPreciosPrecioGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure tblProductosAfterScroll(DataSet: TDataSet);
    procedure PreciosDBGridDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure UserComboBoxChange(Sender: TObject);
    procedure PreciosDBGridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button2Click(Sender: TObject);
    procedure HMDBGrid1EditButtonClick(Sender: TObject);
  private
    FEditing: Boolean;
    procedure OpenProductos(ReadOnly: Boolean);
    procedure OpenPrecios(ReadOnly: Boolean);
    procedure OpenCantidades(ReadOnly: Boolean);
    procedure qryPreciosBeforeInsert(DataSet: TDataSet);
  public
    { Public declarations }
  end;

var
  ProdInventFrm: TProdInventFrm;


function LookupProdCod: string;
procedure ShowProdInventFrm;
implementation

uses UModulo, Users, ServerMain, PreciosYTarifas, VisualUtils;

{$R *.dfm}

function LookupProdCod: string;
begin
  with TProdInventFrm.Create(Application) do
  try
    Width := 466;
//    Height := 590;
//   GroupBox1.Visible := False;
    BorderStyle := bsDialog;
//    UserComboBox.Enabled := False;
    OpenProductos(True);
    if ShowModal = mrOk then
      Result := tblProductosId.Value
    else
      Result := '';
  finally
    Free;
  end;
end;

procedure ShowProdInventFrm;
begin
  if ProdInventFrm = nil then
    ProdInventFrm := TProdInventFrm.Create(Application);
  try
    ProdInventFrm.FEditing := True;
    ProdInventFrm.OpenProductos(False);
    ShowWindow(ProdInventFrm.Handle, SW_RESTORE);
    ProdInventFrm.Show;
  except
    Application.HandleException(ProdInventFrm);
    FreeAndNil(ProdInventFrm);
  end;
end;

procedure TProdInventFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TProdInventFrm.Button1Click(Sender: TObject);
begin
  Close;
end;

procedure TProdInventFrm.FormDestroy(Sender: TObject);
begin
  if FEditing then
    ProdInventFrm := nil;
end;

procedure TProdInventFrm.FindCodEdtChange(Sender: TObject);
begin
  tblProductos.Locate(tblProductosId.FieldName,
    FindCodEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TProdInventFrm.FindDescEdtChange(Sender: TObject);
begin
  tblProductos.Locate(tblProductosDescripcion.FieldName,
    FindDescEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TProdInventFrm.FindDescEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN:
      begin                                   c
        Key := 0;
        tblProductos.Next;
      end;
    VK_UP:
      begin
        Key := 0;
        tblProductos.Prior;
      end;
  end;
end;

procedure TProdInventFrm.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_INSERT:
      if FEditing then
      begin
        PostRec(tblProductos);
        tblProductos.Append;
        DBEdit1.SetFocus;
      end;
    VK_DELETE:
      if FEditing then
      begin
        if ssCtrl in Shift then
          tblProductos.Delete;
      end;
    VK_RETURN:
      begin
        {if FEditing then
          PostRec(tblProductos);
        Close;
        ModalResult := mrOk;}  
      end;  
  end;
end;

procedure TProdInventFrm.DBGridDblClick(Sender: TObject);
begin
  ModalResult := mrOK;
end;

procedure TProdInventFrm.DBGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if tblProductosExistencia.Value = 0 then
  begin
    DBGrid.Canvas.Font.Color := clRed;
    DBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TProdInventFrm.tblProductosBeforeInsert(DataSet: TDataSet);
begin
  ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanAddToStock);
  tblProductosId.ReadOnly := False;
  tblProductosDescripcion.ReadOnly := False;
  tblProductosExistencia.ReadOnly := False;
//  tblProductosPrecio.ReadOnly := False;
end;

procedure TProdInventFrm.tblProductosBeforeDelete(DataSet: TDataSet);
begin
  ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanDeleteFromStock);
end;

procedure TProdInventFrm.tblProductosIdValidate(Sender: TField);
begin
  if tblProductos.State = dsEdit then
    ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanSetStockId);
end;

procedure TProdInventFrm.tblProductosDescripcionValidate(Sender: TField);
begin
  if tblProductos.State = dsEdit then
    ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanSetStockDesc);
end;

procedure TProdInventFrm.tblProductosExistenciaValidate(Sender: TField);
begin
  if tblProductos.State = dsEdit then
    ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanSetExists);
end;

procedure TProdInventFrm.tblProductosPrecioValidate(Sender: TField);
begin
  if tblProductos.State = dsEdit then
    ServerMainForm.CheckUserPerm(ServerMainForm.CurrentUser.CanSetPrecio);
end;

procedure TProdInventFrm.tblProductosBeforeEdit(DataSet: TDataSet);
begin
  with ServerMainForm.CurrentUser do
  begin
    tblProductosId.ReadOnly := not CanSetStockId;
    tblProductosDescripcion.ReadOnly := not CanSetStockDesc;
    tblProductosExistencia.ReadOnly := not CanSetExists;
//    tblProductosPrecio.ReadOnly := not  CanSetPrecio;
  end;
end;

procedure TProdInventFrm.FormCreate(Sender: TObject);
begin
//  Caption := Format(Caption, [ServerMainForm.CurrentUser.UserName]);
{  UserComboBox.Items := GetUserList;
  UserComboBox.ItemIndex := UserComboBox.Items.IndexOf(ServerMainForm.CurrentUser.UserName);
  if UserComboBox.ItemIndex < 0 then
    UserComboBox.ItemIndex := 0;
  UserComboBox.Enabled := ServerMainForm.CurrentUser.CanEditOthersStock;}
end;

procedure TProdInventFrm.OpenProductos(ReadOnly: Boolean);
begin
  tblProductos.Close;
  tblProductos.ReadOnly := ReadOnly;
  tblProductos.SQL.Text := 'SELECT * FROM Productos';
  tblProductos.Open;
end;

procedure TProdInventFrm.qryPreciosCalcFields(DataSet: TDataSet);
var
  Tarifa: TTarifaTiempo;
begin
  Tarifa := GetTarifaById(qryPreciosTarifaId.Value);
  qryPreciosTarifaStr.Value := Format('%s - %s', [Tarifa.Nombre, Tarifa.MonedaFullName]);
end;

procedure TProdInventFrm.qryPreciosPrecioGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
var
  Tarifa: TTarifaTiempo;
begin
  Tarifa := GettarifaById(qryPreciosTarifaId.Value);
  if DisplayText then
    Text := Tarifa.FormatCurr(Sender.AsFloat)
  else
    Text := Sender.AsString;
end;

procedure TProdInventFrm.OpenPrecios(ReadOnly: Boolean);
var
  TarifasList: TStrings;
  C: Integer;
begin
  qryPrecios.BeforeInsert := nil;
  try
    qryPrecios.Close;
    if not tblProductosId.IsNull then
    begin
      qryPrecios.SQL.Text := Format('SELECT * FROM PreciosProductos WHERE ProdId = ''%s''',
       [tblProductosId.Value]);
      qryPrecios.Open;
      TarifasList := GetTarifasList;
      for C := 0 to TarifasList.Count - 1 do
        if not qryPrecios.Locate('TarifaId', TTarifaTiempo(TarifasList.Objects[C]).Id, []) then
        begin
          qryPrecios.Append;
          qryPreciosTarifaId.Value := TTarifaTiempo(TarifasList.Objects[C]).Id;
          qryPreciosPrecio.Value := 0;
          qryPreciosProdId.Value := tblProductosId.Value;
          qryPrecios.Post;
        end;
      qryPrecios.First;
    end;
  finally
    qryPrecios.BeforeInsert := qryPreciosBeforeInsert;
  end;
end;

procedure TProdInventFrm.qryPreciosBeforeInsert(DataSet: TDataSet);
begin
  Abort;
end;

procedure TProdInventFrm.tblProductosAfterScroll(DataSet: TDataSet);
begin
  if tblProductos.State <> dsInsert then
  begin
    OpenPrecios(tblProductos.ReadOnly);
    OpenCantidades(tblProductos.ReadOnly);
  end else
  begin
    qryPrecios.Close;
    qryCantidades.Close;
  end;
end;

procedure TProdInventFrm.PreciosDBGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if qryPreciosPrecio.Value <= 0 then
  begin
    PreciosDBGrid.Canvas.Font.Color := clRed;
    PreciosDBGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TProdInventFrm.UserComboBoxChange(Sender: TObject);
begin
  OpenProductos(tblProductos.ReadOnly);
  tblProductosAfterScroll(tblProductos);
end;

procedure TProdInventFrm.PreciosDBGridKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  DataSet: TDataSet;
begin
  DataSet := TDBGrid(Sender).DataSource.DataSet;
  if (Key = VK_RETURN) and (DataSet.State in [dsInsert, dsEdit]) then
    DataSet.Post;
end;

procedure TProdInventFrm.Button2Click(Sender: TObject);
var
  CantStr: string;
  Cant: Integer;
begin
  CantStr := '0';
  Cant := -1;
  repeat
    if InputQuery('Agregar a inventario', 'Escriba la cantidad de artículos que ingresa:', CantStr) then
    begin
      Cant := StrToIntDef(CantStr, 0);
      if tblProductosExistencia.Value + Cant < 0 then
      begin
        Beep;
        Abort;
      end;
      if Cant <> 0 then
      begin
        EditRec(tblProductos);
        tblProductosExistencia.Value := tblProductosExistencia.Value + Cant;
      end;
    end;
  until Cant <> 0;
end;

procedure TProdInventFrm.OpenCantidades(ReadOnly: Boolean);
var
  C, Uid: Integer;
  Inserted: Boolean;
begin
  GetUserList;
  qryCantidades.BeforeInsert := nil;
  try
    qryCantidades.Close;
    qryCantidades.Connection := Modulo.DBConnection;    
    if not tblProductosId.IsNull then
    begin
      qryCantidades.SQL.Text := Format('SELECT ProductosByUser.*, Users.Name AS Usuario ' +
        'FROM ProductosByUser, Users WHERE Users.Id = ProductosByUser.UserId AND ProductosByUser.ProdId = ''%s''',
       [tblProductosId.Value]);
      qryCantidades.Open;
      Inserted := False;
      for C := 0 to UserList.Count - 1 do
      begin
        Uid := Integer(UserList.Objects[C]);
        if not qryCantidades.Locate('UserId', Uid, []) then
        begin
          Modulo.ExecSQLQuery(Format('INSERT INTO ProductosByUser VALUES(NULL, ''%s'', %d, 0)',
             [tblProductosId.Value, Uid]));
          Inserted := True;   
        end;
      end;
      if Inserted then
        qryCantidades.Refresh;      
      qryCantidades.First;
    end;
  finally
    qryCantidades.BeforeInsert := qryPreciosBeforeInsert;
  end;
end;

procedure TProdInventFrm.HMDBGrid1EditButtonClick(Sender: TObject);
var
  SaveCant, SaveId, CantStr: string;
  SaveUId, Cant: Integer;
begin
  CantStr := '0';
  Cant := -1;
  repeat
    if InputQuery('Agregar a inventario', 'Escriba la cantidad de artículos que ingresa:', CantStr) then
    begin
      Cant := StrToIntDef(CantStr, 0);
      if Cant <> 0 then
      begin
        Modulo.GetProdExistenciaByUser(tblProductosId.Value, qryCantidadesUserId.Value, Cant);
        SaveId := tblProductosId.Value;
        SaveCant := qryCantidadesProdId.Value;
        SaveUId := qryCantidadesUserId.Value;        
        tblProductos.Refresh;
        tblProductos.Locate('Id', SaveId, []);
        qryCantidades.Refresh;
        qryCantidades.Locate('ProdId;UserId', VarArrayOf([SaveId, SaveUId]), []);
      end;
    end;
  until Cant <> 0;
end;

end.
