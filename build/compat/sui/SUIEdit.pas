{Compatibility stub for SUI Pack - SUIEdit}
unit SUIEdit;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

type
  TsuiEdit = class(TEdit)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiEdit]);
end;

end.
