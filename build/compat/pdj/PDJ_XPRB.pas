{Compatibility stub for PDJ XP - RadioButton}
unit PDJ_XPRB;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

type
  TPDJXPRadioButton = class(TRadioButton)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPRadioButton]);
end;

end.
