{Compatibility stub for SUI Pack - SUISideChannel}
unit SUISideChannel;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ExtCtrls, Controls, Graphics;

type
  TsuiSideChannel = class(TPanel)
  private
    FUIStyle: TsuiUIStyle;
    FStayOn: Boolean;
    FBorderColor: TColor;
    FCaptionFontColor: TColor;
    FOnPop: TNotifyEvent;
    FPopupMode: TsuiPopupMode;
    FQuickMove: Boolean;
    FShowButton: Boolean;
    FSideBarColor: TColor;
    FSideBarWidth: Integer;
    FSuiAlign: TsuiAlign;
    procedure SetSuiAlign(Value: TsuiAlign);
  public
    procedure Pop;
    procedure Hide;
  published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property StayOn: Boolean read FStayOn write FStayOn;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CaptionFontColor: TColor read FCaptionFontColor write FCaptionFontColor;
    property OnPop: TNotifyEvent read FOnPop write FOnPop;
    property PopupMode: TsuiPopupMode read FPopupMode write FPopupMode;
    property QuickMove: Boolean read FQuickMove write FQuickMove;
    property ShowButton: Boolean read FShowButton write FShowButton;
    property SideBarColor: TColor read FSideBarColor write FSideBarColor;
    property SideBarWidth: Integer read FSideBarWidth write FSideBarWidth;
    property Align: TsuiAlign read FSuiAlign write SetSuiAlign;
  end;

procedure Register;

implementation

procedure TsuiSideChannel.SetSuiAlign(Value: TsuiAlign);
begin
  FSuiAlign := Value;
  case Value of
    suiLeft: inherited Align := alLeft;
    suiRight: inherited Align := alRight;
    suiClient: inherited Align := alClient;
  end;
end;

procedure TsuiSideChannel.Pop;
begin
end;

procedure TsuiSideChannel.Hide;
begin
end;

procedure Register;
begin
  RegisterComponents('SUI', [TsuiSideChannel]);
end;

end.
