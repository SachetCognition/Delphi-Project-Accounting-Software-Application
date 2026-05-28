unit LMDHint;
{$mode delphi}
interface
uses Classes;
type
  TLMDHint = class(TComponent)
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDHint]);
end;
end.
