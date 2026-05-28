{Compatibility stub for PDJ XP - Panel/CollapsePanel}
unit PDJ_XPPB;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls, Graphics, StdCtrls;

type
  TPDJXPCollapsePanel = class(TPanel)
  private
    FCollapsed: Boolean;
    FExpandedHeight: Integer;
    FBackColor: TColor;
    FHeaderHeight: Integer;
  published
    property Collapsed: Boolean read FCollapsed write FCollapsed;
    property ExpandedHeight: Integer read FExpandedHeight write FExpandedHeight;
    property BackColor: TColor read FBackColor write FBackColor;
    property HeaderHeight: Integer read FHeaderHeight write FHeaderHeight;
  end;

  TPDJXPMemo = class(TMemo)
  end;

  TPDJXPEdit = class(TEdit)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PDJ', [TPDJXPCollapsePanel, TPDJXPMemo, TPDJXPEdit]);
end;

end.
