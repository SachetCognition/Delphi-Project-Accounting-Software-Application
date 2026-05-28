unit LMDMessageHint;
{$mode delphi}
interface
uses Classes;
type
  TLMDMessageHint = class(TComponent)
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDMessageHint]);
end;
end.
