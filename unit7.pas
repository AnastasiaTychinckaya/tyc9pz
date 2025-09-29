unit Unit7;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, SQLDB, DB, IBConnection, Forms, Controls, Graphics,
  Dialogs, DBGrids, StdCtrls;

type

  { TForm7 }

  TForm7 = class(TForm)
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
  Form7: TForm7;

implementation

{$R *.lfm}

{ TForm7 }

procedure TForm7.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
SQLTransaction1.CommitRetaining;

end;

procedure TForm7.Button2Click(Sender: TObject);
begin
  SQLQuery1.CancelUpdates;
SQLTransaction1.RollbackRetaining;

end;

end.

