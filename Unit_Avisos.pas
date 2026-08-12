unit Unit_Avisos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids;

type
  TFormAvisos = class(TForm)
    pnlAvisos: TPanel;
    lblTituloAvisos: TLabel;
    dbgAvisos: TDBGrid;
    btnNovoAviso: TButton;
    btnEditarAviso: TButton;
    btnPesquisarAviso: TButton;
    edtPesquisarAviso: TEdit;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
    FSampleList: TListBox;
  public
  end;

var
  FormAvisos: TFormAvisos;

implementation

{$R *.dfm}

procedure TFormAvisos.ConfigurarVisual;
begin
  Color := clWhite;
  pnlAvisos.Color := $00F4F6F8;
  lblTituloAvisos.Font.Name := 'Tahoma';
  lblTituloAvisos.Font.Size := 12;
end;

procedure TFormAvisos.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    dbgAvisos.Enabled := False;
    btnNovoAviso.Enabled := False;
    btnEditarAviso.Enabled := False;
    btnPesquisarAviso.Enabled := False;
    edtPesquisarAviso.Enabled := False;
    FSampleList := TListBox.Create(Self);
    FSampleList.Parent := pnlAvisos;
    FSampleList.Left := dbgAvisos.Left;
    FSampleList.Top := dbgAvisos.Top;
    FSampleList.Width := dbgAvisos.Width;
    FSampleList.Height := dbgAvisos.Height;
    FSampleList.Items.Add('Reunião Geral - 01/09 - Auditório - Todos');
    FSampleList.Items.Add('Pausa para manutenção - 05/09 - 14:00 às 15:00');
    FSampleList.Items.Add('Novo procedimento interno publicado');
    ShowMessage('Modo de teste ativo: exibindo avisos de exemplo.');
  end;
end;

end.
