{Compatibility stub for SUI Pack - SUIButton}
unit SUIButton;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls, Graphics;

const
  id_yes    = 6;
  id_no     = 7;
  id_ok     = 1;
  id_cancel = 2;
  id_abort  = 3;
  id_retry  = 4;
  id_ignore = 5;

type
  TsuiButton = class(TButton)
  private
    FUIStyle: Integer;
    FFont2: TFont;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiButton]);
end;

end.
