object KeyLogForm: TKeyLogForm
  Left = 107
  Top = 44
  Width = 889
  Height = 643
  Caption = 'Keylog'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Courier New'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 18
  object Memo1: TMemo
    Left = 0
    Top = 0
    Width = 881
    Height = 575
    Align = alClient
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 575
    Width = 881
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      881
      41)
    object Button1: TButton
      Left = 784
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
