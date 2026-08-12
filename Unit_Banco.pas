unit Unit_Banco;

interface

uses
  SysUtils, Classes, DB, ZConnection, ZAbstractRODataset, ZAbstractDataset, ZDataset;

type
  TdmBanco = class(TDataModule)
    Conexao: TZConnection;
    qryPadrao: TZQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    FOfflineMode: Boolean;
  public
    function Conectar: Boolean;
    procedure Desconectar;
    property OfflineMode: Boolean read FOfflineMode write FOfflineMode;
  end;

var
  dmBanco: TdmBanco;

implementation

{$R *.dfm}

procedure TdmBanco.DataModuleCreate(Sender: TObject);
begin
  Conexao.Protocol := 'mysql';
  Conexao.HostName := 'localhost';
  Conexao.Port := 3306;
  Conexao.Database := 'seminlimites';
  Conexao.User := 'root';
  Conexao.Password := '';
  Conexao.Properties.Values['character set'] := 'utf8';
  FOfflineMode := False;
end;

function TdmBanco.Conectar: Boolean;
begin
  Result := False;
  if not Conexao.Connected then
  try
    Conexao.Connect;
    FOfflineMode := False;
    Result := True;
  except
    FOfflineMode := True;
    Result := False;
  end
  else
    Result := True;
end;

procedure TdmBanco.Desconectar;
begin
  if Conexao.Connected then
    Conexao.Disconnect;
end;

end.