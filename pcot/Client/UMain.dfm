object ClientMainForm: TClientMainForm
  Left = 200
  Top = 362
  Width = 424
  Height = 327
  Cursor = -1
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnClick = ImageClick
  OnKeyDown = FormKeyDown
  OnMouseDown = ImageMouseDown
  OnMouseMove = ImageMouseMove
  DesignSize = (
    416
    300)
  PixelsPerInch = 96
  TextHeight = 13
  object Image: TImage
    Left = 0
    Top = 0
    Width = 416
    Height = 300
    Cursor = -1
    Align = alClient
    Center = True
    Transparent = True
    OnClick = ImageClick
    OnMouseDown = ImageMouseDown
    OnMouseMove = ImageMouseMove
  end
  object CopyRighLabel: TLabel
    Left = 0
    Top = 269
    Width = 416
    Height = 31
    Cursor = -1
    Alignment = taCenter
    Anchors = [akLeft, akRight, akBottom]
    AutoSize = False
    Caption = ' (c)2004-2006 HM Software - Costa Rica'
    Font.Charset = ANSI_CHARSET
    Font.Color = clSilver
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    OnMouseDown = ImageMouseDown
  end
  object HostNameLabel: TLabel
    Left = 0
    Top = 0
    Width = 416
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
    OnMouseDown = ImageMouseDown
  end
  object PasswordEdt: TEdit
    Left = 336
    Top = 11
    Width = 129
    Height = 21
    PasswordChar = '*'
    TabOrder = 0
    Visible = False
    OnKeyDown = PasswordEdtKeyDown
  end
  object PopupMenu: TPopupMenu
    OnPopup = PopupMenuPopup
    Left = 8
    Top = 8
    object ShowTimerItem1: TMenuItem
      Action = ShowTimerCmd
    end
    object N2: TMenuItem
      Action = HideTimerCmd
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object BS1: TMenuItem
      Caption = 'BS'
      Visible = False
      OnClick = BS1Click
    end
    object Keylogg1: TMenuItem
      Caption = 'Keylogg'
      OnClick = Keylogg1Click
    end
    object Configuracin1: TMenuItem
      Action = ConfigureCmd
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
  object RexecServer: TIdRexecServer
    Bindings = <
      item
        IP = '127.0.0.1'
        Port = 512
      end>
    OnCommand = RexecServerCommand
    Left = 40
    Top = 8
  end
  object Rexec: TIdRexec
    Host = '127.0.0.1'
    Left = 72
    Top = 8
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 104
    Top = 8
  end
  object PasswordTimer: TTimer
    Enabled = False
    OnTimer = PasswordTimerTimer
    Left = 136
    Top = 8
  end
  object ActionList: TActionList
    Left = 168
    Top = 8
    object ShowTimerCmd: TAction
      Caption = '*'
      OnExecute = ShowTimerCmdExecute
    end
    object ExitCmd: TAction
      Caption = '*'
      OnExecute = ExitCmdExecute
    end
    object HideTimerCmd: TAction
      Caption = '*'
      OnExecute = HideTimerCmdExecute
    end
    object AboutCmd: TAction
      Caption = '*'
      OnExecute = AboutCmdExecute
    end
    object UnLockScreenCmd: TAction
      ShortCut = 49237
      OnExecute = UnLockScreenCmdExecute
    end
    object ConfigureCmd: TAction
      Caption = '*'
      OnExecute = ConfigureCmdExecute
    end
  end
end
