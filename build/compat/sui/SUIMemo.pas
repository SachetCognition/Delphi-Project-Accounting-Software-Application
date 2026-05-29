{Compatibility stub for SUI Pack - SUIMemo}
unit SUIMemo;

{$mode delphi}

interface

uses
  SUIMgr, Classes, StdCtrls, Controls;

type
  TsuiMemo = class(TMemo)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiMemo]);
end;

end.
