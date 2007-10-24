object SendFileFrm: TSendFileFrm
  Left = 155
  Top = 160
  BorderStyle = bsDialog
  Caption = 'Enviar archivo a %s'
  ClientHeight = 330
  ClientWidth = 498
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 481
    Height = 65
    Caption = 'Seleccionde el archivo que desea enviar'
    TabOrder = 0
    object FileNameCombo: TComboBox
      Left = 8
      Top = 24
      Width = 377
      Height = 21
      ItemHeight = 13
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object Button1: TButton
      Left = 392
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Examinar...'
      TabOrder = 1
      OnClick = Button1Click
    end
  end
  object SaveLocationRadioGrp: TRadioGroup
    Left = 8
    Top = 80
    Width = 481
    Height = 129
    Caption = 'Seleccione la carpeta donde se guardar'#225' el archivo enviado'
    Columns = 2
    ItemIndex = 0
    Items.Strings = (
      'Carpeta temporal'
      'Mis documentos'
      'Documentos compartidos'
      'Ra'#237'z de unidad de disco:')
    TabOrder = 1
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 216
    Width = 481
    Height = 73
    Caption = 'Opciones'
    TabOrder = 2
    object ExecFileChk: TCheckBox
      Left = 8
      Top = 24
      Width = 217
      Height = 17
      Caption = 'Ejecutar el archivo al ser enviado'
      TabOrder = 0
    end
  end
  object Button2: TButton
    Left = 325
    Top = 296
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object Button3: TButton
    Left = 413
    Top = 296
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object RootHDCombo: TComboBox
    Left = 408
    Top = 170
    Width = 65
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 5
    Text = 'A:\'
    Items.Strings = (
      'A:\'
      'B:\'
      'C:\'
      'D:\'
      'E:\'
      'F:\'
      'G:\'
      'H:\'
      'I:\'
      'J:\'
      'K:\'
      'L:\'
      'M:\'
      'N:\'
      'O:\'
      'P:\'
      'Q:\'
      'R:\'
      'S:\'
      'T:\'
      'U:\'
      'V:\'
      'W:\'
      'X:\'
      'Y:\'
      'Z:\')
  end
  object OpenDialog: TOpenDialog
    Filter = '|*.*'
    Left = 8
    Top = 296
  end
end
