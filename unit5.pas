unit Unit5;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, SQLDB, IBConnection, Forms, Controls, Graphics,
  Dialogs, DBGrids, StdCtrls;

type

  { TForm5 }

  TForm5 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    IBConnection1: TIBConnection;
    SQLQuery1: TSQLQuery;
    SQLTransaction1: TSQLTransaction;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private

  public

  end;

var
  Form5: TForm5;

implementation

{$R *.lfm}

{ TForm5 }

procedure TForm5.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
SQLTransaction1.CommitRetaining;

end;

procedure TForm5.Button2Click(Sender: TObject);
begin
  SQLQuery1.CancelUpdates;
SQLTransaction1.RollbackRetaining;

end;

end.

