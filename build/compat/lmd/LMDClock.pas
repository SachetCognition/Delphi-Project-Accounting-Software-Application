unit LMDClock;
{$mode delphi}
interface
uses Classes, StdCtrls, Controls;
type
  TLMDClockDigital = class(TPersistent)
  private
    FHorzsize: Integer;
    FVertsize: Integer;
    FCaption: string;
  public
    property Horzsize: Integer read FHorzsize write FHorzsize;
    property Vertsize: Integer read FVertsize write FVertsize;
    property Caption: string read FCaption write FCaption;
  end;

  TLMDClock = class(TLabel)
  private
    FClockType: Integer;
    FCustomDateTimeFormat: string;
    FDigitalOnly: Boolean;
    FDigital: TLMDClockDigital;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Digital: TLMDClockDigital read FDigital write FDigital;
  published
    property ClockType: Integer read FClockType write FClockType;
    property CustomDateTimeFormat: string read FCustomDateTimeFormat write FCustomDateTimeFormat;
    property DigitalOnly: Boolean read FDigitalOnly write FDigitalOnly;
  end;
procedure Register;
implementation
constructor TLMDClock.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDigital := TLMDClockDigital.Create;
end;
destructor TLMDClock.Destroy;
begin
  FDigital.Free;
  inherited Destroy;
end;
procedure Register;
begin
  RegisterComponents('LMD', [TLMDClock]);
end;
end.
