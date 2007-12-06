object ProdInventFrm: TProdInventFrm
  Left = 179
  Top = 39
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Inventario de productos por usuario'
  ClientHeight = 596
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
    596)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 461
    Top = 50
    Width = 33
    Height = 13
    Caption = '&C'#243'digo'
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 461
    Top = 98
    Width = 56
    Height = 13
    Caption = '&Descripci'#243'n'
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 461
    Top = 146
    Width = 48
    Height = 13
    Caption = '&Existencia'
    FocusControl = DBEdit3
  end
  object Label5: TLabel
    Left = 8
    Top = 11
    Width = 89
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = '&Buscar por c'#243'digo:'
    FocusControl = FindCodEdt
  end
  object Label6: TLabel
    Left = 208
    Top = 11
    Width = 111
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'B&uscar por descripci'#243'n:'
    FocusControl = FindDescEdt
  end
  object Label4: TLabel
    Left = 461
    Top = 192
    Width = 93
    Height = 13
    Caption = '&Precios seg'#250'n tarifa'
    FocusControl = PreciosDBGrid
  end
  object Label7: TLabel
    Left = 460
    Top = 368
    Width = 101
    Height = 13
    Caption = 'Existencia por cajero:'
  end
  object DBNavigator: TDBNavigator
    Left = 461
    Top = 14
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
    Top = 56
    Width = 441
    Height = 512
    Anchors = [akLeft, akBottom]
    DataSource = dsProductos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete]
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
    Top = 577
    Width = 686
    Height = 19
    Panels = <>
  end
  object DBEdit1: TDBEdit
    Left = 461
    Top = 66
    Width = 212
    Height = 21
    DataField = 'Id'
    DataSource = dsProductos
    TabOrder = 4
  end
  object DBEdit2: TDBEdit
    Left = 461
    Top = 114
    Width = 214
    Height = 21
    DataField = 'Descripcion'
    DataSource = dsProductos
    TabOrder = 5
  end
  object DBEdit3: TDBEdit
    Left = 461
    Top = 162
    Width = 134
    Height = 21
    DataField = 'Existencia'
    DataSource = dsProductos
    TabOrder = 6
  end
  object FindCodEdt: TEdit
    Left = 8
    Top = 27
    Width = 161
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 0
    OnChange = FindCodEdtChange
    OnKeyDown = FindDescEdtKeyDown
  end
  object FindDescEdt: TEdit
    Left = 208
    Top = 27
    Width = 241
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 1
    OnChange = FindDescEdtChange
    OnKeyDown = FindDescEdtKeyDown
  end
  object Button1: TButton
    Left = 464
    Top = 544
    Width = 209
    Height = 25
    Anchors = [akLeft, akBottom]
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 7
    OnClick = Button1Click
  end
  object PreciosDBGrid: THMDBGrid
    Left = 461
    Top = 208
    Width = 214
    Height = 145
    DataSource = dsPrecios
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 8
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = PreciosDBGridDrawColumnCell
    OnKeyDown = PreciosDBGridKeyDown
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
  object Button2: TButton
    Left = 600
    Top = 160
    Width = 75
    Height = 25
    Caption = 'Agregar...'
    TabOrder = 10
    OnClick = Button2Click
  end
  object HMDBGrid1: THMDBGrid
    Left = 460
    Top = 382
    Width = 214
    Height = 145
    DataSource = dsCantidades
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 11
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = PreciosDBGridDrawColumnCell
    OnEditButtonClick = HMDBGrid1EditButtonClick
    OnKeyDown = PreciosDBGridKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'Usuario'
        Title.Caption = 'Cajero'
        Width = 113
        Visible = True
      end
      item
        ButtonStyle = cbsEllipsis
        Expanded = False
        FieldName = 'Existencia'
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
    Params = <>
    Left = 296
    Top = 120
    object tblProductosId: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'Id'
      OnValidate = tblProductosIdValidate
      Size = 16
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
    Top = 128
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
    Top = 144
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
  object qryCantidades: TZQuery
    Params = <>
    Left = 272
    Top = 208
    object qryCantidadesProdId: TStringField
      FieldName = 'ProdId'
      Size = 16
    end
    object qryCantidadesUserId: TIntegerField
      FieldName = 'UserId'
    end
    object qryCantidadesUsuario: TStringField
      FieldName = 'Usuario'
      Size = 64
    end
    object qryCantidadesExistencia: TIntegerField
      FieldName = 'Existencia'
    end
  end
  object dsCantidades: TDataSource
    DataSet = qryCantidades
    Left = 304
    Top = 208
  end
end
