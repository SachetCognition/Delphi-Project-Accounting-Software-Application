{Compatibility stub for SUI Pack - SUIProgressBar}
unit SUIProgressBar;

{$mode delphi}

interface

uses
  Classes, ComCtrls, Controls;

type
  TsuiProgressBar = class(TProgressBar)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiProgressBar]);
end;

end.
