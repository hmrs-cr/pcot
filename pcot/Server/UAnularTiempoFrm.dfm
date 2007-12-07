object AnularTiempoFrm: TAnularTiempoFrm
  Left = 125
  Top = 139
  BorderStyle = bsDialog
  Caption = 'Anular tiempo de %s'
  ClientHeight = 202
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ComboBox1: TComboBox
    Left = 8
    Top = 26
    Width = 257
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBox1Change
  end
  object Memo: TMemo
    Left = 8
    Top = 104
    Width = 257
    Height = 89
    TabOrder = 1
  end
  object MemoRadioButton: TRadioButton
    Left = 8
    Top = 72
    Width = 257
    Height = 25
    Caption = 
      'Escriba el motivo de la cancelac'#243'n si este no se encuentra en la' +
      ' lista de arriba'
    TabOrder = 2
    WordWrap = True
    OnClick = MemoRadioButtonClick
  end
  object Button1: TButton
    Left = 288
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object Button2: TButton
    Left = 288
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object ListRadioButton: TRadioButton
    Left = 8
    Top = 8
    Width = 257
    Height = 17
    Caption = 'Seleccione de la lista el motivo de la cancelaci'#243'n:'
    Checked = True
    TabOrder = 5
    TabStop = True
    OnClick = ListRadioButtonClick
  end
  object ReadOnlyQuery: TZReadOnlyQuery
    Params = <>
    Left = 288
    Top = 72
  end
end
