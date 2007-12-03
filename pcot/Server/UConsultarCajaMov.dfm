object ConsultaCajaMovFrm: TConsultaCajaMovFrm
  Left = 37
  Top = 39
  Width = 872
  Height = 620
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Apertura y cierres de caja'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 481
    Top = 53
    Height = 509
    ResizeStyle = rsUpdate
  end
  object Dock971: TDock97
    Left = 0
    Top = 0
    Width = 864
    Height = 53
    BoundLines = [blTop]
    object Toolbar971: TToolbar97
      Left = 179
      Top = 0
      Caption = 'Toolbar971'
      DockMode = dmCannotFloat
      DockPos = 179
      TabOrder = 0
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
        OnClick = ReopenQuery
      end
      object DatePicker1: THMDatePicker
        Left = 131
        Top = 0
        Width = 96
        Height = 22
        Date = 38481.602686261570000000
        OnDateChange = UpdateDate
      end
      object DatePicker2: THMDatePicker
        Left = 268
        Top = 0
        Width = 96
        Height = 22
        Date = 38481.602686261570000000
        OnDateChange = UpdateDate
      end
    end
    object Toolbar972: TToolbar97
      Left = 556
      Top = 0
      Caption = 'Toolbar972'
      DockMode = dmCannotFloat
      DockPos = 556
      TabOrder = 1
      object CajeroComboBox: TComboBox
        Left = 100
        Top = 0
        Width = 120
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = CajeroComboBoxChange
      end
      object FilterByCajeroChk: TCheckBox
        Left = 0
        Top = 0
        Width = 100
        Height = 22
        Caption = 'Filtrar por cajero:  '
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = ReopenQuery
      end
    end
    object Toolbar973: TToolbar97
      Left = 0
      Top = 26
      Caption = 'Toolbar973'
      DockMode = dmCannotFloat
      DockPos = 0
      DockRow = 1
      TabOrder = 2
      object FiltByCajaChk: TCheckBox
        Left = 0
        Top = 0
        Width = 97
        Height = 22
        Caption = 'Filtrar por caja:  '
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = ReopenQuery
      end
      object CajaComboBox: TComboBox
        Left = 97
        Top = 0
        Width = 120
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = CajaComboBoxChange
      end
    end
    object Toolbar975: TToolbar97
      Left = 0
      Top = 0
      Caption = 'Toolbar975'
      DockMode = dmCannotFloat
      DockPos = 0
      TabOrder = 3
      object ToolbarButton971: TToolbarButton97
        Left = 80
        Top = 0
        Width = 80
        Height = 22
        Action = CerrarCmd
        Glyph.Data = {00000000}
        GlyphMask.Data = {00000000}
        Images = ServerMainForm.ImageList1
      end
      object ToolbarButton972: TToolbarButton97
        Left = 0
        Top = 0
        Width = 80
        Height = 22
        Action = ImprimirCmd
        Glyph.Data = {00000000}
        GlyphMask.Data = {00000000}
        Images = ServerMainForm.ImageList1
      end
      object ToolbarSep971: TToolbarSep97
        Left = 160
        Top = 0
      end
    end
  end
  object HMDBGrid1: THMDBGrid
    Left = 0
    Top = 53
    Width = 481
    Height = 509
    Align = alLeft
    DataSource = dsCajaMovs
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'TipoMov'
        Title.Caption = 'Movimiento'
        Width = 85
        Visible = True
      end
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
  object Panel1: TPanel
    Left = 0
    Top = 562
    Width = 864
    Height = 24
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 484
    Top = 53
    Width = 380
    Height = 509
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 3
    object MontosLbl: TLabel
      Left = 0
      Top = 0
      Width = 380
      Height = 13
      Align = alTop
      Caption = 'Montos:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object MontosCierreDBGrid: THMDBGrid
      Left = 12
      Top = 168
      Width = 469
      Height = 123
      DataSource = dsMontosCierre
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDrawColumnCell = MontosCierreDBGridDrawColumnCell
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
    object MontosAperturaDBGrid: THMDBGrid
      Left = 12
      Top = 40
      Width = 320
      Height = 120
      DataSource = dsMontosApertura
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CurSymb'
          Title.Caption = 'Moneda'
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Monto'
          Width = 110
          Visible = True
        end>
    end
  end
  object qryCajaMovs: TZReadOnlyQuery
    Params = <>
    Left = 8
    Top = 109
    object qryCajaMovsTipoMov: TStringField
      FieldName = 'TipoMov'
      OnGetText = qryCajaMovsTipoMovGetText
      Size = 32
    end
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
  object dsCajaMovs: TDataSource
    DataSet = qryCajaMovs
    Left = 40
    Top = 109
  end
  object ActionList1: TActionList
    Images = ServerMainForm.ImageList1
    Left = 144
    Top = 109
    object ImprimirCmd: TAction
      Caption = 'Imprimir'
      Hint = 'Imprimir'
      ImageIndex = 9
      ShortCut = 16464
      OnExecute = ImprimirCmdExecute
    end
    object CerrarCmd: TAction
      Caption = 'Cerrar'
      Hint = 'Cerrar'
      ImageIndex = 0
      ShortCut = 27
      OnExecute = CerrarCmdExecute
    end
  end
  object qryMontosApertura: TZReadOnlyQuery
    Params = <>
    Left = 8
    Top = 165
    object qryMontosAperturaCurSymb: TStringField
      FieldName = 'CurSymb'
      OnGetText = qryMontosAperturaCurSymbGetText
      Size = 32
    end
    object qryMontosAperturaMonto: TFloatField
      FieldName = 'Monto'
      OnGetText = qryMontosAperturaMontoGetText
    end
  end
  object qryMontosCierre: TZReadOnlyQuery
    OnCalcFields = qryMontosCierreCalcFields
    Params = <>
    Left = 8
    Top = 197
    object qryMontosCierreCurSymb: TStringField
      FieldName = 'CurSymb'
      OnGetText = qryMontosAperturaCurSymbGetText
      Size = 32
    end
    object qryMontosCierreMontoApertura: TFloatField
      FieldName = 'MontoApertura'
      OnGetText = FormatFloatCurr
    end
    object qryMontosCierreMontoEgresos: TFloatField
      FieldName = 'MontoEgresos'
      OnGetText = FormatFloatCurr
    end
    object qryMontosCierreMontoRegistrado: TFloatField
      FieldName = 'MontoRegistrado'
      OnGetText = FormatFloatCurr
    end
    object qryMontosCierreMontoCierre: TFloatField
      FieldName = 'MontoCierre'
      OnGetText = FormatFloatCurr
    end
    object qryMontosCierreDiferencia: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Diferencia'
      OnGetText = FormatFloatCurr
      Calculated = True
    end
  end
  object dsMontosCierre: TDataSource
    DataSet = qryMontosCierre
    Left = 40
    Top = 197
  end
  object dsMontosApertura: TDataSource
    DataSet = qryMontosApertura
    Left = 40
    Top = 165
  end
end
