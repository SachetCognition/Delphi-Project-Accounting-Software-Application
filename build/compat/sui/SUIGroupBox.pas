{Compatibility stub for SUI Pack - SUIGroupBox}
unit SUIGroupBox;

{$mode delphi}

interface

uses
  SUIMgr, Classes, StdCtrls, Controls, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiGroupBox = class(TGroupBox)
  private
    FUIStyle: TsuiUIStyle;
    FBorderColor: TColor;
    FTransparent: Boolean;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property Transparent: Boolean read FTransparent write FTransparent;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiGroupBox]);
end;

end.
