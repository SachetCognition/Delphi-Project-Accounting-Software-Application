unit LMDSpeedButton;
{$mode delphi}
interface
uses Classes, Buttons, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TLMDSpeedButton = class(TSpeedButton)
  private
    FImageIndex: Integer;
    FImageList: TComponent;
    FBevel: Integer;
    FStyle: Integer;
    FGlyphCount: Integer;
    FEnterColor: TColor;
published
    property ImageIndex: Integer read FImageIndex write FImageIndex;
    property ImageList: TComponent read FImageList write FImageList;
    property EnterColor: TColor read FEnterColor write FEnterColor;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDSpeedButton]);
end;
end.
