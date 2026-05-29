{Compatibility stub for TE Controls}
unit te_controls;
{$mode delphi}
interface
uses Classes, Controls, StdCtrls, ExtCtrls, Buttons;

const
  { Windows MessageBox return values - Delphi's Windows unit defines these
    with underscores; FPC's Windows unit only has IDYES etc. }
  id_yes    = 6;
  id_no     = 7;
  id_ok     = 1;
  id_cancel = 2;
  id_abort  = 3;
  id_retry  = 4;
  id_ignore = 5;
type
  TTeEdit = class(TEdit)
  end;
  TTeMemo = class(TMemo)
  end;
  TTeButton = class(TButton)
  end;
  TTePanel = class(TPanel)
  end;
  TTeSpeedButton = class(TSpeedButton)
  end;
  TTeCheckBox = class(TCheckBox)
  end;
  TTeLabel = class(TLabel)
  end;
  TTeComboBox = class(TComboBox)
  end;
  TTeRadioGroup = class(TRadioGroup)
  end;
implementation
end.
