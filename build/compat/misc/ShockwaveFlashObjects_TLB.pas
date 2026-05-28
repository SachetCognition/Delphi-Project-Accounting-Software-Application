{Compatibility stub for Shockwave Flash ActiveX}
unit ShockwaveFlashObjects_TLB;
{$mode delphi}
interface
uses Classes, Controls;
type
  TShockwaveFlash = class(TCustomControl)
  private
    FMovie: string;
  published
    property Movie: string read FMovie write FMovie;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('ActiveX', [TShockwaveFlash]);
end;
end.
