{Compatibility stub for SUI Pack - MSN Popup Form}
unit SUIPopForm;
{$mode delphi}
interface
uses Classes, Forms, Controls, ExtCtrls;
type
  TsuiMSNPopForm = class(TComponent)
  private
    FTitle: string;
    FCaption: string;
    FUIStyle: Integer;
    FAutoHide: Boolean;
    FAutoHideTime: Integer;
    FOnClick: TNotifyEvent;
  public
    procedure Popup;
    procedure Hide;
  published
    property Title: string read FTitle write FTitle;
    property Caption: string read FCaption write FCaption;
    property UIStyle: Integer read FUIStyle write FUIStyle;
    property AutoHide: Boolean read FAutoHide write FAutoHide;
    property AutoHideTime: Integer read FAutoHideTime write FAutoHideTime;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;
procedure Register;
implementation
procedure TsuiMSNPopForm.Popup;
begin
end;
procedure TsuiMSNPopForm.Hide;
begin
end;
procedure Register;
begin
  RegisterComponents('SUI', [TsuiMSNPopForm]);
end;
end.
