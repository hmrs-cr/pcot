object InternalChatForm: TInternalChatForm
  Left = 225
  Top = 140
  Width = 582
  Height = 270
  ActiveControl = MessageEdt
  Caption = '%s - Chat Interno'
  Color = clBtnFace
  Constraints.MinHeight = 270
  Constraints.MinWidth = 300
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefaultPosOnly
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object ChatTextEdt: TRichEdit
    Left = 0
    Top = 0
    Width = 461
    Height = 195
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    Lines.Strings = (
      '  ')
    ParentFont = False
    PopupMenu = PopupMenu1
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 461
    Top = 0
    Width = 113
    Height = 195
    Align = alRight
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 1
    DesignSize = (
      113
      195)
    object AddClientBtn: TButton
      Left = 8
      Top = 88
      Width = 97
      Height = 25
      Caption = '&Agregar cliente'
      Enabled = False
      TabOrder = 0
      Visible = False
      OnClick = AddClientBtnClick
    end
    object DelClientBtn: TButton
      Left = 8
      Top = 120
      Width = 97
      Height = 25
      Caption = '&Sacar cliente'
      Enabled = False
      TabOrder = 1
      Visible = False
      OnClick = DelClientBtnClick
    end
    object CloseBtn: TButton
      Left = 8
      Top = 169
      Width = 97
      Height = 25
      Anchors = [akLeft, akBottom]
      Cancel = True
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = CloseBtnClick
    end
    object ClearChatBtn: TButton
      Left = 8
      Top = 40
      Width = 97
      Height = 25
      Caption = '&Borrar chat'
      TabOrder = 3
      OnClick = ClearChatBtnClick
    end
    object SaveChatBtn: TButton
      Left = 8
      Top = 8
      Width = 97
      Height = 25
      Caption = '&Guardar chat'
      TabOrder = 4
      OnClick = SaveChatBtnClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 195
    Width = 574
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    FullRepaint = False
    ParentColor = True
    TabOrder = 2
    DesignSize = (
      574
      41)
    object Label1: TLabel
      Left = 8
      Top = 12
      Width = 43
      Height = 13
      Caption = '&Mensaje:'
      FocusControl = MessageEdt
    end
    object MessageEdt: TEdit
      Left = 55
      Top = 12
      Width = 349
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
    end
    object EnviarBtn: TButton
      Left = 407
      Top = 12
      Width = 57
      Height = 21
      Anchors = [akTop, akRight]
      Caption = '&Enviar'
      Default = True
      TabOrder = 1
      OnClick = EnviarBtnClick
    end
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'rtf'
    Filter = 'Texto enriquecido (*.rtf)|*.rtf|Todos los archivos (*.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 424
    Top = 8
  end
  object PopupMenu1: TPopupMenu
    Left = 392
    Top = 8
    object Copiar1: TMenuItem
      Caption = 'Copiar'
      ShortCut = 16451
      OnClick = Copiar1Click
    end
  end
end
