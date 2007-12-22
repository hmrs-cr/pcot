object InfoQueryFrame: TInfoQueryFrame
  Left = 0
  Top = 0
  Width = 797
  Height = 429
  TabOrder = 0
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 797
    Height = 3
    Align = alTop
    Shape = bsTopLine
  end
  object PageControl: TPageControl
    Left = 0
    Top = 57
    Width = 797
    Height = 372
    ActivePage = TabSheet1
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    OnChange = PageControlChange
    object TabSheet1: TTabSheet
      Caption = 'Facturas'
      object Splitter5: TSplitter
        Left = 329
        Top = 0
        Height = 313
        AutoSnap = False
        ResizeStyle = rsUpdate
      end
      object DetailFactDBGrid: THMDBGrid
        Left = 332
        Top = 0
        Width = 457
        Height = 313
        Align = alClient
        DataSource = dsDetalleFactura
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            Expanded = False
            FieldName = 'Cantidad'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Descripcion'
            Width = 202
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Precio'
            Width = 69
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Total'
            Width = 76
            Visible = True
          end>
      end
      object FactdDBGrid: THMDBGrid
        Left = 0
        Top = 0
        Width = 329
        Height = 313
        Align = alLeft
        DataSource = dsFacturas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            Expanded = False
            FieldName = 'Id'
            Title.Caption = 'N'#250'mero'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cajero'
            Width = 101
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Fecha'
            Width = 91
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Hora'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Maquina'
            Title.Caption = 'M'#225'quina'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'Total'
            Width = 61
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 0
        Top = 313
        Width = 789
        Height = 28
        Align = alBottom
        BevelOuter = bvNone
        Caption = ' '
        TabOrder = 2
        DesignSize = (
          789
          28)
        object _UsageTimeLbl: TLabel
          Left = 4
          Top = 8
          Width = 34
          Height = 13
          Caption = 'Total:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object _TotalMoneyLbl: TLabel
          Left = 673
          Top = 8
          Width = 34
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'Total:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object TotalFactLbl: TLabel
          Left = 48
          Top = 8
          Width = 6
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object TotalFactDetailLbl: TLabel
          Left = 721
          Top = 8
          Width = 6
          Height = 13
          Anchors = [akTop, akRight]
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Tiempos cancelados'
      ImageIndex = 1
      object TimeCanceledGrid: THMDBGrid
        Left = 0
        Top = 0
        Width = 789
        Height = 341
        Align = alClient
        DataSource = dsTimeCancel
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            Expanded = False
            FieldName = 'Fecha1'
            Title.Caption = 'Fecha'
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Hora'
            Width = 86
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cajero'
            Width = 129
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Maquina'
            Width = 123
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TimeStr'
            Title.Caption = 'Tiempo'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Razon'
            Title.Caption = 'Razon de cancelaci'#243'n'
            Width = 299
            Visible = True
          end>
      end
    end
  end
  object Dock971: TDock97
    Left = 0
    Top = 3
    Width = 797
    Height = 54
    BoundLines = [blTop, blBottom]
    object Toolbar971: TToolbar97
      Left = 0
      Top = 0
      Caption = 'Toolbar971'
      DockMode = dmCannotFloat
      DockPos = 0
      TabOrder = 0
      object ToolbarButton971: TToolbarButton97
        Left = 0
        Top = 0
        Width = 23
        Height = 22
        Glyph.Data = {00000000}
        GlyphMask.Data = {00000000}
        ImageIndex = 9
        Images = ServerMainForm.ImageList1
        OnClick = PrintReportBtnClick
      end
    end
    object Toolbar972: TToolbar97
      Left = 36
      Top = 0
      Caption = 'Toolbar972'
      DockMode = dmCannotFloat
      DockPos = 36
      TabOrder = 1
      object FilterByHostInfoChk: TCheckBox
        Left = 0
        Top = 0
        Width = 113
        Height = 22
        Caption = 'Filtrar por m'#225'quina:'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = UpdateDataSetFiltered
      end
      object MaquinasComboBox: TComboBox
        Left = 113
        Top = 0
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
      end
    end
    object Toolbar973: TToolbar97
      Left = 307
      Top = 0
      Caption = 'Toolbar973'
      DockMode = dmCannotFloat
      DockPos = 307
      TabOrder = 2
      object FilterToLbl: TLabel
        Left = 227
        Top = 4
        Width = 41
        Height = 13
        Caption = '  hasta:  '
        Layout = tlCenter
      end
      object FilterByDateInfoChk: TCheckBox
        Left = 0
        Top = 0
        Width = 131
        Height = 22
        Caption = 'Filtrar por fecha desde:  '
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = UpdateDataSetFiltered
      end
      object DatePicker1: THMDatePicker
        Left = 131
        Top = 0
        Width = 96
        Height = 22
        Date = 38481.359977731480000000
        OnDateChange = UpdateDataSetFiltered
      end
      object DatePicker2: THMDatePicker
        Left = 268
        Top = 0
        Width = 96
        Height = 22
        Date = 38481.359977916670000000
        OnDateChange = UpdateDataSetFiltered
      end
    end
    object Toolbar974: TToolbar97
      Left = 0
      Top = 26
      Caption = 'Toolbar974'
      DockMode = dmCannotFloat
      DockPos = 0
      DockRow = 1
      TabOrder = 3
      object FilterByCajeroChk: TCheckBox
        Left = 0
        Top = 0
        Width = 100
        Height = 22
        Caption = 'Filtrar por cajero:  '
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = UpdateDataSetFiltered
      end
      object CajeroComboBox: TComboBox
        Left = 100
        Top = 0
        Width = 120
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = CajeroComboBoxChange
      end
    end
    object Toolbar975: TToolbar97
      Left = 233
      Top = 26
      Caption = 'Toolbar975'
      DockMode = dmCannotFloat
      DockPos = 233
      DockRow = 1
      TabOrder = 4
      object FylterByTarifaChk: TCheckBox
        Left = 0
        Top = 2
        Width = 97
        Height = 17
        Caption = 'Filtrar por tarifa:'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = UpdateDataSetFiltered
      end
      object TarifaComboBox: TComboBox
        Left = 97
        Top = 0
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = TarifaComboBoxChange
      end
    end
  end
  object dsFacturas: TDataSource
    DataSet = qryFacturas
    Left = 64
    Top = 208
  end
  object qryFacturas: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    AfterOpen = qryFacturasAfterOpen
    AfterClose = qryFacturasAfterClose
    OnCalcFields = qryFacturasCalcFields
    SQL.Strings = (
      '')
    Params = <>
    Left = 32
    Top = 208
    object qryFacturasId: TIntegerField
      FieldName = 'Id'
      DisplayFormat = '00000'
    end
    object qryFacturasCajero: TStringField
      FieldName = 'Cajero'
      Size = 32
    end
    object qryFacturasMaquina: TStringField
      FieldName = 'Maquina'
      OnGetText = qryFacturasMaquinaGetText
      Size = 32
    end
    object qryFacturasFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryFacturasHora: TTimeField
      FieldName = 'Hora'
    end
    object qryFacturasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      OnGetText = qryFacturasTotalGetText
      Calculated = True
    end
    object qryFacturasTarifaName: TStringField
      FieldName = 'TarifaName'
      Size = 32
    end
    object qryFacturasTarifaCurSymb: TStringField
      FieldName = 'TarifaCurSymb'
      Size = 8
    end
  end
  object qryDetalleFactura: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    AfterOpen = qryDetalleFacturaAfterOpen
    Params = <>
    Left = 32
    Top = 240
    object qryDetalleFacturaFactId: TIntegerField
      FieldName = 'FactId'
    end
    object qryDetalleFacturaCantidad: TLargeintField
      FieldName = 'Cantidad'
    end
    object qryDetalleFacturaDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryDetalleFacturaPrecio: TFloatField
      FieldName = 'Precio'
      OnGetText = qryFacturasTotalGetText
    end
    object qryDetalleFacturaTotal: TFloatField
      FieldName = 'Total'
      OnGetText = qryFacturasTotalGetText
      currency = True
    end
  end
  object dsDetalleFactura: TDataSource
    DataSet = qryDetalleFactura
    Left = 64
    Top = 240
  end
  object qryTimeCancel: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    AfterOpen = qryTimeCancelAfterOpen
    SQL.Strings = (
      'SELECT * FROM TimeCanceled')
    Params = <>
    Left = 32
    Top = 280
  end
  object dsTimeCancel: TDataSource
    DataSet = qryTimeCancel
    Left = 64
    Top = 280
  end
end
