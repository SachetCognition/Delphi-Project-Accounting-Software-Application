{Compatibility stub for PDJ XP - RadioGroup}
unit PDJ_XPRGB;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls;

type
  TPDJXPRadioGroup = class(TRadioGroup)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPRadioGroup]);
end;

end.
