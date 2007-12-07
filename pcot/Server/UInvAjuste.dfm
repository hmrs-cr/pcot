object InvAjusteFrm: TInvAjusteFrm
  Left = 94
  Top = 153
  BorderStyle = bsDialog
  Caption = 'Ajuste de inventario'
  ClientHeight = 408
  ClientWidth = 706
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  DesignSize = (
    706
    408)
  PixelsPerInch = 96
  TextHeight = 13
  object Label5: TLabel
    Left = 8
    Top = 3
    Width = 89
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = '&Buscar por c'#243'digo:'
    FocusControl = FindCodEdt
  end
  object Label6: TLabel
    Left = 208
    Top = 3
    Width = 111
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'B&uscar por descripci'#243'n:'
    FocusControl = FindDescEdt
  end
  object HMDBGrid: THMDBGrid
    Left = 8
    Top = 48
    Width = 689
    Height = 321
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Codigo'
        ReadOnly = True
        Title.Caption = 'C'#243'digo'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Producto'
        ReadOnly = True
        Width = 182
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CajeroOrg'
        Title.Caption = 'Cajero origen'
        Width = 92
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Disponible'
        ReadOnly = True
        Title.Caption = 'Cantidad disponible'
        Width = 98
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ajuste'
        Title.Caption = 'Cantidad ajuste'
        Width = 83
        Visible = True
      end
      item
        DropDownRows = 10
        Expanded = False
        FieldName = 'CajeroDest'
        PickList.Strings = (
          '1'
          '2'
          '3'
          '4'
          '5')
        Title.Caption = 'Cajero destino'
        Width = 124
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 544
    Top = 376
    Width = 75
    Height = 25
    Caption = 'Ajustar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 624
    Top = 376
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 1
    TabOrder = 2
  end
  object FindCodEdt: TEdit
    Left = 8
    Top = 19
    Width = 161
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 3
    OnChange = FindCodEdtChange
    OnKeyDown = FindCodEdtKeyDown
  end
  object FindDescEdt: TEdit
    Left = 208
    Top = 19
    Width = 241
    Height = 21
    Anchors = [akLeft, akBottom]
    TabOrder = 4
    OnChange = FindDescEdtChange
    OnKeyDown = FindCodEdtKeyDown
  end
  object ClientDataSet: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    OnCalcFields = ClientDataSetCalcFields
    Left = 16
    Top = 88
    object ClientDataSetCodigo: TStringField
      FieldName = 'Codigo'
      Size = 32
    end
    object ClientDataSetProducto: TStringField
      FieldName = 'Producto'
      Size = 64
    end
    object ClientDataSetAjuste: TIntegerField
      FieldName = 'Ajuste'
      OnValidate = ClientDataSetAjusteValidate
    end
    object ClientDataSetDisponible: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Disponible'
      Calculated = True
    end
    object ClientDataSetExistencia: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Existencia'
      Calculated = True
    end
    object ClientDataSetCajeroOrg: TStringField
      FieldName = 'CajeroOrg'
      OnValidate = ClientDataSetCajeroOrgValidate
      Size = 64
    end
    object ClientDataSetCajeroDest: TStringField
      FieldName = 'CajeroDest'
      OnValidate = ClientDataSetCajeroOrgValidate
      Size = 64
    end
  end
  object DataSource1: TDataSource
    DataSet = ClientDataSet
    Left = 48
    Top = 88
  end
end
