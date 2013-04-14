unit Dados;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables;

type
  TdatTitu = class(TDataModule)
    TituSource: TDataSource;
    tblTitulos: TTable;
    PaisSource: TDataSource;
    tblPaises: TTable;
    GenSource: TDataSource;
    tblGeneros: TTable;
    DirSource: TDataSource;
    tblDiretores: TTable;
    AtorSource: TDataSource;
    tblAtores: TTable;
    tblTitulosCodigo: TAutoIncField;
    tblTitulosTitulo: TStringField;
    tblTitulosTitOriginal: TStringField;
    tblTitulosGenero: TIntegerField;
    tblTitulosProducao: TIntegerField;
    tblTitulosDuracao: TIntegerField;
    tblTitulosDistribuidora: TIntegerField;
    tblTitulosCotacaoC: TIntegerField;
    tblTitulosCotacaoP: TIntegerField;
    datDistribuidoras: TDataSource;
    tblDistribuidoras: TTable;
    datFotoFil: TDataSource;
    tblFotoFil: TTable;
    tblFotoAto: TTable;
    datFotoAto: TDataSource;
    tblFotoDir: TTable;
    datFotoDir: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  datTitu: TdatTitu;

implementation

{$R *.DFM}



end.
