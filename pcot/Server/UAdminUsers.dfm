object AdminUserFrm: TAdminUserFrm
  Left = 324
  Top = 66
  BorderStyle = bsDialog
  Caption = 'Administrar usuarios'
  ClientHeight = 394
  ClientWidth = 683
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DelBtn: TSpeedButton
    Left = 34
    Top = 327
    Width = 25
    Height = 25
    Hint = 'Eliminar'
    Flat = True
    Margin = 4
    ParentShowHint = False
    ShowHint = True
  end
  object InsertBtn: TSpeedButton
    Left = 8
    Top = 327
    Width = 25
    Height = 25
    Hint = 'Agregar...'
    Flat = True
    Margin = 4
    ParentShowHint = False
    ShowHint = True
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 161
    Height = 313
    Caption = 'Usuarios'
    TabOrder = 0
    object ListBox1: TListBox
      Left = 8
      Top = 16
      Width = 145
      Height = 289
      ItemHeight = 13
      PopupMenu = PopupMenu
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 176
    Top = 8
    Width = 497
    Height = 89
    Caption = 'Opciones'
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 92
      Height = 13
      Caption = '&Nombre de usuario:'
      FocusControl = UserNameEt
    end
    object Label2: TLabel
      Left = 16
      Top = 56
      Width = 57
      Height = 13
      Caption = '&Contrase'#241'a:'
      FocusControl = PassEdt
    end
    object UserNameEt: TEdit
      Left = 128
      Top = 24
      Width = 153
      Height = 21
      TabOrder = 0
    end
    object Button1: TButton
      Left = 288
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Cambiar...'
      TabOrder = 1
    end
    object PassEdt: TEdit
      Left = 128
      Top = 56
      Width = 153
      Height = 21
      TabOrder = 2
    end
    object Button2: TButton
      Left = 288
      Top = 56
      Width = 75
      Height = 25
      Caption = 'Cambiar...'
      TabOrder = 3
    end
  end
  object GroupBox3: TGroupBox
    Left = 176
    Top = 104
    Width = 497
    Height = 249
    Caption = 'Permisos'
    TabOrder = 2
    object Label3: TLabel
      Left = 8
      Top = 24
      Width = 164
      Height = 13
      Caption = 'Permisos para administrar usuarios:'
    end
    object Label4: TLabel
      Left = 8
      Top = 104
      Width = 147
      Height = 13
      Caption = 'Permisos para imprimir reportes:'
    end
    object Label5: TLabel
      Left = 192
      Top = 24
      Width = 171
      Height = 13
      Caption = 'Permisos para administrar inventario:'
    end
    object Label6: TLabel
      Left = 192
      Top = 144
      Width = 120
      Height = 13
      Caption = 'Permisos manejar ventas:'
    end
    object CheckListBox1: TCheckListBox
      Left = 8
      Top = 40
      Width = 177
      Height = 57
      ItemHeight = 13
      Items.Strings = (
        'Crear usuario'
        'Eliminar usuarios'
        'Editar informaci'#243'n de usuarios')
      TabOrder = 0
    end
    object CheckListBox2: TCheckListBox
      Left = 384
      Top = 40
      Width = 105
      Height = 97
      ItemHeight = 13
      TabOrder = 1
    end
    object CheckListBox3: TCheckListBox
      Left = 192
      Top = 160
      Width = 177
      Height = 81
      ItemHeight = 13
      TabOrder = 2
    end
    object CheckListBox4: TCheckListBox
      Left = 192
      Top = 40
      Width = 185
      Height = 97
      ItemHeight = 13
      Items.Strings = (
        'Adminisrar inventario'
        'Agregar art'#237'culos'
        'Eliminar articulos'
        'Modificar c'#243'digo de art'#237'culos'
        'Modificar descripci'#243'n de art'#237'culos'
        'Modificar existencias de art'#237'culos'
        'Modificar precio de art'#237'culos')
      TabOrder = 3
    end
    object CheckListBox5: TCheckListBox
      Left = 8
      Top = 120
      Width = 177
      Height = 121
      ItemHeight = 13
      Items.Strings = (
        'Imprimir reporte por m'#225'quina'
        'Imprimir reporte por horas'
        'Imprimir reporte por mes'
        'Imprimir reporte por a'#241'o'
        'Modificar opciones de reportes')
      TabOrder = 4
    end
  end
  object AceptarBtn: TButton
    Left = 507
    Top = 360
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object CancelarBtn: TButton
    Left = 595
    Top = 360
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object PopupMenu: TPopupMenu
    Images = ServerMainForm.ImageList1
    Left = 297
    Top = 310
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 14
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 13
    end
  end
end
