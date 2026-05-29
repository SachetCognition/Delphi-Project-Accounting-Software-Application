{Register non-standard properties in PropertiesToSkip so the LCL DFM reader
 silently skips them instead of raising errors. We register a comprehensive
 set of property names from the Delphi 7 DFM files to avoid per-form failures.}
unit DFMStreamCompat;

{$mode delphi}

interface

uses
  Classes, LResources;

implementation

procedure R(const APropName: string);
begin
  if PropertiesToSkip <> nil then
    PropertiesToSkip.Add(TPersistent, APropName, '', '');
end;

initialization
  { SUI component properties }
  R('UIStyle'); R('UIStyleAutoUpdateSub'); R('FileTheme');
  R('BorderColor'); R('BorderWidth'); R('ButtonType');
  R('RoundCorner'); R('MenuBarColor'); R('MenuBarHeight');
  R('TitleBarButtons'); R('TitleBarSections'); R('TitleBarCustom');
  R('TitleBarDrawAppIcon'); R('Version');
  R('PanelColor'); R('ArrowColor'); R('ButtonColor');
  R('ButtonBorderColor'); R('ButtonDownColor');
  R('FocusedRectMargin'); R('MouseContinuouslyDownInterval');
  R('ResHandle'); R('LeftMargin');
  R('CaptionFontColor'); R('PopupMode');
  R('QuickMove'); R('ShowButton');
  R('SideBarColor'); R('SideBarWidth'); R('StayOn');
  R('AnimateTime'); R('AutoPosition'); R('ClickHide');
  R('PositionX'); R('PositionY'); R('StayTime');
  R('MessageText'); R('AutoHide'); R('AutoHideTime');
  R('ThemeFile'); R('ThemeObject');
  R('TitleFont'); R('BodyFont'); R('MessageFont');

  { LMD component properties }
  R('Bevel'); R('CustomDateTimeFormat'); R('DigitalOnly');
  R('Digital'); R('ClockType'); R('EnterColor');
  R('GlyphCount'); R('About'); R('Face3D');
  R('FocusColor'); R('CustomButtons'); R('Timer');
  R('FillObject'); R('TextSettings'); R('Speed');
  R('ScrollText'); R('Direction'); R('Active');
  R('HourHand'); R('MinuteHand'); R('SecondHand');
  R('TickMarks'); R('Face'); R('AlarmHand');
  R('DateTimeFormat'); R('ClockMode'); R('AlarmEnabled');

  { PDJ component properties }
  R('ColorBackground'); R('ColorFrame'); R('Collapsed');
  R('HandCursor'); R('PDJXPCollapsePanel'); R('ExpandedHeight');
  R('BackColor'); R('TextFont'); R('TextLeft'); R('TextTop');
  R('IconLeft'); R('IconTop'); R('RoundValue');
  R('ColorCheckMark'); R('CheckColor'); R('ToolType');

  { DevExpress/KsSkin/other }
  R('SkinEngine'); R('SkinStyle'); R('BarStyle'); R('ThemeManager');
  R('SkinObject'); R('SkinStore'); R('SkinStoreCompression');
  R('SkinStream'); R('StretchBackground'); R('BlackAndWhiteGlyph');
  R('BoundLines'); R('SizeGrip'); R('HeaderHotTrack');
  R('DragType'); R('InnerColor'); R('Performance');
  R('DeltaHue'); R('MinimizeApplication'); R('StayOnTop');

  { DB grid extended properties }
  R('BGColor'); R('FixedBGColor'); R('FixedColor');
  R('FocusedColor'); R('FontColor'); R('SelectedColor');
  R('TitleFontColor'); R('HeaderFont'); R('TitleColor');
  R('FixedGridLineColor'); R('EvenRowColor'); R('OddRowColor');

  { Button image properties }
  R('PicNormal'); R('PicMouseOn'); R('PicMouseDown'); R('Icon');

  { Events on custom components }
  R('OnPop'); R('OnCollapse'); R('OnExpand'); R('OnPopup');

  { Field/DB properties not published in FPC's TDataSet/TField }
  R('Size'); R('Precision'); R('NumericScale');
  R('Parameters'); R('AutoCalcFields'); R('AutoEdit');
  R('Attributes'); R('Expression'); R('ResetAfterPrint');

  { Sub-object properties that would cause cascading errors }
  R('ButtonLayout'); R('Horzsize'); R('Vertsize');
  R('Frame'); R('FontFX'); R('Shadow');
  R('Page'); R('PrinterSettings');

  { Standard Delphi properties not published in LCL }
  R('MenuAnimation'); R('TrackButton'); R('AutoPopup');
  R('OwnerDraw'); R('AutoHotkeys'); R('AutoLineReduction');
  R('DockSite'); R('Flat'); R('ShowCaptions');
  R('Wrapable'); R('EdgeBorders'); R('EdgeInner');
  R('EdgeOuter'); R('ParentColor'); R('ParentCtl3D');
  R('Ctl3D'); R('OldCreateOrder'); R('Scaled');
  R('AlphaBlendValue');

  { QuickReport properties }
  R('AlignToBand'); R('AutoStretch'); R('FontSize');
  R('Zoom'); R('PrintBefore'); R('ForceNewPage');
  R('Functions'); R('Options'); R('AlignToBottom');
  R('ForceNewColumn'); R('ShowGlyph'); R('ShowCaption');
  R('CaptionMargin');

  { Misc properties }
  R('Transparent'); R('Stretch'); R('Style');
  R('Expanded'); R('Spacing'); R('UseCheckBox');
  R('CheckBoxAlignment'); R('BlobType');
  R('ButtonHeight'); R('ButtonWidth'); R('DisabledImages');

  { Persistent field properties from Delphi DFMs }
  R('KeyField'); R('ListField'); R('ListSource');
  R('EditMask'); R('DisplayLabel'); R('DisplayWidth');
  R('FieldName');

end.
