unit FotFil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, Mask, ExtCtrls;

type
  TfrmFotTit = class(TForm)
    lstTitulos: TDBLookupComboBox;
    Label3: TLabel;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    txtFonte: TDBEdit;
    txtArquivo: TDBEdit;
    dbcNavega: TDBNavigator;
    cmdSalva: TBitBtn;
    cmdCancela: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFotTit: TfrmFotTit;

implementation

{$R *.DFM}


end.
