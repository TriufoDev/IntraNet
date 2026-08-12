unit Unit_Agenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls;

type
  TFormAgenda = class(TForm)
    pnlAgenda: TPanel;
    lblTituloAgenda: TLabel;
    MonthCalendar: TMonthCalendar;
    lstEventos: TListBox;
    btnNovoEvento: TButton;
    btnEditarEvento: TButton;
    procedure FormCreate(Sender: TObject);
  private
    procedure ConfigurarVisual;
  public
  end;

var
  FormAgenda: TFormAgenda;

implementation

{$R *.dfm}

procedure TFormAgenda.ConfigurarVisual;
begin
  Color := clWhite;
  pnlAgenda.Color := $00F4F6F8;
  lblTituloAgenda.Font.Name := 'Tahoma';
  lblTituloAgenda.Font.Size := 12;
end;

procedure TFormAgenda.FormCreate(Sender: TObject);
begin
  ConfigurarVisual;
  lstEventos.Items.Add('Revisão de agenda de eventos - teste');
  lstEventos.Items.Add('Treinamento interno disponível');
  if Assigned(dmBanco) and dmBanco.OfflineMode then
    ShowMessage('Modo de teste ativo: eventos exibidos como exemplo.');
end;

end.
