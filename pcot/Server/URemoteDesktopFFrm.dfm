object RemoteDesktopFrm: TRemoteDesktopFrm
  Left = 172
  Top = 184
  BorderStyle = bsDialog
  Caption = 'Conectar a escritorio remoto en %s'
  ClientHeight = 286
  ClientWidth = 414
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 26
    Top = 32
    Width = 280
    Height = 41
    AutoSize = False
    Caption = 
      'Muestra el escritorio remoto en toda la pantalla. Para salir del' +
      ' modo de pantalla completa debe presionar las teclas Ctrl+Shift+' +
      'Alt+F'
    WordWrap = True
  end
  object Label2: TLabel
    Left = 26
    Top = 104
    Width = 280
    Height = 57
    AutoSize = False
    Caption = 
      'Desactiva el control del escritorio remoto. Cuando esta casilla ' +
      'est'#225' activada solamente se puede ver la actividad del escritorio' +
      ' remoto pero sin controlarla'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 32
    Top = 176
    Width = 273
    Height = 41
    AutoSize = False
    Caption = 'Apaga el monitor al hacer una conexion de escritorio remoto'
    WordWrap = True
  end
  object Label4: TLabel
    Left = 32
    Top = 232
    Width = 273
    Height = 41
    AutoSize = False
    Caption = 
      'Bloquea el teclado y el rat'#243'n al hacer una conexi'#243'n de escritori' +
      'o remoto. Esto garantiza un total control del escritorio remoto'
    WordWrap = True
  end
  object FullScreenChk: TCheckBox
    Left = 8
    Top = 16
    Width = 289
    Height = 17
    Caption = 'Mostrar pantalla completa'
    TabOrder = 0
  end
  object ViewOnluChk: TCheckBox
    Left = 8
    Top = 88
    Width = 297
    Height = 17
    Caption = 'Solamente ver actividad sin controlar remotamente'
    Checked = True
    State = cbChecked
    TabOrder = 1
  end
  object PowerOfMonitorChk: TCheckBox
    Left = 8
    Top = 160
    Width = 297
    Height = 17
    Caption = 'Apagar monitor al conectar'
    Enabled = False
    TabOrder = 2
  end
  object Button1: TButton
    Left = 328
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Conectar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object Button2: TButton
    Left = 328
    Top = 42
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object LocalInputsDisabledChk: TCheckBox
    Left = 8
    Top = 216
    Width = 297
    Height = 17
    Caption = 'Bloquear teclado y mouse alconectar'
    Enabled = False
    TabOrder = 5
  end
end
