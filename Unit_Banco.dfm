object dmBanco: TdmBanco
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  object Conexao: TZConnection
    Protocol = 'mysql'
    HostName = 'localhost'
    Port = 3306
    Database = 'seminlimites'
    User = 'root'
    Password = ''
  end
  object qryPadrao: TZQuery
    Connection = Conexao
  end
end
