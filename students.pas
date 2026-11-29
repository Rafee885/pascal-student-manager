program StudentManager;
{ Console student record manager.
  Build: fpc students.pas   Run: ./students }
{$mode objfpc}{$H+}

uses
  SysUtils;

type
  TStudent = record
    Id: Integer;
    Name: string[40];
    Cgpa: Double;
  end;

const
  DataFile = 'students.dat';

var
  F: file of TStudent;
  Choice: Integer;

procedure EnsureFile;
begin
  Assign(F, DataFile);
  if not FileExists(DataFile) then
  begin
    Rewrite(F);
    Close(F);
  end;
end;

procedure AddStudent;
var
  S: TStudent;
begin
  Write('ID: ');
  ReadLn(S.Id);
  Write('Name: ');
  ReadLn(S.Name);
  Write('CGPA (0.00 - 4.00): ');
  ReadLn(S.Cgpa);
  if (S.Cgpa < 0) or (S.Cgpa > 4) then
  begin
    WriteLn('Invalid CGPA, record not saved.');
    Exit;
  end;
  Reset(F);
  Seek(F, FileSize(F));
  Write(F, S);
  Close(F);
  WriteLn('Saved.');
end;

procedure ListStudents;
var
  S: TStudent;
begin
  Reset(F);
  WriteLn(Format('%-6s %-40s %s', ['ID', 'Name', 'CGPA']));
  while not Eof(F) do
  begin
    Read(F, S);
    WriteLn(Format('%-6d %-40s %.2f', [S.Id, S.Name, S.Cgpa]));
  end;
  Close(F);
end;

procedure ShowTopStudent;
var
  S, Best: TStudent;
  Found: Boolean;
begin
  Found := False;
  Reset(F);
  while not Eof(F) do
  begin
    Read(F, S);
    if (not Found) or (S.Cgpa > Best.Cgpa) then
    begin
      Best := S;
      Found := True;
    end;
  end;
  Close(F);
  if Found then
    WriteLn('Top student: ', Best.Name, ' (', Best.Cgpa:0:2, ')')
  else
    WriteLn('No records yet.');
end;

begin
  EnsureFile;
  repeat
    WriteLn;
    WriteLn('1) Add student   2) List all   3) Top CGPA   0) Exit');
    Write('Choice: ');
    ReadLn(Choice);
    case Choice of
      1: AddStudent;
      2: ListStudents;
      3: ShowTopStudent;
    end;
  until Choice = 0;
end.
