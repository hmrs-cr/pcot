unit UInvAjuste;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, HMDBGrid, DB, DBClient, StdCtrls,
  ZAbstractRODataset, ZDataset, Menus;

type
  TInvAjusteFrm = class(TForm)
    ClientDataSet: TClientDataSet;
    DataSource1: TDataSource;
    HMDBGrid: THMDBGrid;
    Button1: TButton;
    Button2: TButton;
    ClientDataSetCodigo: TStringField;
    ClientDataSetProducto: TStringField;
    ClientDataSetAjuste: TIntegerField;
    ClientDataSetDisponible: TIntegerField;
    ClientDataSetExistencia: TIntegerField;
    ClientDataSetCajeroOrg: TStringField;
    ClientDataSetCajeroDest: TStringField;
    Label5: TLabel;
    Label6: TLabel;
    FindCodEdt: TEdit;
    FindDescEdt: TEdit;
    procedure ClientDataSetCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure ClientDataSetCajeroOrgValidate(Sender: TField);
    procedure ClientDataSetAjusteValidate(Sender: TField);
    procedure FindCodEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FindCodEdtChange(Sender: TObject);
    procedure FindDescEdtChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
  public
    { Public declarations }
  end;

var
  InvAjusteFrm: TInvAjusteFrm;

implementation

uses UModulo, Users, ServerMain, VisualUtils;

{$R *.dfm}

procedure TInvAjusteFrm.ClientDataSetCalcFields(DataSet: TDataSet);
begin
  ClientDataSetDisponible.Value := Modulo.GetProdExistenciaByUser(ClientDataSetCodigo.Value,
    GetUID(ClientDataSetCajeroOrg.Value));
end;

procedure TInvAjusteFrm.FormCreate(Sender: TObject);
begin
  ClientDataSet.CreateDataSet;
  ClientDataSet.Open;
  HMDBGrid.Columns[2].PickList := GetUserList;
  HMDBGrid.Columns[5].PickList := GetUserList;
  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := 'SELECT * FROM Productos';
    Open;
    while not Eof do
    begin
      ClientDataSet.Append;
      ClientDataSetCodigo.Value := FieldByName('Id').AsString;
      ClientDataSetProducto.Value := FieldByName('Descripcion').AsString;
      ClientDataSetCajeroOrg.Value := ServerMainForm.CurrentUser.UserName;
      //ClientDataSetCajeroDest.Value := ServerMainForm.CurrentUser.UserName;
      ClientDataSetExistencia.Value := FieldByName('Existencia').AsInteger;
      ClientDataSet.Post;
      Next;
    end;
  finally
    Free;
  end;
  ClientDataSet.First;
end;

procedure TInvAjusteFrm.ClientDataSetCajeroOrgValidate(Sender: TField);
begin
  if not UserExists(Sender.AsString)  then
  begin
    ClientDataSet.Cancel;
    Abort;
  end;
end;

procedure TInvAjusteFrm.ClientDataSetAjusteValidate(Sender: TField);
begin
   if ClientDataSetDisponible.Value - ClientDataSetAjuste.Value < 0 then
   begin
     ClientDataSet.Cancel;
     Abort;
   end;
end;

procedure TInvAjusteFrm.FindCodEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_DOWN:
      begin
        Key := 0;
        ClientDataSet.Next;
      end;
    VK_UP:
      begin
        Key := 0;
        ClientDataSet.Prior;
      end;
  end;
end;

procedure TInvAjusteFrm.FindCodEdtChange(Sender: TObject);
begin
  ClientDataSet.Locate(ClientDataSetCodigo.FieldName,
    FindCodEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TInvAjusteFrm.FindDescEdtChange(Sender: TObject);
begin
  ClientDataSet.Locate(ClientDataSetProducto.FieldName,
    FindDescEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TInvAjusteFrm.Button1Click(Sender: TObject);
var
  MsgStr: string;
  PerformAjustes: Boolean;

  function DoAjuste: Boolean;
  begin
    Result := (ClientDataSetDisponible.Value > 0) and (ClientDataSetAjuste.Value > 0) and
       (ClientDataSetDisponible.Value - ClientDataSetAjuste.Value >= 0) and
        UserExists(ClientDataSetCajeroDest.Value) and  UserExists(ClientDataSetCajeroOrg.Value)
          and (not SameText(ClientDataSetCajeroDest.Value, ClientDataSetCajeroOrg.Value));
  end;

begin
  MsgStr := 'Se realizarán los siguientes ajustes de inventario:' + sLineBreak + sLineBreak;
  PerformAjustes := False;
  ClientDataSet.DisableControls;
  try
    ClientDataSet.First;
    while not ClientDataSet.Eof do
    begin
      if DoAjuste then
      begin
        PerformAjustes := True;
        MsgStr := MsgStr + Format('%d %s de %s pasan a ser de %s' + sLineBreak,
          [ClientDataSetAjuste.Value, ClientDataSetProducto.Value, ClientDataSetCajeroOrg.Value,
            ClientDataSetCajeroDest.Value]);
      end;
      ClientDataSet.Next;
    end;
    ClientDataSet.First;
    if not PerformAjustes then
      Exit;
    MsgStr := MsgStr + sLineBreak + sLineBreak + '¿Está seguro que desea realizar estos ajustes?';
    if QuestionDlg(MsgStr) <> mrYes then
      Exit;


    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;

      ClientDataSet.First;
      while not ClientDataSet.Eof do
      begin
        if DoAjuste then
        begin
          Close;
          SQL.Text := 'UPDATE ProductosByUser SET Existencia = Existencia - ' +
            ':Ajuste WHERE ProdId = :PID AND UserId = :UID';
          ParamByName('Ajuste').AsInteger := ClientDataSetAjuste.Value;
          ParamByName('PID').AsString := ClientDataSetCodigo.Value;
          ParamByName('UID').AsInteger := GetUID(ClientDataSetCajeroOrg.Value);
          ExecSQL;
          Close;
          SQL.Text := 'UPDATE ProductosByUser SET Existencia = Existencia + ' +
            ':Ajuste WHERE ProdId = :PID AND UserId = :UID';
          ParamByName('Ajuste').AsInteger := ClientDataSetAjuste.Value;
          ParamByName('PID').AsString := ClientDataSetCodigo.Value;
          ParamByName('UID').AsInteger := GetUID(ClientDataSetCajeroDest.Value);
          ExecSQL;
          if RowsAffected = 0 then
          begin
            SQL.Text := 'INSET INTO ProductosByUser VALUES(NULL, :PID, :UID, :Ajustes) + ' +
              ':Ajuste WHERE ProdId = :PID AND UserId = :UID';
            ParamByName('Ajuste').AsInteger := ClientDataSetAjuste.Value;
            ParamByName('PID').AsString := ClientDataSetCodigo.Value;
            ParamByName('UID').AsInteger := GetUID(ClientDataSetCajeroDest.Value);
            ExecSQL;
          end;
        end;
        ClientDataSet.Next;
      end;
    finally
      Free;
    end;
  finally
    ClientDataSet.EnableControls;
  end;
  ModalResult := mrOk;
end;

end.
