{Compatibility stub for SUI Pack - SUIForm}
unit SUIForm;

{$mode delphi}

interface

uses
  SUIMgr, Classes, Forms, Controls, ExtCtrls, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiForm = class(TPanel)
  private
    FTitleBarCustom: Boolean;
    FUIStyle: TsuiUIStyle;
    FUIStyleAutoUpdateSub: Boolean;
    FBorderColor: TColor;
    FBorderWidth: Integer;
    FMenuBarColor: TColor;
    FMenuBarHeight: Integer;
    FRoundCorner: Integer;
    FStretch: Boolean;
    FTransparent: Boolean;
    FFileTheme: TComponent;
    FVersion: string;
    FTitleBarDrawAppIcon: Boolean;
    FButtonType: TsuiButtonType;
published
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
published
    property TitleBarCustom: Boolean read FTitleBarCustom write FTitleBarCustom;
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property UIStyleAutoUpdateSub: Boolean read FUIStyleAutoUpdateSub write FUIStyleAutoUpdateSub;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property BorderWidth: Integer read FBorderWidth write FBorderWidth;
    property MenuBarColor: TColor read FMenuBarColor write FMenuBarColor;
    property MenuBarHeight: Integer read FMenuBarHeight write FMenuBarHeight;
    property RoundCorner: Integer read FRoundCorner write FRoundCorner;
    property Stretch: Boolean read FStretch write FStretch;
    property Transparent: Boolean read FTransparent write FTransparent;
    property FileTheme: TComponent read FFileTheme write FFileTheme;
    property Version: string read FVersion write FVersion;
    property TitleBarDrawAppIcon: Boolean read FTitleBarDrawAppIcon write FTitleBarDrawAppIcon;
    property ButtonType: TsuiButtonType read FButtonType write FButtonType;
  end;

  TsuiFileTheme = class(TComponent)
  private
    FThemeFile: string;
published
    property ThemeFile: string read FThemeFile write FThemeFile;
  end;

  TsuiMSNPopForm = class(TComponent)
  private
    FTitle: string;
    FMessageText: string;
    FUIStyle: TsuiUIStyle;
    FAutoHide: Boolean;
    FAutoHideTime: Integer;
    FOnClick: TNotifyEvent;
    FAnimateTime: Integer;
    FAutoPosition: Boolean;
    FClickHide: Boolean;
    FPositionX: Integer;
    FPositionY: Integer;
    FStayTime: Integer;
published
    procedure Popup;
    procedure Hide;
published
    property Title: string read FTitle write FTitle;
    property MessageText: string read FMessageText write FMessageText;
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property AutoHide: Boolean read FAutoHide write FAutoHide;
    property AutoHideTime: Integer read FAutoHideTime write FAutoHideTime;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
    property AnimateTime: Integer read FAnimateTime write FAnimateTime;
    property AutoPosition: Boolean read FAutoPosition write FAutoPosition;
    property ClickHide: Boolean read FClickHide write FClickHide;
    property PositionX: Integer read FPositionX write FPositionX;
    property PositionY: Integer read FPositionY write FPositionY;
    property StayTime: Integer read FStayTime write FStayTime;
  end;

procedure Register;

implementation

constructor TsuiForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TsuiForm.Destroy;
begin
  inherited Destroy;
end;

procedure TsuiMSNPopForm.Popup;
begin
end;

procedure TsuiMSNPopForm.Hide;
begin
end;

procedure Register;
begin
  RegisterComponents('SUI', [TsuiForm, TsuiFileTheme, TsuiMSNPopForm]);
end;

end.
