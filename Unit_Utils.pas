unit Unit_Utils;

interface

uses
  Windows, SysUtils, Classes, Graphics, Forms, Controls, ExtCtrls, Math;

type
  TAppTheme = class
  public
    class function PrimaryColor: TColor;
    class function SecondaryColor: TColor;
    class function AccentColor: TColor;
    class function BackgroundColor: TColor;
    class function PanelColor: TColor;
  end;

procedure FadeInForm(AForm: TForm; AStep: Byte = 15; AInterval: Integer = 20);

implementation

type
  TFadeHelper = class
  private
    FTimer: TTimer;
    FTarget: TForm;
    FStep: Byte;
    procedure TimerEvent(Sender: TObject);
  public
    constructor Create(AForm: TForm; AStep: Byte; AInterval: Integer);
    destructor Destroy; override;
  end;

constructor TFadeHelper.Create(AForm: TForm; AStep: Byte; AInterval: Integer);
begin
  inherited Create;
  FTarget := AForm;
  FStep := AStep;
  FTimer := TTimer.Create(AForm);
  FTimer.Interval := AInterval;
  FTimer.OnTimer := TimerEvent;
  FTimer.Enabled := True;
end;

destructor TFadeHelper.Destroy;
begin
  FTimer.Free;
  inherited Destroy;
end;

procedure TFadeHelper.TimerEvent(Sender: TObject);
begin
  if Assigned(FTarget) then
  begin
    if FTarget.AlphaBlendValue < 255 then
      FTarget.AlphaBlendValue := Min(255, FTarget.AlphaBlendValue + FStep)
    else
    begin
      FTimer.Enabled := False;
      Free;
    end;
  end;
end;

procedure FadeInForm(AForm: TForm; AStep: Byte = 15; AInterval: Integer = 20);
begin
  if not Assigned(AForm) then
    Exit;

  AForm.AlphaBlend := True;
  AForm.AlphaBlendValue := 0;
  TFadeHelper.Create(AForm, AStep, AInterval);
end;

class function TAppTheme.PrimaryColor: TColor;
begin
  Result := $005F3A1F;
end;

class function TAppTheme.SecondaryColor: TColor;
begin
  Result := $00D9E5F8;
end;

class function TAppTheme.AccentColor: TColor;
begin
  Result := clGreen;
end;

class function TAppTheme.BackgroundColor: TColor;
begin
  Result := clWhite;
end;

class function TAppTheme.PanelColor: TColor;
begin
  Result := $00F4F6F8;
end;

end.