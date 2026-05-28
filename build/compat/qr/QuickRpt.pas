{Compatibility stub for QuickReport}
unit QuickRpt;

{$mode delphi}

interface

uses
  Classes, Controls, Graphics, DB, ExtCtrls;

type
  TQRPrintDestination = (qrdPrinter, qrdPreview, qrdFile);

  TQuickRep = class(TComponent)
  private
    FBands: TComponent;
    FDataSet: TDataSet;
    FPage: TComponent;
    FPrintIfEmpty: Boolean;
    FSnapToGrid: Boolean;
    FUnits: Integer;
    FPrintDestination: TQRPrintDestination;
  public
    procedure Preview;
    procedure Print;
  published
    property DataSet: TDataSet read FDataSet write FDataSet;
    property PrintIfEmpty: Boolean read FPrintIfEmpty write FPrintIfEmpty;
    property SnapToGrid: Boolean read FSnapToGrid write FSnapToGrid;
    property Units: Integer read FUnits write FUnits;
  end;

  TQRBand = class(TPanel)
  private
    FBandType: Integer;
    FForceNewPage: Boolean;
  published
    property BandType: Integer read FBandType write FBandType;
    property ForceNewPage: Boolean read FForceNewPage write FForceNewPage;
  end;

  TQRBandType = Integer;

const
  rbTitle = 0;
  rbPageHeader = 1;
  rbDetail = 2;
  rbPageFooter = 3;
  rbSummary = 4;
  rbGroupHeader = 5;
  rbGroupFooter = 6;
  rbSubDetail = 7;
  rbColumnHeader = 8;
  rbOverlay = 9;

procedure Register;

implementation

procedure TQuickRep.Preview;
begin
end;

procedure TQuickRep.Print;
begin
end;

procedure Register;
begin
  RegisterComponents('QReport', [TQuickRep, TQRBand]);
end;

end.
