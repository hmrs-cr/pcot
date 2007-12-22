object LockScreenFrm: TLockScreenFrm
  Left = 556
  Top = 305
  Cursor = -1
  BorderStyle = bsNone
  ClientHeight = 195
  ClientWidth = 388
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu
  OnMouseDown = FormMouseDown
  DesignSize = (
    388
    195)
  PixelsPerInch = 96
  TextHeight = 13
  object Image: TImage
    Left = 0
    Top = 0
    Width = 388
    Height = 195
    Cursor = -1
    Align = alClient
    Center = True
    Transparent = True
    OnMouseDown = FormMouseDown
  end
  object HostNameLabel: TLabel
    Left = 16
    Top = 0
    Width = 357
    Height = 57
    Cursor = -1
    Alignment = taCenter
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Caption = 'maquina06'
    Font.Charset = ANSI_CHARSET
    Font.Color = clSilver
    Font.Height = -29
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    Layout = tlCenter
    OnMouseDown = FormMouseDown
  end
  object CopyRighLabel: TLabel
    Left = 8
    Top = 161
    Width = 372
    Height = 31
    Cursor = -1
    Alignment = taCenter
    Anchors = [akLeft, akRight, akBottom]
    AutoSize = False
    Caption = ' (c)2004-2007 HM Software - Costa Rica'
    Font.Charset = ANSI_CHARSET
    Font.Color = clSilver
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    OnMouseDown = FormMouseDown
  end
  object PasswordEdt: TEdit
    Left = 221
    Top = 11
    Width = 129
    Height = 21
    PasswordChar = '*'
    TabOrder = 0
    Visible = False
    OnKeyDown = PasswordEdtKeyDown
  end
  object RelockTimer: TTimer
    Enabled = False
    OnTimer = RelockTimerTimer
    Left = 8
    Top = 8
  end
  object PasswordTimer: TTimer
    Enabled = False
    OnTimer = PasswordTimerTimer
    Left = 40
    Top = 8
  end
  object ActionList: TActionList
    Left = 72
    Top = 8
    object ShowTimerCmd: TAction
      Caption = '*'
      OnExecute = ShowTimerCmdExecute
      OnUpdate = ShowTimerCmdUpdate
    end
    object ExitCmd: TAction
      Caption = '*'
      OnExecute = ExitCmdExecute
      OnUpdate = ExitCmdUpdate
    end
    object HideTimerCmd: TAction
      Caption = '*'
      OnExecute = HideTimerCmdExecute
      OnUpdate = ShowTimerCmdUpdate
    end
    object AboutCmd: TAction
      Caption = '*'
      OnExecute = AboutCmdExecute
    end
    object UnLockScreenCmd: TAction
      Caption = 'UnLockScreenCmd'
      ShortCut = 49237
      OnExecute = UnLockScreenCmdExecute
    end
    object ConfigureCmd: TAction
      Caption = '*'
      OnExecute = ConfigureCmdExecute
      OnUpdate = ConfigureCmdUpdate
    end
    object ConfigureVNCCmd: TAction
      Caption = 'Configurar VNC...'
      OnExecute = ConfigureVNCCmdExecute
      OnUpdate = ConfigureVNCCmdUpdate
    end
    object RestartClientCmd: TAction
      Caption = 'Reiniciar cliente'
      OnExecute = RestartClientCmdExecute
      OnUpdate = ConfigureCmdUpdate
    end
    object ChatCmd: TAction
      Caption = 'Chat con administrador...'
      OnExecute = ChatCmdExecute
      OnUpdate = ChatCmdUpdate
    end
  end
  object PopupMenu: TPopupMenu
    Left = 104
    Top = 8
    object ShowTimerItem1: TMenuItem
      Action = ShowTimerCmd
    end
    object N2: TMenuItem
      Action = HideTimerCmd
    end
    object Chatconadministrador1: TMenuItem
      Action = ChatCmd
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object Configuracin1: TMenuItem
      Action = ConfigureCmd
    end
    object Configurarescritorioremoto1: TMenuItem
      Action = ConfigureVNCCmd
    end
    object Reiciarcliente1: TMenuItem
      Action = RestartClientCmd
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object N4: TMenuItem
      Action = AboutCmd
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object ExitItem: TMenuItem
      Action = ExitCmd
    end
  end
end
