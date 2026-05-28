unit LMDScrollText;
{$mode delphi}
interface
uses Classes, StdCtrls, Controls;
type
  TLMDScrollText = class(TLabel)
  private
    FActive: Boolean;
    FScrollDirection: Integer;
    FScrollInterval: Integer;
  published
    property Active: Boolean read FActive write FActive;
    property ScrollDirection: Integer read FScrollDirection write FScrollDirection;
    property ScrollInterval: Integer read FScrollInterval write FScrollInterval;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDScrollText]);
end;
end.
