object ReporteGlobalForm: TReporteGlobalForm
  Left = 257
  Top = 159
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte global'
  ClientHeight = 221
  ClientWidth = 314
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ReportDatesGroupBox: TNewGroupBox
    Left = 8
    Top = 8
    Width = 209
    Height = 129
    Caption = 'Seleccione las fechas para el reporte'
    TabOrder = 0
    object ReportDate1Lbl: TLabel
      Left = 8
      Top = 24
      Width = 137
      Height = 13
      Caption = 'Crear reporte desde la fecha:'
    end
    object ReportDate2Lbl: TLabel
      Left = 8
      Top = 72
      Width = 70
      Height = 13
      Caption = 'hasta la fecha:'
    end
    object DatePicker1: THMDatePicker
      Left = 8
      Top = 40
      Width = 186
      Height = 21
      Date = 38483.642325115740000000
    end
    object DatePicker2: THMDatePicker
      Left = 8
      Top = 88
      Width = 186
      Height = 21
      Date = 38483.642325300930000000
    end
  end
  object OkBtn: TButton
    Left = 232
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = OkBtnClick
  end
  object CancelBtn: TButton
    Left = 232
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object DBGrid: TDBGrid
    Left = 328
    Top = 296
    Width = 320
    Height = 120
    DataSource = DataSource
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object DBGrid2: TDBGrid
    Left = 336
    Top = 304
    Width = 320
    Height = 120
    DataSource = DataSource2
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Visible = False
  end
  object CheckBox1: TCheckBox
    Left = 8
    Top = 168
    Width = 209
    Height = 17
    Caption = 'Imprimir tiempo de uso'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 5
    OnClick = CheckBox1Click
  end
  object CheckBox2: TCheckBox
    Left = 8
    Top = 192
    Width = 209
    Height = 17
    Caption = 'Imprimir otros'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 6
    OnClick = CheckBox1Click
  end
  object CheckBox3: TCheckBox
    Left = 8
    Top = 144
    Width = 217
    Height = 17
    Caption = 'Imprimir detalles'
    TabOrder = 7
    OnClick = CheckBox3Click
  end
  object DataSet: TDbf
    IndexDefs = <>
    StoreDefs = True
    TableLevel = 4
    UseFloatFields = True
    FieldDefs = <
      item
        Name = 'Fecha'
        DataType = ftDateTime
      end
      item
        Name = 'TiempoUso'
        DataType = ftInteger
      end
      item
        Name = 'MontoCobrado'
        DataType = ftFloat
      end>
    Filtered = True
    OnCalcFields = DataSetCalcFields
    OnFilterRecord = DataSetFilterRecord
    Left = 264
    Top = 72
    object DataSetFecha: TDateField
      FieldName = 'Fecha'
    end
    object DataSetTiempoUso: TIntegerField
      FieldName = 'TiempoUso'
    end
    object DataSetMontoCobrado: TFloatField
      FieldName = 'MontoCobrado'
      currency = True
    end
    object DataSetTiempoUsoStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'TiempoUsoStr'
      Size = 10
      Calculated = True
    end
    object DataSetHoraStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'HoraStr'
      Size = 16
      Calculated = True
    end
    object DataSetFechaStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'FechaStr'
      Size = 16
      Calculated = True
    end
  end
  object DataSource: TDataSource
    DataSet = DataSet
    Left = 232
    Top = 72
  end
  object DataSource2: TDataSource
    DataSet = DataSet2
    Left = 232
    Top = 112
  end
  object DataSet2: TDbf
    IndexDefs = <>
    OpenMode = omAutoCreate
    StoreDefs = True
    TableName = 'registroventas.dbf'
    TableLevel = 3
    UseFloatFields = True
    FieldDefs = <
      item
        Name = 'FECHA'
        DataType = ftDate
      end
      item
        Name = 'CANTIDAD'
        DataType = ftSmallint
      end
      item
        Name = 'DESCRIPCIO'
        DataType = ftString
        Size = 128
      end
      item
        Name = 'PRECIO'
        DataType = ftFloat
      end>
    Filtered = True
    OnCalcFields = DataSet2CalcFields
    OnFilterRecord = DataSet2FilterRecord
    Left = 264
    Top = 112
    object DataSet2FECHA: TDateField
      DisplayLabel = 'Fecha'
      FieldName = 'FECHA'
    end
    object DataSet2CANTIDAD: TSmallintField
      DisplayLabel = 'Cantidad'
      FieldName = 'CANTIDAD'
    end
    object DataSet2DESCRIPCIO: TStringField
      DisplayLabel = 'Descripcion'
      FieldName = 'DESCRIPCIO'
      Size = 128
    end
    object DataSet2PRECIO: TFloatField
      DisplayLabel = 'Precio'
      FieldName = 'PRECIO'
      currency = True
    end
    object DataSet2Total: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      currency = True
      Calculated = True
    end
  end
end
