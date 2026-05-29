{Compatibility stub for SUI Pack - SUIToolBar}
unit SUIToolBar;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ComCtrls, Controls, Graphics, ImgList;

type
  TsuiToolBar = class(TToolBar)
  private
    FUIStyle: TsuiUIStyle;
    FButtonBorderColor: TColor;
    FButtonColor: TColor;
    FButtonDownColor: TColor;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property ButtonBorderColor: TColor read FButtonBorderColor write FButtonBorderColor;
    property ButtonColor: TColor read FButtonColor write FButtonColor;
    property ButtonDownColor: TColor read FButtonDownColor write FButtonDownColor;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiToolBar]);
end;

end.
