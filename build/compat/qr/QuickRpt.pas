{Compatibility stub for QuickReport}
unit QuickRpt;

{$mode delphi}

interface

uses
  Classes, Controls, Graphics, DB, ExtCtrls;

type
  TQRPrintDestination = (qrdPrinter, qrdPreview, qrdFile);
  TQRUnit = (MM, Inches, Native, Pixels, Characters);

  TQuickRep = class(TPanel)
  private
    FBands: TComponent;
    FDataSet: TDataSet;
    FPage: TComponent;
    FPrintIfEmpty: Boolean;
    FSnapToGrid: Boolean;
    FUnits: TQRUnit;
    FPrintDestination: TQRPrintDestination;
  public
    procedure Preview;
    procedure Print;
  published
    property DataSet: TDataSet read FDataSet write FDataSet;
    property PrintIfEmpty: Boolean read FPrintIfEmpty write FPrintIfEmpty;
    property SnapToGrid: Boolean read FSnapToGrid write FSnapToGrid;
    property Units: TQRUnit read FUnits write FUnits;
  end;

  TQRBandType = (rbTitle, rbPageHeader, rbDetail, rbPageFooter, rbSummary,
    rbGroupHeader, rbGroupFooter, rbSubDetail, rbColumnHeader, rbOverlay);

  TQRBand = class(TPanel)
  private
    FBandType: TQRBandType;
    FForceNewPage: Boolean;
  published
    property BandType: TQRBandType read FBandType write FBandType;
    property ForceNewPage: Boolean read FForceNewPage write FForceNewPage;
  end;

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
