object CierreGeneralFrm: TCierreGeneralFrm
  Left = 72
  Top = 223
  Width = 864
  Height = 298
  Caption = 'Cierre general'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 73
    Height = 13
    Caption = 'Cierres de caja:'
  end
  object Label2: TLabel
    Left = 408
    Top = 8
    Width = 110
    Height = 13
    Caption = 'Montos cierres de caja:'
  end
  object Label3: TLabel
    Left = 408
    Top = 120
    Width = 136
    Height = 13
    Caption = 'Total montos cierres de caja:'
  end
  object Label4: TLabel
    Left = 8
    Top = 8
    Width = 80
    Height = 13
    Caption = 'Tipo de moneda:'
    Visible = False
  end
  object v: THMDBGrid
    Left = 8
    Top = 24
    Width = 393
    Height = 201
    DataSource = dsCajaMovs
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Caja'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Fecha'
        Width = 93
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Hora'
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cajero'
        Width = 74
        Visible = True
      end>
  end
  object MontosCierreDBGrid: THMDBGrid
    Left = 408
    Top = 24
    Width = 440
    Height = 89
    DataSource = dsMontosCierre
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = PreciosDBGridDrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'CurSymb'
        Title.Caption = 'Moneda'
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MontoApertura'
        Title.Caption = 'Apertura'
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MontoEgresos'
        Title.Caption = 'Egresos'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MontoRegistrado'
        Title.Caption = 'Registrado'
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MontoCierre'
        Title.Caption = 'Cierre'
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Diferencia'
        Width = 67
        Visible = True
      end>
  end
  object HMDBGrid2: THMDBGrid
    Left = 408
    Top = 136
    Width = 440
    Height = 89
    DataSource = DataSource
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'MonedaSimb'
        Title.Caption = 'Moneda'
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Apertura'
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Egresos'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Registrado'
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cierre'
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Diferencia'
        Width = 67
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 640
    Top = 240
    Width = 123
    Height = 25
    Caption = 'Realizar cierre general'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 776
    Top = 240
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object MonedasComboBox: TComboBox
    Left = 104
    Top = 8
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
    Visible = False
    OnChange = MonedasComboBoxChange
  end
  object qryMontosCierre: TZReadOnlyQuery
    OnCalcFields = qryMontosCierreCalcFields
    OnFilterRecord = qryMontosCierreFilterRecord
    Params = <>
    Left = 24
    Top = 77
    object qryMontosCierreCurSymb: TStringField
      FieldName = 'CurSymb'
      OnGetText = GetMonedaNameText
      Size = 32
    end
    object qryMontosCierreMontoApertura: TFloatField
      FieldName = 'MontoApertura'
      OnGetText = FormatCurrField
    end
    object qryMontosCierreMontoEgresos: TFloatField
      FieldName = 'MontoEgresos'
      OnGetText = FormatCurrField
    end
    object qryMontosCierreMontoRegistrado: TFloatField
      FieldName = 'MontoRegistrado'
      OnGetText = FormatCurrField
    end
    object qryMontosCierreMontoCierre: TFloatField
      FieldName = 'MontoCierre'
      OnGetText = FormatCurrField
    end
    object qryMontosCierreDiferencia: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Diferencia'
      OnGetText = FormatCurrField
      Calculated = True
    end
  end
  object qryCajaMovs: TZReadOnlyQuery
    Params = <>
    Left = 24
    Top = 45
    object qryCajaMovsCaja: TStringField
      FieldName = 'Caja'
      Size = 32
    end
    object qryCajaMovsFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryCajaMovsHora: TTimeField
      FieldName = 'Hora'
    end
    object qryCajaMovsCajero: TStringField
      FieldName = 'Cajero'
      Size = 64
    end
    object qryCajaMovsId: TIntegerField
      FieldName = 'Id'
    end
  end
  object dsMontosCierre: TDataSource
    DataSet = qryMontosCierre
    Left = 56
    Top = 109
  end
  object dsCajaMovs: TDataSource
    DataSet = qryCajaMovs
    Left = 56
    Top = 77
  end
  object ClientDataSet: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Monedanombre'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'MonedaSimb'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'Apertura'
        DataType = ftFloat
      end
      item
        Name = 'Egresos'
        DataType = ftFloat
      end
      item
        Name = 'Registrado'
        DataType = ftFloat
      end
      item
        Name = 'Cierre'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    OnCalcFields = ClientDataSetCalcFields
    OnFilterRecord = ClientDataSetFilterRecord
    Left = 24
    Top = 112
    object ClientDataSetMonedaSimb: TStringField
      FieldName = 'MonedaSimb'
      OnGetText = GetMonedaNameText
      Size = 8
    end
    object ClientDataSetApertura: TFloatField
      FieldName = 'Apertura'
      OnGetText = FormatCurrField2
    end
    object ClientDataSetEgresos: TFloatField
      FieldName = 'Egresos'
      OnGetText = FormatCurrField2
    end
    object ClientDataSetRegistrado: TFloatField
      FieldName = 'Registrado'
      OnGetText = FormatCurrField2
    end
    object ClientDataSetCierre: TFloatField
      FieldName = 'Cierre'
      OnGetText = FormatCurrField2
    end
    object ClientDataSetDiferencia: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Diferencia'
      OnGetText = FormatCurrField2
      Calculated = True
    end
  end
  object DataSource: TDataSource
    DataSet = ClientDataSet
    Left = 56
    Top = 144
  end
end
