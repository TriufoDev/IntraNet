unit Unit_Configuracoes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls;

type
  TFormConfiguracoes = class(TForm)
    pnlConfiguracoes: TPanel;
    lblTituloConfiguracoes: TLabel;
    btnBackupBanco: TButton;
    btnTrocarSenha: TButton;
    btnLogsAcesso: TButton;
    btnLinksUteis: TButton;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
  public
  end;

var
  FormConfiguracoes: TFormConfiguracoes;

implementation

{$R *.dfm}

procedure TFormConfiguracoes.ConfigurarVisual;
begin
  Color := clWhite;
  pnlConfiguracoes.Color := $00F4F6F8;
  lblTituloConfiguracoes.Font.Name := 'Tahoma';
  lblTituloConfiguracoes.Font.Size := 12;
end;

procedure TFormConfiguracoes.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
    ShowMessage('Modo de teste ativo: algumas configurações de banco não estarão disponíveis.');
end;

end.
