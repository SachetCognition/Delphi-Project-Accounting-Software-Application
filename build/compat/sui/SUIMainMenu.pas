{Compatibility stub for SUI Pack - SUIMainMenu}
unit SUIMainMenu;

{$mode delphi}

interface

uses
  SUIMgr, Classes, Menus;

type
  TsuiMainMenu = class(TMainMenu)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiMainMenu]);
end;

end.
