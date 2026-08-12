program SemLimiteDistribuidora;

uses
  Forms,
  Unit_Banco in 'Unit_Banco.pas' {dmBanco},
  Unit_Login in 'Unit_Login.pas' {FormLogin},
  Unit_Principal in 'Unit_Principal.pas' {FormPrincipal},
  Unit_Dashboard in 'Unit_Dashboard.pas' {FormDashboard},
  Unit_Clientes in 'Unit_Clientes.pas' {FormClientes},
  Unit_Funcionarios in 'Unit_Funcionarios.pas' {FormFuncionarios},
  Unit_Documentos in 'Unit_Documentos.pas' {FormDocumentos},
  Unit_Chamados in 'Unit_Chamados.pas' {FormChamados},
  Unit_Usuarios in 'Unit_Usuarios.pas' {FormUsuarios},
  Unit_Relatorios in 'Unit_Relatorios.pas' {FormRelatorios},
  Unit_Configuracoes in 'Unit_Configuracoes.pas' {FormConfiguracoes},
  Unit_Utils in 'Unit_Utils.pas';

{$R *.res}

begin
  Application.Title := 'Sem Limites Intranet';
  Application.CreateForm(TdmBanco, dmBanco);
  Application.CreateForm(TFormLogin, FormLogin);
  Application.CreateForm(TFormPrincipal, FormPrincipal);
  Application.CreateForm(TFormDashboard, FormDashboard);
  Application.CreateForm(TFormClientes, FormClientes);
  Application.CreateForm(TFormFuncionarios, FormFuncionarios);
  Application.CreateForm(TFormDocumentos, FormDocumentos);
  Application.CreateForm(TFormChamados, FormChamados);
  Application.CreateForm(TFormUsuarios, FormUsuarios);
  Application.CreateForm(TFormRelatorios, FormRelatorios);
  Application.CreateForm(TFormConfiguracoes, FormConfiguracoes);
  Application.Run;
end.
