unit LMDClock;
{$mode delphi}
interface
uses Classes, StdCtrls, Controls;
type
  TLMDClockDigital = class(TPersistent)
  private
    FCaption: string;
  published
    property Caption: string read FCaption write FCaption;
  end;

  TLMDClock = class(TLabel)
  private
    FClockType: Integer;
    FDigital: TLMDClockDigital;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property ClockType: Integer read FClockType write FClockType;
    property Digital: TLMDClockDigital read FDigital write FDigital;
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
