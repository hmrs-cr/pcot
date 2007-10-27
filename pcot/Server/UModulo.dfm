object Modulo: TModulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 169
  Top = 248
  Height = 407
  Width = 500
  object DBConnection: TZConnection
    Protocol = 'mysqld-5'
    Database = 'pcot'
    Left = 112
    Top = 16
  end
  object qryTiempos: TZQuery
    Connection = DBConnection
    SQL.Strings = (
      '')
    Params = <>
    Left = 24
    Top = 88
    object qryTiemposMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryTiemposFactId: TIntegerField
      FieldName = 'FactId'
    end
    object qryTiemposFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryTiemposHora: TTimeField
      FieldName = 'Hora'
    end
    object qryTiemposTiempoUso: TIntegerField
      FieldName = 'TiempoUso'
    end
    object qryTiemposMontoCobrado: TFloatField
      FieldName = 'MontoCobrado'
      currency = True
    end
    object qryTiemposTiempoUsoStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'TiempoUsoStr'
      Size = 32
      Calculated = True
    end
    object qryTiemposFechaStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'FechaStr'
      Size = 32
      Calculated = True
    end
    object qryTiemposHoraStr: TStringField
      FieldKind = fkCalculated
      FieldName = 'HoraStr'
      Size = 32
      Calculated = True
    end
  end
  object dsTiempos: TDataSource
    DataSet = qryTiempos
    Left = 80
    Top = 88
  end
  object dsFacturas: TDataSource
    DataSet = qryFacturas
    Left = 88
    Top = 208
  end
  object qryFacturas: TZReadOnlyQuery
    Connection = DBConnection
    AfterOpen = qryFacturasAfterOpen
    AfterClose = qryFacturasAfterClose
    AfterScroll = qryFacturasAfterScroll
    OnCalcFields = qryFacturasCalcFields
    SQL.Strings = (
      '')
    Params = <>
    Left = 32
    Top = 208
    object qryFacturasId: TIntegerField
      FieldName = 'Id'
      DisplayFormat = '00000'
    end
    object qryFacturasCajero: TStringField
      FieldName = 'Cajero'
      Size = 32
    end
    object qryFacturasMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryFacturasFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryFacturasHora: TTimeField
      FieldName = 'Hora'
    end
    object qryFacturasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      currency = True
      Calculated = True
    end
  end
  object qryDetalleFactura: TZReadOnlyQuery
    Connection = DBConnection
    AfterOpen = qryDetalleFacturaAfterOpen
    SQL.Strings = (
      'SELECT'
      '  FactId, 1 AS Cantidad,'
      
        '  (CONCAT(TIME_FORMAT(SEC_TO_TIME(TiempoUso), '#39'%H:%i'#39'), '#39' horas ' +
        'uso '#39', Maquina)) AS Descripcion,'
      '  MontoCobrado AS Precio, MontoCobrado AS Total'
      'FROM Tiempos WHERE FactId = :Id AND MontoCobrado > 0'
      'UNION ALL'
      'SELECT'
      '  FactId, (Copias * Paginas) AS Cantidad,'
      '  (CONCAT('#39'Impreciones '#39', Impresora)) AS Descripcion,'
      '  Precio, ((Copias * Paginas) * Precio) AS Total'
      
        'FROM impresiones WHERE FactId = :Id AND ((Copias * Paginas) * Pr' +
        'ecio) > 0'
      'UNION ALL'
      
        'SELECT FactId, Cantidad, Descripcion, Precio, (Cantidad * Precio' +
        ') AS Total FROM Ventas WHERE FactId = :Id AND (Cantidad * Precio' +
        ')')
    Params = <
      item
        DataType = ftUnknown
        Name = 'Id'
        ParamType = ptUnknown
      end>
    Left = 32
    Top = 264
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Id'
        ParamType = ptUnknown
      end>
    object qryDetalleFacturaFactId: TIntegerField
      FieldName = 'FactId'
    end
    object qryDetalleFacturaCantidad: TLargeintField
      FieldName = 'Cantidad'
    end
    object qryDetalleFacturaDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryDetalleFacturaPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
    object qryDetalleFacturaTotal: TFloatField
      FieldName = 'Total'
      currency = True
    end
  end
  object dsDetalleFactura: TDataSource
    DataSet = qryDetalleFactura
    Left = 88
    Top = 264
  end
end
