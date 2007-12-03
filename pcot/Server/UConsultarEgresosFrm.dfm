object ConsultarEgresosFrm: TConsultarEgresosFrm
  Left = -4
  Top = -4
  Width = 1032
  Height = 746
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Consultar egresos'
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
  object Dock971: TDock97
    Left = 0
    Top = 0
    Width = 1024
    Height = 53
    BoundLines = [blTop]
    object Toolbar971: TToolbar97
      Left = 0
      Top = 0
      Caption = 'Toolbar971'
      DockMode = dmCannotFloat
      DockPos = 0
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
        Date = 38481.714157986110000000
        OnDateChange = UpdateDate
      end
      object DatePicker2: THMDatePicker
        Left = 268
        Top = 0
        Width = 96
        Height = 22
        Date = 38481.714158159720000000
        OnDateChange = UpdateDate
      end
    end
    object Toolbar972: TToolbar97
      Left = 377
      Top = 0
      Caption = 'Toolbar972'
      DockMode = dmCannotFloat
      DockPos = 377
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
      Left = 610
      Top = 0
      Caption = 'Toolbar973'
      DockMode = dmCannotFloat
      DockPos = 610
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
    object Toolbar974: TToolbar97
      Left = 1
      Top = 26
      Caption = 'Toolbar974'
      DockMode = dmCannotFloat
      DockPos = 1
      DockRow = 1
      TabOrder = 3
      object FiltByMonedaChk: TCheckBox
        Left = 0
        Top = 0
        Width = 129
        Height = 22
        Caption = 'Filtrar por tipo moneda:  '
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = ReopenQuery
      end
      object MonedaComboBox: TComboBox
        Left = 129
        Top = 0
        Width = 120
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = MonedaComboBoxChange
      end
    end
    object Toolbar975: TToolbar97
      Left = 263
      Top = 26
      Caption = 'Toolbar975'
      DockMode = dmCannotFloat
      DockPos = 263
      DockRow = 1
      TabOrder = 4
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
    Width = 1024
    Height = 642
    Align = alClient
    DataSource = DataSource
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
        FieldName = 'Fecha'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Hora'
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cajero'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RecibidoPor'
        Title.Caption = 'Recibido por'
        Width = 186
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Caja'
        Width = 87
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Concepto'
        Width = 273
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CurSymb'
        Title.Caption = 'Moneda'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Monto'
        Width = 95
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 695
    Width = 1024
    Height = 24
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
  end
  object qryEgresos: TZReadOnlyQuery
    Params = <>
    Left = 80
    Top = 109
    object qryEgresosMonto: TFloatField
      FieldName = 'Monto'
      OnGetText = qryEgresosMontoGetText
    end
    object qryEgresosCurSymb: TStringField
      FieldName = 'CurSymb'
      OnGetText = qryEgresosCurSymbGetText
      Size = 32
    end
    object qryEgresosFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryEgresosHora: TTimeField
      FieldName = 'Hora'
    end
    object qryEgresosCajero: TStringField
      FieldName = 'Cajero'
      Size = 64
    end
    object qryEgresosConcepto: TStringField
      FieldName = 'Concepto'
      Size = 64
    end
    object qryEgresosCaja: TStringField
      FieldName = 'Caja'
      Size = 32
    end
    object qryEgresosRecibidoPor: TStringField
      FieldName = 'RecibidoPor'
      Size = 64
    end
  end
  object DataSource: TDataSource
    DataSet = qryEgresos
    Left = 112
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
end
