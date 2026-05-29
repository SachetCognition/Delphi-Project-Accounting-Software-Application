unit LMDGlobalHotKey;
{$mode delphi}
interface
uses Classes;
type
  TKeyEvent = procedure(Sender: TObject; var Key: Word; Shift: Integer) of object;

  TLMDGlobalHotKey = class(TComponent)
  private
    FHotKey: Integer;
    FOnHotKey: TNotifyEvent;
    FOnKeyDown: TKeyEvent;
    FActive: Boolean;
  published
    property HotKey: Integer read FHotKey write FHotKey;
    property OnHotKey: TNotifyEvent read FOnHotKey write FOnHotKey;
    property OnKeyDown: TKeyEvent read FOnKeyDown write FOnKeyDown;
    property Active: Boolean read FActive write FActive;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('LMD', [TLMDGlobalHotKey]);
end;
end.
