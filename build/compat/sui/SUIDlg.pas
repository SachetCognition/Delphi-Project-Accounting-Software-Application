{Compatibility stub for SUI Pack - SUIDlg}
unit SUIDlg;

{$mode delphi}

interface

uses
  SUIMgr, Classes, Dialogs;

type
  TsuiDialog = class(TComponent)
  private
    FUIStyle: TsuiUIStyle;
published
    property UIStyle: TsuiUIStyle read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiDialog]);
end;

end.
