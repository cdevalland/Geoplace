{Copyright Association pour l'Innovation Didactique
contributeur : Philippe Sérès 
http://www.aid-creem.org

Ce logiciel, appelé Geoplan/Geospace, est un programme informatique servant à la géométrie interactive.

Ce logiciel est régi par la licence CeCILL soumise au droit français et
respectant les principes de diffusion des logiciels libres. Vous pouvez
utiliser, modifier et/ou redistribuer ce programme sous les conditions
de la licence CeCILL telle que diffusée par le CEA, le CNRS et l'INRIA 
sur le site "http://www.cecill.info".

En contrepartie de l'accessibilité au code source et des droits de copie,
de modification et de redistribution accordés par cette licence, il n'est
offert aux utilisateurs qu'une garantie limitée.  Pour les mêmes raisons,
seule une responsabilité restreinte pèse sur l'auteur du programme,  le
titulaire des droits patrimoniaux et les concédants successifs.

A cet égard  l'attention de l'utilisateur est attirée sur les risques
associés au chargement,  à l'utilisation,  à la modification et/ou au
développement et à la reproduction du logiciel par l'utilisateur étant 
donné sa spécificité de logiciel libre, qui peut le rendre complexe à 
manipuler et qui le réserve donc à des développeurs et des professionnels
avertis possédant  des  connaissances  informatiques approfondies.  Les
utilisateurs sont donc invités à charger  et  tester  l'adéquation  du
logiciel à leurs besoins dans des conditions permettant d'assurer la
sécurité de leurs systèmes et ou de leurs données et, plus généralement, 
à l'utiliser et l'exploiter dans les mêmes conditions de sécurité. 

Le fait que vous puissiez accéder à cet en-tête signifie que vous avez 
pris connaissance de la licence CeCILL, et que vous en avez accepté les
termes.}
{version du 31-12-2001}
unit GPValFon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  basetype,baseproc,gcconst,GPconst,GPatome,gptype,fenExpr, StdCtrls, Grids, gpfonction,
  Menus, ExtCtrls, ImgList;

const NbfrigoFoncMax=10;

