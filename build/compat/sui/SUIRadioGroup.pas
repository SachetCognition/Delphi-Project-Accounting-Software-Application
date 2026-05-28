{Compatibility stub for SUI Pack - SUIRadioGroup}
unit SUIRadioGroup;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls;

type
  TsuiRadioGroup = class(TRadioGroup)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiRadioGroup]);
end;

end.
