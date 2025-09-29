unit Unit6;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, SQLDB, IBConnection, Forms, Controls, Graphics,
  Dialogs, DBCtrls, DBGrids, StdCtrls;

type

  { TForm6 }

  TForm6 = class(TForm)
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
  Form6: TForm6;

implementation

{$R *.lfm}

{ TForm6 }

procedure TForm6.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
SQLTransaction1.CommitRetaining;

end;

procedure TForm6.Button2Click(Sender: TObject);
begin
  SQLQuery1.CancelUpdates;
SQLTransaction1.RollbackRetaining;

end;

end.

