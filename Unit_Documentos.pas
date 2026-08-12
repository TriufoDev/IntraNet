unit Unit_Documentos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls;

type
  TFormDocumentos = class(TForm)
    pnlDocumentos: TPanel;
    lblTituloDocumentos: TLabel;
    cbCategoria: TComboBox;
    btnAbrirDocumento: TButton;
    btnNovoDocumento: TButton;
    lstDocumentos: TListBox;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
  public
  end;

var
  FormDocumentos: TFormDocumentos;

implementation

{$R *.dfm}

procedure TFormDocumentos.ConfigurarVisual;
begin
  Color := clWhite;
  pnlDocumentos.Color := $00F4F6F8;
  lblTituloDocumentos.Font.Name := 'Tahoma';
  lblTituloDocumentos.Font.Size := 12;
end;

procedure TFormDocumentos.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  cbCategoria.Items.Add('RH');
  cbCategoria.Items.Add('TI');
  cbCategoria.Items.Add('Financeiro');
  cbCategoria.Items.Add('Comercial');
  cbCategoria.Items.Add('Logística');
  if Assigned(dmBanco) and dmBanco.OfflineMode then
  begin
    lstDocumentos.Items.Add('Modelo de contrato - teste');
    lstDocumentos.Items.Add('Política de uso interno');
    lstDocumentos.Items.Add('Manual do colaborador');
  end;
end;

end.
