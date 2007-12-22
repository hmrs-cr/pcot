object LogginForm: TLogginForm
  Left = 187
  Top = 211
  BorderStyle = bsDialog
  Caption = 'Incio de sesi'#243'n'
  ClientHeight = 131
  ClientWidth = 397
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnHide = FormHide
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Image1: TImage
    Left = 16
    Top = 16
    Width = 48
    Height = 48
    Transparent = True
  end
  object Label1: TLabel
    Left = 72
    Top = 16
    Width = 95
    Height = 13
    Caption = '&Nombre de usuario: '
    FocusControl = UserNameEdt
  end
  object Label2: TLabel
    Left = 72
    Top = 56
    Width = 57
    Height = 13
    Caption = '&Contrase'#241'a:'
    FocusControl = PasswordEdt
  end
  object UserNameEdt: TEdit
    Left = 184
    Top = 16
    Width = 201
    Height = 21
    TabOrder = 0
  end
  object PasswordEdt: TEdit
    Left = 184
    Top = 56
    Width = 201
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
  end
  object AceptarBtn: TButton
    Left = 224
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object CancelarBtn: TButton
    Left = 312
    Top = 96
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
end
