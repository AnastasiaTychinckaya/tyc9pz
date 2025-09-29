unit Unit2;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, IBConnection, SQLDB, DB, Forms, Controls, Graphics,
  Dialogs, DBGrids, StdCtrls;

type

  { TForm2 }

  TForm2 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    IBConnection1: TIBConnection;
    SQLQuery1: TSQLQuery;
    SQLTransaction1: TSQLTransaction;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure IBConnection1AfterConnect(Sender: TObject);
  private

  public

  end;

var
  Form2: TForm2;

implementation

{$R *.lfm}

{ TForm2 }

procedure TForm2.IBConnection1AfterConnect(Sender: TObject);
begin

end;

procedure TForm2.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
SQLTransaction1.CommitRetaining;

end;

procedure TForm2.Button2Click(Sender: TObject);
begin
  SQLQuery1.CancelUpdates;
SQLTransaction1.RollbackRetaining;

end;

end.

