object EditMonedaFrm: TEditMonedaFrm
  Left = 359
  Top = 209
  BorderStyle = bsDialog
  Caption = 'Editar tipo de moneda'
  ClientHeight = 123
  ClientWidth = 319
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 107
    Height = 13
    Caption = '&Nombre de la moneda:'
    FocusControl = NombreMonedaEdt
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 98
    Height = 13
    Caption = '&S'#237'mbolo de moneda:'
  end
  object NombreMonedaEdt: TEdit
    Left = 136
    Top = 16
    Width = 169
    Height = 21
    TabOrder = 0
  end
  object OkBtn: TButton
    Left = 152
    Top = 89
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelBtn: TButton
    Left = 238
    Top = 89
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object SimboloMonedaEdt: TComboBox
    Left = 136
    Top = 48
    Width = 145
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    Items.Strings = (
      #162
      '$'
      #8364)
  end
end
