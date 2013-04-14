unit FotDir;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, DBCtrls, Mask, ExtCtrls;

type
  TfrmFotDir = class(TForm)
    lstDiretor: TDBLookupComboBox;
    Label3: TLabel;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    txtFonte: TDBEdit;
    txtArquivo: TDBEdit;
    dbcNavega: TDBNavigator;
    cmdSalva: TBitBtn;
    cmdCancela: TBitBtn;
    cmdAbrir: TSpeedButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFotDir: TfrmFotDir;

implementation

{$R *.DFM}


end.
