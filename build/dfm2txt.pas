program dfm2txt;
{$mode delphi}
uses
  Classes, SysUtils;
var
  InFile, OutFile: string;
  InStream: TFileStream;
  OutStream: TMemoryStream;
begin
  if ParamCount < 1 then
  begin
    WriteLn('Usage: dfm2txt <input.dfm> [output.dfm]');
    Halt(1);
  end;
  InFile := ParamStr(1);
  if ParamCount >= 2 then
    OutFile := ParamStr(2)
  else
    OutFile := InFile;

  InStream := TFileStream.Create(InFile, fmOpenRead);
  OutStream := TMemoryStream.Create;
  try
    ObjectBinaryToText(InStream, OutStream);
    OutStream.Position := 0;
    OutStream.SaveToFile(OutFile);
    WriteLn('Converted: ', InFile, ' -> ', OutFile);
  finally
    InStream.Free;
    OutStream.Free;
  end;
end.
