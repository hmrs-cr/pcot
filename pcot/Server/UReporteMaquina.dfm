object ReporteMaquinaFrm: TReporteMaquinaFrm
  Left = 324
  Top = 224
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte por maquina'
  ClientHeight = 306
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
  object Label4: TLabel
    Left = 8
    Top = 272
    Width = 68
    Height = 13
    Caption = 'Perfil de estilo:'
  end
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
      Date = 38483.653964120370000000
    end
    object DatePicker2: THMDatePicker
      Left = 8
      Top = 112
      Width = 100
      Height = 21
      Date = 38483.653964120370000000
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
  object DetailsChk: TCheckBox
    Left = 8
    Top = 192
    Width = 209
    Height = 17
    Caption = 'Incluir detalles'
    TabOrder = 3
    OnClick = DetailsChkClick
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
      Date = 39331.653964120370000000
      TabOrder = 0
    end
  end
  object MultyPageChk: TCheckBox
    Left = 8
    Top = 216
    Width = 217
    Height = 17
    Caption = 'Generar multiples p'#225'ginas'
    Enabled = False
    TabOrder = 5
    OnClick = MultyPageChkClick
  end
  object TableChk: TCheckBox
    Left = 8
    Top = 240
    Width = 217
    Height = 17
    Caption = 'Incluir tabla de resumen'
    Enabled = False
    TabOrder = 6
  end
  object RepProfileCombo: TComboBox
    Left = 112
    Top = 272
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    Sorted = True
    TabOrder = 7
  end
end
