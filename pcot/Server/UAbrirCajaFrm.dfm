object AbrirCajaFrm: TAbrirCajaFrm
  Left = 527
  Top = 376
  BorderStyle = bsDialog
  Caption = 'Abrir caja %s  - %s'
  ClientHeight = 193
  ClientWidth = 327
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
  PixelsPerInch = 96
  TextHeight = 13
  object CajeroLbl: TLabel
    Left = 8
    Top = 8
    Width = 49
    Height = 13
    Caption = 'Cajero: %s'
  end
  object Label2: TLabel
    Left = 8
    Top = 32
    Width = 209
    Height = 33
    AutoSize = False
    Caption = 
      'Introdusca los montos para cada tipo de moneda con que la caja e' +
      's abierta:'
    WordWrap = True
  end
  object PreciosDBGrid: THMDBGrid
    Left = 5
    Top = 64
    Width = 220
    Height = 97
    DataSource = DataSource
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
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
        FieldName = 'Monto'
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 240
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 240
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object ImpRepChk: TCheckBox
    Left = 8
    Top = 168
    Width = 153
    Height = 17
    Caption = 'Imprimir reporte de apertura'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
  object ClientDataSet: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'MonedaId'
        DataType = ftInteger
      end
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
        Name = 'Monto'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    Left = 240
    Top = 80
    object ClientDataSetMonedaId: TIntegerField
      FieldName = 'MonedaId'
    end
    object ClientDataSetMonedanombre: TStringField
      FieldName = 'Monedanombre'
      Size = 64
    end
    object ClientDataSetMonedaSimb: TStringField
      FieldName = 'MonedaSimb'
      Size = 8
    end
    object ClientDataSetMonto: TFloatField
      FieldName = 'Monto'
      OnGetText = ClientDataSetMontoGetText
    end
  end
  object DataSource: TDataSource
    DataSet = ClientDataSet
    Left = 280
    Top = 80
  end
end
