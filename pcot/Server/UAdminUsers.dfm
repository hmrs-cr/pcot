object AdminUserFrm: TAdminUserFrm
  Left = 56
  Top = 65
  BorderStyle = bsDialog
  Caption = 'Administrar usuarios'
  ClientHeight = 473
  ClientWidth = 778
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 160
    Top = 24
    Width = 609
    Height = 9
    Shape = bsTopLine
  end
  object AceptarBtn: TButton
    Left = 608
    Top = 440
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelarBtn: TButton
    Left = 696
    Top = 440
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object MultiUserAvalChk: TCheckBox
    Left = 8
    Top = 16
    Width = 165
    Height = 17
    Caption = 'Habilitar sistema multi-usuario'
    TabOrder = 2
    OnClick = MultiUserAvalChkClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 40
    Width = 161
    Height = 345
    Caption = 'Usuarios'
    TabOrder = 3
    object UserListBox: TListBox
      Left = 8
      Top = 16
      Width = 145
      Height = 321
      Enabled = False
      ItemHeight = 13
      PopupMenu = PopupMenu
      TabOrder = 0
      OnClick = UserListBoxClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 176
    Top = 48
    Width = 593
    Height = 121
    Caption = 'Opciones'
    TabOrder = 4
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 92
      Height = 13
      Caption = '&Nombre de usuario:'
      Enabled = False
      FocusControl = UserNameEdt
    end
    object Label2: TLabel
      Left = 16
      Top = 88
      Width = 57
      Height = 13
      Caption = '&Contrase'#241'a:'
      Enabled = False
    end
    object Label8: TLabel
      Left = 16
      Top = 56
      Width = 86
      Height = 13
      Caption = 'N&ombre completo:'
      Enabled = False
      FocusControl = CompleteNameEdt
    end
    object UserNameEdt: TEdit
      Left = 128
      Top = 24
      Width = 97
      Height = 21
      Enabled = False
      TabOrder = 0
      OnChange = UserNameEdtChange
    end
    object SetUserNameBtn: TButton
      Left = 232
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Cambiar...'
      Enabled = False
      TabOrder = 1
      OnClick = SetUserNameBtnClick
    end
    object SetPassBtn: TButton
      Left = 128
      Top = 88
      Width = 75
      Height = 25
      Caption = 'Cambiar...'
      Enabled = False
      TabOrder = 2
      OnClick = SetPassBtnClick
    end
    object CompleteNameEdt: TEdit
      Left = 128
      Top = 56
      Width = 313
      Height = 21
      Enabled = False
      TabOrder = 3
      OnChange = CompleteNameEdtChange
    end
    object SetCompleteNameBtn: TButton
      Left = 448
      Top = 56
      Width = 75
      Height = 25
      Caption = 'Cambiar...'
      Enabled = False
      TabOrder = 4
      OnClick = SetCompleteNameBtnClick
    end
  end
  object GroupBox3: TGroupBox
    Left = 176
    Top = 176
    Width = 593
    Height = 257
    Caption = 'Permisos'
    TabOrder = 5
    object Label3: TLabel
      Left = 8
      Top = 24
      Width = 164
      Height = 13
      Caption = 'Permisos para administrar usuarios:'
      Enabled = False
    end
    object Label4: TLabel
      Left = 8
      Top = 104
      Width = 147
      Height = 13
      Caption = 'Permisos para imprimir reportes:'
      Enabled = False
    end
    object Label5: TLabel
      Left = 192
      Top = 24
      Width = 171
      Height = 13
      Caption = 'Permisos para administrar inventario:'
      Enabled = False
    end
    object Label6: TLabel
      Left = 192
      Top = 144
      Width = 144
      Height = 13
      Caption = 'Permisos para manejar ventas:'
      Enabled = False
    end
    object Label7: TLabel
      Left = 384
      Top = 24
      Width = 72
      Height = 13
      Caption = 'Otros permisos:'
      Enabled = False
    end
    object AdminUsersPerms: TCheckListBox
      Left = 8
      Top = 40
      Width = 177
      Height = 57
      OnClickCheck = AdminUsersPermsClickCheck
      Ctl3D = True
      Enabled = False
      ItemHeight = 13
      Items.Strings = (
        'Crear usuarios'
        'Eliminar usuarios'
        'Editar informaci'#243'n de usuarios')
      ParentCtl3D = False
      TabOrder = 0
    end
    object OtherPerms: TCheckListBox
      Left = 384
      Top = 40
      Width = 201
      Height = 113
      OnClickCheck = OtherPermsClickCheck
      Enabled = False
      ItemHeight = 13
      Items.Strings = (
        'Cambiar configuraci'#243'n del programa'
        'Usar escritorio remoto'
        'Tomar instantanea de pantalla '
        'Enviar archivos a clientes'
        'Congelar pantalla de cliente'
        'Abrir caja de otros usuarios'
        'Cerrar caja de otros usuarios'
        'Consultar infromaci'#243'n sobre aperturas y cierrers de caja'
        'Consultar informaci'#243'n sobre egresos de caja'
        'Realizar cierre general')
      TabOrder = 1
    end
    object AdminSalesPerms: TCheckListBox
      Left = 192
      Top = 160
      Width = 393
      Height = 89
      OnClickCheck = AdminSalesPermsClickCheck
      Enabled = False
      ItemHeight = 13
      Items.Strings = (
        'Eliminar ventas'
        'Modificar cantidad de art'#237'culos'
        'Modificar precio de art'#237'culos'
        'Eliminar impresiones'
        'Modificar cantidad de copias de impresiones'
        'Modificar cantidad de paginas de impresion')
      TabOrder = 2
    end
    object AdminStockPerms: TCheckListBox
      Left = 192
      Top = 40
      Width = 185
      Height = 97
      OnClickCheck = AdminStockPermsClickCheck
      Enabled = False
      ItemHeight = 13
      Items.Strings = (
        'Adminisrar inventario'
        'Agregar art'#237'culos'
        'Eliminar articulos'
        'Modificar c'#243'digo de art'#237'culos'
        'Modificar descripci'#243'n de art'#237'culos'
        'Modificar existencias de art'#237'culos'
        'Modificar precio de art'#237'culos'
        'Modifcar inventario de otros usuarios')
      TabOrder = 3
    end
    object PrintReportPerms: TCheckListBox
      Left = 8
      Top = 120
      Width = 177
      Height = 129
      OnClickCheck = PrintReportPermsClickCheck
      Enabled = False
      ItemHeight = 13
      Items.Strings = (
        'Imprimir reporte por m'#225'quina'
        'Imprimir reporte por horas'
        'Imprimir reporte diario'
        'Imprimir reporte por mes'
        'Imprimir reporte por a'#241'o'
        'Modificar opciones de reportes')
      TabOrder = 4
    end
  end
  object DelBtn: TBitBtn
    Left = 96
    Top = 407
    Width = 75
    Height = 25
    Caption = '&Eliminar'
    Enabled = False
    TabOrder = 6
    OnClick = DelBtnClick
  end
  object InsertBtn: TBitBtn
    Left = 8
    Top = 407
    Width = 75
    Height = 25
    Caption = '&Agregar'
    Enabled = False
    TabOrder = 7
    OnClick = InsertBtnClick
  end
  object PopupMenu: TPopupMenu
    Images = ServerMainForm.ImageList1
    Left = 113
    Top = 334
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 14
      OnClick = InsertBtnClick
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 13
      OnClick = DelBtnClick
    end
  end
end
