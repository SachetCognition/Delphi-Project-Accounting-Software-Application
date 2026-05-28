{Compatibility stub for PDJ XP - Header}
unit PDJ_XPHD;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls, Graphics;

type
  TPDJXPHeader = class(TPanel)
  private
    FTextFont: TFont;
    FTextLeft: Integer;
    FTextTop: Integer;
    FIconLeft: Integer;
    FIconTop: Integer;
    FRoundValue: Integer;
    FBackColor: TColor;
  published
    property TextFont: TFont read FTextFont write FTextFont;
    property TextLeft: Integer read FTextLeft write FTextLeft;
    property TextTop: Integer read FTextTop write FTextTop;
    property IconLeft: Integer read FIconLeft write FIconLeft;
    property IconTop: Integer read FIconTop write FIconTop;
    property RoundValue: Integer read FRoundValue write FRoundValue;
    property BackColor: TColor read FBackColor write FBackColor;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPHeader]);
end;

end.
