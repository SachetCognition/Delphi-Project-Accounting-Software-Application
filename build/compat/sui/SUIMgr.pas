{Compatibility stub for SUI Pack - SUIMgr}
unit SUIMgr;

{$mode delphi}

interface

uses
  Classes, Graphics;

type
  TsuiUIStyle = (WinXP, MacOS, DeepBlue, Protein, BlueGlass, FromThemeFile);
  TsuiButtonType = (suiClose, suiControlBox, suiCustom, suiMax, suiMin);
  TsuiPopupMode = (suiMouseClick, suiMouseOver, suiManual);
  TsuiAlign = (suiLeft, suiRight, suiClient);

  TsuiTitleBarButton = class(TCollectionItem)
  private
    FUIStyle: TsuiUIStyle;
    FButtonType: TsuiButtonType;
    FLeft: Integer;
    FTop: Integer;
    FVisible: Boolean;
    FTransparent: Boolean;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
    property ButtonType: TsuiButtonType read FButtonType write FButtonType;
    property Left: Integer read FLeft write FLeft;
    property Top: Integer read FTop write FTop;
    property Visible: Boolean read FVisible write FVisible;
    property Transparent: Boolean read FTransparent write FTransparent;
  end;

  TsuiTitleBarButtons = class(TCollection)
published
    constructor Create;
  end;

  TsuiTitleBarSection = class(TCollectionItem)
  private
    FAutoSize: Boolean;
    FWidth: Integer;
    FText: string;
    FAlignment: Integer;
    FCaption: string;
    FExpanded: Boolean;
    FFieldName: string;
    FImageIndex: Integer;
    FName: string;
    FOnClick: TNotifyEvent;
    FStretch: Boolean;
    FVisible: Boolean;
    FValue: string;
    FSize: Integer;
    FPrecision: Integer;
    FDataType: Integer;
    FAttributes: Integer;
    FAlign: TsuiAlign;
published
    property AutoSize: Boolean read FAutoSize write FAutoSize;
    property Width: Integer read FWidth write FWidth;
    property Text: string read FText write FText;
    property Alignment: Integer read FAlignment write FAlignment;
    property Caption: string read FCaption write FCaption;
    property Expanded: Boolean read FExpanded write FExpanded;
    property FieldName: string read FFieldName write FFieldName;
    property ImageIndex: Integer read FImageIndex write FImageIndex;
    property Name: string read FName write FName;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
    property Stretch: Boolean read FStretch write FStretch;
    property Visible: Boolean read FVisible write FVisible;
    property Value: string read FValue write FValue;
    property Size: Integer read FSize write FSize;
    property Precision: Integer read FPrecision write FPrecision;
    property DataType: Integer read FDataType write FDataType;
    property Attributes: Integer read FAttributes write FAttributes;
    property Align: TsuiAlign read FAlign write FAlign;
  end;

  TsuiTitleBarSections = class(TCollection)
published
    constructor Create;
  end;

  TsuiThemeManager = class(TComponent)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

constructor TsuiTitleBarButtons.Create;
begin
  inherited Create(TsuiTitleBarButton);
end;

constructor TsuiTitleBarSections.Create;
begin
  inherited Create(TsuiTitleBarSection);
end;

procedure Register;
begin
  RegisterComponents('SUI', [TsuiThemeManager]);
end;

end.
