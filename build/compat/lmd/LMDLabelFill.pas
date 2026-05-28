unit LMDLabelFill;
{$mode delphi}
interface
uses Classes, StdCtrls, Graphics;
type
  TLMDLabelFill = class(TLabel)
  private
    FBevelInner: Integer;
    FBevelOuter: Integer;
    FBevelWidth: Integer;
  published
    property BevelInner: Integer read FBevelInner write FBevelInner;
    property BevelOuter: Integer read FBevelOuter write FBevelOuter;
    property BevelWidth: Integer read FBevelWidth write FBevelWidth;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDLabelFill]);
end;
end.
