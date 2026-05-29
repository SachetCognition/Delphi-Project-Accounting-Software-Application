{Compatibility stub for SUI Pack - SUIButton}
unit SUIButton;

{$mode delphi}

interface

uses
  SUIMgr, Classes, StdCtrls, Buttons, Controls, Graphics;

const
  id_yes    = 6;
  id_no     = 7;
  id_ok     = 1;
  id_cancel = 2;
  id_abort  = 3;
  id_retry  = 4;
  id_ignore = 5;

type
  TsuiButton = class(TBitBtn)
  private
    FUIStyle: TsuiUIStyle;
    FFileTheme: TComponent;
    FFocusedRectMargin: Integer;
    FMouseContinuouslyDownInterval: Integer;
    FResHandle: Integer;
    FTransparent: Boolean;
  published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property FileTheme: TComponent read FFileTheme write FFileTheme;
    property FocusedRectMargin: Integer read FFocusedRectMargin write FFocusedRectMargin;
    property MouseContinuouslyDownInterval: Integer read FMouseContinuouslyDownInterval write FMouseContinuouslyDownInterval;
    property ResHandle: Integer read FResHandle write FResHandle;
    property Transparent: Boolean read FTransparent write FTransparent;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiButton]);
end;

end.
