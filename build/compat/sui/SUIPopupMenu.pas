{Compatibility stub for SUI Pack - SUIPopupMenu}
unit SUIPopupMenu;

{$mode delphi}

interface

uses
  Classes, Menus;

type
  TsuiPopupMenu = class(TPopupMenu)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiPopupMenu]);
end;

end.
