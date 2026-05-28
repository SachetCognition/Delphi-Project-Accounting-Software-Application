{Compatibility stub for SUI Pack - SUIMainMenu}
unit SUIMainMenu;

{$mode delphi}

interface

uses
  Classes, Menus;

type
  TsuiMainMenu = class(TMainMenu)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiMainMenu]);
end;

end.
