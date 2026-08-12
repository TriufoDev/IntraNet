unit Unit_Principal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, Menus, ComCtrls, unit_utils;

type
  TFormPrincipal = class(TForm)
    pnlHeader: TPanel;
    pnlMenu: TPanel;
    pnlContent: TPanel;
    lblTitulo: TLabel;
    btnDashboard: TButton;
    btnAvisos: TButton;
    btnClientes: TButton;
    btnFuncionarios: TButton;
    btnUsuarios: TButton;
    btnPedidos: TButton;
    btnEstoque: TButton;
    btnDocumentos: TButton;
    btnAgenda: TButton;
    btnChamados: TButton;
    btnRelatorios: TButton;
    btnConfiguracoes: TButton;
    btnSair: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnDashboardClick(Sender: TObject);
    procedure btnAvisosClick(Sender: TObject);
    procedure btnClientesClick(Sender: TObject);
    procedure btnFuncionariosClick(Sender: TObject);
    procedure btnUsuariosClick(Sender: TObject);
    procedure btnPedidosClick(Sender: TObject);
    procedure btnEstoqueClick(Sender: TObject);
    procedure btnDocumentosClick(Sender: TObject);
    procedure btnAgendaClick(Sender: TObject);
    procedure btnChamadosClick(Sender: TObject);
    procedure btnRelatoriosClick(Sender: TObject);
    procedure btnConfiguracoesClick(Sender: TObject);
  private
    procedure ConfigurarVisual;
    procedure HideAllChildForms;
    procedure ShowChildForm(AForm: TForm);
  public
    procedure AtualizarModoExibicao;
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

uses Unit_Dashboard, Unit_Clientes, Unit_Funcionarios, Unit_Documentos,
  Unit_Chamados, Unit_Usuarios, Unit_Relatorios, Unit_Configuracoes,
  Unit_Avisos, Unit_Agenda, Unit_Banco;

procedure TFormPrincipal.ConfigurarVisual;
begin
  Color := TAppTheme.BackgroundColor;
  pnlHeader.Color := TAppTheme.PrimaryColor;
  pnlMenu.Color := TAppTheme.SecondaryColor;
  pnlContent.Color := TAppTheme.PanelColor;
  lblTitulo.Font.Name := 'Tahoma';
  lblTitulo.Font.Size := 12;
  lblTitulo.Font.Color := clWhite;
end;

procedure TFormPrincipal.HideAllChildForms;
begin
  if Assigned(FormDashboard) then FormDashboard.Hide;
  if Assigned(FormAvisos) then FormAvisos.Hide;
  if Assigned(FormClientes) then FormClientes.Hide;
  if Assigned(FormFuncionarios) then FormFuncionarios.Hide;
  if Assigned(FormDocumentos) then FormDocumentos.Hide;
  if Assigned(FormChamados) then FormChamados.Hide;
  if Assigned(FormUsuarios) then FormUsuarios.Hide;
  if Assigned(FormRelatorios) then FormRelatorios.Hide;
  if Assigned(FormConfiguracoes) then FormConfiguracoes.Hide;
  if Assigned(FormAgenda) then FormAgenda.Hide;
end;

procedure TFormPrincipal.ShowChildForm(AForm: TForm);
begin
  if not Assigned(AForm) then
    Exit;
  HideAllChildForms;
  AForm.Parent := pnlContent;
  AForm.Align := alClient;
  AForm.BorderStyle := bsNone;
  AForm.Visible := True;
  AForm.Show;
  AForm.BringToFront;
  AForm.Repaint;
  Application.ProcessMessages;
end;

procedure TFormPrincipal.AtualizarModoExibicao;
begin
  if Assigned(dmBanco) and dmBanco.OfflineMode then
    lblTitulo.Caption := 'Sem Limites - Intranet (Modo de Teste)'
  else
    lblTitulo.Caption := 'Sem Limites - Intranet';
end;

procedure TFormPrincipal.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  AtualizarModoExibicao;
  btnDashboardClick(Sender);
end;

procedure TFormPrincipal.btnDashboardClick(Sender: TObject);
begin
  if not Assigned(FormDashboard) then
    Application.CreateForm(TFormDashboard, FormDashboard);
  ShowChildForm(FormDashboard);
end;

procedure TFormPrincipal.btnAvisosClick(Sender: TObject);
begin
  if not Assigned(FormAvisos) then
    Application.CreateForm(TFormAvisos, FormAvisos);
  ShowChildForm(FormAvisos);
end;

procedure TFormPrincipal.btnClientesClick(Sender: TObject);
begin
  if not Assigned(FormClientes) then
    Application.CreateForm(TFormClientes, FormClientes);
  ShowChildForm(FormClientes);
end;

procedure TFormPrincipal.btnFuncionariosClick(Sender: TObject);
begin
  if not Assigned(FormFuncionarios) then
    Application.CreateForm(TFormFuncionarios, FormFuncionarios);
  ShowChildForm(FormFuncionarios);
end;

procedure TFormPrincipal.btnUsuariosClick(Sender: TObject);
begin
  if not Assigned(FormUsuarios) then
    Application.CreateForm(TFormUsuarios, FormUsuarios);
  ShowChildForm(FormUsuarios);
end;

procedure TFormPrincipal.btnPedidosClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade de pedidos ainda não implementada. Modo de teste ativo.');
end;

procedure TFormPrincipal.btnEstoqueClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade de estoque ainda não implementada. Modo de teste ativo.');
end;

procedure TFormPrincipal.btnDocumentosClick(Sender: TObject);
begin
  if not Assigned(FormDocumentos) then
    Application.CreateForm(TFormDocumentos, FormDocumentos);
  ShowChildForm(FormDocumentos);
end;

procedure TFormPrincipal.btnAgendaClick(Sender: TObject);
begin
  if not Assigned(FormAgenda) then
    Application.CreateForm(TFormAgenda, FormAgenda);
  ShowChildForm(FormAgenda);
end;

procedure TFormPrincipal.btnChamadosClick(Sender: TObject);
begin
  if not Assigned(FormChamados) then
    Application.CreateForm(TFormChamados, FormChamados);
  ShowChildForm(FormChamados);
end;

procedure TFormPrincipal.btnRelatoriosClick(Sender: TObject);
begin
  if not Assigned(FormRelatorios) then
    Application.CreateForm(TFormRelatorios, FormRelatorios);
  ShowChildForm(FormRelatorios);
end;

procedure TFormPrincipal.btnConfiguracoesClick(Sender: TObject);
begin
  if not Assigned(FormConfiguracoes) then
    Application.CreateForm(TFormConfiguracoes, FormConfiguracoes);
  ShowChildForm(FormConfiguracoes);
end;

procedure TFormPrincipal.btnSairClick(Sender: TObject);
begin
  Close;
end;

end.
