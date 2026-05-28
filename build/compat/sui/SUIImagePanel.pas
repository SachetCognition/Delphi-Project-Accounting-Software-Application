{Compatibility stub for SUI Pack - SUIImagePanel}
unit SUIImagePanel;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls, Graphics;

type
  TsuiImagePanel = class(TPanel)
  private
    FUIStyle: Integer;
    FPicture: TPicture;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiImagePanel]);
end;

end.
