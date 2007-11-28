object VentasFrame: TVentasFrame
  Left = 0
  Top = 0
  Width = 596
  Height = 409
  TabOrder = 0
  object Dock971: TDock97
    Left = 0
    Top = 0
    Width = 596
    Height = 25
    object Toolbar974: TToolbar97
      Left = 0
      Top = 0
      Caption = 'C'#243'digo de producto'
      DockableTo = [dpTop, dpBottom]
      DockMode = dmCannotFloat
      DockPos = 0
      TabOrder = 0
      object ToolbarSep974: TToolbarSep97
        Left = 185
        Top = 0
        Blank = True
      end
      object ShowLookupCodFrmBtn: TButton
        Left = 191
        Top = 0
        Width = 19
        Height = 21
        Caption = '...'
        TabOrder = 0
        OnClick = ShowLookupCodFrmBtnClick
      end
      object ProdCodeEdt: TEdit97
        Left = 0
        Top = 1
        Width = 185
        Height = 19
        TabOrder = 1
        OnKeyDown = ProdCodeEdtKeyDown
      end
    end
    object Toolbar975: TToolbar97
      Left = 223
      Top = 0
      Caption = 'Tarifas'
      DockableTo = [dpTop, dpBottom]
      DockMode = dmCannotFloat
      DockPos = 223
      TabOrder = 1
      object TarifaComboBox: TComboBox
        Left = 0
        Top = 0
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = TarifaComboBoxChange
      end
    end
  end
  object Dock972: TDock97
    Left = 0
    Top = 387
    Width = 596
    Height = 22
    Position = dpBottom
    object Toolbar971: TToolbar97
      Left = 0
      Top = 0
      Caption = 'Toolbar971'
      DockMode = dmCannotFloat
      DockPos = 0
      TabOrder = 0
      object Label15: TLabel
        Left = 0
        Top = 0
        Width = 56
        Height = 18
        Caption = 'Total: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object TotalLbl: TLabel
        Left = 56
        Top = 0
        Width = 70
        Height = 18
        Caption = 'c10.000'
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -16
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object VentasDBGrid: THMDBGrid
    Left = 0
    Top = 25
    Width = 596
    Height = 362
    Align = alClient
    DataSource = dsVentas
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    PopupMenu = GrindPopupMenu
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDblClick = VentasDBGridDblClick
    OnKeyDown = VentasDBGridKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'Cantidad'
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Width = 232
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Precio'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Total'
        Width = 69
        Visible = True
      end>
  end
  object qryVentas: TZQuery
    OnCalcFields = qryVentasCalcFields
    BeforePost = qryVentasBeforePost
    AfterPost = UpdateTotalLabel
    BeforeDelete = qryVentasBeforeDelete
    AfterDelete = UpdateTotalLabel
    OnNewRecord = qryVentasNewRecord
    Params = <>
    Left = 504
    Top = 48
    object qryVentasId: TIntegerField
      FieldName = 'Id'
    end
    object qryVentasMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryVentasCajeroId: TIntegerField
      FieldName = 'CajeroId'
    end
    object qryVentasProdId: TStringField
      FieldName = 'ProdId'
      Size = 16
    end
    object qryVentasCantidad: TIntegerField
      FieldName = 'Cantidad'
    end
    object qryVentasDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryVentasPrecio: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Precio'
      OnGetText = FormatCurrField
      Calculated = True
    end
    object qryVentasPrecios: TStringField
      FieldName = 'Precios'
      Size = 256
    end
    object qryVentasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      ReadOnly = True
      OnGetText = FormatCurrField
      Calculated = True
    end
  end
  object dsVentas: TDataSource
    DataSet = qryVentas
    Left = 536
    Top = 48
  end
  object GrindPopupMenu: TPopupMenu
    Images = ServerMainForm.ImageList1
    OnPopup = GrindPopupMenuPopup
    Left = 345
    Top = 302
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 14
      OnClick = Agregar1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 13
      OnClick = Eliminar1Click
    end
  end
end
