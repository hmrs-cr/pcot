object CobrarForm: TCobrarForm
  Left = 303
  Top = 103
  ActiveControl = PagaConEdit
  BorderStyle = bsDialog
  Caption = 'Cobrar a %s'
  ClientHeight = 544
  ClientWidth = 448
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
  DesignSize = (
    448
    544)
  PixelsPerInch = 96
  TextHeight = 13
  object OkBtn: TButton
    Left = 347
    Top = 13
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 2
    OnClick = OkBtnClick
  end
  object CancelBtn: TButton
    Left = 347
    Top = 45
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
  object CobrarGroupBox: TGroupBox
    Left = 6
    Top = 8
    Width = 321
    Height = 369
    Caption = 'Cobrar'
    TabOrder = 0
    object TaxPerHourLbl: TLabel
      Left = 16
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
    object PayWith: TLabel
      Left = 16
      Top = 233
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
      Left = 160
      Top = 233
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
      Left = 16
      Top = 332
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
      Left = 144
      Top = 332
      Width = 9
      Height = 24
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 16
      Top = 140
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
      Left = 160
      Top = 140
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
      Left = 16
      Top = 201
      Width = 104
      Height = 13
      Caption = 'Monto por ventas:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl4: TLabel
      Tag = -666
      Left = 160
      Top = 201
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
    object TotalToPayLbl: TLabel
      Left = 16
      Top = 284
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
    object TotalPagarLbl: TLabel
      Tag = -666
      Left = 144
      Top = 284
      Width = 14
      Height = 37
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -32
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TiempoUsoLbl: TLabel
      Tag = -666
      Left = 168
      Top = 100
      Width = 9
      Height = 24
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object UsageLbl: TLabel
      Left = 16
      Top = 100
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
    object Bevel1: TBevel
      Left = 8
      Top = 267
      Width = 305
      Height = 9
      Shape = bsTopLine
      Style = bsRaised
    end
    object MontoHoraLbl: TLabel
      Tag = -666
      Left = 152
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
    object Label2: TLabel
      Left = 16
      Top = 169
      Width = 132
      Height = 13
      Caption = 'Monto por impresiones:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CurrencyStrLbl5: TLabel
      Tag = -666
      Left = 160
      Top = 169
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
    object Label4: TLabel
      Left = 16
      Top = 56
      Width = 100
      Height = 13
      Caption = 'Moneda de pago:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel2: TBevel
      Left = 8
      Top = 87
      Width = 305
      Height = 9
      Shape = bsTopLine
      Style = bsRaised
    end
    object PagaConEdit: TEdit
      Tag = -666
      Left = 176
      Top = 232
      Width = 129
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object MontoPCEdt: TEdit
      Tag = -666
      Left = 176
      Top = 137
      Width = 129
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object MontoExtrasEdt: TEdit
      Tag = -666
      Left = 176
      Top = 201
      Width = 129
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object TarifasCombo: TComboBox
      Left = 128
      Top = 24
      Width = 169
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      OnChange = TarifasComboChange
    end
    object MontoPrintsEdt: TEdit
      Tag = -666
      Left = 176
      Top = 169
      Width = 129
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      OnChange = CalcularCambio
      OnKeyPress = TotalPagarEditKeyPress
    end
    object MonedaCombo: TComboBox
      Left = 128
      Top = 56
      Width = 169
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 5
      OnChange = MonedaComboChange
    end
  end
  object StopWithoutCash: TButton
    Left = 335
    Top = 506
    Width = 105
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Detener sin cobrar'
    Enabled = False
    ModalResult = 6
    TabOrder = 1
  end
  object ActionRadioGroup: TRadioGroup
    Left = 8
    Top = 387
    Width = 321
    Height = 145
    Caption = 'Acci'#243'n a tomar'
    ItemIndex = 0
    Items.Strings = (
      'Bloquear pantalla y apagar monitor'
      'Solo bloquear pantalla'
      'Reiniciar equipo'
      'Suspender equipo'
      'Apagar equipo')
    TabOrder = 4
  end
end
