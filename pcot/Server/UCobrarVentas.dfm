object CobrarVentasFrm: TCobrarVentasFrm
  Left = 169
  Top = 181
  BorderStyle = bsDialog
  Caption = 'Cobrar'
  ClientHeight = 210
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
  PixelsPerInch = 96
  TextHeight = 13
  object TaxPerHourLbl: TLabel
    Left = 8
    Top = 8
    Width = 38
    Height = 13
    Caption = 'Tarifa:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object PayWith: TLabel
    Left = 8
    Top = 97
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
    Left = 104
    Top = 97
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
    Left = 8
    Top = 52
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
    Left = 120
    Top = 52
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
  object ChangeLbl: TLabel
    Left = 8
    Top = 132
    Width = 46
    Height = 13
    Caption = 'Cambio:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object CambioLbl: TLabel
    Tag = -666
    Left = 120
    Top = 132
    Width = 9
    Height = 24
    Caption = '*'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Bevel1: TBevel
    Left = 8
    Top = 163
    Width = 297
    Height = 9
    Shape = bsTopLine
    Style = bsRaised
  end
  object TarifasCombo: TComboBox
    Left = 120
    Top = 8
    Width = 185
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = TarifasComboChange
  end
  object PagaConEdit: TEdit
    Tag = -666
    Left = 120
    Top = 96
    Width = 129
    Height = 21
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnChange = PagaConEditChange
    OnKeyPress = PagaConEditKeyPress
  end
  object Button1: TButton
    Left = 152
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 232
    Top = 176
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
end
