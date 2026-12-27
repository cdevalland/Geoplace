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
{version du 07-01-2003}
unit GPdialog;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses
  LCLIntf, LCLType, LMessages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,baseType,GCconst,GPconst,GPatome,GPType,MsgBx,
  GPraPour,Gpenscm,ExtCtrls,GPstyle,fenExpr,Printers,infObj, Types, WinCompat, SurfaceDessin;

Const NbBnOutil=8;
type
	TFenDialog = class(TForm)
    BoutonOk: TButton;
		BoutonAnnuler: TButton;
    Edit1:TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
		Edit10: TEdit;
		BoutonAide: TButton;
    ComboRepUA: TComboBox;
    ComboUL: TComboBox;
    BoutonExpression: TButton;
    BoutonRappels: TButton;
    BoutonAsterisque: TButton;
    procedure PeintBoiteDeDialogue(Sender: TObject);
		procedure EditKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Entree(Sender: TObject);
    procedure BoutonAideClick(Sender: TObject);
    procedure EditEnter(Sender: TObject);
    procedure BoutonRappelsClick(Sender: TObject);
		procedure BoutonExpressionClick(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BoutonAnnulerClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BoutonAsterisqueMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure BoutonAsterisqueMouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    {procedure WMActivate(var Message: TWMActivate); message WM_ACTIVATE;}
  private
    { Déclarations privées}
  cEdit:array[1..10] of Tedit;{copie des autres sous forme de tableau}  
  copieDuDialogue:structureDialogue;
  lFen,hFen:word;{dimensions de la fenêtre}
  texteQuelconque:string[80];
  NumLine:byte;{Index de la ligne de réponse courante}
	OldNumLine:byte;{Index de la ligne antérieure}
	yligne:word;{ordonnée de la ligne courante}
  ExpressionAttendue:boolean;{true si on attend au moins une expression}
  LTexte:word;{longueur d'un pchar}
  xFenRep,lEditRep,yFenInv,yFenRep,longInv:array[0..MaxInvites] of word;
  {position des invites et des réponses}
  texteInv:array[0..MaxInvites+1] of mot;
	ReponsesToutesDessous:boolean;{permet de positionner le début
			des invites}
  lMaxInvGd,lMaxInvPt,lMaxInvSeul,lMaxRepGd,lMaxRepPt,lMaxRepMini,lMaxRepSeul:word;{longueur des différents controles
	si la réponse est attendue à côté, trois possibilités de boîtes ..Gd ..Pt et Mini}
  xFenRepPt,xFenRepGd,xFenInv,xFenRepSeul,xFenRepMini:word;{position des différents controles}
  nbControles:byte;{nombre de Edit et Boutons pour parcourir  avec Tab}
	{zone du commentaire}
	xCommentaire,lCommentaire,hCommentaire:word;{paramètres de commentaire}
	{zone des comboBox}
	ComboULaMontrer:boolean;{pour afficher ou non le ComboUL}
	lCombo,hCombo:word;{paramètres de la zone des combobox}
	xComboRep,xcomboUL,lComboRep,lComboUL:word;{paramètres de la ou des ComboBox pour choix Repere}
{zone des boutons barre d'outils}
	lBnOutil,hBnOutil:byte;{nbre,largeur,hauteur boutons barre outil pour expression}
  yhBnOutil,ybBnOutil:integer;
  xgBnOutil,xdBnOutil:array[1..NbBnOutil] of integer;
	Formule:array[1..NbBnOutil] of string[20];{textes des boutons de la barre d'outils
		pour les expressions}
{zone des boutons OK,Annuler,Aide}
	xBnBas,lBnBas,hBnBas:word;{position,largeur et hauteur des boutons du bas}
	NbBnBas:byte;{nbre de boutons du bas}
	hBn:word;{hauteur du domaine des boutons du bas}
{zone des boutons de côté : E et R}
	xBnCote,yBnCote:word;{position Boutons de côté}
	NbBnCote,lBnCote,hBnCote:word;{nbre,largeur et hauteur des boutons de cote}
	lCote:word;{largeur de la zone des boutons de coté}
{zone de saisie}
	NbLSaisie,hSaisie,ySaisie,lSaisie:word;{nombre de lignes,paramètres du domaine de saisie}
  InterBnBas:byte;{dimension des intervalles entre les éléments}
	IdxBn:byte;{index des boutons}
  annulationDemandee:boolean;
  posDeBut,PosFin:integer;{sélection du TeditActif}
  modifierDupliquerEnCours:boolean;
  nomImprimante,nomFigureImprimante:string;
  printDC:hDC;
  docInfo:TdocInfo;
  AideDemandee:boolean;
  numeroFigureClienteDialogue:integer;
  texteAsterisque:string;
  {portage : ligne « Étiquette » (texte affiché à la place du nom d'un point)}
  EditEtiquette:TEdit;
  etiquetteActive,etiquetteEnCours,etiquetteModif:boolean;
  yEtiquette:integer;
  {portage : ligne « Afficher un curseur », avec son pas, des variables libres dans un intervalle}
  CaseCurseur:TCheckBox;EditPasCurseur,EditLongueurCurseur:TEdit;
  curseurActif:boolean;
  yLigneCurseur:integer;
  donneesInitiales:string;
  function donneesSaisies:string;
  procedure CurseurClick(Sender: TObject);
  procedure CurseurKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  function pasDuCurseurCorrect(var pas:real):boolean;
  function longueurDuCurseurCorrecte(var longueur:integer):boolean;
  procedure EtiquetteEnter(Sender: TObject);
  procedure EtiquetteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  function editActif:TEdit;
  procedure changeFocusLigne;
	procedure prepareFenetreDialogue;
  function executeDialogue(var Afermer:boolean):boolean;
  procedure prepareFermeture;
  procedure miseAjourSortie;
	procedure insereMot(bout:mot);{dans le TeditActif}
	procedure WMSaisie(var Message: TMessage); message WM_user+WM_Saisie;
	public
		{ Déclarations publiques}
	end;

procedure GPAfficheDialogue(numeroFigure:word;codeMenu:word);
function GPObjetModifiable(numeroFigure:word;numOb:byte):boolean;
function GPModifieObjet(numeroFigure:word;numOb:byte):boolean;
function GPModifieObjetSouris(numeroFigure:word;X,Y:integer):boolean;
procedure GPModifieObjetDiffere(numeroFigure:word;numOb:byte);
procedure fermeFenetreDialogue;
procedure focusFenetreDialogue;
{procedure cacheFenetreDialogue;}
function fenetreDialogueActive:boolean;

var fenetreDialogueOuverte:boolean;

implementation

uses GPnumero,BaseProc,Arbana,Desexp,Destext,GPexeCom,GPinterF,GPcreObj,
		 GPDesFig,GPexeclig,GPEdit,GPFenFig,GPmenu,GPfenMer,GPobjcli,GPctExpr,GPcurseur,GPAnobj,GPfrigo;
{$R *.lfm}

var preparationSansAffichage:boolean=false;{portage : double-clic sur un objet}

const hMin=25;lMin=8;{hauteur et largeur minimum pour les TEdit}
	hMinCombo=24;lMinCombo=7.5;{hauteur et largeur minimum pour les TComboBox}
	hCar=16;{hauteur pour nos staticS}
	DS=3;{decalage de hauteur pour que le texte du static soit à la même
		 hauteur que le texte d'un edit qui commence sur la même ligne}
		 {???Ces numéros donnent l'ordre de parcours des boutons
			à l'aide de la touche tab}
	InterGd=5;InterPt=3;

var FenetreDuDialogue:TFenDialog;

{portage : étiquette d'un point. Un champ des dialogues de création et de modification des points
écrit la phrase existante « A la place de A, afficher: … » (alias) : les figures restent lisibles
par Geoplan-Geospace.}
function texteEtiquette:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='Label:';
	Allemand:result:='Beschriftung:';
	Italien:result:='Etichetta:';
	Espagnol:result:='Etiqueta:';
	else result:='Étiquette :';end;end;

function messageEtiquetteUnSeulPoint:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='The label was not applied: it can only be given to a single point.';
	Allemand:result:='Die Beschriftung wurde nicht übernommen: sie gilt nur für einen einzigen Punkt.';
	Italien:result:='L''etichetta non è stata applicata: vale per un solo punto.';
	Espagnol:result:='La etiqueta no se ha aplicado: solo puede darse a un único punto.';
	else result:='L''étiquette n''a pas été appliquée : elle ne peut être donnée qu''à un seul point.';end;end;

{portage : curseur d'une variable (voir GPcurseur)}
function texteAfficherCurseur:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='Show a slider';
	Allemand:result:='Schieberegler anzeigen';
	Italien:result:='Mostrare un cursore';
	Espagnol:result:='Mostrar un deslizador';
	else result:='Afficher un curseur';end;end;

function textePasCurseur:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='Step:';
	Allemand:result:='Schritt:';
	Italien:result:='Passo:';
	Espagnol:result:='Paso:';
	else result:='Pas :';end;end;

function texteLongueurCurseur:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='Length:';
	Allemand:result:='Länge:';
	Italien:result:='Lunghezza:';
	Espagnol:result:='Longitud:';
	else result:='Longueur :';end;end;

function messageLongueurIncorrecte(longueurMax:integer):string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='The length of the slider must be a whole number of pixels from %d to %d (window width).';
	Allemand:result:='Die Länge des Schiebereglers muss eine ganze Zahl von %d bis %d Pixel sein (Fensterbreite).';
	Italien:result:='La lunghezza del cursore deve essere un numero intero di pixel da %d a %d (larghezza della finestra).';
	Espagnol:result:='La longitud del deslizador debe ser un número entero de píxeles entre %d y %d (ancho de la ventana).';
	else result:='La longueur du curseur doit être un nombre entier de pixels, de %d à %d (largeur de la fenêtre).';end;
result:=format(result,[longueurCurseurMin,longueurMax]);end;

function textePasContinu:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='continuous';
	Allemand:result:='stufenlos';
	Italien:result:='continuo';
	Espagnol:result:='continuo';
	else result:='continu';end;end;

function messagePasIncorrect:string;
begin case tableDesVariablesPartagees^.langueEnCours of
	Anglais:result:='The step of the slider must be a positive number (a whole one for an integer variable).';
	Allemand:result:='Die Schrittweite des Schiebereglers muss eine positive Zahl sein (eine ganze Zahl bei einer ganzen Variablen).';
	Italien:result:='Il passo del cursore deve essere un numero positivo (intero per una variabile intera).';
	Espagnol:result:='El paso del deslizador debe ser un número positivo (entero para una variable entera).';
	else result:='Le pas du curseur doit être un nombre positif (entier pour une variable entière).';end;end;

procedure fixeEtiquette(fig:PfigureGeoplan;n1:byte;texte:string);
{même traitement que executeLigneAlias (gpexetex) ; un texte vide retire l'étiquette}
var bout:mot;i:integer;nu,nu2:integer;
begin with fig^ do begin
if (n1<premOC)or(n1>NbOC) then exit;
texte:=trim(texte);
bout:=nomOC(n1);if texte<>'' then bout:=bout+' '+texte;
with OC[n1] do begin nu:=NoTX;nu2:=NuTX;end;
if nu>0 then begin
	for i:=premOC to NbOC do with OC[i] do if (NoTX>0)and(nuTX>nu2) then dec(nuTX,nu);
	delete(TX,nu2,nu);end;
with OC[n1] do begin noTX:=length(bout);nuTX:=NbTX+1;TX:=TX+bout;end;
end;end;

	{méthodes de TFenDialog}
{-----------------------------------------------------------------}
procedure TFenDialog.miseAjourSortie;
var i:integer;
begin with TableDesFigures[numeroFigureClienteDialogue]^, copieDuDialogue do begin
with comboRepUA do if visible then Ldlg[0].reponse:=items[itemIndex];
with comboUL do if visible then Ldlg[NbLignes+1].reponse:=items[itemIndex];
for i:=1 to NbLignes do Ldlg[i].reponse:=cEdit[i].text;
numLigne:=numLine;
LeDialogue^:=copieDuDialogue;
end;end;
{-----------------------------------------------------------------}
function TFenDialog.editActif:TEdit;
begin if etiquetteEnCours then result:=EditEtiquette else result:=cEdit[numLine];end;
{-----------------------------------------------------------------}
procedure TFenDialog.insereMot(bout:mot);{dans le TeditActif}
	var futurSelStart:integer;
begin with copieDuDialogue,editActif do begin
if length(text)-selLength+length(bout)>maxLength then exit;
	futurSelStart:=SelStart+length(bout);
	text:=copy(text,1,selStart)+bout
		+copy(text,selStart+selLength+1,length(text));
	selStart:=futurSelStart;
end;end;
{-----------------------------------------------------------------}
function TFenDialog.executeDialogue(var Afermer:boolean):boolean;
var i:byte;reussi:boolean;numPb:byte;numJob:integer;NbOCavant,cible:integer;pasVoulu:real;longueurVoulue:integer;
begin NbOCavant:=TableDesFigures[numeroFigureClienteDialogue]^.NbOC; with TableDesFigures[numeroFigureClienteDialogue]^, copieDuDialogue do begin
miseAjourSortie;Afermer:=false;
for i:=1 to NbLignes do with Ldlg[i] do if reponse='' then begin
	InfoNumPhrIcon(MessGoSaisieSaisieIncomplete,MessGoSaisieAttention,mb_IconExclamation);
	if i<>numLine then begin OldNumLine:=numLine;
		 numLine:=i;changeFocusLigne;end;
	executeDialogue:=false;exit;
	end;
pasVoulu:=0;longueurVoulue:=0;
if curseurActif and CaseCurseur.checked and not(pasDuCurseurCorrect(pasVoulu)
	and longueurDuCurseurCorrecte(longueurVoulue)) then begin
	executeDialogue:=false;exit;end;
if curseurActif and etiquetteModif and(donneesSaisies=donneesInitiales) then begin
	{portage : seul le curseur change ; la variable n'est pas redéfinie et garde sa valeur}
	metAuFrigo(TableDesFigures[numeroFigureClienteDialogue],TableDesFigures[numeroFigureClienteDialogue]);
	reussi:=true;end
else reussi:=traiteDialogue(TableDesFigures[numeroFigureClienteDialogue]);
if not reussi then begin OldNumLine:=numLine;
	copieDuDialogue:=LeDialogue^;
	numLine:=numLigne;
	if numLine<>OldNumLine then changeFocusLigne;
	if not comboULAmontrer and ULaDemander then
		begin comboULAmontrer:=true;comboUL.visible:=true;
		peintBoiteDeDialogue(self);end;
	end
else with TableDesFigures[numeroFigureClienteDialogue]^ do begin
  Afermer:=true;result:=true;
  CommandePrecedente:=CommandeEnCours;
  if commandeEnCours=cm_creerPrototype then GPdetruitMenuFigure(numeroFigureClienteDialogue);{pour forcer
  sa recréation au prochain appel du menu interne}
  if commandeEnCours in ensCmActualiserMenu then actualiseMenuFigure(TableDesFigures[numeroFigureClienteDialogue]);
  figureModifiee:=true;
  {portage : étiquette du point créé, dupliqué ou modifié}
  if etiquetteActive and(commandeEnCours<>cm_modifierDupliquer) then begin
    if NbOC>NbOCavant+1 then begin cible:=0;
      if trim(EditEtiquette.text)<>'' then
        InfoIcon(messageEtiquetteUnSeulPoint,texteEtiquette,mb_IconExclamation);
      end
    else if NbOC>NbOCavant then cible:=NbOC else if etiquetteModif then cible:=numObjetAmodifier
    else cible:=0;
    if (cible>=premOC)and(cible<=NbOC) then if OC[cible].genre=ge_point then
      if (trim(EditEtiquette.text)<>'')or(alias(cible)<>'') then
        fixeEtiquette(TableDesFigures[numeroFigureClienteDialogue],cible,EditEtiquette.text);
    end;
  {portage : curseur de la variable créée, dupliquée ou modifiée}
  if curseurActif and(commandeEnCours<>cm_modifierDupliquer) then begin
    if NbOC>NbOCavant then cible:=NbOC else if etiquetteModif then cible:=numObjetAmodifier
    else cible:=numOCselonNomAvecVec(copieDuDialogue.Ldlg[NbLignes].reponse);{le nom est sur la dernière ligne}
    if (cible>=premOC)and(cible<=NbOC) then
      if CaseCurseur.checked then ajouteCurseur(TableDesFigures[numeroFigureClienteDialogue],cible,pasVoulu,longueurVoulue)
      else retireCurseur(TableDesFigures[numeroFigureClienteDialogue],cible);
    end;
  case commandeEnCours of
  	cm_modifierDupliquer:begin modifierDupliquerEnCours:=true;
      if not figureDeGeoplace then montrePageHTMLSelonFig(numeroFigureClienteDialogue);
    	hide;
      if fonctionParValeursAmodifier<>0 then begin Afermer:=true;result:=true;
      	libereDialogueFigure(TableDesFigures[numeroFigureClienteDialogue]);exit;end;
    	prepareDonneesObjetAModifier(TableDesFigures[numeroFigureClienteDialogue]);
    	GPafficheDialogue(numeroFigureClienteDialogue,
    	TableDesFigures[numeroFigureClienteDialogue]^.commandeEnCours);
      Afermer:=false;
    	exit;
    	end;
    cm_copierAjuster:begin updateWindow(fenetre);
      copieFigure(TableDesFigures[numeroFigureClienteDialogue],typeDeCopieParDefaut);
    	end;
    cm_imprimer:begin hide;updateWindow(fenetre);
    	postMessage(fenetre,wm_user+wm_lancerImpression,0,0);
    	result:=true;exit;end;
    else redessine(TableDesFigures[numeroFigureClienteDialogue]);
    end;{of case}
  {if commandePrecedente=cm_modifierDupliquer then
    montreFenetresDelphiDeGE32etGP32(numeroFigureClienteDialogue);
  	{windows.setFocus(fenetre);}
  actualiserTexteSelonFig(numeroFigureClienteDialogue,true);
	end;
executeDialogue:=reussi;
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.prepareFenetreDialogue;
var i,j:byte;
begin
cEdit[1]:=edit1;cEdit[2]:=edit2;cEdit[3]:=edit3;cEdit[4]:=edit4;cEdit[5]:=edit5;
cEdit[6]:=edit6;cEdit[7]:=edit7;cEdit[8]:=edit8;cEdit[9]:=edit9;cEdit[10]:=edit10;
BoutonAnnuler.Caption:=PhraseDeNumero(MotBoutonAnnuler);
BoutonAide.Caption:=PhraseDeNumero(MotBoutonAide);
arreteTousLesTimers(TableDesFigures[numeroFigureClienteDialogue]);
{initialisation des variables}
annulationDemandee:=false;
aideDemandee:=false;
top:=1;left:=0;
edit1.autoselect:=false;
Formule[1]:='PI';Formule[2]:='rac(a)';Formule[3]:='abs(a)';
Formule[4]:='µ()';Formule[5]:='vec(u)';Formule[6]:='vec(A,B)';
Formule[7]:='norm(vec(u))';Formule[8]:='vec(u)&vec(v)';
hBnOutil:=22{ancienne valeur 24};lBnOutil:=30{ancienne valeur 32};
lBnBas:=60;hBnBas:=hMin-3;lBnCote:=18;
ExpressionAttendue:=false;
ReponsesToutesDessous:=true;
lMaxInvGd:=0;lMaxInvPt:=0;lMaxInvSeul:=0;
lMaxRepGd:=0;lMaxRepPt:=0;lMaxRepMini:=0;lMaxRepSeul:=0;
hCommentaire:=0;lCommentaire:=0;lCombo:=0;hCombo:=0;lcomboUL:=0;lComboRep:=0;
initDialogueBoiteSaisie(TableDesFigures[numeroFigureClienteDialogue]);
copieDuDialogue:=TableDesFigures[numeroFigureClienteDialogue]^.Ledialogue^;
{portage : ligne « Étiquette » pour les points (création, ou modification d'un point)}
etiquetteModif:=modifierDupliquerEnCours;etiquetteActive:=false;etiquetteEnCours:=false;
with TableDesFigures[numeroFigureClienteDialogue]^ do
	if (commandeEnCours<>cm_modifierDupliquer)and not copieDuDialogue.boitePerso then
	if etiquetteModif then etiquetteActive:=(numObjetAmodifier>=premOC)and(numObjetAmodifier<=NbOC)
		and(OC[numObjetAmodifier].genre=ge_point)
	else etiquetteActive:=genreSelonCode(commandeEnCours)=ge_point;
{portage : ligne « Afficher un curseur » pour les variables libres dans un intervalle}
curseurActif:=false;
with TableDesFigures[numeroFigureClienteDialogue]^ do
	if (commandeEnCours in [cm_VariableReelle,cm_VariableEntiere])and not copieDuDialogue.boitePerso then
	curseurActif:=not etiquetteModif or((numObjetAmodifier>=premOC)and(numObjetAmodifier<=NbOC)
		and OC[numObjetAmodifier].curseurPossible);
with copieDuDialogue do begin
NumLine:=NumLigne;
ComboULaMontrer:=ULaDemander;
{provisoire}AvecBarreOutilsExpression:=true;
if boitePerso then caption:=PhraseDeTitrePerso else caption:=phraseDeNumero(titre);
hFen:=getSystemMetrics(sm_CYCaption);
lFen:=round((Length(caption)+12)*lMin*0.8);{pour tenir compte du titre, je ne sais pas
	comment calculer cette largeur autrement}
{zone du commentaire}
if commentaire>0 then begin
  texteQuelconque:=phraseDeNumero(commentaire);
  if partieDuCommentaire<>'' then begin
		i:=pos('#',texteQuelconque);
		PartieDuCommentaire:=copy(texteQuelconque,1,i-1)+partieDuCommentaire+' ';
		delete(texteQuelconque,1,i+1);
		if texteQuelconque<>'' then
       partieDuCommentaire:=partieDuCommentaire+texteQuelconque;
		end else PartieDuCommentaire:=texteQuelconque;
	hCommentaire:= hMin+2*InterPt;
	lCommentaire:=Length(PartieDuCommentaire)*larg+2*InterGd;
  lFen:=round(Max(lFen,lCommentaire));
	hFen:=hFen+hCommentaire;
	end;
{zone des combo}
	if DlgAvec<>dlg_AvecRien then with Ldlg[0] do if invite>0 then begin
    longRep:=largeurCombo(reponse);
		texteInv[0]:=phraseDeNumero(invite);
		longInv[0]:=length(texteInv[0]);
		lComBo:=(longInv[0]+1)*larg+round(LMinCombo*(longRep+1))
			+getSystemMetrics(sm_CYVThumb)+2*InterGd;
		lComboRep:=lCombo;
		hCombo:=hMinCombo+2*InterPt;
	end;{DlgAvec<>dlg_AvecRien}
	if DlgUL then with LDlg[NbLignes+1] do if invite>0 then begin
    longRep:=largeurCombo(reponse);
		texteQuelconque:=phraseDeNumero(invite);
			if ComboBoxSurDeuxLignes then begin
				lComboUL:=(Length(texteQuelconque)+1)*larg+round(LMinCombo*(longRep+1))
					+getSystemMetrics(sm_CYVThumb)+2*InterGd;
				lComBo:=round(Max(lCombo,lComboUL));
				hCombo:=hCombo+hMinCombo+2*InterPt;
			end else begin
				lComBo:=lCombo+(Length(texteQuelconque)+1)*larg
					+round(LMinCombo*(longRep+1))+getSystemMetrics(sm_CYVThumb)+InterGd;
				hCombo:=round(Max(hCombo,hMinCombo+2*InterPt));
			end;
	end;
	LFen:=round(Max(lFen,lCombo));
	hFen:=hFen+hCombo;
	yLigne:=hCommentaire+hCombo+InterGd+InterPt;{utile pour calculer la position de chaque
	edit plus bas}
{zone de saisie}
	ySaisie:=hCommentaire+hCombo+InterGd;
	hSaisie:=InterPt;
	for i:=1 to NbLignes do with Ldlg[i] do begin
			if ExprPermise then ExpressionAttendue:=true;
			if invite>0 then begin
				if boitePerso then texteInv[i]:=PhraseDinvitePerso else texteInv[i]:=phraseDeNumero(invite);
				longInv[i]:=Length(TexteInv[i]);
			end else longInv[i]:=0;
			if longRep>0 then begin
				if aCote then begin
					yFenInv[i]:=yLigne+DS;yFenRep[i]:=yLigne;
					yLigne:=yLigne+hMin+InterPt;hSaisie:=hSaisie+hMin+InterPt;
					ReponsesToutesDessous:=false;
					if longRep>15 then begin
						lMaxRepGd:=round(Max(lMaxRepGd,15));
						lMaxInvGd:=round(max(lMaxInvGd,longInv[i]));
					end else begin
						if longRep<=4 then lMaxRepMini:=4 else lMaxRepPt:=round(max(lMaxRepPt,longRep));
						lMaxInvPt:=round(max(lMaxInvPt,longInv[i]));
					end;
				end else begin
					yFenInv[i]:=yLigne;yFenRep[i]:=yLigne+hCar;
					yLigne:=yLigne+hMin+hCar+InterPt;hSaisie:=hSaisie+hMin+hCar+InterPt;
					lMaxInvSeul:=round(max(lMaxInvSeul,longInv[i]));
					if longRep>30 then
						lMaxRepSeul:=round(Max(lMaxRepSeul,30))
					else
						lMaxRepSeul:=round(Max(lMaxRepSeul,longRep));
				end;
			end;
	end;{for}
	if etiquetteActive then begin yEtiquette:=yLigne;
		yLigne:=yLigne+hMin+InterPt;hSaisie:=hSaisie+hMin+InterPt;ExpressionAttendue:=true;end;
	if curseurActif then begin yLigneCurseur:=yLigne;
		yLigne:=yLigne+hMin+InterPt;hSaisie:=hSaisie+hMin+InterPt;end;
	NbControles:=NbLignes;
	hFen:=hFen+hSaisie+2*InterGd;
	lMaxInvGd:=lMaxInvGd*larg;lMaxInvPt:=lMaxInvPt*larg;
	lMaxInvSeul:=lMaxInvSeul*larg;lMaxRepGd:=round((lMaxRepGd+1)*(LMin+3.5));
	lMaxRepPt:=round((lMaxRepPt+1)*(LMin+3.5));lMaxRepSeul:=(lMaxRepSeul+1)*LMin;
	lMaxRepMini:=round((lMaxRepMini+1)*(LMin+3.5));
	lSaisie:=Round(Max(lMaxInvGd+InterPt+lMaxRepGd,lMaxInvPt+InterPt+lMaxRepPt));{pt intervalle entre invite et reponse}
	lSaisie:=Round(Max(lSaisie,lMaxInvPt+InterPt+lMaxRepMini));
	lSaisie:=round(Max(lSaisie,lMaxInvSeul));
	lSaisie:=round(Max(lSaisie,lMaxrepSeul));
	lMaxrepSeul:=lSaisie;{ce serait idiot de limiter si par ailleurs, la largeur
	est plus grande que 30}
	lSaisie:=lSaisie+2*InterPt;
	if etiquetteActive then
		lSaisie:=round(Max(lSaisie,(length(texteEtiquette)+1)*larg+24*LMin+4*InterPt));
	if curseurActif then
		lSaisie:=round(Max(lSaisie,(length(texteAfficherCurseur)+length(textePasCurseur)
			+length(texteLongueurCurseur)+6)*larg+18*LMin+8*InterPt));
{prise en compte des boutons du côté}
	NbBnCote:=1;
	if ExpressionAttendue then Inc(NbBnCote);
	lCote:=NbBncote*(lBnCote)+interGd*(NbBnCote-1);
	lFen:=Round(Max(lFen,lSaisie+interGd+lCote));
	Inc(NbControles,NbBnCote);
{prise en compte des boutons du bas}
	NbBnBas:=2;
	if NumAide>0 then inc(NbBnBas);
  if NumeroAsterisque>0 then inc(NbBnBas);
	lFen:=round(Max(lFen,NbBnBas*lBnBas+(NbBnBas-1)*InterGd));
						{gd intervalle entre les boutons}
	inc(NbControles,NbBnBas);
	hFen:=hFen+hBnBas;
{prise en compte de la barre de boutons outils pour l'entrée des expressions};
	if AvecBarreOutilsExpression and ExpressionAttendue then begin
		lFen:=round(Max(lFen,NbBnOutil*(lBnOutil+InterPt)-InterPt));
		hFen:=hFen+2*interGd+hBnOutil;
	end;
{on réajuste dans le cas où on attend des expressions et où la limitation
 de la largeur de la zone de saisie est idiote par rapport à la largeur de
 la fenêtre}
	if (lSaisie+interGd+lCote<lFen) and ExpressionAttendue then begin
		lSaisie:=lFen-interGd-lCote;
		lMaxRepGd:=lSaisie-lMaxInvGd-3*InterPt;
		lMaxrepSeul:=lSaisie-2*InterPt;
	end;
{détermination finale des paramètres}
	lFen:=LFen+2*InterGd;{pour les bords}
	hFen:=hfen+2*InterGd;
	if hcombo>0 then begin xComboRep:=Lfen-InterGd-lcomboRep;
		if comboBoxSurDeuxLignes then xComboUL:=Lfen-InterGd-lcomboUL;
		end;
	xCommentaire:=round((lFen-lCommentaire)/2);
{definition des positions des differentes filles}
	xFenRepGd:=InterGd+lSaisie-InterPt-lMaxRepGd;
	xFenRepPt:=InterGd+lSaisie-InterPt-lMaxRepPt;
	xFenRepMini:=InterGd+lSaisie-InterPt-lMaxRepMini;
	xFenRepSeul:=InterGd+lSaisie-InterPt-lMaxRepSeul;
	if ReponsesToutesDessous then xFenInv:=xFenRepSeul
	else begin
		if lMaxRepGd=0 then
			if lMaxRepPt=0 then xFenInv:=xFenRepMini-interPt-lMaxInvPt else xFenInv:=xFenRepPt-interPt-lMaxInvPt
				 {petit intervalle entre invite et reponse}
		else
			xFenInv:=Round(Min(xFenRepGd-InterPt-lMaxInvGd,
				round(Min(xFenRepPt-interPt-lMaxInvPt,xFenRepMini-interPt-lMaxInvPt))));
		if lMaxInvSeul>0 then xFenInv:=Round(Min(xFenInv,InterGd+lSaisie-InterPt-lMaxInvSeul));
	end;
{portage : avec la ligne « Étiquette », invites alignées à gauche pour que sa zone de saisie
occupe toute la largeur}
if etiquetteActive then begin xFenInv:=InterGd+InterPt;
	for i:=1 to NbLignes do texteInv[i]:=TrimLeft(texteInv[i]);end;
width:=lFen+InterPt;{PS}
height:=hFen+InterPt;{PS}
{fabrication des ComboBox}
comboRepUA.visible:=false;comboUL.visible:=false;
if hCombo>0 then begin
	yLigne:=hcommentaire+InterPt+DS;
	if dlgAvec<>dlg_AvecRien then with LDlg[0],comboRepUA do	begin items.clear;
    font.style:=[fsBold];font.height:=-14;font.color:=clNavy;
		visible:=true;
		xComboRep:=lFen-interGd-lComboRep;
		left:=xComboRep+(Length(phraseDeNumero(invite))+1)*larg;
		top:=yLigne-DS;
		width:=round((LongRep+1)*lMinCombo)+getSystemMetrics(sm_CYVThumb);
		height:=3*hMinCombo;
		maxLength:=LongRep+1;
		repeat i:=pos(';',reponse);
			if i>0 then begin
				texteQuelconque:=copy(reponse,1,i-1);
				if texteQuelconque<>'' then Items.add(texteQuelconque);
				Delete(reponse,1,i);
			end else if reponse<>'' then begin
				Items.add(reponse);reponse:='';
			end;
		until (i=0)or(reponse='');
		ItemIndex:=0;{sélectionne le premier de la liste}
		end;
	if dlgUL then with LDlg[NbLignes+1],comboUL do	if invite>0 then begin
		if ComboBoxSurDeuxLignes then	begin
				xComboUL:=lFen-InterGd-lComboUL;
				yLigne:=yLigne+hMinCombo+InterPt;
			end else xComboUL:=InterGd;
		texteInv[NbLignes+1]:=phraseDeNumero(invite);
		left:=xComboUL+(Length(texteInv[NbLignes+1])+1)*larg;
		top:=yLigne-DS;
		width:=round((LongRep+1)*lMinCombo)+getSystemMetrics(sm_CYVThumb);
		height:=3*hMinCombo;
		maxLength:=LongRep+1;
		items.clear;
    font.style:=[fsBold];font.height:=-14;font.color:=clNavy;
		repeat i:=pos(';',reponse);
			if i>0 then begin
				texteQuelconque:=copy(reponse,1,i-1);
				if texteQuelconque<>'' then Items.add(texteQuelconque);
				Delete(reponse,1,i);
			end else if reponse<>'' then begin
				Items.add(reponse);reponse:='';
			end;
		until i=0;
		ItemIndex:=0;{sélectionne le premier de la liste}
    with TableDesFigures[numeroFigureClienteDialogue]^ do if not comboULaMontrer
    	and modifierDupliquerEnCours and(OC[numObjetAmodifier].nuUL<>0)
    	then comboULAmontrer:=true;
		visible:=comboULaMontrer;
  end;
	end;
{positionnement et préremplissage des Tedit}
for i:=1 to NbLignes do with Ldlg[i] do begin
	if longRep=0 then longRep:=2;
	if aCote then
		if longRep>15 then begin xFenRep[i]:=xFenRepGd;lEditRep[i]:=lMaxRepGd;end
		else if longRep<=4 then begin xFenRep[i]:=xFenRepMini;lEditRep[i]:=lMaxRepMini;end
		else begin xFenRep[i]:=xFenRepPt;lEditRep[i]:=lMaxRepPt;end
		else begin xFenRep[i]:=xFenRepSeul;lEditRep[i]:=lMaxRepSeul;end;
	end;
for i:=1 to NbLignes do with cEdit[i],Ldlg[i] do begin visible:=true;autoselect:=false;
	{portage : longueur maximale avant le texte (sous Qt, un texte plus long que la limite en cours,
	 celle du dialogue précédent, est coupé)}
	maxlength:=longRep+1;Text:=reponse;top:=yFenRep[i];left:=xFenRep[i];
	width:=lEditRep[i];font.color:=clBlack;font.style:=[fsBold];font.height:=-14;
  font.color:=clNavy;end;
for i:=NbLignes+1 to 10 do cEdit[i].visible:=false;
if EditEtiquette=nil then begin EditEtiquette:=TEdit.Create(self);
	EditEtiquette.parent:=self;EditEtiquette.maxLength:=140;
	EditEtiquette.OnEnter:=EtiquetteEnter;EditEtiquette.OnKeyDown:=EtiquetteKeyDown;end;
with EditEtiquette do begin visible:=etiquetteActive;
	if etiquetteActive then begin
		left:=xFenInv+(length(texteEtiquette)+1)*larg;top:=yEtiquette;
		width:=InterGd+lSaisie-InterPt-left;height:=cEdit[1].height;
		font.style:=[fsBold];font.height:=-14;font.color:=clNavy;
		with TableDesFigures[numeroFigureClienteDialogue]^ do
			if etiquetteModif then text:=alias(numObjetAmodifier) else text:='';
		end;
	end;
if CaseCurseur=nil then begin CaseCurseur:=TCheckBox.Create(self);CaseCurseur.parent:=self;
	CaseCurseur.OnClick:=CurseurClick;CaseCurseur.OnKeyDown:=CurseurKeyDown;
	EditPasCurseur:=TEdit.Create(self);EditPasCurseur.parent:=self;EditPasCurseur.maxLength:=30;
	EditPasCurseur.OnKeyDown:=CurseurKeyDown;
	EditLongueurCurseur:=TEdit.Create(self);EditLongueurCurseur.parent:=self;EditLongueurCurseur.maxLength:=30;
	EditLongueurCurseur.OnKeyDown:=CurseurKeyDown;end;
CaseCurseur.visible:=curseurActif;EditPasCurseur.visible:=curseurActif;EditLongueurCurseur.visible:=curseurActif;
if curseurActif then with TableDesFigures[numeroFigureClienteDialogue]^ do begin
	with EditLongueurCurseur do begin width:=7*LMin;left:=InterGd+lSaisie-InterPt-width;
		top:=yLigneCurseur;height:=cEdit[1].height;
		font.style:=[fsBold];font.height:=-14;font.color:=clNavy;text:='';
		textHint:=chaine(longueurCurseurParDefaut);hint:='pixels';showHint:=true;
		if etiquetteModif and(OC[numObjetAmodifier].longueurCurseur>0) then
			text:=chaine(OC[numObjetAmodifier].longueurCurseur);end;
	with EditPasCurseur do begin width:=11*LMin;
		left:=EditLongueurCurseur.left-(length(texteLongueurCurseur)+1)*larg-InterPt-width;
		top:=yLigneCurseur;height:=cEdit[1].height;
		font.style:=[fsBold];font.height:=-14;font.color:=clNavy;text:='';
		if commandeEnCours=cm_VariableEntiere then textHint:='1' else textHint:=textePasContinu;
		if etiquetteModif and(OC[numObjetAmodifier].pasCurseur>0) then
			text:=chaine(OC[numObjetAmodifier].pasCurseur);end;
	with CaseCurseur do begin left:=InterGd+InterPt;top:=yLigneCurseur;height:=cEdit[1].height;
		width:=EditPasCurseur.left-(length(textePasCurseur)+1)*larg-left-InterPt;
		autoSize:=false;caption:=texteAfficherCurseur;font.style:=[fsBold];font.color:=clBlue;
		checked:=etiquetteModif and OC[numObjetAmodifier].avecCurseur;end;
	EditPasCurseur.enabled:=CaseCurseur.checked;EditLongueurCurseur.enabled:=CaseCurseur.checked;
	donneesInitiales:=donneesSaisies;
	end;
{positionnement des boutons de côté}
xBnCote:=InterGd+lSaisie+InterGd;
hBnCote:=Round(Min(hSaisie-2*InterPt,60));
yBnCote:=ySaisie+(hSaisie-hBnCote) div 2;
boutonExpression.visible:=false;
if ExpressionAttendue then with boutonExpression do begin
  left:=xBnCote;top:=yBnCote;width:=lBnCote;height:=hBnCote;
  xBnCote:=xBnCote+InterGd+LBnCote;
  boutonExpression.visible:=Ldlg[1].exprPermise;
	end;
with boutonRappels do begin
  left:=xBnCote;top:=yBnCote;width:=lBnCote;height:=hBnCote;
  end;
{positionnement et remplissage des boutons du bas}
yLigne:=ySaisie+hSaisie+2*InterGd;
InterBnBas:=round((LFen-LBnBas*NbBnBas)/(NbBnBas+1));
xBnBas:=InterBnBas;
if numeroAsterisque>0 then with boutonAsterisque do begin visible:=true;
	left:=xBnBas;top:=yLigne;width:=lBnBas;height:=hBnBas;
	xBnBas:=xBnBas+interBnBas+lBnBas;
  texteAsterisque:=phraseDeNumero(numeroAsterisque);
  while pos('##',texteAsterisque)>0 do begin insert(#13,texteAsterisque,pos('##',texteAsterisque));
  	delete(texteAsterisque,pos('##',texteAsterisque),2);end;
	end else boutonAsterisque.visible:=false;
if numAide>0 then with boutonAide do begin visible:=true;
		caption:=phraseDeNumero(MotBoutonAide);
		left:=xBnBas;top:=yLigne;width:=lBnBas;height:=hBnBas;
		xBnBas:=xBnBas+interBnBas+lBnBas;
	end else boutonAide.visible:=false;
with boutonAnnuler do begin
  caption:=phraseDeNumero(MotBoutonAnnuler);
  left:=xBnBas;top:=yLigne;width:=lBnBas;height:=hBnBas;
	end;
xBnBas:=xBnBas+interBnBas+lBnBas;
with boutonOk do begin
  caption:=phraseDeNumero(MotBoutonOk);
  left:=xBnBas;top:=yLigne;width:=lBnBas;height:=hBnBas;
  end;
{boutonsOutils}
if avecBarreOutilsExpression then begin
  yhBnOutil:=ysaisie+hsaisie+4*interGd+hBnBas;
  ybBnOutil:=yhBnOutil+hBnOutil;
  for i:=1 to NbBnOutil do begin
    xgBnOutil[i]:=interGd+(i-1)*(lBnOutil+interPt);
    xdBnOutil[i]:=xgBnOutil[i]+lBnOutil;
    end;
  end;
modifierDupliquerEnCours:=false;
installeFenetreAnnexe(numeroFigureClienteDialogue,handle);
if not preparationSansAffichage then begin show;edit1.setFocus;end;
edit1.font.color:=clMaroon;OldNumLine:=1;
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.PeintBoiteDeDialogue(Sender: TObject);
var oldBkMode:integer;i:byte;
var AuDessusG,AudessousG,longG:integer;
		hx,vy:real;xgauche,xdroite,yLigne,ColExp:integer;
		OkSyntax:boolean;TypExp:FontType;

  procedure expformGN(ch:string;ht,vt:real;coul:integer);
  var style:fontType;
  begin style:=gras;
  {SetFontTailleEtType(TailleNormale,gras);
  SetTexteCoul(canvas.handle,noirFR);ExpForm(canvas.handle,ch,ht,vt);}
  ExpFormColExpColTxtTypExpTypTxtTaille(SurfaceDe(canvas.handle),ch,ht,vt,coul,coul,
  	style,style,tailleNormale);end;
  procedure expformNP(ch:string;ht,vt:real;coul:integer);
  var style:fontType;
  begin style:=normal;
  {SetFontTailleEtType(TaillePetite,Normal);
  SetTexteCoul(canvas.handle,noirFR);ExpForm(canvas.handle,ch,ht,vt);}
  ExpFormColExpColTxtTypExpTypTxtTaille(SurfaceDe(canvas.handle),ch,ht,vt,coul,coul,
  	style,style,taillePetite);end;

begin with copieDuDialogue,canvas do begin
OldBkMode:=SetBkMode(handle,transparent);
SetFontTailleEtType(TailleNormale,gras);
{rectangle autour du EditActif}
for i:=1 to NbLignes do with cEdit[i] do begin
	if (i=numLine)and not etiquetteEnCours then pen.color:=clMaroon else pen.color:=clBtnFace;
	rectangle(left-1,top-1,left+width+1,top+height+1);
  end;
{peinture de la zone du commentaire}
if commentaire>0 then begin
  pen.color:=clgray;
  brush.color:=clgray;
  brush.style:=bsSolid;
	rectangle(interPt,interPt,lFen-2*InterPt,hCommentaire-2*InterPt);
  pen.color:=clwhite;
  moveTo(interPt,hCommentaire-2*interPt);
  lineTo(lFen-2*InterPt,hCommentaire-2*interPt);
  lineTo(lFen-2*InterPt,interPt);
  pen.color:=clblack;
  lineTo(interPt,interPt);
  lineTo(interPt,hCommentaire-2*interPt);
	pen.color:=clBtnFace;
	brush.color:=clBtnFace;
	EncombrementExpG(PartieDuCommentaire,AudessusG,AudessousG,LongG,OkSyntax);
  rectangle(xCommentaire,InterPt+2,xCommentaire+LongG,hCommentaire-3*InterPt);
  brush.style:=bsClear;
  vy:=-AuDessusG+1;hx:=1;
  ExpFormGN(PartieDuCommentaire,(xCommentaire+hx)/larg,(InterPt+vy)/haut,noirFR);
	end;
{peinture de la zone des comboBox}
if hcombo>0 then begin
  {ligne de séparation entre les comboBox et les invites}
  yligne:=hCommentaire+hCombo;
  moveTo(1,yligne-1);pen.color:=clWhite;lineTo(lFen,yligne-1);
  moveTo(1,yligne+1);pen.color:=clBlack;lineTo(lFen,yligne+1);
	{invite du comboBox de la ligne 0}
  if dlgAvec<>dlg_AvecRien then with LDlg[0] do	if invite>0 then begin
    ExpFormGN(texteInv[0],xcomboRep/larg,(hcommentaire+InterPt+DS)/haut,bleuCR);
		end;
	{invite du comboBox de la dernière ligne}
	if comboULaMontrer then with LDlg[NbLignes+1] do	if invite>0 then begin
		if ComboBoxSurDeuxLignes then	begin
				xComboUL:=lFen-InterGd-lComboUL;yLigne:=hMinCombo+InterPt;
			end else begin xComboUL:=InterGd;yligne:=0;end;
    expformGN(texteInv[NbLignes+1],xcomboUL/larg,(hcommentaire+InterPt+DS+yligne)/haut,bleuCR);
    end;
  end;
{rectangle d'encadrement des invites}
moveTo(InterGd+lsaisie,ysaisie);
pen.color:=clblack;
lineTo(InterGd,ysaisie);
lineTo(InterGd,ysaisie+hSaisie);
pen.color:=clwhite;
lineTo(InterGd+lsaisie,ySaisie+hsaisie);
lineTo(InterGd+lsaisie,ysaisie);
{écriture des invites}
for i:=1 to NbLignes do begin
  if (i=numLine)and not etiquetteEnCours then colExp:=rougeCR else colExp:=bleuCR;
  expformGN(texteInv[i],(xFenInv+1)/larg,(yFenInv[i]+1)/haut,colExp);
  end;
if etiquetteActive then begin
	with EditEtiquette do begin
		if etiquetteEnCours then pen.color:=clMaroon else pen.color:=clBtnFace;
		rectangle(left-1,top-1,left+width+1,top+height+1);end;
	if etiquetteEnCours then colExp:=rougeCR else colExp:=bleuCR;
	expformGN(texteEtiquette,(xFenInv+1)/larg,(yEtiquette+DS+1)/haut,colExp);
	end;
if curseurActif then begin
	expformGN(textePasCurseur,(EditPasCurseur.left-(length(textePasCurseur)+1)*larg)/larg,
		(yLigneCurseur+DS+1)/haut,bleuCR);
	expformGN(texteLongueurCurseur,(EditLongueurCurseur.left-(length(texteLongueurCurseur)+1)*larg)/larg,
		(yLigneCurseur+DS+1)/haut,bleuCR);end;
{ligne de séparation entre les invites et les boutons}
yLigne:=ysaisie+hsaisie+interGd;
moveTo(1,yligne-1);pen.color:=clWhite;lineTo(lFen,yligne-1);
moveTo(1,yligne+1);pen.color:=clBlack;lineTo(lFen,yligne+1);
{ligne de séparation entre les boutons et la barre outils}
if copieduDialogue.AvecBarreOutilsExpression and ExpressionAttendue then begin
	yLigne:=ysaisie+hsaisie+3*interGd+hBnBas;
  moveTo(1,yligne-1);pen.color:=clWhite;lineTo(lFen,yligne-1);
  moveTo(1,yligne+1);pen.color:=clBlack;lineTo(lFen,yligne+1);
{dessin des boutons outils}
	pen.color:=clBlue;
	brush.style:=bsSolid;
	brush.color:=clwhite;
  SetFontTailleEtType(TaillePetite,Normal);
	vy:=haut div 2+2;
	for i:=1 to NbBnOutil do begin
		rectangle(xgBnOutil[i],yhBnOutil,xdBnOutil[i],ybBnOutil);
		EncombrementExpG('\'+Formule[i]+'\',AudessusG,AudessousG,LongG,OkSyntax);
		hx:=(lBnOutil-longG) div 2-1;
		ExpFormNP('\'+Formule[i]+'\',(xgBnOutil[i]+hx)/larg,(yhBnOutil+vy)/haut,bleuFR);
		end;
	brush.style:=bsclear;
	end;
{remise en état du handle (nécessaire?)}
SetFontTailleEtType(TailleNormale,Normal);
SetBkMode(handle,OldBkMode);
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.Entree(Sender: TObject);
var Afermer:boolean;
begin Afermer:=false;executeDialogue(Afermer);
if Afermer then begin annulationDemandee:=false;prepareFermeture;end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.changeFocusLigne;
begin cEdit[numLine].setFocus;cEdit[OldNumLine].font.color:=clNavy;
cEdit[numLine].font.color:=clMaroon;
boutonExpression.visible:=copieDuDialogue.Ldlg[numLine].exprPermise;
TableDesFigures[numeroFigureClienteDialogue]^.LeDialogue^.numLigne:=numLine;
if fenetreRappelPourOuverte then
  actualiseRappelsPour(copieduDialogue.Ldlg[numLine].typeRep);
peintBoiteDeDialogue(self);end;
{-----------------------------------------------------------------}
procedure TFenDialog.EditKeyDown(Sender: TObject; var Key: Word;
	Shift: TShiftState);
var  numControle:byte;Afermer:boolean;
begin with copieDuDialogue do begin Afermer:=false;
numControle:=(sender as Tcomponent).tag;
oldNumLine:=numLine;
case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;exit;end;
  vk_down:if sender is Tedit then if numLine<NbLignes then inc(numLine)
    else numLine:=1;
  vk_up:if sender is Tedit then if numLine>1 then dec(numLine)
    else numLine:=NbLignes;
  vk_F1:boutonAideClick(nil);
	vk_return:case numControle of
		1..10:executeDialogue(Afermer);{edit ou boutonOk}
		end;
	end;
if not Afermer and(numLine<>oldNumLine) then changeFocusLigne;
end;if Afermer then begin annulationDemandee:=false;prepareFermeture;end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.BoutonAideClick(Sender: TObject);
var texteAide:Pchar;aideDefaut:string;
begin with copieDuDialogue do begin
if boitePerso then begin
  if texteDeLaidePerso<>nil then texteAide:=texteDeLaidePerso
  else begin aideDefaut:=phraseDeNumero(phrAideDefaut)+#0;
    texteAide:=@aideDefaut[1];end;
  if GPalerte(texteAide,phraseDeNumero(phrTitAidePourPrototype),
  	phraseDeNumero(motGoStyleFermer)+','+phraseDeNumero(phrBtnAideGenerale))=2
		then AppelAideGP32(handle,HELP_CONTEXT,cm_prototype);
end else
AppelAideGP32(handle,HELP_CONTEXT,copieDuDialogue.numAide);end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.EditEnter(Sender: TObject);
begin if etiquetteEnCours then begin etiquetteEnCours:=false;
	EditEtiquette.font.color:=clNavy;cEdit[numLine].font.color:=clMaroon;
	boutonExpression.visible:=copieDuDialogue.Ldlg[numLine].exprPermise;
	peintBoiteDeDialogue(self);end;
with sender as Tedit do if tag<>numLine then begin OldNumLine:=numLine;
	numLine:=tag;cEdit[OldNumLine].font.color:=clNavy;
  cEdit[numLine].font.color:=clMaroon;
  TableDesFigures[numeroFigureClienteDialogue]^.LeDialogue^.numLigne:=numLine;
	boutonExpression.visible:=copieDuDialogue.Ldlg[numLine].exprPermise;
	if tableDesVariablesPartagees^.boiteSecondaireOuverte then
	actualiseRappelsPour(copieduDialogue.Ldlg[numLine].typeRep);
	peintBoiteDeDialogue(self);end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.FormMouseDown(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
var i:byte;
begin
if copieduDialogue.AvecBarreOutilsExpression and ExpressionAttendue then begin
	if (Y<yhBnOutil) or (Y>ybBnOutil) then exit;
	for i:=1 to NbBnOutil do if (X>xgBnOutil[i])and(X<xdBnOutil[i])
	and(etiquetteEnCours or copieDuDialogue.LDlg[numLine].exprPermise) then
		insereMot(Formule[i]);
	end;
end;
{-----------------------------------------------------------------}
procedure TFenDialog.WMSaisie(var Message: TMessage);
var i:byte;
	entreeListeEspace,entreeSimple,autreQuePointSelectionne,ligneComplete:boolean;
begin with tableDesFigures[numeroFigureClienteDialogue]^ do begin
entreeListeEspace:=(copieduDialogue.Ldlg[numLine].longRep=80)and not
(copieduDialogue.Ldlg[numLine].typeRep in [sel_point,sel_expression,sel_tout]);
entreeSimple:=(copieduDialogue.Ldlg[numLine].longRep=4)
	or(copieduDialogue.Ldlg[numLine].longRep=9);
autreQuePointSelectionne:=false;
if message.lparam<>id_saisieOkSansFermer then begin fermeFenetreRappelPour;
  montrePageHTMLSelonFig(numeroFigureClienteDialogue);show;end;
if (message.lparam=id_saisieAnnuler)or(ensembleSelectionne=[]) then exit;
texteQuelconque:='';
for i:=1 to NbOC do if i in ensembleSelectionne then begin
  if OC[i].genre<>ge_point then autreQuePointSelectionne:=true;
  if entreeListeEspace and(texteQuelconque<>'') then
  	texteQuelconque:=texteQuelconque+' ';
  if entreeListeEspace then texteQuelconque:=texteQuelconque+nomOCAvecVecEtCrochets(i)
	else texteQuelconque:=texteQuelconque+nomOCAvecVec(i);
  end;
if entreeListeEspace and(cEdit[numLine].text<>'')
	and(cEdit[numLine].text[length(cEdit[numLine].text)]<>' ')then
  texteQuelconque:=' '+texteQuelconque;
ligneComplete:=entreeSimple
	or((copieduDialogue.Ldlg[numLine].longRep=8)and autreQuePointSelectionne);
if ligneComplete then cEdit[numLine].text:='';
insereMot(texteQuelconque);
if (numLine<copieduDialogue.NbLignes)and ligneComplete then begin
	oldNumLine:=numLine;inc(numLine);changeFocusLigne;end;
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.BoutonRappelsClick(Sender: TObject);
begin afficheRappelPour(numeroFigureClienteDialogue,handle,
  TableDesFigures[numeroFigureClienteDialogue]^.commandeEnCours,
	copieduDialogue.Ldlg[numLine].typeRep,width);
end;
{-----------------------------------------------------------------}
procedure TFenDialog.EtiquetteEnter(Sender: TObject);
begin if etiquetteEnCours then exit;etiquetteEnCours:=true;
cEdit[numLine].font.color:=clNavy;EditEtiquette.font.color:=clMaroon;
boutonExpression.visible:=true;peintBoiteDeDialogue(self);end;
{-----------------------------------------------------------------}
procedure TFenDialog.EtiquetteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var Afermer:boolean;
begin case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;end;
	vk_F1:boutonAideClick(nil);
	vk_up:begin oldNumLine:=numLine;numLine:=copieDuDialogue.NbLignes;changeFocusLigne;end;
	vk_down:begin oldNumLine:=numLine;numLine:=1;changeFocusLigne;end;
	vk_return:begin Afermer:=false;executeDialogue(Afermer);
		if Afermer then begin annulationDemandee:=false;prepareFermeture;end;end;
	end;end;
{-----------------------------------------------------------------}
function TFenDialog.donneesSaisies:string;
var i:integer;
begin result:='';with copieDuDialogue do
for i:=1 to NbLignes do result:=result+cEdit[i].text+'|';
if comboUL.visible then result:=result+comboUL.items[comboUL.itemIndex];end;
{-----------------------------------------------------------------}
procedure TFenDialog.CurseurClick(Sender: TObject);
begin EditPasCurseur.enabled:=CaseCurseur.checked;EditLongueurCurseur.enabled:=CaseCurseur.checked;end;
{-----------------------------------------------------------------}
procedure TFenDialog.CurseurKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var Afermer:boolean;
begin case key of
	vk_escape,vk_F4:begin annulationDemandee:=true;prepareFermeture;end;
	vk_F1:boutonAideClick(nil);
	vk_return:begin Afermer:=false;executeDialogue(Afermer);
		if Afermer then begin annulationDemandee:=false;prepareFermeture;end;end;
	end;end;
{-----------------------------------------------------------------}
function TFenDialog.pasDuCurseurCorrect(var pas:real):boolean;
{pas laissé vide : 0, c'est-à-dire continu (1 pour une variable entière)}
var codeErreur:word;texte:string;
begin with TableDesFigures[numeroFigureClienteDialogue]^ do begin
pas:=0;codeErreur:=0;texte:=trim(EditPasCurseur.text);result:=true;
if (texte='')or(texte=textePasContinu) then exit;
calculValeurDonnee(TableDesFigures[numeroFigureClienteDialogue],texte,4,pas,codeErreur);
result:=(codeErreur=0)and(pas>0)
	and((commandeEnCours<>cm_VariableEntiere)or(abs(pas-round(pas))<1E-9));
if not result then begin
	InfoIcon(messagePasIncorrect,texteAfficherCurseur,mb_IconExclamation);
	EditPasCurseur.setFocus;end;
end;end;
{-----------------------------------------------------------------}
function TFenDialog.longueurDuCurseurCorrecte(var longueur:integer):boolean;
{longueur laissée vide : 0, c'est-à-dire celle par défaut}
var codeErreur:word;texte:string;x:real;longueurMax:integer;
begin with TableDesFigures[numeroFigureClienteDialogue]^ do begin
longueur:=0;codeErreur:=0;texte:=trim(EditLongueurCurseur.text);result:=true;
if texte='' then exit;
{la longueur enregistrée reste permise même si la fenêtre est devenue plus étroite}
if etiquetteModif and(OC[numObjetAmodifier].longueurCurseur>0)
	and(texte=chaine(OC[numObjetAmodifier].longueurCurseur)) then begin
	longueur:=OC[numObjetAmodifier].longueurCurseur;exit;end;
longueurMax:=longueurCurseurMax(TableDesFigures[numeroFigureClienteDialogue]);
calculValeurDonnee(TableDesFigures[numeroFigureClienteDialogue],texte,4,x,codeErreur);
result:=(codeErreur=0)and(x>=longueurCurseurMin)and(x<=longueurMax)and(abs(x-round(x))<1E-9);
if result then longueur:=round(x)
else begin InfoIcon(messageLongueurIncorrecte(longueurMax),texteAfficherCurseur,mb_IconExclamation);
	EditLongueurCurseur.setFocus;end;
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.BoutonExpressionClick(Sender: TObject);
var correct:boolean;ch:string;
begin if etiquetteEnCours then begin
	montreExpression(handle,EditEtiquette.text,left+width,top);exit;end;
miseAjourSortie;correct:=true;
prepareExpressionDialogueFigure(tableDesFigures[numeroFigureClienteDialogue],correct);
if not correct then exit;
with tableDesFigures[numeroFigureClienteDialogue]^,Ledialogue^ do ch:=expression;
montreExpression(handle,ch,left+width,top);end;
{-----------------------------------------------------------------}
procedure TFenDialog.BoutonAnnulerClick(Sender: TObject);
begin annulationDemandee:=true;prepareFermeture;end;
{-----------------------------------------------------------------}
procedure TFenDialog.prepareFermeture;
begin with tableDesVariablesPartagees^,TableDesFigures[numeroFigureClienteDialogue]^ do begin
if annulationDemandee or not (TableDesFigures[numeroFigureClienteDialogue].commandePrecedente=cm_modifierDupliquer)
  then LibereDialogueFigure(TableDesFigures[numeroFigureClienteDialogue]);
if (commandeEnCours<>cm_modifierDupliquer) or not annulationDemandee then
	CommandePrecedente:=CommandeEnCours;
if boiteSecondaireOuverte then fermeFenetreRappelPour;
demandeFermetureFenetreAnnexe(handle);
end;end;
{------------------------------------------------------------------}
procedure fermeFenetreDialogue;
begin with tableDesVariablesPartagees^ do begin
if fenExpressionOuverte then fermeFenetreExpression;
if boiteSecondaireOuverte then fermeFenetreRappelPour;
if FenetreDuDialogue=nil then exit;cacheFiche(fenetreDuDialogue);
if TableDesFigures[fenetreDuDialogue.numeroFigureClienteDialogue]<>nil then
	with TableDesFigures[fenetreDuDialogue.numeroFigureClienteDialogue]^ do begin
  if fonctionParValeursAmodifier<>0 then postMessage(fenetreCourrier,wm_first+wm_command,
  cm_fonctionDefinieParValeurs,0);
  redessine(TableDesFigures[fenetreDuDialogue.numeroFigureClienteDialogue]);
  end;
fenetreDuDialogue.free;fenetreDuDialogue:=nil;
fenetreDialogueOuverte:=false;
end;end;
{-----------------------------------------------------------------}
procedure GPAfficheDialogue(numeroFigure:word;codeMenu:word);
var i:integer;
begin if TableDesFigures[numeroFigure]=nil then exit;
with TableDesFigures[numeroFigure]^, tableDesVariablesPartagees^ do begin
{cas particulier: on remplace la boite de modifier dupliquer par la boite de dialogue idoine.}
if fenetreDialogueOuverte and fenetreDuDialogue.modifierDupliquerEnCours then
	with fenetreDuDialogue do begin
  commandeEnCours:=codeMenu;prepareFenetreDialogue;exit;end;
{tests particuliers avant ouverture qui peuvent conduire à y renoncer}
if (codeMenu=Cm_ModifierParametresPilotage)and(NlibreActif=0) then begin
	infoNumPhrIcon(MessGoFenetrPasDeLibreActif,MessGoFenetrModifParamPilotage,mb_IconExclamation);
	exit;end;
if (codeMenu=Cm_ModifierParametresPilotage)and(OC[NlibreActif].AccesInterdit) then begin
	infoIcon('Vous n''avez pas accès au paramétrage de '+nomOC(NlibreActif),
  	phraseDeNumero(MessGoFenetrModifParamPilotage),mb_IconExclamation);
	exit;end;
if codeMenu=cm_imprimer then with TableDesFigures[numeroFigure]^ do begin
  if not IlyaQuelqueChoseADessiner(TableDesFigures[numeroFigure]) then begin
	  InfoIcon(phraseRemplieSimple(MessGoFenetrFenetreAImprimerVide,NomFigure),
		  phraseDeNumero(MessGoFenetrImpressionInutile),mb_IconExclamation);
	  exit;end;
  if printer=nil then begin
    InfoIcon(phraseRemplieSimple(er_impression,NomFigure),
		  phraseDeNumero(MessGoFenetrImpressionInutile),mb_IconExclamation);
    exit;end;
  end;
{début de la procédure d'ouverture proprement dite}
if not autoriseOuvertureFenetreAnnexe(fenetreCourrier,numeroFigure) then exit;
FenetreDuDialogue:=TFenDialog.Create(nil);
fenetreDialogueOuverte:=true;
with FenetreDuDialogue do begin
modifierDupliquerEnCours:=false;
numeroFigureClienteDialogue:=numeroFigure;
commandeEnCours:=codeMenu;
codeFenetreAnnexe:=cf_gpDialog;
handleFenetreAnnexe:=handle;
prepareFenetreDialogue;
end;end;end;
{-----------------------------------------------------------------}
function GPObjetModifiable(numeroFigure:word;numOb:byte):boolean;
{portage : vrai si Modifier/Dupliquer accepte l'objet (mêmes tests que traiteDialogue : ni objet
prédéfini comme le repère Roxy, ni objet à accès interdit ou à rappel limité) et si la commande
est disponible (comme pour Ctrl+M)}
begin result:=false;if TableDesFigures[numeroFigure]=nil then exit;
with TableDesFigures[numeroFigure]^ do begin
if (fenetre=0)or modeRepetition or modeTrace or modeTraceAlaDemande or historiqueEnCours
	or not(cm_modifierDupliquer in ensembleOptions) then exit;
if (numOb<=NbOCpreDef)or(numOb>NbOC) then exit;
result:=not OC[numOb].accesInterdit and not OC[numOb].rappelLimite;
end;end;
{-----------------------------------------------------------------}
function GPModifieObjet(numeroFigure:word;numOb:byte):boolean;
{portage : ouvre la boîte de modification de l'objet, comme Modifier/Dupliquer suivi de son nom.
La boîte qui demande le nom n'est pas affichée : elle est validée aussitôt et devient la boîte de
modification, affichée une seule fois (cachée puis réaffichée trop vite, elle restait invisible).
Faux si l'objet n'est pas modifiable : rien n'est ouvert.}
begin result:=false;
if GPObjetModifiable(numeroFigure,numOb)and not tableDesVariablesPartagees^.fenetreAnnexeOuverte then
with TableDesFigures[numeroFigure]^ do begin
result:=true;
with dernierMessage do begin msg:=wm_First+Wm_Command;wparam:=cm_modifierDupliquer;end;
preparationSansAffichage:=true;
try GPAfficheDialogue(numeroFigure,cm_modifierDupliquer);
finally preparationSansAffichage:=false;end;
if fenetreDialogueOuverte and(fenetreDuDialogue.numeroFigureClienteDialogue=numeroFigure)
	and(commandeEnCours=cm_modifierDupliquer) then with fenetreDuDialogue do begin
	cEdit[numLine].text:=nomOCAvecVec(numOb);Entree(nil);
	{refus imprévu (message déjà affiché) : la boîte cachée qui demandait le nom est fermée}
	if fenetreDialogueOuverte and not fenetreDuDialogue.visible then
		with fenetreDuDialogue do begin annulationDemandee:=true;prepareFermeture;end;
	end;
end;end;
{-----------------------------------------------------------------}
function GPModifieObjetSouris(numeroFigure:word;X,Y:integer):boolean;
{portage : double-clic dans la figure (X,Y : coordonnées dans sa fenêtre). Faux s'il n'y a pas
d'objet modifiable sous le pointeur : le double-clic garde alors son effet d'origine (menu).}
var numOb:byte;
begin result:=false;if TableDesFigures[numeroFigure]=nil then exit;
if tableDesVariablesPartagees^.fenetreAnnexeOuverte then exit;
numOb:=curseurEntierSousSouris(TableDesFigures[numeroFigure],X,Y);
if numOb=0 then rechercheObjet(TableDesFigures[numeroFigure],X,Y,numOb);
if numOb=0 then exit;
result:=GPModifieObjet(numeroFigure,numOb);
end;
{-----------------------------------------------------------------}
type TModificationDifferee=class
	numeroFigure:word;numOb:byte;essais:integer;
	procedure execute(Data:PtrInt);
	end;
var modificationDifferee:TModificationDifferee=nil;

procedure TModificationDifferee.execute(Data:PtrInt);
{attend que la fenêtre annexe (boîte des rappels) soit fermée : sa fermeture est différée}
begin if tableDesVariablesPartagees^.fenetreAnnexeOuverte and(essais<50) then begin
	inc(essais);Application.QueueAsyncCall(execute,0);exit;end;
GPModifieObjet(numeroFigure,numOb);end;

procedure GPModifieObjetDiffere(numeroFigure:word;numOb:byte);
{portage : double-clic dans la boîte des rappels, qui demande d'abord sa fermeture}
begin if modificationDifferee=nil then modificationDifferee:=TModificationDifferee.Create;
modificationDifferee.numeroFigure:=numeroFigure;modificationDifferee.numOb:=numOb;
modificationDifferee.essais:=0;
Application.QueueAsyncCall(modificationDifferee.execute,0);end;
{-----------------------------------------------------------------}
procedure focusFenetreDialogue;
begin if fenetreDialogueOuverte then begin fenetreDuDialogue.show;
	fenetreDuDialogue.changeFocusLigne;end;end;
{-----------------------------------------------------------------}
function fenetreDialogueActive:boolean;
begin result:=fenetreDialogueOuverte and fenetreDuDialogue.active;end;
{-----------------------------------------------------------------}
procedure TFenDialog.FormCloseQuery(Sender: TObject;var CanClose: Boolean);
begin with tableDesVariablesPartagees^ do begin
canClose:=fermetureParFenetreMere;
if not fermetureParFenetreMere then begin annulationDemandee:=true;prepareFermeture;
	demandeFermetureFenetreAnnexe(handle);end;
end;end;
{-----------------------------------------------------------------}
procedure TFenDialog.BoutonAsterisqueMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var pt:TPoint;
begin pt.x:=x+boutonAsterisque.left;pt.y:=Y+boutonAsterisque.top;
baseProc.clientToScreen(handle,pt);setCapture(boutonAsterisque.handle);
afficheInfoObj(pt.x,pt.y,texteAsterisque);end;
{-----------------------------------------------------------------}
 procedure TFenDialog.BoutonAsterisqueMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin fermeInfoObj;releaseCapture;end;
{-----------------------------------------------------------------}
procedure TFenDialog.FormShow(Sender: TObject);
begin end;
{-----------------------------------------------------------------}
initialization
FenetreDuDialogue:=nil;fenetreDialogueOuverte:=false;
end.
