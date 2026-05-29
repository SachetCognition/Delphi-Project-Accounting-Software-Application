{Compatibility stub for SUI Pack - SUIRadioGroup}
unit SUIRadioGroup;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ExtCtrls, Controls;

type
  TsuiRadioGroup = class(TRadioGroup)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiRadioGroup]);
end;

end.
