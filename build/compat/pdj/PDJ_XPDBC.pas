{Compatibility stub for PDJ XP - DB Controls}
unit PDJ_XPDBC;

{$mode delphi}

interface

uses
  Classes, DBCtrls, Controls;

type
  TPDJXPDBEdit = class(TDBEdit)
  end;

  TPDJXPDBMemo = class(TDBMemo)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPDBEdit, TPDJXPDBMemo]);
end;

end.
