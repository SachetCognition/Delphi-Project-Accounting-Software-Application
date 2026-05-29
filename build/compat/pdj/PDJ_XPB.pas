{Compatibility stub for PDJ XP - Buttons and common PDJ types.
 Types are duplicated across PDJ units since the original Delphi package
 exposes all types from any imported unit within the same package.}
unit PDJ_XPB;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls, ExtCtrls, Graphics;

type
  TPDJXPButton = class(TButton)
  end;

  TPDJXPCheckBox = class(TCheckBox)
  end;

  TPDJXPMemo = class(TMemo)
  end;

  TPDJXPEdit = class(TEdit)
  end;

  TPDJXPRadioButton = class(TRadioButton)
  end;

  TPDJXPHeader = class(TPanel)
  private
    FTextFont: TFont;
    FBackColor: TColor;
    FRoundValue: Integer;
published
    property TextFont: TFont read FTextFont write FTextFont;
    property BackColor: TColor read FBackColor write FBackColor;
    property RoundValue: Integer read FRoundValue write FRoundValue;
  end;

  TPDJXPCollapsePanel = class(TPanel)
  private
    FCollapsed: Boolean;
    FExpandedHeight: Integer;
    FBackColor: TColor;
    FColorBackground: TColor;
    FColorFrame: TColor;
published
    property Collapsed: Boolean read FCollapsed write FCollapsed;
    property ExpandedHeight: Integer read FExpandedHeight write FExpandedHeight;
    property BackColor: TColor read FBackColor write FBackColor;
    property ColorBackground: TColor read FColorBackground write FColorBackground;
    property ColorFrame: TColor read FColorFrame write FColorFrame;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPButton]);
end;

end.
