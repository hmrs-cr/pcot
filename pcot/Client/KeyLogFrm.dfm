object KeyLogForm: TKeyLogForm
  Left = 138
  Top = 57
  Width = 819
  Height = 574
  Caption = 'Keylog'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Courier New'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 18
  object Memo1: TMemo
    Left = 0
    Top = 0
    Width = 811
    Height = 506
    Align = alClient
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 506
    Width = 811
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      811
      41)
    object Button1: TButton
      Left = 714
      Top = 8
      Width = 83
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Cerrar'
      ModalResult = 2
      TabOrder = 0
    end
  end
end
