{Compatibility stub for DevExpress WinXP Bar}
unit dxWinXPBar;
{$mode delphi}
interface
uses Classes, Controls, ExtCtrls;

type
  TdxWinXPBarItem = class(TCollectionItem)
  private
    FCaption: string;
    FVisible: Boolean;
    FEnabled: Boolean;
    FImageIndex: Integer;
    FOnClick: TNotifyEvent;
  published
    property Caption: string read FCaption write FCaption;
    property Visible: Boolean read FVisible write FVisible;
    property Enabled: Boolean read FEnabled write FEnabled;
    property ImageIndex: Integer read FImageIndex write FImageIndex;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  TdxWinXPBarItems = class(TCollection)
  private
    function GetItem(Index: Integer): TdxWinXPBarItem;
  public
    property Items[Index: Integer]: TdxWinXPBarItem read GetItem; default;
  end;

  TdxWinXPBarGroup = class(TCollectionItem)
  private
    FCaption: string;
    FVisible: Boolean;
    FItems: TdxWinXPBarItems;
    FOnClick: TNotifyEvent;
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
  published
    property Caption: string read FCaption write FCaption;
    property Visible: Boolean read FVisible write FVisible;
    property Items: TdxWinXPBarItems read FItems;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  TdxWinXPBarGroups = class(TCollection)
  private
    function GetItem(Index: Integer): TdxWinXPBarGroup;
  public
    property Items[Index: Integer]: TdxWinXPBarGroup read GetItem; default;
  end;

  TdxWinXPBar = class(TPanel)
  private
    FGroups: TdxWinXPBarGroups;
    FCollapsed: Boolean;
    FItems: TdxWinXPBarItems;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Groups: TdxWinXPBarGroups read FGroups;
    property Collapsed: Boolean read FCollapsed write FCollapsed;
    property Items: TdxWinXPBarItems read FItems;
  end;

procedure Register;
implementation

function TdxWinXPBarItems.GetItem(Index: Integer): TdxWinXPBarItem;
begin
  Result := TdxWinXPBarItem(inherited Items[Index]);
end;

constructor TdxWinXPBarGroup.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FItems := TdxWinXPBarItems.Create(TdxWinXPBarItem);
  FVisible := True;
end;

destructor TdxWinXPBarGroup.Destroy;
begin
  FItems.Free;
  inherited Destroy;
end;

function TdxWinXPBarGroups.GetItem(Index: Integer): TdxWinXPBarGroup;
begin
  Result := TdxWinXPBarGroup(inherited Items[Index]);
end;

constructor TdxWinXPBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FGroups := TdxWinXPBarGroups.Create(TdxWinXPBarGroup);
  FItems := TdxWinXPBarItems.Create(TdxWinXPBarItem);
end;

destructor TdxWinXPBar.Destroy;
begin
  FItems.Free;
  FGroups.Free;
  inherited Destroy;
end;

procedure Register;
begin
  RegisterComponents('DX', [TdxWinXPBar]);
end;
end.
