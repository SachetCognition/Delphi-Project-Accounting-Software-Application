{Compatibility stub for SUI Pack - SUIImagePanel}
unit SUIImagePanel;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ExtCtrls, Controls, Graphics;

type
  TsuiImagePanel = class(TPanel)
  private
    FUIStyle: TsuiUIStyle;
    FPicture: TPicture;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiImagePanel]);
end;

end.
