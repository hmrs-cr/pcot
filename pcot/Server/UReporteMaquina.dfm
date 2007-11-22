object ReporteMaquinaFrm: TReporteMaquinaFrm
  Left = 324
  Top = 224
  BorderStyle = bsDialog
  Caption = 'Imprimir reporte por m'#225'quina'
  ClientHeight = 339
  ClientWidth = 315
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
    Top = 312
    Width = 68
    Height = 13
    Caption = 'Perfil de estilo:'
  end
  object ReportDatesGroupBox: TGroupBox
    Left = 8
    Top = 8
    Width = 217
    Height = 201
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
    object Label1: TLabel
      Left = 8
      Top = 152
      Width = 30
      Height = 13
      Caption = 'Tarifa:'
    end
    object DatePicker1: THMDatePicker
      Left = 24
      Top = 48
      Width = 153
      Height = 21
      Date = 38483.675700231480000000
    end
    object DatePicker2: THMDatePicker
      Left = 24
      Top = 112
      Width = 153
      Height = 21
      Date = 38483.675700231480000000
    end
    object TarifaComboBox: TComboBox
      Left = 24
      Top = 168
      Width = 153
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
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
  object DetailsChk: TCheckBox
    Left = 8
    Top = 232
    Width = 209
    Height = 17
    Caption = 'Incluir detalles'
    TabOrder = 3
    OnClick = DetailsChkClick
  end
  object MultyPageChk: TCheckBox
    Left = 8
    Top = 256
    Width = 217
    Height = 17
    Caption = 'Generar m'#250'ltiples p'#225'ginas'
    Enabled = False
    TabOrder = 4
    OnClick = MultyPageChkClick
  end
  object TableChk: TCheckBox
    Left = 8
    Top = 280
    Width = 217
    Height = 17
    Caption = 'Incluir tabla de resumen'
    Enabled = False
    TabOrder = 5
  end
  object RepProfileCombo: TComboBox
    Left = 112
    Top = 312
    Width = 113
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    Sorted = True
    TabOrder = 6
  end
end
