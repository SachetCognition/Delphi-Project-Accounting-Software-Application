{Compatibility stub for SUI Pack - SUIDBCtrls}
unit SUIDBCtrls;

{$mode delphi}

interface

uses
  SUIMgr, Classes, DBGrids, DBCtrls, Controls, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiDBGrid = class(TDBGrid)
  private
    FUIStyle: TsuiUIStyle;
    FBGColor: TColor;
    FBorderColor: TColor;
    FFixedBGColor: TColor;
    FFixedColor: TColor;
    FFocusedColor: TColor;
    FFontColor: TColor;
    FSelectedColor: TColor;
    FTitleFontColor: TColor;
    FExpanded: Boolean;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property BGColor: TColor read FBGColor write FBGColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property FixedBGColor: TColor read FFixedBGColor write FFixedBGColor;
    property FixedColor: TColor read FFixedColor write FFixedColor;
    property FocusedColor: TColor read FFocusedColor write FFocusedColor;
    property FontColor: TColor read FFontColor write FFontColor;
    property SelectedColor: TColor read FSelectedColor write FSelectedColor;
    property TitleFontColor: TColor read FTitleFontColor write FTitleFontColor;
    property Expanded: Boolean read FExpanded write FExpanded;
  end;

  TsuiDBLookupComboBox = class(TDBLookupComboBox)
  private
    FUIStyle: TsuiUIStyle;
    FArrowColor: TColor;
    FBorderColor: TColor;
    FButtonColor: TColor;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property ArrowColor: TColor read FArrowColor write FArrowColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property ButtonColor: TColor read FButtonColor write FButtonColor;
  end;

  TsuiDBEdit = class(TDBEdit)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiDBGrid]);
end;

end.
