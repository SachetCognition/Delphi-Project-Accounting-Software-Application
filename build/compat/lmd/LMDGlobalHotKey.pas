unit LMDGlobalHotKey;
{$mode delphi}
interface
uses Classes;
type
  TLMDGlobalHotKey = class(TComponent)
  private
    FHotKey: Integer;
    FOnHotKey: TNotifyEvent;
  published
    property HotKey: Integer read FHotKey write FHotKey;
    property OnHotKey: TNotifyEvent read FOnHotKey write FOnHotKey;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDGlobalHotKey]);
end;
end.
