{Compatibility stub for SUI Pack - SUIComboBox}
unit SUIComboBox;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

type
  TsuiComboBox = class(TComboBox)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiComboBox]);
end;

end.
