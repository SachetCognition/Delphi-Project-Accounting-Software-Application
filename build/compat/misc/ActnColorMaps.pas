{Compatibility stub for Action Color Maps}
unit ActnColorMaps;
{$mode delphi}
interface
uses Classes, Graphics;
type
  TCustomActionBarColorMap = class(TComponent)
  private
    FColor: TColor;
  published
    property Color: TColor read FColor write FColor;
  end;
  TXPColorMap = class(TCustomActionBarColorMap)
  end;
implementation
end.
