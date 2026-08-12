unit Unit_Usuarios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids;

type
  TFormUsuarios = class(TForm)
    pnlUsuarios: TPanel;
    lblTituloUsuarios: TLabel;
    dbgUsuarios: TDBGrid;
    btnNovoUsuario: TButton;
    btnEditarUsuario: TButton;
    btnPesquisarUsuario: TButton;
    edtPesquisarUsuario: TEdit;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
    FSampleList: TListBox;
  public
  end;

var
  FormUsuarios: TFormUsuarios;

implementation

{$R *.dfm}

procedure TFormUsuarios.ConfigurarVisual;
begin
  Color := clWhite;
  pnlUsuarios.Color := $00F4F6F8;
  lblTituloUsuarios.Font.Name := 'Tahoma';
  lblTituloUsuarios.Font.Size := 12;
end;

procedure TFormUsuarios.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    dbgUsuarios.Enabled := False;
    btnNovoUsuario.Enabled := False;
    btnEditarUsuario.Enabled := False;
    btnPesquisarUsuario.Enabled := False;
    edtPesquisarUsuario.Enabled := False;
    FSampleList := TListBox.Create(Self);
    FSampleList.Parent := pnlUsuarios;
    FSampleList.Left := dbgUsuarios.Left;
    FSampleList.Top := dbgUsuarios.Top;
    FSampleList.Width := dbgUsuarios.Width;
    FSampleList.Height := dbgUsuarios.Height;
    FSampleList.Items.Add('admin - Administrador - acesso total');
    FSampleList.Items.Add('joao - Vendedor - setor Comercial');
    FSampleList.Items.Add('maria - Atendimento - setor Suporte');
    ShowMessage('Modo de teste ativo: exibindo usuários de exemplo.');
  end;
end;

end.