type
  TFenetreValFon = class(TForm)
    boutonAvecInterpolation: TCheckBox;
    InviteNomDeLaFonction: TLabel;
    EditNomDeLaFonction: TEdit;
    boutonAnnuler: TButton;
    TableauDesValeurs: TStringGrid;
    BoutonOk: TButton;
    EditAnteIm: TEdit;
    InvAnteIm: TStaticText;
    BoutonAide: TButton;
    boutonAjouter: TButton;
    MainMenu1: TMainMenu;
    Editer: TMenuItem;
    SelectionnerTout: TMenuItem;
    Copier: TMenuItem;
    Coller: TMenuItem;
    Supprimer: TMenuItem;
    Bevel1: TBevel;
    Memo1: TMemo;
    Defaire: TMenuItem;
    Refaire: TMenuItem;
    N1: TMenuItem;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure boutonAnnulerClick(Sender: TObject);
    procedure BoutonOkClick(Sender: TObject);
    procedure boutonAjouterClick(Sender: TObject);
    procedure EditAnteImKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BoutonAideClick(Sender: TObject);
    procedure EditNomDeLaFonctionKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SupprimerClick(Sender: TObject);
    procedure TableauDesValeursKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SelectionnerToutClick(Sender: TObject);
    procedure CopierClick(Sender: TObject);
    procedure CollerClick(Sender: TObject);
    procedure DefaireClick(Sender: TObject);
    procedure RefaireClick(Sender: TObject);
  private
    { Déclarations privées}
    numeroFigureClient:integer;
    annulationDemandee:boolean;
    numOC:byte;
    numFonction:byte;
    obj:TobjetConstruit;
    nomObj:chaine10;
    nivObjetFonc,nivRefaire:integer;
    frigoT,objetFonc:TobjetFonctionDefinieParValeurs;
    {Lorsqu'on supprime ligne à ligne avec la touche suppr, sans autre modifs
    intermédiaires, seul l'état initial de la figure est sauvé}
    precedentSupprClavier:boolean;{indique que la modif précédente était une suppression
    de lignes au clavier: si la suivante est dans ce cas aussi on n'enregistre pas}
    Tfrigo:array[1..NbFrigoFoncMax] of TobjetFonctionDefinieParValeurs;
    niveauDefaire,niveauRefaire:integer;
    couple,chx,chy:mot;
    valx,valy:real;
    correct:boolean;
    precedentEnregistre:boolean;
    valeurPrecedent:real;
    numMin,numMax:integer;
    maSelection:TGridRect;
    procedure prepareFenetre;
    procedure prepareFermeture;
    procedure actualiseTableau;
    procedure ajouteContenuEdit;
    procedure supprimeLignes;
    function ajouteCouple:boolean;
    procedure enregistreFrigoT;
  public
    { Déclarations publiques}
  end;

procedure AfficheFenetreValFon(numeroFigure:word);
procedure fermeFenetreValFon;
procedure focusFenetreValfon;
function fenetreValFonActive:boolean;

var fenetreValFonOuverte:boolean;

implementation
uses GPrapour,gpctrl,gpctexpr,gpcreobj,gpdesfig,gpfrigo,gpPremob,GPfenFig;
{$R *.DFM}
var FenetreValFon: TFenetreValFon;
    
	{méthodes de TFenetreValFon}
procedure TfenetreValFon.actualiseTableau;
var i:integer;
begin with tableauDesValeurs,objetFonc do begin
if nombreDeValeursDefinies<9 then rowCount:=9 else rowCount:=nombreDeValeursDefinies+1;
for i:=1 to nombreDeValeursDefinies do begin
    cells[0,i]:=chaineArrondieS(antecedent[i],6);
    cells[1,i]:=chaineArrondieS(image[i],6);
    end;
if nombreDeValeursDefinies<9 then for i:=nombreDEValeursDefinies+1 to rowCount+1 do begin
  cells[0,i]:='';cells[1,i]:='';end;
end;end;
{-----------------------------------------------------------------}
function TfenetreValFon.ajouteCouple:boolean;
var po:byte;
begin retireBlancsEnBoutsMot(couple);
remplaceMot(couple,',','.');result:=false;
po:=pos(#9,couple);if po=0 then exit;
chx:=copy(couple,1,po-1);chy:=copy(couple,po+1,length(couple)-po);retireBlancsEnBoutsMot(chy);
valx:=valeurControlee(chx,correct);if not correct then exit;
valy:=valeurControlee(chy,correct);if not correct then exit;
result:=objetFonc.ajouteValeur(valx,valy);end;
{-----------------------------------------------------------------}
procedure TfenetreValFon.ajouteContenuEdit;
var po:byte;
begin couple:=editAnteIm.text;retireBlancsEnBoutsMot(couple);if couple='' then exit;
po:=pos(' ',couple);
if po=0 then begin afficheMessageErreurN(0,er_separerAvecEspace);exit;end;
chx:=copy(couple,1,po-1);chy:=copy(couple,po+1,length(couple)-po);retireBlancsEnBoutsMot(chy);
valx:=valeurControlee(chx,correct);
if not correct then begin nomConteste:=chx;afficheMessageErreurN(0,er_valeurIncorrecte);exit;end;
valy:=valeurControlee(chy,correct);
if not correct then begin nomConteste:=chy;afficheMessageErreurN(0,er_valeurIncorrecte);exit;end;
frigoT:=objetFonc;
if not objetFonc.ajouteValeur(valx,valy) then begin afficheMessageErreurN(0,er_structureSaturee);exit;end;
enregistreFrigoT;precedentSupprClavier:=false;
actualiseTableau;
if precedentEnregistre then chx:=chaine(valx+valx-valeurPrecedent)+' ' else chx:='';
editAnteIm.text:=chx;editAnteIm.SelStart:=length(chx);
precedentEnregistre:=true;valeurPrecedent:=valx;
end;
{-----------------------------------------------------------------}
procedure TfenetreValFon.enregistreFrigoT;
var i:integer;
begin if niveauDefaire=NbFrigoFoncMax then begin {on décale les frigos en perdant le plus vieux}
	for i:=1 to NbFrigoFoncMax-1 do Tfrigo[i]:=Tfrigo[i+1];dec(NiveauDefaire);end;
if niveauDefaire=0 then defaire.enabled:=true;
inc(NiveauDefaire);
if niveauRefaire>0 then refaire.enabled:=false;
niveauRefaire:=0;
Tfrigo[niveauDefaire]:=frigoT;  
end;
{-----------------------------------------------------------------}
procedure TfenetreValFon.supprimeLignes;
var i:integer;
begin with tableauDesValeurs,objetFonc do begin
if nombreDeValeursDefinies=0 then exit;numMin:=selection.top;numMax:=selection.bottom;
if numMin>nombreDeValeursDefinies then exit;
if numMax>nombreDeValeursDefinies then numMax:=nombreDeValeursDefinies;
if not precedentSupprClavier then begin frigoT:=objetFonc;enregistreFrigoT;end;
precedentSupprClavier:=true;
if (numMin=1)and(numMax=nombreDeValeursDefinies) then begin
	nombreDeValeursDefinies:=0;actualiseTableau;
  exit;end;
if numMin=1 then borneInf:=antecedent[numMax+1];
if nummax=nombreDeValeursDefinies then borneSup:=antecedent[numMin-1];
if numMax<nombreDeValeursDefinies then for i:=numMax+1 to nombreDeValeursDefinies do begin
	antecedent[i-(numMax-numMin+1)]:=antecedent[i];image[i-(numMax-numMin+1)]:=image[i];end;
dec(nombreDeValeursDefinies,numMax-numMin+1);
actualiseTableau;
end;end;
{-----------------------------------------------------------------}
procedure TfenetreValFon.prepareFenetre;
var i:integer;
begin with TableDesFigures[numeroFigureClient]^,tableDesVariablesPartagees^ do begin
CommandeEnCours:=cm_fonctionDefinieParValeurs;
annulationDemandee:=false;
caption:=phraseDeNumero(BasePhrTit+cm_fonctionDefinieParValeurs);
boutonAvecInterpolation.Caption:=phraseDeNumero(phrSuppAvecInterpolation);
boutonAnnuler.Caption:=phraseDeNumero(MotBoutonAnnuler);
InviteNomDeLaFonction.Caption:=phraseDeNumero(PhrSuppInviteNomFonction);
InvAnteIm.Caption:=phraseDeNumero(PhrSuppAntecedentImage);
BoutonAide.Caption:=phraseDeNumero(MotBoutonAide);
boutonAjouter.Caption:=phraseDeNumero(PhrSuppAjouter);
Editer.Caption:=phraseDeNumero(cm_Editer);
SelectionnerTout.Caption:=phraseDeNumero(cm_ToutSelectionner);
Copier.Caption:=phraseDeNumero(cm_EditCopy);
Coller.Caption:=phraseDeNumero(cm_EditPaste);
Supprimer.Caption:=phraseDeNumero(cm_EditClear);
Defaire.Caption:=phraseDeNumero(cm_EditUndo);
Refaire.Caption:=phraseDeNumero(cm_Redo);
boutonAvecInterpolation.checked:=false;
codeFenetreAnnexe:=cf_gpValFon;
handleFenetreAnnexe:=handle;
numOC:=fonctionParValeursAmodifier;
fonctionParValeursAmodifier:=0;
objetFonc.typeFonction:=typFct_fonctionDefinieParValeurs;
objetFonc.nombreDeValeursDefinies:=0;
maSelection.left:=0;maSelection.right:=1;
numFonction:=0;
top:=0;left:=0;
precedentEnregistre:=false;
nivObjetFonc:=0;
nivRefaire:=0;
if numOC<>0 then begin editNomDeLaFonction.text:=nomOC(numOC);
  numFonction:=OC[numOC].nuFonction;end;
{récupération des données}
if numFonction<>0 then with PblocFonction(blocFonctions)^ do
  objetFonc:=PobjetFonctionDefinieParValeurs(objetFonction[numFonction])^;
boutonAvecInterpolation.checked:=objetFonc.avecInterpolation;
with tableauDesValeurs do begin cells[0,0]:=PhraseDeNumero(PhrSuppAntecedents);
cells[1,0]:=PhraseDeNumero(PhrSuppImages);;end;
actualiseTableau;
niveauDefaire:=0;niveauRefaire:=0;
installeFenetreAnnexe(numeroFigureClient,handle);
show;
if numOC=0 then editNomDelaFonction.setFocus else editAnteIm.setFocus;
end;end;
{-----------------------------------------------------------------}
procedure TfenetreValFon.prepareFermeture;
begin with tableDesFigures[numeroFigureClient]^, tableDesVariablesPartagees^ do begin
commandePrecedente:=commandeEnCours;
demandeFermetureFenetreAnnexe(handle);end;end;
{-----------------------------------------------------------------}
procedure AfficheFenetreValFon(numeroFigure:word);
begin if TableDesFigures[numeroFigure]=nil then exit;
with TableDesFigures[numeroFigure]^, tableDesVariablesPartagees^ do begin
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFigure) then exit;
FenetreValFon:=TFenetreValFon.Create(nil);
fenetreValFon.numeroFigureClient:=numeroFigure;
fenetreValFonOuverte:=true;
fenetreValFon.prepareFenetre;
end;end;
{-----------------------------------------------------------------}
procedure fermeFenetreValFon;
begin with tableDesVariablesPartagees^ do begin
if fenExpressionOuverte then fermeFenetreExpression;
if boiteSecondaireOuverte then fermeFenetreRappelPour;
if FenetreValFon=nil then exit;
cacheFiche(fenetreValFon);
fenetreValFon.free;fenetreValFon:=nil;
fenetreValFonOuverte:=false;
end;end;
{-----------------------------------------------------------------}
procedure focusFenetreValFon;
begin if fenetreValFon<>nil  then begin fenetreValFon.show;
  fenetreValFon.setFocus;end;end;
{-----------------------------------------------------------------}
function fenetreValFonActive:boolean;
begin result:=(fenetreValFon<>nil)and fenetreValFon.active;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin with tableDesVariablesPartagees^ do begin
canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then begin annulationDemandee:=true;prepareFermeture;
	end;
end;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.boutonAnnulerClick(Sender: TObject);
begin annulationDemandee:=true;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.BoutonOkClick(Sender: TObject);
var codeErreur:word;i:integer;
begin with TableDesFigures[numeroFigureClient]^ do begin codeErreur:=0;
nomObj:=editNomDeLafonction.text;retireBlancsEnBoutsChaine10(nomObj);
controleObjetNouveauOuAredefinir(TableDesFigures[numeroFigureClient],ge_fonction,
	nomObj,4,numOC,codeErreur);
if codeErreur=er_creationAbandonnee then exit;
if codeErreur>er_lim then begin afficheMessageErreurN(0,codeErreur);exit;end;
objetFonc.avecInterpolation:=boutonAvecInterpolation.checked;
if (numOC<=NbOC)and(OC[numOC].code=cm_fonctionDefinieParValeurs) then
  with PblocFonction(blocFonctions)^ do begin {succès garanti dans ce cas}
	metAuFrigo(TableDesFigures[numeroFigureClient],TableDesFigures[numeroFigureClient]);
  PobjetFonctionDefinieParValeurs(objetFonction[OC[numOC].nuFonction])^:=objetFonc;
  hide;
  if numOC<NbOC then reconstruitEtRedessineAvecDescendants(TableDesFigures[numeroFigureClient],[numOC]);
  if import and (blocImportFig=nil) then newBlocImport(TableDesFigures[numeroFigureClient]);
  annulationDemandee:=false;prepareFermeture;
  exportePosition(TableDesFigures[numeroFigureClient]);
	exit;end;
obj.code:=cm_fonctionDefinieParValeurs;obj.numodele:=0;obj.HS:=false;
initObjetNonRVB(TableDesFigures[numeroFigureClient],exNoir,obj);obj.noTX:=length(nomObj);
if numOC>NbOC then begin
  if {(NbTX+obj.noTX>NbTXMax)or}(NumOC>NbOCmax) then begin
  	afficheMessageErreurN(0,er_structureSaturee);exit;end;
  obj.nuFonction:=ajouteObjetFonction(TableDesFigures[numeroFigureClient],obj.code);
	if obj.nuFonction=0 then begin afficheMessageErreurN(0,er_structureSaturee);exit;end;
  end;
{à partir d'ici, le succès est garanti}
metAuFrigo(TableDesFigures[numeroFigureClient],TableDesFigures[numeroFigureClient]);
if numOC<=NbOC then begin retireElementsObjet(TableDesFigures[numeroFigureClient],numOC);
	obj.nuFonction:=ajouteObjetFonction(TableDesFigures[numeroFigureClient],obj.code);end;
obj.nuTX:=NbTX+1;TX:=TX+nomObj;
{inc(NbTX,obj.noTX);for i:=1 to obj.noTX do TX[obj.nuTX+i-1]:=nomObj[i];}
if numOC<=NbOC then OC[numOC]:=obj else begin inc(NbOC);OC[NbOC]:=obj;end;
with PblocFonction(blocFonctions)^ do
	PobjetFonctionDefinieParValeurs(objetFonction[obj.nuFonction])^:=objetFonc;
if numOC<NbOC then reconstruitEtRedessineAvecDescendants(TableDesFigures[numeroFigureClient],[numOC]);
if import and (blocImportFig=nil) then newBlocImport(TableDesFigures[numeroFigureClient]);
annulationDemandee:=false;prepareFermeture;
exportePosition(TableDesFigures[numeroFigureClient]);end;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.boutonAjouterClick(Sender: TObject);
begin ajouteContenuEdit;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.EditAnteImKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;exit;end;
  vk_up:editNomDeLaFonction.setFocus;
	vk_F1:AppelAideGP32(handle,HELP_CONTEXT,cm_fonctionDefinieParValeurs);
	vk_return:ajouteContenuEdit;
	end;
end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.BoutonAideClick(Sender: TObject);
begin AppelAideGP32(handle,HELP_CONTEXT,cm_fonctionDefinieParValeurs);end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.EditNomDeLaFonctionKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;exit;end;
  vk_down,vk_return:editAnteIm.setFocus;
	vk_F1:AppelAideGP32(handle,HELP_CONTEXT,cm_fonctionDefinieParValeurs);
	end;
end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.SupprimerClick(Sender: TObject);
begin supprimeLignes;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.TableauDesValeursKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;exit;end;
  vk_F1:AppelAideGP32(handle,HELP_CONTEXT,cm_fonctionDefinieParValeurs);
	vk_delete:supprimeLignes;
	end;
end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.SelectionnerToutClick(Sender: TObject);
begin with objetFonc do begin if nombreDeValeursDefinies=0 then exit;
maSelection.top:=1;maSelection.bottom:=nombreDeValeursDefinies;
tableauDesValeurs.selection:=maSelection;end;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.CopierClick(Sender: TObject);
var numLig:integer;
begin with objetFonc,tableauDesValeurs,memo1 do begin clear;
for numLig:=1 to nombreDeValeursDefinies do text:=text+cells[0,numLig]+#9+cells[1,numLig]+#13#10;
selectAll;copyToClipboard;end;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.CollerClick(Sender: TObject);
var po:integer;
begin with objetFonc,tableauDesValeurs,memo1 do begin clear;
pasteFromClipBoard;
po:=1;couple:='';
frigoT:=objetFonc;enregistreFrigoT;
while po<=length(text) do begin
	if text[po] in [#13,#10] then begin ajouteCouple;couple:='';end
    else couple:=couple+text[po];
	inc(po);end;
actualiseTableau;
precedentSupprClavier:=false; 
end;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.DefaireClick(Sender: TObject);
begin if niveauDefaire=0 then exit;
frigoT:=objetFonc;objetFonc:=Tfrigo[niveauDefaire];Tfrigo[niveauDefaire]:=frigoT;
dec(niveauDefaire);inc(niveauRefaire);if niveauRefaire=1 then Refaire.enabled:=true;
if niveauDefaire=0 then Defaire.enabled:=false;
precedentSupprClavier:=false;
actualiseTableau;end;
{-----------------------------------------------------------------}
procedure TFenetreValFon.RefaireClick(Sender: TObject);
begin if niveauRefaire=0 then exit;
inc(niveauDefaire);
frigoT:=objetFonc;objetFonc:=Tfrigo[niveauDefaire];Tfrigo[niveauDefaire]:=frigoT;
if niveauDefaire=1 then Defaire.enabled:=true;
dec(niveauRefaire);if niveauRefaire=0 then Refaire.enabled:=false;
precedentSupprClavier:=false;
actualiseTableau;end;
{-----------------------------------------------------------------}
initialization
FenetreValFon:=nil;fenetreValFonOuverte:=false;
end.
