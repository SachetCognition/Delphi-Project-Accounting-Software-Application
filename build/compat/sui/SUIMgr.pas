{Compatibility stub for SUI Pack - SUIMgr}
unit SUIMgr;

{$mode delphi}

interface

uses
  Classes;

const
  WinXP = 0;
  MacOS = 1;
  DeepBlue = 2;

type
  TsuiThemeManager = class(TComponent)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiThemeManager]);
end;

end.
