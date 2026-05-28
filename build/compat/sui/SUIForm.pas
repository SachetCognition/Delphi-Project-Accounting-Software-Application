{Compatibility stub for SUI Pack - SUIForm}
unit SUIForm;

{$mode delphi}

interface

uses
  Classes, Forms, Controls, ExtCtrls, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiForm = class(TPanel)
  private
    FTitleBarCustom: Boolean;
    FUIStyle: Integer;
    FUIStyleAutoUpdateSub: Boolean;
    FBorderColor: TColor;
    FBorderWidth: Integer;
    FTitleBarButtons: TCollection;
    FTitleBarSections: TCollection;
  published
    property TitleBarCustom: Boolean read FTitleBarCustom write FTitleBarCustom;
    property UIStyle: Integer read FUIStyle write FUIStyle;
    property UIStyleAutoUpdateSub: Boolean read FUIStyleAutoUpdateSub write FUIStyleAutoUpdateSub;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property BorderWidth: Integer read FBorderWidth write FBorderWidth;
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
    FUIStyle: Integer;
    FAutoHide: Boolean;
    FAutoHideTime: Integer;
    FOnClick: TNotifyEvent;
  public
    procedure Popup;
    procedure Hide;
  published
    property Title: string read FTitle write FTitle;
    property MessageText: string read FMessageText write FMessageText;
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
  RegisterComponents('SUI', [TsuiForm, TsuiFileTheme, TsuiMSNPopForm]);
end;

end.
