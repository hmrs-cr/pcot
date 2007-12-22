object SysInfoFrm: TSysInfoFrm
  Left = 238
  Top = 95
  Width = 740
  Height = 566
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Informaci'#243'n de sistema'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 644
    Top = 0
    Width = 88
    Height = 539
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 0
    object Button1: TButton
      Left = 8
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Guardar'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 8
      Top = 40
      Width = 75
      Height = 25
      Caption = 'Imprimir'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 8
      Top = 72
      Width = 75
      Height = 25
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = Button3Click
    end
  end
  object RichEdit: TRichEdit
    Left = 0
    Top = 0
    Width = 644
    Height = 539
    Align = alClient
    Lines.Strings = (
      'RichEdit')
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 1
    WordWrap = False
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'rtf'
    Filter = 'Texto enriquecido (*.rtf)|*.rtf|Todos los archivos (*.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 668
    Top = 112
  end
end
