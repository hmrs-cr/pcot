object RemoteDesktopFrm: TRemoteDesktopFrm
  Left = 172
  Top = 184
  BorderStyle = bsDialog
  Caption = 'Conectar a escritorio remoto en %s'
  ClientHeight = 192
  ClientWidth = 414
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  PixelsPerInch = 96
  TextHeight = 13
  object HintLabel: TLabel
    Left = 8
    Top = 140
    Width = 313
    Height = 49
    AutoSize = False
    WordWrap = True
    OnMouseMove = GroupBox1MouseMove
  end
  object Button1: TButton
    Left = 328
    Top = 13
    Width = 75
    Height = 25
    Caption = 'Conectar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object Button2: TButton
    Left = 328
    Top = 47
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
    Width = 313
    Height = 129
    Caption = 'Opciones'
    TabOrder = 2
    OnMouseMove = GroupBox1MouseMove
    object FullScreenChk: TCheckBox
      Left = 8
      Top = 24
      Width = 289
      Height = 17
      Hint = 
        'Muestra el escritorio remoto en toda la pantalla. Para salir del' +
        ' modo de pantalla completa debe presionar las teclas Ctrl+Shift+' +
        'Alt+F'
      Caption = 'Mostrar pantalla completa'
      TabOrder = 0
      OnMouseMove = AssignHint
    end
    object ViewOnluChk: TCheckBox
      Left = 8
      Top = 48
      Width = 297
      Height = 17
      Hint = 
        'Desactiva el control del escritorio remoto. Cuando esta casilla ' +
        'est'#225' activada solamente se puede ver la actividad del escritorio' +
        ' remoto pero sin controlarla'
      Caption = 'Solamente ver actividad sin controlar remotamente'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnMouseMove = AssignHint
    end
    object PowerOfMonitorChk: TCheckBox
      Left = 8
      Top = 72
      Width = 297
      Height = 17
      Hint = 
        'Apaga el monitor al hacer una conexion de escritorio remoto. Est' +
        'a es una funci'#243'n experimental es posible con no funcione'
      Caption = 'Apagar monitor al conectar'
      TabOrder = 2
      OnMouseMove = AssignHint
    end
    object LocalInputsDisabledChk: TCheckBox
      Left = 8
      Top = 96
      Width = 297
      Height = 17
      Hint = 
        'Bloquea el teclado y el rat'#243'n al hacer una conexi'#243'n de escritori' +
        'o remoto. Esto garantiza un total control del escritorio remoto'
      Caption = 'Bloquear teclado y mouse al conectar'
      TabOrder = 3
      OnMouseMove = AssignHint
    end
  end
end
