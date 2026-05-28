{Compatibility stub for QuickReport Export}
unit QRExport;

{$mode delphi}

interface

uses
  Classes;

type
  TQRTextFilter = class(TComponent)
  end;

  TQRCSVFilter = class(TComponent)
  end;

  TQRHTMLFilter = class(TComponent)
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('QReport', [TQRTextFilter, TQRCSVFilter, TQRHTMLFilter]);
end;

end.
