{Compatibility stub for DevExpress Container}
unit dxContainer;
{$mode delphi}
interface
uses Classes, Controls, ExtCtrls;
type
  TdxContainer = class(TPanel)
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('DX', [TdxContainer]);
end;
end.
