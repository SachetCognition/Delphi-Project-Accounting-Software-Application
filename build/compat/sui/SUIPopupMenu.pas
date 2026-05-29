{Compatibility stub for SUI Pack - SUIPopupMenu}
unit SUIPopupMenu;

{$mode delphi}

interface

uses
  SUIMgr, Classes, Menus;

type
  TsuiPopupMenu = class(TPopupMenu)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiPopupMenu]);
end;

end.
