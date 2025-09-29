unit Unit3;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, IBConnection, SQLDB, Forms, Controls, Graphics,
  Dialogs, DBGrids, StdCtrls;

type

  { TForm3 }

  TForm3 = class(TForm)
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
  Form3: TForm3;

implementation

{$R *.lfm}

{ TForm3 }

procedure TForm3.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
SQLTransaction1.CommitRetaining;

end;

procedure TForm3.Button2Click(Sender: TObject);
begin
  SQLQuery1.CancelUpdates;
SQLTransaction1.RollbackRetaining;

end;

end.

