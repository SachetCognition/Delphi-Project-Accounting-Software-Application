{Compatibility stub for TE Dialogs}
unit te_dialogs;
{$mode delphi}
interface
uses Classes, Dialogs;
type
  TTeOpenDialog = class(TOpenDialog)
  end;

  TTeDirectoryDialog = class(TOpenDialog)
  private
    FDirectory: string;
  published
    property Directory: string read FDirectory write FDirectory;
  end;

  TPrinterSetupDialog = class(TCommonDialog)
  public
    function Execute: Boolean; override;
  end;
procedure Register;
implementation
function TPrinterSetupDialog.Execute: Boolean;
begin
  Result := False;
end;

procedure Register;
begin
  RegisterComponents('TE', [TTeDirectoryDialog, TPrinterSetupDialog]);
end;
end.
