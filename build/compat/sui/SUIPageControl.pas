{Compatibility stub for SUI Pack - SUIPageControl}
unit SUIPageControl;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ComCtrls, Controls, Graphics;

type
  TsuiPageControl = class(TPageControl)
  private
    FUIStyle: TsuiUIStyle;
    FBorderColor: TColor;
    FFileTheme: TComponent;
    FLeftMargin: Integer;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property FileTheme: TComponent read FFileTheme write FFileTheme;
    property LeftMargin: Integer read FLeftMargin write FLeftMargin;
  end;

  TsuiTabSheet = class(TTabSheet)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiPageControl]);
end;

end.
