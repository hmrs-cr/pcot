object LimitFrm: TLimitFrm
  Left = 195
  Top = 139
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 125
  ClientWidth = 237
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
  object NoLimitRadio: TRadioButton
    Left = 0
    Top = 0
    Width = 113
    Height = 17
    Checked = True
    TabOrder = 0
    TabStop = True
    OnClick = LimitRadioClick
  end
  object LimitRadio: TRadioButton
    Left = 0
    Top = 32
    Width = 113
    Height = 17
    TabOrder = 1
    OnClick = LimitRadioClick
  end
  object HorasCombo: TComboBox
    Left = 24
    Top = 56
    Width = 89
    Height = 21
    Style = csDropDownList
    Enabled = False
    ItemHeight = 13
    ItemIndex = 1
    TabOrder = 2
    Text = '1'
    Items.Strings = (
      '0'
      '1'
      '2'
      '3'
      '4'
      '5'
      '6'
      '7'
      '8'
      '9')
  end
  object MinutosCombo: TComboBox
    Left = 120
    Top = 56
    Width = 81
    Height = 21
    Style = csDropDownList
    Enabled = False
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 3
    Text = '0'
    Items.Strings = (
      '0'
      '5'
      '10'
      '15'
      '20'
      '30'
      '40'
      '45'
      '50')
  end
  object OKBtn: TButton
    Left = 80
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 4
  end
  object CancelBtn: TButton
    Left = 160
    Top = 96
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 5
  end
end
