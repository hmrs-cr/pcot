object ChangePasWordFrm: TChangePasWordFrm
  Left = 200
  Top = 157
  BorderStyle = bsDialog
  Caption = 'Cambiar contrase'#241'a para %s'
  ClientHeight = 156
  ClientWidth = 327
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 8
    Top = 16
    Width = 89
    Height = 13
    Caption = '&Contrase'#241'a actual:'
    FocusControl = ClaveActualEdit
  end
  object Label4: TLabel
    Left = 8
    Top = 48
    Width = 91
    Height = 13
    Caption = '&Nueva contrase'#241'a:'
    FocusControl = NuevaClaveEdit
  end
  object Label5: TLabel
    Left = 8
    Top = 80
    Width = 136
    Height = 13
    Caption = 'C&onfirmar nueva contrase'#241'a:'
    FocusControl = ConfirNuevaClaveEdit
  end
  object ConfirNuevaClaveEdit: TEdit
    Left = 160
    Top = 76
    Width = 161
    Height = 21
    PasswordChar = '*'
    TabOrder = 0
  end
  object NuevaClaveEdit: TEdit
    Left = 160
    Top = 48
    Width = 161
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
  end
  object ClaveActualEdit: TEdit
    Left = 160
    Top = 16
    Width = 161
    Height = 21
    PasswordChar = '*'
    TabOrder = 2
  end
  object AceptarBtn: TButton
    Left = 164
    Top = 120
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object CancelarBtn: TButton
    Left = 248
    Top = 120
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
end
