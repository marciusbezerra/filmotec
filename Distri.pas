unit Distri;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, Grids, DBGrids, StdCtrls, ExtCtrls;

type
  TfrmDistri = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    grdDistribuidoras: TDBGrid;
    dbcNavega: TDBNavigator;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDistri: TfrmDistri;

implementation

uses Dados;

{$R *.DFM}


end.
