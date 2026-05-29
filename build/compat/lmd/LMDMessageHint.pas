unit LMDMessageHint;
{$mode delphi}
interface
uses Classes, Controls, Graphics;
type
  TLMDMessageHint = class(TComponent)
  private
    FFont: TFont;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Font: TFont read FFont write FFont;
  end;
procedure Register;
implementation
constructor TLMDMessageHint.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFont := TFont.Create;
end;
destructor TLMDMessageHint.Destroy;
begin
  FFont.Free;
  inherited Destroy;
end;
procedure Register;
begin
  RegisterComponents('LMD', [TLMDMessageHint]);
end;
end.
