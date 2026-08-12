unit Unit_Chamados;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids;

type
  TFormChamados = class(TForm)
    pnlChamados: TPanel;
    lblTituloChamados: TLabel;
    dbgChamados: TDBGrid;
    btnNovoChamado: TButton;
    btnVisualizarChamado: TButton;
    cbStatus: TComboBox;
    lblStatus: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
    FSampleList: TListBox;
  public
  end;

var
  FormChamados: TFormChamados;

implementation

{$R *.dfm}

procedure TFormChamados.ConfigurarVisual;
begin
  Color := clWhite;
  pnlChamados.Color := $00F4F6F8;
  lblTituloChamados.Font.Name := 'Tahoma';
  lblTituloChamados.Font.Size := 12;
end;

procedure TFormChamados.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  cbStatus.Items.Add('Aberto');
  cbStatus.Items.Add('Em andamento');
  cbStatus.Items.Add('Concluído');
  cbStatus.Items.Add('Cancelado');
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    dbgChamados.Enabled := False;
    btnNovoChamado.Enabled := False;
    btnVisualizarChamado.Enabled := False;
    cbStatus.Enabled := False;
    FSampleList := TListBox.Create(Self);
    FSampleList.Parent := pnlChamados;
    FSampleList.Left := dbgChamados.Left;
    FSampleList.Top := dbgChamados.Top;
    FSampleList.Width := dbgChamados.Width;
    FSampleList.Height := dbgChamados.Height;
    FSampleList.Items.Add('CH-001: Impressora não funciona - Aberto');
    FSampleList.Items.Add('CH-002: Erro no login - Em andamento');
    FSampleList.Items.Add('CH-003: Solicitação de acesso - Concluído');
    ShowMessage('Modo de teste ativo: exibindo chamados de exemplo.');
  end;
end;

end.
