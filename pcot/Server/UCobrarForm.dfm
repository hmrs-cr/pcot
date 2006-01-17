object CobrarForm: TCobrarForm
  Left = 315
  Top = 149
  ActiveControl = PagaConEdit
  BorderStyle = bsDialog
  Caption = 'Cobrar a %s'
  ClientHeight = 310
  ClientWidth = 330
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnKeyUp = FormKeyUp
  PixelsPerInch = 96
  TextHeight = 13
  object OkBtn: TButton
    Left = 160
    Top = 272
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 2
    OnClick = OkBtnClick
  end
  object CancelBtn: TButton
    Left = 248
    Top = 272
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
  object CobrarGroupBox: TNewGroupBox
    Left = 8
    Top = 12
    Width = 313
    Height = 245
    Caption = 'Cobrar'
    TabOrder = 0
    object TaxPerHourLbl: TLabel
      Left = 8
      Top = 24
      Width = 88
      Height = 13
      Caption = 'Costo por hora:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object MontoHoraLbl: TLabel
      Tag = -666
      Left = 120
      Top = 24
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object UsageLbl: TLabel
      Left = 8
      Top = 52
      Width = 92
      Height = 13
      Caption = 'Tiempo de uso: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TiempoUsoLbl: TLabel
      Tag = -666
      Left = 120
      Top = 52
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TotalToPayLbl: TLabel
      Left = 8
      Top = 152
      Width = 81
      Height = 13
      Caption = 'Total a pagar:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl: TLabel
      Tag = -666
      Left = 152
      Top = 152
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PayWith: TLabel
      Left = 8
      Top = 184
      Width = 63
      Height = 13
      Caption = 'Paga  con:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl2: TLabel
      Tag = -666
      Left = 152
      Top = 184
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ChangeLbl: TLabel
      Left = 8
      Top = 220
      Width = 46
      Height = 13
      Caption = 'Cambio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CambioLbl: TLabel
      Tag = -666
      Left = 120
      Top = 220
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 8
      Top = 84
      Width = 124
      Height = 13
      Caption = 'Monto por uso de PC:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl3: TLabel
      Tag = -666
      Left = 152
      Top = 84
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 8
      Top = 116
      Width = 100
      Height = 13
      Caption = 'Monto por extras:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl4: TLabel
      Tag = -666
      Left = 152
      Top = 116
      Width = 6
      Height = 13
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TotalPagarEdit: TEdit
      Tag = -666
      Left = 168
      Top = 152
      Width = 121
      Height = 21
      TabOrder = 2
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object PagaConEdit: TEdit
      Tag = -666
      Left = 168
      Top = 184
      Width = 121
      Height = 21
      TabOrder = 3
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object MontoPCEdt: TEdit
      Tag = -666
      Left = 168
      Top = 84
      Width = 121
      Height = 21
      TabOrder = 0
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object MontoExtrasEdt: TEdit
      Tag = -666
      Left = 168
      Top = 116
      Width = 121
      Height = 21
      TabOrder = 1
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object TarifasCombo: TComboBox
      Left = 120
      Top = 24
      Width = 177
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
      OnChange = TarifasComboChange
    end
  end
  object StopWithoutCash: TButton
    Left = 40
    Top = 272
    Width = 107
    Height = 25
    Caption = 'Detener sin cobrar'
    Enabled = False
    ModalResult = 6
    TabOrder = 1
  end
end
