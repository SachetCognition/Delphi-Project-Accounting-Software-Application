{Compatibility stub for SUI Pack - SUIGroupBox}
unit SUIGroupBox;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiGroupBox = class(TGroupBox)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiGroupBox]);
end;

end.
