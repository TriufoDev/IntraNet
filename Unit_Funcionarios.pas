unit Unit_Funcionarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids;

type
  TFormFuncionarios = class(TForm)
    pnlFuncionarios: TPanel;
    lblTituloFuncionarios: TLabel;
    dbgFuncionarios: TDBGrid;
    btnNovoFuncionario: TButton;
    btnEditarFuncionario: TButton;
    btnPesquisarFuncionario: TButton;
    edtPesquisarFuncionario: TEdit;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
    FSampleList: TListBox;
  public
  end;

var
  FormFuncionarios: TFormFuncionarios;

implementation

{$R *.dfm}

procedure TFormFuncionarios.ConfigurarVisual;
begin
  Color := clWhite;
  pnlFuncionarios.Color := $00F4F6F8;
  lblTituloFuncionarios.Font.Name := 'Tahoma';
  lblTituloFuncionarios.Font.Size := 12;
end;

procedure TFormFuncionarios.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    dbgFuncionarios.Enabled := False;
    btnNovoFuncionario.Enabled := False;
    btnEditarFuncionario.Enabled := False;
    btnPesquisarFuncionario.Enabled := False;
    edtPesquisarFuncionario.Enabled := False;
    FSampleList := TListBox.Create(Self);
    FSampleList.Parent := pnlFuncionarios;
    FSampleList.Left := dbgFuncionarios.Left;
    FSampleList.Top := dbgFuncionarios.Top;
    FSampleList.Width := dbgFuncionarios.Width;
    FSampleList.Height := dbgFuncionarios.Height;
    FSampleList.Items.Add('João Silva - Cargo: Vendedor - Ramal: 101');
    FSampleList.Items.Add('Maria Souza - Cargo: Suporte - Ramal: 102');
    FSampleList.Items.Add('Carlos Pereira - Cargo: Estoque - Ramal: 103');
    ShowMessage('Modo de teste ativo: exibindo funcionários de exemplo.');
  end;
end;

end.
