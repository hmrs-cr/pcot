object ReporteMaquinaFrm: TReporteMaquinaFrm
  Left = 324
  Top = 224
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte por maquina'
  ClientHeight = 213
  ClientWidth = 325
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object ReportDatesGroupBox: TGroupBox
    Left = 8
    Top = 8
    Width = 225
    Height = 177
    Caption = 'Seleccione las fechas para el reporte'
    TabOrder = 0
    object ReportDate1Lbl: TLabel
      Left = 8
      Top = 32
      Width = 137
      Height = 13
      Caption = 'Crear reporte desde la fecha:'
    end
    object ReportDate2Lbl: TLabel
      Left = 8
      Top = 96
      Width = 70
      Height = 13
      Caption = 'hasta la fecha:'
    end
    object DatePicker1: THMDatePicker
      Left = 8
      Top = 48
      Width = 100
      Height = 21
      Date = 38483.628957418980000000
    end
    object DatePicker2: THMDatePicker
      Left = 8
      Top = 112
      Width = 100
      Height = 21
      Date = 38483.628957418980000000
    end
    object TimePicker1: TDateTimePicker
      Left = 115
      Top = 48
      Width = 100
      Height = 21
      Date = 39331.646130451390000000
      Time = 39331.646130451390000000
      Kind = dtkTime
      TabOrder = 2
    end
    object TimePicker2: TDateTimePicker
      Left = 115
      Top = 112
      Width = 100
      Height = 21
      Date = 39331.646130451390000000
      Time = 39331.646130451390000000
      Kind = dtkTime
      TabOrder = 3
    end
  end
  object OkBtn: TButton
    Left = 240
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = OkBtnClick
  end
  object CancelBtn: TButton
    Left = 240
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object CheckBox3: TCheckBox
    Left = 8
    Top = 192
    Width = 209
    Height = 17
    Caption = 'Incluir detalles'
    TabOrder = 3
  end
  object ReportDateGroupBox: TGroupBox
    Left = 8
    Top = 8
    Width = 225
    Height = 177
    Caption = 'Seleccione la fecha para el reporte'
    TabOrder = 4
    object Calendar1: TMonthCalendar
      Left = 2
      Top = 15
      Width = 221
      Height = 160
      Align = alClient
      Date = 39331.628957418980000000
      TabOrder = 0
    end
  end
end
