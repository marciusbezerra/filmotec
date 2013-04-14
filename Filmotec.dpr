program Filmotec;

uses
  Forms,
  Titu in 'Titu.pas' {frmTitulos},
  Dados in 'Dados.pas' {datTitu: TDataModule},
  AddPais in 'AddPais.pas' {frmAddPais},
  SelFotos in 'SelFotos.pas' {frmSelFotos},
  FotAto in 'FotAto.pas' {frmFotAto},
  FotDir in 'FotDir.pas' {frmFotDir},
  FotFil in 'FotFil.pas' {frmFotTit},
  Gener in 'Gener.pas' {frmGeneros},
  Distri in 'Distri.pas' {frmDistri};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TfrmTitulos, frmTitulos);
  Application.CreateForm(TfrmDistri, frmDistri);
  Application.CreateForm(TdatTitu, datTitu);
  Application.CreateForm(TfrmAddPais, frmAddPais);
  Application.CreateForm(TfrmSelFotos, frmSelFotos);
  Application.CreateForm(TfrmFotAto, frmFotAto);
  Application.CreateForm(TfrmFotDir, frmFotDir);
  Application.CreateForm(TfrmFotTit, frmFotTit);
  Application.CreateForm(TfrmGeneros, frmGeneros);
  Application.Run;
end.
