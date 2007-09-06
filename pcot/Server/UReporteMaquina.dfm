object ReporteMaquinaFrm: TReporteMaquinaFrm
  Left = 267
  Top = 230
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte por maquina'
  ClientHeight = 186
  ClientWidth = 316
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
      Date = 38483.675206875000000000
    end
    object DatePicker2: THMDatePicker
      Left = 8
      Top = 88
      Width = 186
      Height = 21
      Date = 38483.675206875000000000
    end
  end
  object OkBtn: TButton
    Left = 232
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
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
  object CheckBox3: TCheckBox
    Left = 8
    Top = 144
    Width = 217
    Height = 17
    Caption = 'Incluir detalles'
    TabOrder = 3
  end
end
