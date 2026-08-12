unit Unit_Relatorios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls;

type
  TFormRelatorios = class(TForm)
    pnlRelatorios: TPanel;
    lblTituloRelatorios: TLabel;
    btnRelatorioClientes: TButton;
    btnRelatorioPedidos: TButton;
    btnRelatorioEstoque: TButton;
    btnExportarPDF: TButton;
    btnExportarExcel: TButton;
    btnImprimir: TButton;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
  public
  end;

var
  FormRelatorios: TFormRelatorios;

implementation

{$R *.dfm}

procedure TFormRelatorios.ConfigurarVisual;
begin
  Color := clWhite;
  pnlRelatorios.Color := $00F4F6F8;
  lblTituloRelatorios.Font.Name := 'Tahoma';
  lblTituloRelatorios.Font.Size := 12;
end;

procedure TFormRelatorios.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
    ShowMessage('Modo de teste ativo: relatórios serão exibidos apenas como exemplo.');
end;

end.
