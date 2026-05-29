{Compatibility stub for SUI Pack - SUIEdit}
unit SUIEdit;

{$mode delphi}

interface

uses
  SUIMgr, Classes, StdCtrls, Controls, Graphics;

type
  TsuiEdit = class(TEdit)
  private
    FUIStyle: TsuiUIStyle;
    FBorderColor: TColor;
    FFileTheme: TComponent;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property FileTheme: TComponent read FFileTheme write FFileTheme;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiEdit]);
end;

end.
