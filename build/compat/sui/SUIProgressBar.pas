{Compatibility stub for SUI Pack - SUIProgressBar}
unit SUIProgressBar;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ComCtrls, Controls;

type
  TsuiProgressBar = class(TProgressBar)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiProgressBar]);
end;

end.
