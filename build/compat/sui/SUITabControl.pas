{Compatibility stub for SUI Pack - SUITabControl}
unit SUITabControl;

{$mode delphi}

interface

uses
  SUIMgr, Classes, ComCtrls, Controls;

type
  TsuiTabControl = class(TTabControl)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiTabControl]);
end;

end.
