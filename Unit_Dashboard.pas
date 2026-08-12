unit Unit_Dashboard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls, unit_utils;

type
  TFormDashboard = class(TForm)
    pnlDashboard: TPanel;
    lblResumo: TLabel;
    pnlCards: TPanel;
    pnlPedidosDia: TPanel;
    lblPedidosDia: TLabel;
    lblPedidosValor: TLabel;
    pnlClientes: TPanel;
    lblClientes: TLabel;
    lblClientesValor: TLabel;
    pnlFuncionarios: TPanel;
    lblFuncionarios: TLabel;
    lblFuncionariosValor: TLabel;
    pnlEstoqueBaixo: TPanel;
    lblEstoqueBaixo: TLabel;
    lblEstoqueBaixoValor: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
  public
  end;

var
  FormDashboard: TFormDashboard;

implementation

{$R *.dfm}

procedure TFormDashboard.ConfigurarVisual;
begin
  Color := TAppTheme.BackgroundColor;
  pnlDashboard.Color := TAppTheme.PanelColor;
  pnlCards.Color := TAppTheme.BackgroundColor;
  pnlPedidosDia.Color := clWhite;
  pnlClientes.Color := clWhite;
  pnlFuncionarios.Color := clWhite;
  pnlEstoqueBaixo.Color := clWhite;
  lblResumo.Font.Name := 'Segoe UI';
  lblResumo.Font.Size := 14;
end;

procedure TFormDashboard.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    lblPedidosValor.Caption := '12';
    lblClientesValor.Caption := '45';
    lblFuncionariosValor.Caption := '8';
    lblEstoqueBaixoValor.Caption := '3';
  end
  else
  begin
    lblPedidosValor.Caption := '24';
    lblClientesValor.Caption := '128';
    lblFuncionariosValor.Caption := '23';
    lblEstoqueBaixoValor.Caption := '5';
  end;
end;

end.
