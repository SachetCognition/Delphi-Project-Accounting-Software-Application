unit LMDGlyphLabel;
{$mode delphi}
interface
uses Classes, StdCtrls, Graphics;
type
  TLMDGlyphLabel = class(TLabel)
  private
    FImageIndex: Integer;
    FImageList: TComponent;
  published
    property ImageIndex: Integer read FImageIndex write FImageIndex;
    property ImageList: TComponent read FImageList write FImageList;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDGlyphLabel]);
end;
end.
