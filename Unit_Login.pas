unit Unit_Login;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, unit_utils;

type
  TFormLogin = class(TForm)
    pnlLogin: TPanel;
    lblTitulo: TLabel;
    lblUsuario: TLabel;
    lblSenha: TLabel;
    edtUsuario: TEdit;
    edtSenha: TEdit;
    chkMostrarSenha: TCheckBox;
    btnEntrar: TButton;
    btnSair: TButton;
    lblVersao: TLabel;
    lblDataHora: TLabel;
    lblBoasVindas: TLabel;
    tmrDataHora: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure btnEntrarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure chkMostrarSenhaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tmrDataHoraTimer(Sender: TObject);
  private
    procedure AtualizarDataHora;
    procedure AplicarTema;
  public
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

uses Unit_Principal, Unit_Banco;

procedure TFormLogin.AplicarTema;
begin
  Color := TAppTheme.BackgroundColor;
  pnlLogin.Color := TAppTheme.PanelColor;
  lblTitulo.Font.Name := 'Segoe UI';
  lblTitulo.Font.Size := 16;
  lblTitulo.Font.Color := TAppTheme.PrimaryColor;
  lblUsuario.Font.Name := 'Tahoma';
  lblSenha.Font.Name := 'Tahoma';
  lblVersao.Caption := 'Vers�o 1.0.0';
  lblBoasVindas.Caption := 'Bem-vindo � Intranet Sem Limites';
end;

procedure TFormLogin.AtualizarDataHora;
begin
  lblDataHora.Caption := FormatDateTime('dddd, dd/mm/yyyy hh:nn:ss', Now);
end;

procedure TFormLogin.btnEntrarClick(Sender: TObject);
begin
  if edtUsuario.Text = '' then
  begin
    ShowMessage('Informe o usu�rio.');
    edtUsuario.SetFocus;
    Exit;
  end;
  if edtSenha.Text = '' then
  begin
    ShowMessage('Informe a senha.');
    edtSenha.SetFocus;
    Exit;
  end;

  if dmBanco.Conectar then
  begin
    dmBanco.OfflineMode := False;
    if (LowerCase(edtUsuario.Text) = 'admin') and (edtSenha.Text = '1234') then
    begin
      tmrDataHora.Enabled := False;
      FormPrincipal.AtualizarModoExibicao;
      FormPrincipal.Show;
      Hide;
    end
    else
      ShowMessage('Usuário ou senha inválidos.');
  end
  else
  begin
    if (LowerCase(edtUsuario.Text) = 'admin') and (edtSenha.Text = '1234') then
    begin
      dmBanco.OfflineMode := True;
      ShowMessage('Não foi possível conectar ao banco de dados. Iniciando em modo de teste.');
      tmrDataHora.Enabled := False;
      FormPrincipal.AtualizarModoExibicao;
      FormPrincipal.Show;
      Hide;
    end
    else
      ShowMessage('Erro ao conectar ao banco de dados. Verifique a conexão e tente novamente.');
  end;
end;

procedure TFormLogin.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TFormLogin.chkMostrarSenhaClick(Sender: TObject);
begin
  if chkMostrarSenha.Checked then
    edtSenha.PasswordChar := #0
  else
    edtSenha.PasswordChar := '*';
end;

procedure TFormLogin.FormCreate(Sender: TObject);
begin
  AplicarTema;
  edtSenha.PasswordChar := '*';
  tmrDataHora.Interval := 1000;
  tmrDataHora.Enabled := True;
  AtualizarDataHora;
end;

procedure TFormLogin.FormShow(Sender: TObject);
begin
  AtualizarDataHora;
end;

procedure TFormLogin.tmrDataHoraTimer(Sender: TObject);
begin
  AtualizarDataHora;
end;

end.