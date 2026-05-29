{Compatibility stub for DevExpress Buttons}
unit dxButtons;
{$mode delphi}
interface
uses Classes, StdCtrls, ComCtrls, Controls;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TdxButton = class(TButton)
  end;

  TdxToolButton = class(TToolButton)
  published
    property Align;
  end;

procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('DX', [TdxButton]);
end;
end.
