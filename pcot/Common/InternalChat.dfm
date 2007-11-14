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
  Icon.Data = {
    0000010001001010000001002000680400001600000028000000100000002000
    0000010020000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000907A670A98856C119E997402000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    00000000000000000000000000009783652EB6A4819BC6B89559AEA48A0D0000
    0000000000000000000000000000000000000000000000000000000000000000
    00000000000000000000998982009B8B6A0CC1B28D96EDDAB0EDD8CDAB8BC7B7
    9818C0AC8B10B3967408B38C6D01000000000000000000000000000000000000
    00000000000090887501A6998121C0B39665DACFAEC2F8E9BEFFF9ECC2FEE3D4
    AFE3DBC49DC9D6B68C94D1A97C44B891620EA084600000000000000000000000
    000000000000BEB29234D6BC94BCE6D0A6F3F6E6BBFFFBF0C5FFFCF5CBFFFCF2
    C7FFF9E8BBFFF4DAAAFEECC392E1D7A4778DBE964E120000000000000000ABA1
    4A00C5A0792FE9C190CFF5D6A4FEF7E0B0FFF9EABDFFFBF3C9FFFDF9D2FFFCF4
    CBFFFAECC0FFF8E2B4FFF7D9A7FFF3C791FAD8A26AA3B77B421300000000BE92
    590DE1B48193F4CF9CFBF6D8A6FFF7DFAFFFF9E8BBFFFBEFC4FFFCF2C8FFFBEF
    C4FFF9E8BBFFF7DFB0FFF6D6A4FFF4D09BFFEEBB82F3D0925772A5512306C393
    5C30E9BB87CEF6D6ABFFF5D6A4FFF7DCABFFF8E3B4FFF9E8BBFFFAEABDFFF8E7
    BAFFF8E2B3FFF6DBAAFFF5D39FFFF3CB96FFF1C28AFFE0A165BDB671331FD196
    6255ECBE8CE9F7DAB6FFF4D19DFFF5D5A3FFF7DBAAFFF7DEAFFFF7E0B0FFF7DE
    AEFFF6DAA8FFF5D4A1FFF3CD98FFF2C68FFFF0BF86FFE5A66AE5C377374FCE9A
    6446ECC191E0F7DCBAFFF3CE9BFFF4CF9AFFF5D4A1FFF5D6A4FFF5D7A5FFF5D6
    A2FFF5D29EFFF3CD98FFF2C790FFF1C188FFEFBA80FFE5A366E8C5763254CD97
    5B1EEDC79CB9F8DBBAFEF5D2A7FFF2C892FFF3CC97FFF3CE99FFF3CE9AFFF3CD
    97FFF2CA94FFF2C68FFFF0C088FFEFBB81FFEEB67AFFE4A267D1BE6A2D32A76D
    1D02E4BE9C62F7D9BBF0F6D7B2FFF1C692FFF1C48DFFF1C48DFFF2C58EFFF1C3
    8CFFF1C189FFF0BE85FFEEB97EFFEDB378FFEEB47AF9DF975C8C943F130B0000
    0000B1826210EACE9D95F6CEA6FFF2C99BFFF3CEA2FFF1C28DFFF0BD84FFEFBC
    82FFEEB980FFEEB77CFFECB275FFEFB67CFFE8A168C9BE723329000000000000
    000000000000CEA9640FDFB58A7EF4D4B4DCF5D5B3F9F5D2ACFFF2C89AFFEFBB
    84FFEFB982FFEEB67DFEEDB17AEEE29F63B5C6753A285D2C0401000000000000
    00000000000000000000B57A4205C6946334E5BB9484EAC19AB1EABF97C5E9B0
    7FCBE6AA74BEE4A46CA1D28D4E59B26B23129365000000000000000000000000
    00000000000000000000000000000000000098661B06B8773B17C9854E23D081
    5327C377391FB35E1E0FAC620A0100000000000000000000000000000000FFFF
    0000FFFF0000FFFF0000FDFF0000F83F0000F00F0000E0070000C0030000C003
    0000C0030000E0030000E0070000E0070000FC3F0000FFFF0000FFFF0000}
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
    Height = 202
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
    Height = 202
    Align = alRight
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 1
    DesignSize = (
      113
      202)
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
    Top = 202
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
