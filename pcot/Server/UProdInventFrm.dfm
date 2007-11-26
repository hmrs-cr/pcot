object ProdInventFrm: TProdInventFrm
  Left = 227
  Top = 57
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Inventario de productos para %s'
  ClientHeight = 623
  ClientWidth = 686
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyUp
  DesignSize = (
    686
    623)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 461
    Top = 58
    Width = 33
    Height = 13
    Caption = '&C'#243'digo'
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 461
    Top = 106
    Width = 56
    Height = 13
    Caption = '&Descripci'#243'n'
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 461
    Top = 154
    Width = 48
    Height = 13
    Caption = '&Existencia'
    FocusControl = DBEdit3
  end
  object Label5: TLabel
    Left = 8
    Top = 6
    Width = 89
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = '&Buscar por c'#243'digo:'
    FocusControl = FindCodEdt
  end
  object Label6: TLabel
    Left = 208
    Top = 6
    Width = 111
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'B&uscar por descripci'#243'n:'
    FocusControl = FindDescEdt
  end
  object Label4: TLabel
    Left = 461
    Top = 200
    Width = 93
    Height = 13
    Caption = '&Precios seg'#250'n tarifa'
    FocusControl = PreciosDBGrid
  end
  object DBNavigator: TDBNavigator
    Left = 461
    Top = 22
    Width = 200
    Height = 25
    DataSource = dsProductos
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
    Flat = True
    Hints.Strings = (
      'Primer producto'
      'Producto anterior'
      'Siguiente producto'
      'Ultimo producto'
      'Nuevo producto'
      'Borrar producto'
      'Edit record'
      'Guardar cambios'
      'Cancelar cambios'
      'Refresh data')
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object DBGrid: THMDBGrid
    Left = 8
    Top = 50
    Width = 441
    Height = 545
    Anchors = [akLeft, akBottom]
    DataSource = dsProductos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = DBGridDrawColumnCell
    OnDblClick = DBGridDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'Id'
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Width = 233
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Existencia'
        Visible = True
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 604
    Width = 686
    Height = 19
    Panels = <>
  end
  object DBEdit1: TDBEdit
    Left = 461
    Top = 74
    Width = 212
    Height = 21
    DataField = 'Id'
    DataSource = dsProductos
    TabOrder = 4
  end
  object DBEdit2: TDBEdit
    Left = 461
    Top = 122
    Width = 214
    Height = 21
    DataField = 'Descripcion'
    DataSource = dsProductos
    TabOrder = 5
  end
  object DBEdit3: TDBEdit
    Left = 461
    Top = 170
    Width = 134
    Height = 21
    DataField = 'Existencia'
    DataSource = dsProductos
    TabOrder = 6
  end
  object FindCodEdt: TEdit
    Left = 8
    Top = 22
    Width = 161
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 0
    OnChange = FindCodEdtChange
    OnKeyDown = FindDescEdtKeyDown
  end
  object FindDescEdt: TEdit
    Left = 208
    Top = 22
    Width = 241
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 1
    OnChange = FindDescEdtChange
    OnKeyDown = FindDescEdtKeyDown
  end
  object Button1: TButton
    Left = 464
    Top = 568
    Width = 209
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 7
    OnClick = Button1Click
  end
  object PreciosDBGrid: THMDBGrid
    Left = 461
    Top = 216
    Width = 214
    Height = 145
    DataSource = dsPrecios
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 9
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'TarifaStr'
        Title.Caption = 'Tarifa'
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Precio'
        Width = 71
        Visible = True
      end>
  end
  object tblProductos: TZQuery
    Connection = Modulo.DBConnection
    AfterScroll = tblProductosAfterScroll
    BeforeInsert = tblProductosBeforeInsert
    BeforeEdit = tblProductosBeforeEdit
    AfterPost = tblProductosAfterScroll
    BeforeDelete = tblProductosBeforeDelete
    OnNewRecord = tblProductosNewRecord
    Params = <>
    Left = 296
    Top = 80
    object tblProductosId: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'Id'
      OnValidate = tblProductosIdValidate
      Size = 16
    end
    object tblProductosUserId: TIntegerField
      FieldName = 'UserId'
    end
    object tblProductosDescripcion: TStringField
      DisplayLabel = 'Descripci'#243'n'
      FieldName = 'Descripcion'
      OnValidate = tblProductosDescripcionValidate
      Size = 64
    end
    object tblProductosExistencia: TIntegerField
      FieldName = 'Existencia'
      OnValidate = tblProductosExistenciaValidate
    end
  end
  object dsProductos: TDataSource
    DataSet = tblProductos
    Left = 328
    Top = 88
  end
  object dsPrecios: TDataSource
    DataSet = qryPrecios
    Left = 320
    Top = 136
  end
  object qryPrecios: TZQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryPreciosCalcFields
    Params = <>
    Left = 288
    Top = 128
    object qryPreciosTarifaId: TIntegerField
      FieldName = 'TarifaId'
    end
    object qryPreciosPrecio: TFloatField
      FieldName = 'Precio'
      OnGetText = qryPreciosPrecioGetText
    end
    object qryPreciosProdId: TStringField
      FieldName = 'ProdId'
      Size = 16
    end
    object qryPreciosTarifaStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'TarifaStr'
      Size = 128
      Calculated = True
    end
  end
end
