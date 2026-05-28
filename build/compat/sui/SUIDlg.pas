{Compatibility stub for SUI Pack - SUIDlg}
unit SUIDlg;

{$mode delphi}

interface

uses
  Classes, Dialogs;

type
  TsuiDialog = class(TComponent)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiDialog]);
end;

end.
