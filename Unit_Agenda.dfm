object FormAgenda: TFormAgenda
  Left = 0
  Top = 0
  Caption = 'Agenda'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlAgenda: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloAgenda: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Agenda'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object MonthCalendar: TMonthCalendar
      Left = 16
      Top = 56
      Width = 280
      Height = 180
      TabOrder = 0
    end
    object lstEventos: TListBox
      Left = 316
      Top = 56
      Width = 392
      Height = 314
      TabOrder = 1
    end
    object btnNovoEvento: TButton
      Left = 316
      Top = 378
      Width = 112
      Height = 28
      Caption = 'Novo'
      TabOrder = 2
    end
    object btnEditarEvento: TButton
      Left = 436
      Top = 378
      Width = 112
      Height = 28
      Caption = 'Editar'
      TabOrder = 3
    end
  end
end
