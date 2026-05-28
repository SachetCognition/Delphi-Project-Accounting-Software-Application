{Compatibility stub for SUI Pack - SUISideChannel}
unit SUISideChannel;

{$mode delphi}

interface

uses
  Classes, ExtCtrls, Controls;

type
  TsuiSideChannel = class(TPanel)
  private
    FUIStyle: Integer;
    FStayOn: Boolean;
  public
    procedure Pop;
    procedure Hide;
  published
    property UIStyle: Integer read FUIStyle write FUIStyle;
    property StayOn: Boolean read FStayOn write FStayOn;
  end;

procedure Register;

implementation

procedure TsuiSideChannel.Pop;
begin
end;

procedure TsuiSideChannel.Hide;
begin
end;

procedure Register;
begin
  RegisterComponents('SUI', [TsuiSideChannel]);
end;

end.
