object CerrarCajaFrm: TCerrarCajaFrm
  Left = 373
  Top = 47
  BorderStyle = bsDialog
  Caption = 'Cerrar caja %s - %s'
  ClientHeight = 589
  ClientWidth = 555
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
  object OpenLbl: TLabel
    Left = 8
    Top = 40
    Width = 553
    Height = 25
    AutoSize = False
    Caption = 'Caja abierta el %s a las %s por %s en %s'
    WordWrap = True
  end
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 39
    Height = 13
    Caption = 'Usuario:'
  end
  object Label2: TLabel
    Left = 8
    Top = 424
    Width = 67
    Height = 13
    Caption = 'Montos cierre:'
  end
  object Label3: TLabel
    Left = 8
    Top = 224
    Width = 120
    Height = 13
    Caption = 'Ventas realizadas por %s:'
  end
  object Label4: TLabel
    Left = 8
    Top = 72
    Width = 317
    Height = 13
    Caption = 
      'Art'#237'culos cobrados por %s que no le pertenesen al inventario de ' +
      '%s'
  end
  object PreciosDBGrid: THMDBGrid
    Left = 8
    Top = 440
    Width = 537
    Height = 113
    DataSource = DataSource
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = PreciosDBGridDrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'Monedanombre'
        ReadOnly = True
        Title.Caption = 'Moneda'
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Apertura'
        ReadOnly = True
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Egresos'
        ReadOnly = True
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Registrado'
        ReadOnly = True
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cierre'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Diferencia'
        Width = 75
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 384
    Top = 560
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 472
    Top = 560
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object ImpRepChk: TCheckBox
    Left = 8
    Top = 560
    Width = 153
    Height = 17
    Caption = 'Imprimir reporte de cierre'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
  object UsuariosComboBox: TComboBox
    Left = 56
    Top = 8
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 4
    OnChange = UsuariosComboBoxChange
  end
  object HMDBGrid1: THMDBGrid
    Left = 8
    Top = 240
    Width = 513
    Height = 177
    DataSource = DataSource1
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Cant'
        Title.Caption = 'Cantidad'
        Width = 48
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Codigo'
        Title.Caption = 'C'#243'digo'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Title.Caption = 'Producto'
        Width = 145
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TarifaName'
        Title.Caption = 'Tarifa'
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Precio'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Total'
        Visible = True
      end>
  end
  object HMDBGrid2: THMDBGrid
    Left = 8
    Top = 88
    Width = 513
    Height = 129
    DataSource = DataSource2
    TabOrder = 6
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Cant'
        Title.Caption = 'Cantidad'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Codigo'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Title.Caption = 'Producto'
        Width = 194
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CajeroIdOrg'
        Title.Caption = 'Invetario de'
        Width = 77
        Visible = True
      end>
  end
  object ClientDataSet: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Monedanombre'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'MonedaSimb'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'Apertura'
        DataType = ftFloat
      end
      item
        Name = 'Egresos'
        DataType = ftFloat
      end
      item
        Name = 'Registrado'
        DataType = ftFloat
      end
      item
        Name = 'Cierre'
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    OnCalcFields = ClientDataSetCalcFields
    Left = 440
    Top = 440
    object ClientDataSetMonedanombre: TStringField
      FieldName = 'Monedanombre'
      Size = 64
    end
    object ClientDataSetMonedaSimb: TStringField
      FieldName = 'MonedaSimb'
      Size = 8
    end
    object ClientDataSetApertura: TFloatField
      FieldName = 'Apertura'
      OnGetText = FormatCurrField
    end
    object ClientDataSetEgresos: TFloatField
      FieldName = 'Egresos'
      OnGetText = FormatCurrField
    end
    object ClientDataSetRegistrado: TFloatField
      FieldName = 'Registrado'
      OnGetText = FormatCurrField
    end
    object ClientDataSetCierre: TFloatField
      FieldName = 'Cierre'
      OnGetText = FormatCurrField
    end
    object ClientDataSetDiferencia: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Diferencia'
      OnGetText = FormatCurrField
      Calculated = True
    end
  end
  object DataSource: TDataSource
    DataSet = ClientDataSet
    Left = 480
    Top = 440
  end
  object qryVentas: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryVentasCalcFields
    SQL.Strings = (
      'SELECT * FROM ('
      'SELECT TarifaName, TarifaCurSymb,  1 AS Cant, '#39'N/A'#39' AS Codigo,'
      
        'CONCAT(TIME_FORMAT(SEC_TO_TIME(Sum(TiempoUso)), '#39'%H::%i'#39'), '#39' hor' +
        'as uso'#39') AS Descripcion,'
      
        'SUM(MontoCobrado) AS Precio FROM Tiempos WHERE CajeroId = :UID A' +
        'ND ADDTIME(Fecha, Hora) BETWEEN :StartDate AND :Now'
      'GROUP BY TarifaName'
      'UNION ALL'
      
        'SELECT TarifaName, TarifaCurSymb, SUM(Paginas * Copias) AS Cant,' +
        ' '#39'N/A'#39' AS Codigo,'
      'Color AS Descripcion, Precio FROM Impresiones'
      
        'WHERE  CajeroId = :UID AND ADDTIME(Fecha, Hora) BETWEEN :StartDa' +
        'te AND :Now'
      'GROUP BY TarifaName, Color, Precio'
      'UNION ALL'
      
        'SELECT TarifaName, TarifaCurSymb, SUM(Cantidad) AS Cant, Codigo,' +
        '  '
      'Descripcion,  Precio FROM Ventas '
      
        'WHERE CajeroId = :UID AND ADDTIME(Fecha, Hora) BETWEEN :StartDat' +
        'e AND :Now'
      
        'GROUP BY Codigo, TarifaName) AS T ORDER BY TarifaCurSymb DESC, C' +
        'odigo')
    Params = <
      item
        DataType = ftUnknown
        Name = 'UID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'StartDate'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Now'
        ParamType = ptUnknown
      end>
    Left = 48
    Top = 272
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'UID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'StartDate'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Now'
        ParamType = ptUnknown
      end>
    object qryVentasTarifaName: TStringField
      FieldName = 'TarifaName'
      Size = 32
    end
    object qryVentasTarifaCurSymb: TStringField
      FieldName = 'TarifaCurSymb'
      Size = 8
    end
    object qryVentasCodigo: TStringField
      FieldName = 'Codigo'
      Size = 16
    end
    object qryVentasDescripcion: TStringField
      FieldName = 'Descripcion'
      OnGetText = qryVentasDescripcionGetText
      Size = 64
    end
    object qryVentasPrecio: TFloatField
      FieldName = 'Precio'
      OnGetText = FormatCurrFieldVenta
    end
    object qryVentasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      OnGetText = FormatCurrFieldVenta
      Calculated = True
    end
    object qryVentasCant: TLargeintField
      FieldName = 'Cant'
    end
  end
  object DataSource1: TDataSource
    DataSet = qryVentas
    Left = 80
    Top = 272
  end
  object qryVentasOtroInv: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    SQL.Strings = (
      
        'SELECT SUM(Cantidad) AS Cant, Codigo, Descripcion, CajeroIdOrg F' +
        'ROM Ventas '
      'WHERE CajeroId = :UID AND CajeroId != CajeroIdOrg'
      'GROUP BY Codigo, CajeroIdOrg')
    Params = <
      item
        DataType = ftUnknown
        Name = 'UID'
        ParamType = ptUnknown
      end>
    Left = 48
    Top = 144
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'UID'
        ParamType = ptUnknown
      end>
    object qryVentasOtroInvCant: TIntegerField
      FieldName = 'Cant'
    end
    object qryVentasOtroInvCodigo: TStringField
      FieldName = 'Codigo'
      Size = 16
    end
    object qryVentasOtroInvDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryVentasOtroInvCajeroIdOrg: TIntegerField
      FieldName = 'CajeroIdOrg'
      OnGetText = qryVentasOtroInvCajeroIdOrgGetText
    end
  end
  object DataSource2: TDataSource
    DataSet = qryVentasOtroInv
    Left = 80
    Top = 144
  end
end
