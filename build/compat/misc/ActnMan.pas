{Compatibility stub for Action Manager}
unit ActnMan;
{$mode delphi}
interface
uses Classes, ActnList;
type
  TActionManager = class(TActionList)
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('Standard', [TActionManager]);
end;
end.
