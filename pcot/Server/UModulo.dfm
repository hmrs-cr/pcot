object Modulo: TModulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 265
  Top = 154
  Height = 237
  Width = 283
  object DBConnection: TZConnection
    Protocol = 'mysqld-5'
    Database = 'pcot'
    Left = 112
    Top = 16
  end
  object qryTiempos: TZQuery
    Connection = DBConnection
    OnCalcFields = qryTiemposCalcFields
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
end
