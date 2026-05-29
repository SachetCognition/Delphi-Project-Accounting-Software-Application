{Compatibility stub for SUI Pack - SUIStatusBar}
unit SUIStatusBar;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ComCtrls, Controls, Graphics;

type
  TsuiStatusBar = class(TStatusBar)
  private
    FUIStyle: TsuiUIStyle;
    FPanelColor: TColor;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property PanelColor: TColor read FPanelColor write FPanelColor;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiStatusBar]);
end;

end.
