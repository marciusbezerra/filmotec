unit Titu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, DBCGrids, ExtCtrls, Mask, ComCtrls, Spin, Buttons,
  Grids, DBGrids, Db, DBTables, OleCtrls, isp3;

type
  TfrmTitulos = class(TForm)
    Titulos: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet3: TTabSheet;
    txtCodigo: TDBEdit;
    txtTitulo: TDBEdit;
    txtTitOriginal: TDBEdit;
    txtProducao: TDBEdit;
    txtDuracao: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cmbGeneros: TDBLookupComboBox;
    cmbDistri: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    Label9: TLabel;
    txtPessoal: TDBEdit;
    Label8: TLabel;
    txtCritica: TDBEdit;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn2: TBitBtn;
    TituloNav: TDBNavigator;
    GroupBox2: TGroupBox;
    grdPaises: TDBGrid;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    grdDiretores: TDBGrid;
    grdAtores: TDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    Vertical: TScrollBar;
    Horizontal: TScrollBar;
    imgFotos: TImage;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    lstFilme: TDBLookupListBox;
    lstDiretores: TDBLookupListBox;
    lstAtores: TDBLookupListBox;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure MostraImagem;
    procedure VerticalChange(Sender: TObject);
    procedure HorizontalChange(Sender: TObject);
    procedure lstFilmeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTitulos: TfrmTitulos;

implementation

uses Dados, AddPais;

{$R *.DFM}









procedure TfrmTitulos.BitBtn1Click(Sender: TObject);
begin
     dattitu.tblTitulos.Append;
     txttitulo.SetFocus;
     titulos.Pages[1].visible := false;
end;

procedure TfrmTitulos.BitBtn3Click(Sender: TObject);
begin

     if dattitu.tblTitulos.Modified = false then exit;
     if trim(txttitulo.text) = '' then
     begin
          messagebox(frmTitulos.WindowHandle,'Entre com o título do filme.','Dados incompletos',0);
          txttitulo.SetFocus;
          exit;
     end;
        dattitu.tblTitulos.Post;
end;

procedure TfrmTitulos.BitBtn4Click(Sender: TObject);
begin
     dattitu.tblTitulos.Cancel;
end;

procedure TfrmTitulos.BitBtn2Click(Sender: TObject);
begin
     if not(dattitu.tblTitulos.IsEmpty) then
          dattitu.tblTitulos.Delete;
end;









procedure TfrmTitulos.MostraImagem;
begin
     vertical.Min := 0;
     vertical.Max := imgfotos.Height;
     horizontal.Min := 0;
     horizontal.Max := imgfotos.Width;
end;

procedure TfrmTitulos.VerticalChange(Sender: TObject);
begin
     imgfotos.Top := - vertical.Position;
end;

procedure TfrmTitulos.HorizontalChange(Sender: TObject);
begin
     imgfotos.Left := - horizontal.Position;
end;





procedure TfrmTitulos.lstFilmeClick(Sender: TObject);
var
   cFoto : string;
begin
     cFoto := lstfilme.SelectedItem;
     if FileExists(cFoto) = false then exit;
     if trim(cFoto) <> '' then
     begin
        imgfotos.Picture.LoadFromFile(cFoto);
        MostraImagem;
     end;
end;

end.
