object EnviarMsgForm: TEnviarMsgForm
  Left = 301
  Top = 141
  BorderStyle = bsDialog
  Caption = 'Enviar mensaje a %s'
  ClientHeight = 217
  ClientWidth = 313
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object SendMessageLbl: TLabel
    Left = 8
    Top = 8
    Width = 176
    Height = 13
    Caption = 'Escriba el mensaje que desea enviar:'
  end
  object Memo1: TMemo
    Tag = -666
    Left = 8
    Top = 32
    Width = 297
    Height = 137
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
  end
  object OkBtn: TButton
    Left = 144
    Top = 184
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelBtn: TButton
    Left = 232
    Top = 184
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
end
