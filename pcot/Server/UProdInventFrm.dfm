object ProdInventFrm: TProdInventFrm
  Left = 196
  Top = 42
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Inventario de productos para %s'
  ClientHeight = 623
  ClientWidth = 681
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
    681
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
  object Label4: TLabel
    Left = 461
    Top = 202
    Width = 30
    Height = 13
    Caption = '&Precio'
    FocusControl = DBEdit4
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
  object DBNavigator: TDBNavigator
    Left = 461
    Top = 22
    Width = 200
    Height = 25
    DataSource = dsProductos
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
    Flat = True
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
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Width = 182
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Existencia'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Precio'
        Visible = True
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 604
    Width = 681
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
  object DBEdit4: TDBEdit
    Left = 461
    Top = 218
    Width = 134
    Height = 21
    DataField = 'Precio'
    DataSource = dsProductos
    TabOrder = 7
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
    TabOrder = 8
    OnClick = Button1Click
  end
  object tblProductos: TZQuery
    Connection = Modulo.DBConnection
    BeforeInsert = tblProductosBeforeInsert
    BeforeEdit = tblProductosBeforeEdit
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
    object tblProductosPrecio: TFloatField
      FieldName = 'Precio'
      OnValidate = tblProductosPrecioValidate
      currency = True
    end
  end
  object dsProductos: TDataSource
    DataSet = tblProductos
    Left = 328
    Top = 88
  end
end
