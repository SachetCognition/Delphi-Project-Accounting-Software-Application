{Compatibility stub for SUI Pack - SUIDBCtrls}
unit SUIDBCtrls;

{$mode delphi}

interface

uses
  Classes, DBGrids, DBCtrls, Controls, Graphics;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TsuiDBGrid = class(TDBGrid)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

  TsuiDBLookupComboBox = class(TDBLookupComboBox)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

  TsuiDBEdit = class(TDBEdit)
  private
    FUIStyle: Integer;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('SUI', [TsuiDBGrid]);
end;

end.
