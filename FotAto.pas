unit FotAto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, Mask, ExtCtrls;

type
  TfrmFotAto = class(TForm)
    lstAtor: TDBLookupComboBox;
    Label3: TLabel;
    Panel1: TPanel;
    txtFonte: TDBEdit;
    txtArquivo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    dbcNavega: TDBNavigator;
    cmdSalva: TBitBtn;
    cmdCancela: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFotAto: TfrmFotAto;

implementation

{$R *.DFM}






end.
