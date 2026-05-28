{Compatibility stub for SUI Pack - SUIPageControl}
unit SUIPageControl;

{$mode delphi}

interface

uses
  Classes, ComCtrls, Controls;

type
  TsuiPageControl = class(TPageControl)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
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
