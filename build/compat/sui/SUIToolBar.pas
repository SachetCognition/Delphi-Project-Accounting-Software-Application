{Compatibility stub for SUI Pack - SUIToolBar}
unit SUIToolBar;

{$mode delphi}

interface

uses
  Classes, ComCtrls, Controls;

type
  TsuiToolBar = class(TToolBar)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiToolBar]);
end;

end.
