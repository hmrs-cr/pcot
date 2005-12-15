object FullScreenSSForm: TFullScreenSSForm
  Left = 224
  Top = 103
  BorderStyle = bsNone
  Caption = 'FullScreenSSForm'
  ClientHeight = 348
  ClientWidth = 536
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Image: TImage
    Left = 0
    Top = 0
    Width = 536
    Height = 348
    Align = alClient
    PopupMenu = PopupMenu1
  end
  object PopupMenu1: TPopupMenu
    Images = ServerMainForm.ImageList1
    Left = 16
    Top = 48
    object Actualizar1: TMenuItem
      Action = ActualizarCmd
    end
    object Guardar1: TMenuItem
      Action = GuardarCmd
    end
    object Copiar1: TMenuItem
      Action = CopiarCmd
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Cerrar1: TMenuItem
      Action = CerrarCmd
    end
  end
  object ActionList1: TActionList
    Images = ServerMainForm.ImageList1
    Left = 48
    Top = 48
    object ActualizarCmd: TAction
      Caption = 'Actualizar'
      ImageIndex = 8
      ShortCut = 116
      OnExecute = ActualizarCmdExecute
    end
    object GuardarCmd: TAction
      Caption = 'Guardar'
      ImageIndex = 9
      ShortCut = 16455
      OnExecute = GuardarCmdExecute
    end
    object CopiarCmd: TAction
      Caption = 'Copiar'
      ImageIndex = 11
      ShortCut = 16451
      OnExecute = CopiarCmdExecute
    end
    object CerrarCmd: TAction
      Caption = 'Cerrar'
      ShortCut = 27
      OnExecute = CerrarCmdExecute
    end
  end
end
