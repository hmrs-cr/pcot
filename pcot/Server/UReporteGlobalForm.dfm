object ReporteGlobalForm: TReporteGlobalForm
  Left = 257
  Top = 159
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte global'
  ClientHeight = 221
  ClientWidth = 408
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
      Date = 38483.548765185190000000
    end
    object DatePicker2: THMDatePicker
      Left = 8
      Top = 88
      Width = 186
      Height = 21
      Date = 38483.548765185190000000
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
    Left = 376
    Top = 360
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
  object CheckBox4: TCheckBox
    Left = 232
    Top = 144
    Width = 97
    Height = 17
    Caption = 'CheckBox4'
    TabOrder = 8
  end
  object DataSource: TDataSource
    DataSet = qryTiempos
    Left = 232
    Top = 72
  end
  object DataSource2: TDataSource
    DataSet = qryVentas
    Left = 232
    Top = 112
  end
  object qryTiempos: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryTiemposCalcFields
    Params = <>
    Left = 272
    Top = 72
    object qryTiemposMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryTiemposFactId: TIntegerField
      FieldName = 'FactId'
    end
    object qryTiemposFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryTiemposHora: TTimeField
      FieldName = 'Hora'
    end
    object qryTiemposTiempoUso: TIntegerField
      FieldName = 'TiempoUso'
    end
    object qryTiemposMontoCobrado: TFloatField
      FieldName = 'MontoCobrado'
    end
    object qryTiemposTiempoUsoStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'TiempoUsoStr'
      Size = 32
      Calculated = True
    end
    object qryTiemposFechaStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'FechaStr'
      Size = 32
      Calculated = True
    end
    object qryTiemposHoraStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'HoraStr'
      Size = 32
      Calculated = True
    end
  end
  object qryVentas: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryVentasCalcFields
    Params = <>
    Left = 272
    Top = 112
    object qryVentasMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryVentasFactId: TIntegerField
      FieldName = 'FactId'
    end
    object qryVentasFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryVentasHora: TTimeField
      FieldName = 'Hora'
    end
    object qryVentasCantidad: TIntegerField
      FieldName = 'Cantidad'
    end
    object qryVentasDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryVentasPrecio: TFloatField
      FieldName = 'Precio'
    end
    object qryVentasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      Calculated = True
    end
  end
end
