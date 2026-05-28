unit LMDShapeHint;
{$mode delphi}
interface
uses Classes;
type
  TLMDShapeHint = class(TComponent)
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDShapeHint]);
end;
end.
