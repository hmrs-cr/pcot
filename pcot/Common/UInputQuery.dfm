object InputQueryFrm: TInputQueryFrm
  Left = 362
  Top = 234
  BorderStyle = bsDialog
  Caption = '*'
  ClientHeight = 89
  ClientWidth = 261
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
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 233
    Height = 13
    AutoSize = False
    Caption = '*'
    FocusControl = Edit1
    Transparent = True
  end
  object Edit1: TEdit
    Tag = -666
    Left = 16
    Top = 24
    Width = 233
    Height = 21
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 176
    Top = 56
    Width = 75
    Height = 25
    Cancel = True
    Caption = '*'
    ModalResult = 2
    TabOrder = 1
  end
  object OkBtn: TButton
    Left = 96
    Top = 56
    Width = 75
    Height = 25
    Caption = '*'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
end
