{Compatibility stub for PDJ XP - GroupBox}
unit PDJ_XPGB;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

type
  TPDJXPGroupBox = class(TGroupBox)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPGroupBox]);
end;

end.
