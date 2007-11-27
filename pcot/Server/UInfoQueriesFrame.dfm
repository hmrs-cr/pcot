object InfoQueryFrame: TInfoQueryFrame
  Left = 0
  Top = 0
  Width = 797
  Height = 429
  TabOrder = 0
  object Bevel1: TBevel
    Left = 0
    Top = 58
    Width = 797
    Height = 3
    Align = alTop
    Shape = bsTopLine
  end
  object PageControl: TPageControl
    Left = 0
    Top = 61
    Width = 797
    Height = 368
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
        Height = 309
        AutoSnap = False
        ResizeStyle = rsUpdate
      end
      object DetailFactDBGrid: THMDBGrid
        Left = 332
        Top = 0
        Width = 457
        Height = 309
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
        Height = 309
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
        Top = 309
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
        Height = 337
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 797
    Height = 58
    AutoSize = True
    BorderWidth = 1
    Caption = 'ToolBar3'
    Flat = True
    Images = ServerMainForm.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object PrintReportBtn: TToolButton
      Left = 0
      Top = 0
      Hint = 'Imprimir'
      Caption = 'Imprimir'
      ImageIndex = 9
      OnClick = PrintReportBtnClick
    end
    object ToolButton2: TToolButton
      Left = 23
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object FilterByHostInfoChk: TCheckBox
      Left = 31
      Top = 0
      Width = 178
      Height = 22
      Caption = 'Filtrar por maquina seleccionada'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = UpdateDataSetFiltered
    end
    object ToolButton1: TToolButton
      Left = 209
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object FilterByDateInfoChk: TCheckBox
      Left = 217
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
      Left = 348
      Top = 0
      Width = 96
      Height = 22
      Date = 38481.809883888890000000
      OnDateChange = UpdateDataSetFiltered
    end
    object FilterToLbl: TLabel
      Left = 444
      Top = 0
      Width = 41
      Height = 22
      Caption = '  hasta:  '
      Layout = tlCenter
    end
    object DatePicker2: THMDatePicker
      Left = 485
      Top = 0
      Width = 96
      Height = 22
      Date = 38481.809884074070000000
      OnDateChange = UpdateDataSetFiltered
    end
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 3
      Wrap = True
      Style = tbsSeparator
    end
    object Panel1: TPanel
      Left = 0
      Top = 30
      Width = 236
      Height = 22
      BevelOuter = bvNone
      TabOrder = 4
      object CajeroComboBox: TComboBox
        Left = 105
        Top = 0
        Width = 120
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = CajeroComboBoxChange
      end
      object FilterByCajeroChk: TCheckBox
        Left = 5
        Top = 0
        Width = 100
        Height = 22
        Caption = 'Filtrar por cajero:  '
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = UpdateDataSetFiltered
      end
    end
    object ToolButton4: TToolButton
      Left = 236
      Top = 30
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object Panel3: TPanel
      Left = 244
      Top = 30
      Width = 253
      Height = 22
      BevelOuter = bvNone
      TabOrder = 5
      object FylterByTarifaChk: TCheckBox
        Left = 8
        Top = 0
        Width = 97
        Height = 17
        Caption = 'Filtrar por tarifa:'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = UpdateDataSetFiltered
      end
      object TarifaComboBox: TComboBox
        Left = 104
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
