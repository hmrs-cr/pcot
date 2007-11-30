object CerrarCajaFrm: TCerrarCajaFrm
  Left = 238
  Top = 189
  BorderStyle = bsDialog
  Caption = 'Cerrar caja %s - %s'
  ClientHeight = 225
  ClientWidth = 530
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object OpenLbl: TLabel
    Left = 8
    Top = 40
    Width = 553
    Height = 25
    AutoSize = False
    Caption = 'Caja abierta el %s a las %s por %s en %s'
    WordWrap = True
  end
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 39
    Height = 13
    Caption = 'Usuario:'
  end
  object PreciosDBGrid: THMDBGrid
    Left = 8
    Top = 72
    Width = 513
    Height = 113
    DataSource = DataSource
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = PreciosDBGridDrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'Monedanombre'
        ReadOnly = True
        Title.Caption = 'Moneda'
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Apertura'
        ReadOnly = True
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Egresos'
        ReadOnly = True
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Registrado'
        ReadOnly = True
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cierre'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Diferencia'
        Width = 75
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 360
    Top = 192
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 448
    Top = 192
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object ImpRepChk: TCheckBox
    Left = 8
    Top = 192
    Width = 153
    Height = 17
    Caption = 'Imprimir reporte de cierre'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
  object UsuariosComboBox: TComboBox
    Left = 56
    Top = 8
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 4
    OnChange = UsuariosComboBoxChange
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
    Left = 440
    Top = 152
    object ClientDataSetMonedanombre: TStringField
      FieldName = 'Monedanombre'
      Size = 64
    end
    object ClientDataSetMonedaSimb: TStringField
      FieldName = 'MonedaSimb'
      Size = 8
    end
    object ClientDataSetApertura: TFloatField
      FieldName = 'Apertura'
      OnGetText = FormatCurrField
    end
    object ClientDataSetEgresos: TFloatField
      FieldName = 'Egresos'
      OnGetText = FormatCurrField
    end
    object ClientDataSetRegistrado: TFloatField
      FieldName = 'Registrado'
      OnGetText = FormatCurrField
    end
    object ClientDataSetCierre: TFloatField
      FieldName = 'Cierre'
      OnGetText = FormatCurrField
    end
    object ClientDataSetDiferencia: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Diferencia'
      OnGetText = FormatCurrField
      Calculated = True
    end
  end
  object DataSource: TDataSource
    DataSet = ClientDataSet
    Left = 480
    Top = 152
  end
end
