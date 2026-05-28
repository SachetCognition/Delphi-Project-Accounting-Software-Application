{Compatibility stub for SUI Pack - SUIMemo}
unit SUIMemo;

{$mode delphi}

interface

uses
  Classes, StdCtrls, Controls;

type
  TsuiMemo = class(TMemo)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiMemo]);
end;

end.
