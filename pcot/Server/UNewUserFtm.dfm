object NewUserFrm: TNewUserFrm
  Left = 223
  Top = 114
  BorderStyle = bsDialog
  Caption = 'Nuevo usuario'
  ClientHeight = 153
  ClientWidth = 330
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
  object Label4: TLabel
    Left = 8
    Top = 56
    Width = 57
    Height = 13
    Caption = '&Contrase'#241'a:'
    FocusControl = NuevaClaveEdit
  end
  object Label5: TLabel
    Left = 8
    Top = 88
    Width = 133
    Height = 13
    Caption = 'C&onfirme nueva contrase'#241'a:'
    FocusControl = ConfirNuevaClaveEdit
  end
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 92
    Height = 13
    Caption = '&Nombre de usuario:'
    FocusControl = UserNameEdt
  end
  object NuevaClaveEdit: TEdit
    Left = 160
    Top = 56
    Width = 161
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
  end
  object ConfirNuevaClaveEdit: TEdit
    Left = 160
    Top = 84
    Width = 161
    Height = 21
    PasswordChar = '*'
    TabOrder = 2
  end
  object UserNameEdt: TEdit
    Left = 160
    Top = 16
    Width = 161
    Height = 21
    TabOrder = 0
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
