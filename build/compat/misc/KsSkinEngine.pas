{Compatibility stub for KsSkin Engine}
unit KsSkinEngine;
{$mode delphi}
interface
uses Classes;
type
  TKsSkinEngine = class(TComponent)
  private
    FSkinFile: string;
    FActive: Boolean;
  published
    property SkinFile: string read FSkinFile write FSkinFile;
    property Active: Boolean read FActive write FActive;
  end;
procedure Register;
implementation
procedure Register;
begin
  RegisterComponents('KsSkin', [TKsSkinEngine]);
end;
end.
