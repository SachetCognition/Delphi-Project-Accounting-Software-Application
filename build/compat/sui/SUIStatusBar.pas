{Compatibility stub for SUI Pack - SUIStatusBar}
unit SUIStatusBar;

{$mode delphi}

interface

uses
  Classes, ComCtrls, Controls;

type
  TsuiStatusBar = class(TStatusBar)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiStatusBar]);
end;

end.
