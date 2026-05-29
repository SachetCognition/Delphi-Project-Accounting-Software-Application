{Compatibility stub for SUI Pack - SUIComboBox}
unit SUIComboBox;

{$mode delphi}

interface

uses
  SUIMgr, Classes, StdCtrls, Controls;

type
  TsuiComboBox = class(TComboBox)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiComboBox]);
end;

end.
