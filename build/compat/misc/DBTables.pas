{Compatibility stub for BDE DBTables unit}
unit DBTables;
{$mode delphi}
interface
uses Classes, DB;
type
  TTable = class(TDataSet)
  private
    FTableName: string;
    FDatabaseName: string;
  published
    property TableName: string read FTableName write FTableName;
    property DatabaseName: string read FDatabaseName write FDatabaseName;
  end;

  TQuery = class(TDataSet)
  private
    FSQL: TStrings;
    FDatabaseName: string;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property SQL: TStrings read FSQL write FSQL;
    property DatabaseName: string read FDatabaseName write FDatabaseName;
  end;
implementation
constructor TQuery.Create(AOwner: TComponent);
begin
  inherited;
  FSQL := TStringList.Create;
end;
destructor TQuery.Destroy;
begin
  FSQL.Free;
  inherited;
end;
end.
