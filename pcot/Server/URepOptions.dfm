object RepOptionsFrm: TRepOptionsFrm
  Left = 104
  Top = 114
  BorderStyle = bsDialog
  Caption = 'Opciones de reportes'
  ClientHeight = 476
  ClientWidth = 428
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object OkBtn: TButton
    Left = 344
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 344
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 321
    Height = 161
    Caption = 'Al generar reportes hacer lo siguiente:'
    TabOrder = 2
    object RepAskChk: TRadioButton
      Left = 16
      Top = 32
      Width = 201
      Height = 17
      Caption = 'Preguntar donde guardarlos'
      TabOrder = 0
      OnClick = RepAskChkClick
    end
    object RepNoSaveChk: TRadioButton
      Left = 16
      Top = 64
      Width = 113
      Height = 17
      Caption = 'Nunca guardarlos'
      TabOrder = 1
      OnClick = RepAskChkClick
    end
    object RepAutoSaveChk: TRadioButton
      Left = 16
      Top = 96
      Width = 249
      Height = 17
      Caption = 'Guardar automaticamente en esta carpeta:'
      TabOrder = 2
      OnClick = RepAskChkClick
    end
    object RepAutoSaveEdt: TEdit
      Left = 48
      Top = 120
      Width = 225
      Height = 21
      ParentColor = True
      ReadOnly = True
      TabOrder = 3
    end
    object SelDirBtn: TButton
      Left = 280
      Top = 120
      Width = 25
      Height = 21
      Caption = '...'
      TabOrder = 4
      OnClick = SelDirBtnClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 176
    Width = 321
    Height = 57
    Caption = 'Otras opciones'
    TabOrder = 3
    object UseDefBrowserChk: TCheckBox
      Left = 16
      Top = 24
      Width = 289
      Height = 17
      Caption = 'Usar navegador por defecto para mostrar reportes'
      TabOrder = 0
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 240
    Width = 321
    Height = 225
    Caption = 'Perfiles de estilo'
    TabOrder = 4
    object Label1: TLabel
      Left = 8
      Top = 88
      Width = 72
      Height = 13
      Caption = 'Hojas de estilo:'
    end
    object Label2: TLabel
      Left = 8
      Top = 128
      Width = 151
      Height = 41
      AutoSize = False
      Caption = 
        'Cabecera, texto que se inserta al principio del cuerpo del repor' +
        'te'
      WordWrap = True
    end
    object Label3: TLabel
      Left = 8
      Top = 184
      Width = 151
      Height = 33
      AutoSize = False
      Caption = 'Pie, Texto que se inserta al final del cuerpo del reporte'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 8
      Top = 24
      Width = 26
      Height = 13
      Caption = 'Perfil:'
    end
    object Button1: TButton
      Left = 168
      Top = 88
      Width = 145
      Height = 25
      Caption = 'Editar estilo'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 168
      Top = 128
      Width = 145
      Height = 25
      Caption = 'Editar cabecera'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 168
      Top = 184
      Width = 145
      Height = 25
      Caption = 'Editar pie'
      TabOrder = 2
      OnClick = Button3Click
    end
    object RepProfileCombo: TComboBox
      Left = 48
      Top = 24
      Width = 121
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      Sorted = True
      TabOrder = 3
    end
    object Button4: TButton
      Left = 176
      Top = 24
      Width = 65
      Height = 25
      Caption = 'Nuevo...'
      TabOrder = 4
      OnClick = Button4Click
    end
    object Button5: TButton
      Left = 248
      Top = 24
      Width = 65
      Height = 25
      Caption = 'Borrar'
      TabOrder = 5
      OnClick = Button5Click
    end
  end
end
