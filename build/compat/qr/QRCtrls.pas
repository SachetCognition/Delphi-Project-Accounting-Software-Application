{Compatibility stub for QuickReport Controls}
unit QRCtrls;

{$mode delphi}

interface

uses
  Classes, Controls, Graphics, StdCtrls, ExtCtrls, DB;

type
  TQRLabel = class(TLabel)
  private
    FAlignToBand: Boolean;
    FAutoSize2: Boolean;
  published
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
  end;

  TQRDBText = class(TLabel)
  private
    FDataSet: TDataSet;
    FDataField: string;
    FAlignToBand: Boolean;
    FMask: string;
  published
    property DataSet: TDataSet read FDataSet write FDataSet;
    property DataField: string read FDataField write FDataField;
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
    property Mask: string read FMask write FMask;
  end;

  TQRShape = class(TShape)
  private
    FAlignToBand: Boolean;
  published
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
  end;

  TQRSysData = class(TLabel)
  private
    FData: Integer;
    FAlignToBand: Boolean;
    FText: string;
  published
    property Data: Integer read FData write FData;
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
    property Text: string read FText write FText;
  end;

  TQRMemo = class(TMemo)
  private
    FAlignToBand: Boolean;
  published
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
  end;

  TQRDBRichText = class(TMemo)
  private
    FDataSet: TDataSet;
    FDataField: string;
  published
    property DataSet: TDataSet read FDataSet write FDataSet;
    property DataField: string read FDataField write FDataField;
  end;

  TQRImage = class(TImage)
  private
    FAlignToBand: Boolean;
  published
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
  end;

  TQRExpr = class(TLabel)
  private
    FExpression: string;
    FAlignToBand: Boolean;
    FMask: string;
    FMaster: TComponent;
    FResetAfterPrint: Boolean;
  published
    property Expression: string read FExpression write FExpression;
    property AlignToBand: Boolean read FAlignToBand write FAlignToBand;
    property Mask: string read FMask write FMask;
    property Master: TComponent read FMaster write FMaster;
    property ResetAfterPrint: Boolean read FResetAfterPrint write FResetAfterPrint;
  end;

  TQRGroup = class(TPanel)
  private
    FExpression: string;
    FMaster: TComponent;
  published
    property Expression: string read FExpression write FExpression;
    property Master: TComponent read FMaster write FMaster;
  end;

  TQRSubDetail = class(TPanel)
  private
    FDataSet: TDataSet;
    FMaster: TComponent;
  published
    property DataSet: TDataSet read FDataSet write FDataSet;
    property Master: TComponent read FMaster write FMaster;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('QReport', [TQRLabel, TQRDBText, TQRShape, TQRSysData,
    TQRMemo, TQRDBRichText, TQRImage, TQRExpr, TQRGroup, TQRSubDetail]);
end;

end.
