{Compatibility stub for SUI Pack - SUITabControl}
unit SUITabControl;

{$mode delphi}

interface

uses
  Classes, ComCtrls, Controls;

type
  TsuiTabControl = class(TTabControl)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiTabControl]);
end;

end.
