{Compatibility stub for Delphi ADODB unit}
unit ADODB;

{$mode delphi}

interface

uses
  Classes, SysUtils, DB;

const
  id_yes = 6; id_no = 7; id_ok = 1; id_cancel = 2;
  id_abort = 3; id_retry = 4; id_ignore = 5;

type
  TConnectMode = (cmUnknown, cmRead, cmWrite, cmReadWrite,
    cmShareDenyRead, cmShareDenyWrite, cmShareExclusive, cmShareDenyNone);

  TDataType = (ftUnknown, ftString, ftSmallint, ftInteger, ftWord,
    ftBoolean, ftFloat, ftCurrency, ftBCD, ftDate, ftTime, ftDateTime,
    ftBytes, ftVarBytes, ftAutoInc, ftBlob, ftMemo, ftGraphic, ftFmtMemo,
    ftParadoxOle, ftDBaseOle, ftTypedBinary, ftCursor, ftFixedChar,
    ftWideString, ftLargeint, ftADT, ftArray, ftReference, ftDataSet,
    ftOraBlob, ftOraClob, ftVariant, ftInterface, ftIDispatch, ftGuid);

  TParameterDirection = (pdInput, pdOutput, pdInputOutput, pdReturnValue);

  TADOConnection = class(TComponent)
  private
    FConnectionString: string;
    FConnected: Boolean;
    FLoginPrompt: Boolean;
    FMode: TConnectMode;
    FProvider: string;
    FDefaultDatabase: string;
    FKeepConnection: Boolean;
    FOnDisconnect: TNotifyEvent;
    FBeforeConnect: TNotifyEvent;
    FAfterConnect: TNotifyEvent;
published
    procedure Open; overload;
    procedure Open(const UserID, Password: string); overload;
    procedure Close;
    function Execute(const CommandText: string): Integer;
published
    property ConnectionString: string read FConnectionString write FConnectionString;
    property Connected: Boolean read FConnected write FConnected;
    property LoginPrompt: Boolean read FLoginPrompt write FLoginPrompt;
    property Mode: TConnectMode read FMode write FMode;
    property Provider: string read FProvider write FProvider;
    property DefaultDatabase: string read FDefaultDatabase write FDefaultDatabase;
    property KeepConnection: Boolean read FKeepConnection write FKeepConnection;
    property OnDisconnect: TNotifyEvent read FOnDisconnect write FOnDisconnect;
    property BeforeConnect: TNotifyEvent read FBeforeConnect write FBeforeConnect;
    property AfterConnect: TNotifyEvent read FAfterConnect write FAfterConnect;
  end;

  TParameterAttribute = (paSigned, paNullable, paLong);
  TParameterAttributes = set of TParameterAttribute;

  TParameter = class(TCollectionItem)
  private
    FName: string;
    FValue: Variant;
    FDataType: TDataType;
    FDirection: TParameterDirection;
    FSize: Integer;
    FAttributes: TParameterAttributes;
    FPrecision: Integer;
    FNumericScale: Integer;
  published
    property Name: string read FName write FName;
    property Value: Variant read FValue write FValue;
    property DataType: TDataType read FDataType write FDataType;
    property Direction: TParameterDirection read FDirection write FDirection;
    property Size: Integer read FSize write FSize;
    property Attributes: TParameterAttributes read FAttributes write FAttributes;
    property Precision: Integer read FPrecision write FPrecision;
    property NumericScale: Integer read FNumericScale write FNumericScale;
  end;

  TParameters = class(TCollection)
  private
    function GetItem(Index: Integer): TParameter;
published
    function ParamByName(const AName: string): TParameter;
    property Items[Index: Integer]: TParameter read GetItem; default;
  end;

  TCursorType = (ctUnspecified, ctOpenForwardOnly, ctKeyset, ctDynamic, ctStatic);

  TADOQuery = class(TDataSet)
  private
    FConnection: TADOConnection;
    FSQL: TStrings;
    FActive: Boolean;
    FCursorType: TCursorType;
    FParameters: TParameters;
    FAfterScroll: TDataSetNotifyEvent;
published
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ExecSQL;
    procedure Open;
    procedure Close;
    procedure Requery;
published
    property Connection: TADOConnection read FConnection write FConnection;
    property SQL: TStrings read FSQL write FSQL;
    property Active: Boolean read FActive write FActive;
    property CursorType: TCursorType read FCursorType write FCursorType;
    property Parameters: TParameters read FParameters write FParameters;
    property AfterScroll: TDataSetNotifyEvent read FAfterScroll write FAfterScroll;
  end;

  TADOTable = class(TDataSet)
  private
    FConnection: TADOConnection;
    FTableName: string;
    FActive: Boolean;
published
    property Connection: TADOConnection read FConnection write FConnection;
    property TableName: string read FTableName write FTableName;
    property Active: Boolean read FActive write FActive;
  end;

  TADOStoredProc = class(TDataSet)
  private
    FConnection: TADOConnection;
    FProcedureName: string;
    FParameters: TParameters;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ExecProc;
    property Parameters: TParameters read FParameters write FParameters;
  published
    property Connection: TADOConnection read FConnection write FConnection;
    property ProcedureName: string read FProcedureName write FProcedureName;
  end;

  TADOCommand = class(TComponent)
  private
    FConnection: TADOConnection;
    FCommandText: string;
    FParameters: TParameters;
published
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Execute;
published
    property Connection: TADOConnection read FConnection write FConnection;
    property CommandText: string read FCommandText write FCommandText;
    property Parameters: TParameters read FParameters write FParameters;
  end;

  TWideStringField = class(TStringField)
  end;

  TBCDField = class(TFloatField)
  end;

procedure Register;

implementation

{ TParameters }

function TParameters.GetItem(Index: Integer): TParameter;
begin
  Result := TParameter(inherited Items[Index]);
end;

function TParameters.ParamByName(const AName: string): TParameter;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if CompareText(Items[I].Name, AName) = 0 then
    begin
      Result := Items[I];
      Exit;
    end;
  Result := nil;
end;

{ TADOConnection }

procedure TADOConnection.Open;
begin
  FConnected := True;
end;

procedure TADOConnection.Open(const UserID, Password: string);
begin
  FConnected := True;
end;

procedure TADOConnection.Close;
begin
  FConnected := False;
end;

function TADOConnection.Execute(const CommandText: string): Integer;
begin
  Result := 0;
end;

{ TADOQuery }

constructor TADOQuery.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSQL := TStringList.Create;
  FParameters := TParameters.Create(TParameter);
end;

destructor TADOQuery.Destroy;
begin
  FParameters.Free;
  FSQL.Free;
  inherited Destroy;
end;

procedure TADOQuery.ExecSQL;
begin
end;

procedure TADOQuery.Open;
begin
  FActive := True;
end;

procedure TADOQuery.Close;
begin
  FActive := False;
end;

procedure TADOQuery.Requery;
begin
end;

{ TADOStoredProc }

constructor TADOStoredProc.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FParameters := TParameters.Create(TParameter);
end;

destructor TADOStoredProc.Destroy;
begin
  FParameters.Free;
  inherited Destroy;
end;

procedure TADOStoredProc.ExecProc;
begin
end;

{ TADOCommand }

constructor TADOCommand.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FParameters := TParameters.Create(TParameter);
end;

destructor TADOCommand.Destroy;
begin
  FParameters.Free;
  inherited Destroy;
end;

procedure TADOCommand.Execute;
begin
end;

procedure Register;
begin
  RegisterComponents('ADO', [TADOConnection, TADOQuery, TADOTable,
    TADOStoredProc, TADOCommand]);
end;

end.
