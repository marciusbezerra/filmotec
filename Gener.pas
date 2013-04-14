unit Gener;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Grids, DBGrids, ExtCtrls;

type
  TfrmGeneros = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    grdGeneros: TDBGrid;
    dbcNavega: TDBNavigator;
    Label1: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGeneros: TfrmGeneros;

implementation

uses Dados;

{$R *.DFM}





end.
