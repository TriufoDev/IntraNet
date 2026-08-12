unit Unit_Clientes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls;

type
  TFormClientes = class(TForm)
    pnlClientes: TPanel;
    lblTituloClientes: TLabel;
    dbgClientes: TDBGrid;
    btnNovoCliente: TButton;
    btnEditarCliente: TButton;
    btnPesquisarCliente: TButton;
    edtPesquisarCliente: TEdit;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
    FSampleList: TListBox;
  public
  end;

var
  FormClientes: TFormClientes;

implementation

{$R *.dfm}

procedure TFormClientes.ConfigurarVisual;
begin
  Color := clWhite;
  pnlClientes.Color := $00F4F6F8;
  lblTituloClientes.Font.Name := 'Tahoma';
  lblTituloClientes.Font.Size := 12;
end;

procedure TFormClientes.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    dbgClientes.Enabled := False;
    btnNovoCliente.Enabled := False;
    btnEditarCliente.Enabled := False;
    btnPesquisarCliente.Enabled := False;
    edtPesquisarCliente.Enabled := False;
    FSampleList := TListBox.Create(Self);
    FSampleList.Parent := pnlClientes;
    FSampleList.Left := dbgClientes.Left;
    FSampleList.Top := dbgClientes.Top;
    FSampleList.Width := dbgClientes.Width;
    FSampleList.Height := dbgClientes.Height;
    FSampleList.Items.Add('ACME Ltda - Contato: (11) 9999-0000 - Cidade: São Paulo');
    FSampleList.Items.Add('Loja Boa Vista - Contato: (21) 8888-1111 - Cidade: Rio de Janeiro');
    FSampleList.Items.Add('Distribuidora Sol - Contato: (31) 7777-2222 - Cidade: Belo Horizonte');
    ShowMessage('Modo de teste ativo: exibindo clientes de exemplo.');
  end;
end;

end.
