object SelectDateRangeFrm: TSelectDateRangeFrm
  Left = 192
  Top = 234
  BorderStyle = bsDialog
  Caption = 'Seleccionar rango de fecha'
  ClientHeight = 255
  ClientWidth = 318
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
  object Label5: TLabel
    Left = 8
    Top = 225
    Width = 68
    Height = 13
    Caption = 'Perfil de estilo:'
  end
  object Label6: TLabel
    Left = 8
    Top = 176
    Width = 30
    Height = 13
    Caption = 'Tarifa:'
  end
  object Bevel1: TBevel
    Left = 8
    Top = 208
    Width = 209
    Height = 17
    Shape = bsTopLine
  end
  object ReportDatesGroupBox: TGroupBox
    Left = 8
    Top = 8
    Width = 209
    Height = 161
    Caption = 'Seleccione las fechas para el reporte'
    TabOrder = 0
    object ReportDate1Lbl: TLabel
      Left = 16
      Top = 32
      Width = 137
      Height = 13
      Caption = 'Crear reporte desde la fecha:'
    end
    object ReportDate2Lbl: TLabel
      Left = 16
      Top = 96
      Width = 70
      Height = 13
      Caption = 'hasta la fecha:'
    end
    object DatePicker1: THMDatePicker
      Left = 16
      Top = 48
      Width = 161
      Height = 21
      Date = 38483.681082349540000000
    end
    object DatePicker2: THMDatePicker
      Left = 16
      Top = 112
      Width = 161
      Height = 21
      Date = 38483.681082349540000000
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
  object ReportMonthsComboBox: TGroupBox
    Left = 8
    Top = 8
    Width = 209
    Height = 161
    Caption = 'Seleccione los meses para el reporte'
    TabOrder = 3
    object Label1: TLabel
      Left = 16
      Top = 32
      Width = 144
      Height = 13
      Caption = 'Crear reporte desde el mes de:'
    end
    object Label2: TLabel
      Left = 16
      Top = 88
      Width = 118
      Height = 13
      Caption = 'hasta la fecha el mes de:'
    end
    object MesComboBox1: TComboBox
      Left = 17
      Top = 49
      Width = 88
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object AnoComboBox1: TComboBox
      Left = 113
      Top = 49
      Width = 64
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object MesComboBox2: TComboBox
      Left = 17
      Top = 105
      Width = 88
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object AnoComboBox2: TComboBox
      Left = 113
      Top = 105
      Width = 64
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
  end
  object ReportYearsComboBox: TGroupBox
    Left = 8
    Top = 8
    Width = 209
    Height = 161
    Caption = 'Seleccione lo a'#241'os para el reporte'
    TabOrder = 4
    object Label3: TLabel
      Left = 16
      Top = 40
      Width = 128
      Height = 13
      Caption = 'Crear reporte desde el a'#241'o:'
    end
    object Label4: TLabel
      Left = 16
      Top = 80
      Width = 61
      Height = 13
      Caption = 'hasta el a'#241'o:'
    end
    object Ano21ComboBox: TComboBox
      Left = 104
      Top = 57
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object Ano22ComboBox: TComboBox
      Left = 104
      Top = 97
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Setiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
  end
  object RepProfileCombo: TComboBox
    Left = 96
    Top = 225
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    Sorted = True
    TabOrder = 5
  end
  object TarifaComboBox: TComboBox
    Left = 72
    Top = 176
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 6
  end
end
