{Compatibility stub for Delphi jpeg unit}
unit jpeg;
{$mode delphi}
interface
uses Classes, Graphics;
type
  TJPEGImage = class(TGraphic)
  private
    FPixelFormat: Integer;
    FCompressionQuality: Integer;
    FProgressiveDisplay: Boolean;
    FProgressiveEncoding: Boolean;
    FPerformance: Integer;
    FScale: Integer;
    FSmoothing: Boolean;
    FGrayscale: Boolean;
  public
    procedure Assign(Source: TPersistent); override;
    procedure LoadFromStream(Stream: TStream); override;
    procedure SaveToStream(Stream: TStream); override;
    procedure Draw(ACanvas: TCanvas; const Rect: TRect); override;
    function GetEmpty: Boolean; override;
    function GetHeight: Integer; override;
    function GetWidth: Integer; override;
    procedure SetHeight(Value: Integer); override;
    procedure SetWidth(Value: Integer); override;
    function GetMimeType: string; override;
    class function GetFileExtensions: string; override;
  published
    property CompressionQuality: Integer read FCompressionQuality write FCompressionQuality;
    property ProgressiveDisplay: Boolean read FProgressiveDisplay write FProgressiveDisplay;
    property ProgressiveEncoding: Boolean read FProgressiveEncoding write FProgressiveEncoding;
  end;
implementation
procedure TJPEGImage.Assign(Source: TPersistent);
begin
end;
procedure TJPEGImage.LoadFromStream(Stream: TStream);
begin
end;
procedure TJPEGImage.SaveToStream(Stream: TStream);
begin
end;
procedure TJPEGImage.Draw(ACanvas: TCanvas; const Rect: TRect);
begin
end;
function TJPEGImage.GetEmpty: Boolean;
begin
  Result := True;
end;
function TJPEGImage.GetHeight: Integer;
begin
  Result := 0;
end;
function TJPEGImage.GetWidth: Integer;
begin
  Result := 0;
end;
procedure TJPEGImage.SetHeight(Value: Integer);
begin
end;
procedure TJPEGImage.SetWidth(Value: Integer);
begin
end;
function TJPEGImage.GetMimeType: string;
begin
  Result := 'image/jpeg';
end;
class function TJPEGImage.GetFileExtensions: string;
begin
  Result := 'jpg;jpeg';
end;
end.
