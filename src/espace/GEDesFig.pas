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
{version delphi du 13-10-2002}
unit GEDesFig;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,SysUtils,clipbrd,gcconst,Geconst,basetype,BaseProc,
	GPbasCal,Gebascal,GEensCm,GEnumero,GEtype,GEprecon,GEconstr,GEanobj,
	GEpreDes,GEcovex0,GEtronc,GEcovex2,Graphics,GPGEimpor,gectexpr, Types, WinCompat, SurfaceSVG, SurfaceDessin, SurfaceBGRA, LazUTF8, TikzCommun;

const echelleMin:real=1E-10;echelleMax:real=1E+10;
type {** types pour le dessin définitif **}
	arrayPtAretes=array[1..NbAretesMax] of Tpoint;

	PpointAdessiner=^TpointAdessiner;
		 TpointAdessiner=record
			 EGD:TgroupeDessin;
			 typ:byte;
			 Pt,Pn:Tpoint;{positions du point et du nom}
       nomD:mot;
       avecAlias:boolean;
			 end;{17 octets}

		 PsegmentAdessiner=^TsegmentAdessiner;
		 TsegmentAdessiner=record
			 EGD:TgroupeDessin;
			 typ:byte;
			 ligneEmiettee:TligneEmiettee;
			 end;{?? octets pour ligne}

		 PcadreAdessinerOuNon=^TcadreAdessinerOuNon;
		 TcadreAdessinerOuNon=record
			 EGD:TgroupeDessin;
			 typ:byte;
			 P1,P2:Tpoint;
			 cadreAdessiner:boolean;
			 cadreHorsEcran:boolean;
			 rect:Trect;
			 region:Hrgn;
			 end;{24 octets pour cadre}

		 TarrayPC=array[1..NbPCmaxPC] of TpointDeCourbe;

			TindicationChiffree=record
				texte:chaine10;
				placeMarque:Tpoint;
				directionAxe:byte;
	{1 vertical 2 horizontal 3 fortement montant 4 fortement descendant
	 5 faiblement montant 6 faiblement descendant 0 de bout:ne pas écrire}
			end;{19 octets}

	 PdroitegradueeAdessiner=^TdroiteGradueeAdessiner;
	 TdroitegradueeAdessiner=record
		 EGD:TgroupeDessin;
		 typ:byte;
		 ligneEmiettee:TligneEmiettee;
		 Pn:Tpoint;{position de x,y ou z, s'il y a lieu}
		 nomVisible:boolean;
		 nom:char;
		 {directionAxe:byte;{code de 1 à 6}
		 Ptd:array[1..50] of Tpoint;{graduations ordinaires}
		 grcache:array[1..50] of boolean;{indique si ces graduations sont cachées}
		 NbGrD:byte;{nombre de graduations ordinaires}
		 {NbChif:byte;{nombre de graduations chiffrées}
		 {placeMarque:array[1..5] of Tpoint;
		 texte:array[1..5] of chaine10;
		 chifCache:array[1..5] of boolean;}
	 end;{300 octets}

		 PaffichageAdessiner=^TaffichageAdessiner;
		 TaffichageAdessiner=record
			 EGD:TgroupeDessin;
			 typ:byte;
			 xG,yH:integer;{coordonnées écran du coin haut-gauche de l'affichage}
			 largeurAffichage,hauteurAffichage,yHautAffichage:integer;
			 texteAafficher:mot;
			 {portage : pour un curseur (typ_curseur), dont la barre est à gauche du texte ; positions
			 par rapport à xG,yH}
			 xBarre1,xBarre2,yBarre,xBouton,rayonBouton,xTexte,yTexte:integer;
			 avecBouton,boutonLibre:boolean;
			end;

		 array42integer=array[1..42] of integer;
		 blocCoordonnees=record NbPtEc:byte;Xec,Yec:array[0..200] of integer;
				debu:array[0..200] of boolean;end;

		 PBlocDessin=^TBlocDessin;
		 TblocDessin=record
			 enregistrementEnCours:boolean;
			 cadreNumerique,cadreGraphique:Trect;
       phraseHistorique:ANSIstring;
       largeurHistorique,auDessusHistorique,auDessousHistorique,
       hauteurHistorique,ligneHistorique,hautHistorique,basHistorique:integer;
       OkSyntaxHistorique:boolean;
			 EL:array[premDessinable..255] of  Pointer;{4x252=1004 octets}
       bitmapAdessiner:Tbitmap;
       surfaceAdessiner:TSurfaceDessin;{portage : image où la figure est dessinée, recopiée ensuite dans bitmapAdessiner} 
			 end;
					{14x200+4x400=5200 octets}


var deplacementAffichageEnCours:boolean;numeroAffichageAdeplacer:byte;
		{variables utilisées par GPsouris}
		dessinPartiel:boolean;
		decalageHorizontal,decalageVertical:integer;{si dessin partiel}
		{utilisés pour du simple dessin dans un DC
		par la procédure dessineFigureDapresTexte de GPcharge}
		echelleSpecialeEnCours:boolean;echelleAappliquer:real;
			{pour un changement d'échelle dans une copie ou une impression}
		largCadreImpressionCopie,hautCadreImpressionCopie:integer;


function IlyaQuelqueChoseADessiner(fig:PFigureGeospace):boolean;export;
function dansZoneDesAffichages(var obj:TobjetConstruit):boolean;{portage : affichage, ou variable avec curseur}
procedure calculeCadreTotal(fig:PfigureGeospace);
procedure calculeCadreImpressionCopie(fig:PfigureGeospace);
procedure calculeCadresEcran(fig:PfigureGeospace);
procedure redessineBrutal(fig:PfigureGeospace); export;
function CalculeAvecNouveauCadre(fig:PfigureGeospace):boolean;
procedure AppliqueNouveauCadre(fig:PfigureGeospace);
function AgranditFigure(fig:PfigureGeospace;rapport:real):boolean;
procedure repeintFigureGE(fig:PfigureGeospace;DCfourni:HDC); export;
procedure repeintFigureGEparNumero(numFig:integer;DCfourni:hDC); export;
procedure changeTaille(fig:PfigureGeospace;cadre:Trect); export;
function optionLettres(fig:PfigureGeospace):boolean;
function optionDessinRoxy(fig:PfigureGeospace):boolean;
procedure prepareDessin(fig:PfigureGeospace);export;
{procedure redessine(fig:PfigureGeospace);}
procedure prepareDessinToutesLesTraces(fig:PfigureGeospace);
procedure prepareDessinNouvellesTraces(fig:PfigureGeospace);
procedure prepareDessinEcran(fig:PfigureGeospace);
procedure redessinePartieMobile(fig:PfigureGeospace);
procedure dessineFigure(fig:PfigureGeospace);
procedure dessineFigureDansBitmapAdessiner(fig:PfigureGeospace);
procedure miseAjourFenetre(fig:PfigureGeospace);
procedure copieFigure(fig:PfigureGeospace;typeDeCopie:byte);
function hmetadessin(fig:PfigureGeospace;Ajuster:boolean):Thandle; {D2}
procedure QuitteModeTrace(fig:PfigureGeospace);
procedure DisposeBlocdessin(var P:pointer);
procedure NewBlocDessin(var P:pointer);
procedure CopieBlocDessin(source,dest:pointer);
procedure DeplaceAffichage(fig:PfigureGeospace;num:byte;nouvX,nouvY:integer);
procedure DeplaceCloison(fig:PfigureGeospace;nouvY:integer);
procedure DeplaceCadreImpressionCopie(fig:PfigureGeospace;nouvX,nouvY:integer;NumCote:byte);
procedure prepareDessinOC(fig:PfigureGeospace;num:byte);
procedure prepareTraces(fig:PfigureGeospace);
procedure prepareTracesAlaDemande(fig:PfigureGeospace);
procedure PrepareTracesCommande(fig:PfigureGeospace;numCom:byte);
procedure prepareObjetsALaisser(fig:PfigureGeospace);
procedure completeAvecDescendants(fig:PfigureGeospace;var ens:byteSet);
procedure reconstruitEtRedessineAvecDescendants(fig:PfigureGeospace;
	ens:byteSet);
procedure litCoef(fig:PfigureGeospace;ens:byteSet;var coef:array40real;var NbCoef:byte);
procedure agite(fig:PfigureGeospace;ens:byteSet;var coef:array40real;
	enDessinant:boolean);
procedure basculeTaille(fig:PfigureGeospace);   export;
procedure sablier(fenetre:Hwnd); export;
procedure finSablier(fenetre:Hwnd); export;
function LeSablierEstEnCours:boolean; export;
function raffineAffichageDesNoms(fig:PfigureGeospace):boolean;
function PbAvecAffichages(aDC:TSurfaceDessin;fig:PfigureGeospace):byte;export;
procedure appliqueOrientation(fig:PfigureGeospace;angV,angH,angF:real); export;
procedure transmetOrientation(fig:PfigureGeospace);
procedure initialisationCoefficientsPourDessin(fig:PfigureGeospace);
{à faire à l'initialisation
	ou après exécution d'une phrase concernant le repère
	ou en cas de changement de dimension de fenêtre
	ou en cas de zoom
	ou en cas de rotation du repère}
procedure enregistreVue(fig:PfigureGeospace);
procedure appliqueOrientationEtEnregistre(fig:PfigureGeospace;angV,angH,angF:real);
procedure prepareTourneFigure(fig:PfigureGeospace;xn,yn,zn,ang:real);
function tourneFigure(fig:PfigureGeospace;xn,yn,zn,ang:real):boolean;
{vecteur unitaire, coordonnées absolues, angle en radians}
function tourneFigureEtEnregistre(fig:PfigureGeospace;xn,yn,zn,ang:real):boolean;
{vecteur unitaire, coordonnées absolues, angle en radians}
procedure tourneFigureRelatif(fig:PfigureGeospace;xn,yn,zn,ang:real);
{vecteur unitaire, coordonnées relatives à Rxyz, angle en radians}
procedure metVecteurDeBout(fig:PfigureGeospace;xn,yn,zn:real);
{vecteur unitaire, coordonnées relatives à Rxyz}
procedure metVecteurDeBoutParEtapes(fig:PfigureGeospace;xn,yn,zn:real;NbFois:byte);
{vecteur unitaire, coordonnées relatives à Rxyz}
procedure metPlanDeFaceParEtapes(fig:PfigureGeospace;xn,yn,zn:real;NbFois:byte);
function glisseFigure(fig:PfigureGeospace;dx,dy:real):boolean;
function vuePrecedente(fig:PfigureGeospace):boolean;
function vueSuivante(fig:PfigureGeospace):boolean;
function GEenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;export;
{portage : dessin TikZ pour LaTeX. Dimensions, en unités du repère Rxyz, de la partie à copier, et code}
procedure GEtailleTikz(numFig:integer;var largeur,hauteur:double);
function GEcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
procedure GEmetAjourFenetre(numFig:integer);export;

var coinGaucheImpressionCopie,coinHautImpressionCopie:integer;

const typ_curseur=17;{portage : curseur d'une variable, dans la zone des affichages}

implementation
uses GEcurseur,ExportTikzEspace;
const typ_point=1;
			typ_ligne=2;
			typ_cercle=3;
			typ_courbe=4;
			typ_rectangle=5;
			typ_repere=6;
			typ_polygone=7;
			typ_arc=8;
			typ_affichage=9;
			typ_droiteGraduee=10;
			typ_cadre=11;
			typ_polyedre=12;
			typ_sphere=13;
			typ_troncDeCone=14;
 			typ_calotte=15;
      typ_maillage=16;
			ge_droiteGraduee=50;
			ge_curseur=51;{portage : curseur d'une variable ; typ_curseur est dans l'interface}

var nouveau:pointer;
		cadreEnCours:Trect;
		curseurPrecedent:Hcursor;
		sablierEnCours:boolean;
		epaisseurPoint:integer;
    passageEnGrosCaracteres:boolean;

function IlyaQuelqueChoseADessiner(fig:PFigureGeospace):boolean;
var i:byte;
begin
	with fig^,PblocDessin(blocAdessiner)^ do for i:=premDessinable to NbOC do
		if EL[i]<>nil then begin IlyaQuelqueChoseADessiner:=true;exit;end;
	IlyaQuelqueChoseADessiner:=false;
end;

{portage : affichage, ou variable avec curseur}
function dansZoneDesAffichages(var obj:TobjetConstruit):boolean;
begin result:=(obj.genre=ge_affichage)or obj.avecCurseur;end;

function IlyaUnAffichageADessiner(fig:PFigureGeospace):boolean;
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do for i:=premDessinable to NbOC do
with OC[i] do	if (genre=ge_affichage)and GD.Adessiner or avecCurseur then begin
			IlyaUnAffichageADessiner:=true;exit;end;
IlyaUnAffichageAdessiner:=false;end;

              {**********  COULEUR *********}
{procedure concernant la couleur qui tient compte du fond, à partir du byte de
 couleur de chaque objet, on associe un TcolorRef par l'intermédiaire de la
 function COUL de baseProc}
function AdapteCouleurRVB(color:integer):longInt;
begin if not GPtableDesVariablesPartagees^.fondNoirDansGeoplace then result:=color
	else case color of
		BlancCR:result:=NoirFR;
		NoirFR:result:=BlancCR;
		else result:=color;
end;end;
{-----------------------------------------------------------------}


	 {******  PROCEDURES DE TRACE  (indépendantes de la figure) }

procedure line(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
begin moveTo(DC,X1,Y1);lineTo(DC,X2,Y2);end;
{-----------------------------------------------------------------}
function longueurNom(nom:chaine10):byte;
var lr:byte;
begin lr:=length(nom);if (lr>2)and(nom[2] in ['''','"']) then dec(lr);
longueurNom:=lr;end;
{-----------------------------------------------------------------}
procedure dimNomEcran(nom:chaine10;var largeur,hauteur:integer);
var lr:byte;
begin lr:=length(nom);largeur:=larg*lr;
hauteur:=haut;
if (lr>2)and(nom[2] in ['''','"']) then dec(largeur,larg);
if ((lr=2)and not(nom[2] in ['''','"']))or(lr>2) then inc(hauteur,haut div 2);
end;
{-----------------------------------------------------------------}
procedure marqueNom(DC:TSurfaceDessin;Xnom,Ynom:integer;nom:mot;alias,enGros:boolean);
var posi,dcai:byte;{dernier caractère avant indice}
begin 
if alias then begin
	if passageEnGrosCaracteres then begin
		if enGros then GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleGeante,gras,CouleurTexte)
		else GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleGrande,gras,CouleurTexte)
	end else GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleNormale,normal,CouleurTexte);
	exit;end;
if (length(nom)>1)and(nom[2] in ['''','"']) then dcai:=2 else dcai:=1;
emessG(DC,copy(nom,1,dcai),Xnom,Ynom);if dcai<length(nom) then
		emessG(DC,copy(nom,dcai+1,length(nom)-dcai),Xnom+larg,Ynom+haut/2);end;
{-----------------------------------------------------------------}
function raffineAffichageDesNoms(fig:PfigureGeospace):boolean;
type PvarLoc=^TvarLoc;
		 TvarLoc=record rectPris:array[1..250] of Trect;
			 largeurNom,hauteurNom:integer;
			 NbRectPris:byte;
			 rectangle,intersection:Trect;
			 place:Tpoint;end;
var i:byte;varLoc:PvarLoc;
	procedure enregistre;
	begin with varLoc^do begin inc(NbRectPris);rectPris[NbRectPris]:=rectangle;end;end;

	function placeLibre:boolean;
	var j:byte;
	begin with varLoc^ do begin placeLibre:=false;
	with rectangle do begin left:=place.x;top:=place.y;
		right:=left+largeurNom;bottom:=top+hauteurNom;end;
	for j:=1 to NbRectPris do
		if intersectRect(intersection,rectangle,rectPris[j]) then exit;{<>0:D2}
	placeLibre:=true;enregistre;end;end;

begin raffineAffichageDesNoms:=false;
if not(cm_separerLettres in fig^.ensembleOptions) then exit;
new(varLoc);with fig^,PblocDessin(blocAdessiner)^,varLoc^ do begin
if not OkLettres or modeTrace or modeTracealaDemande then
	begin dispose(varLoc);exit;end;
NbRectPris:=0;
for i:=premOC to NbOC do if (EL[i]<>nil)and(OC[i].genre=ge_point) then
	with PpointAdessiner(EL[i])^ do if EGD.aNommer then begin
	raffineAffichageDesNoms:=true;figureModifiee:=true;
	dimNomEcran(nomD,largeurNom,hauteurNom);place:=Pn;
	if not placeLibre then begin {on essaie plus haut ou plus bas}
		if pn.y<Pt.y then place.y:=Pt.y+2 else place.y:=Pt.y-hauteurNom-2;
		if not placeLibre then begin {on essaie plus à droite ou à gauche}
			place.y:=Pn.y;{on remet en état sur haut/bas}
			if pn.x<pt.x then place.x:=Pt.x+2 else place.x:=Pt.x-largeurNom-3;
				if not placeLibre then begin {on prend le quatrième coin}
					if pn.y<Pt.y then place.y:=Pt.y+2 else place.y:=Pt.y-hauteurNom-2;
					Pn:=place;enregistre;continue;
				end else begin Pn:=place;continue;end;
		 end else begin Pn:=place;continue;end;
	 end;
	 end;
miseAjourFenetre(fig);
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
	 {******  PROCEDURES UTILITAIRES ******}

procedure sablier(fenetre:Hwnd);
begin if sablierEnCours or (fenetre=0) then exit;
curseurPrecedent:=setCursor(LoadCursor(0,idc_wait));
setCapture(fenetre);sablierEnCours:=true;end;
{-----------------------------------------------------------------}
procedure finSablier(fenetre:Hwnd);
var mess:Tmsg;
begin if not sablierEnCours then exit;
if curseurPrecedent<>0 then begin setCursor(curseurPrecedent);
	curseurPrecedent:=0;end else setCursor(loadCursor(0,idc_arrow));
while PeekMessage(mess,fenetre,WM_MOUSEFIRST,WM_MOUSELAST,pm_remove) do; {D2}
releaseCapture;sablierEnCours:=false;end;
{-----------------------------------------------------------------}
function LeSablierEstEnCours:boolean;
begin LeSablierEstEnCours:=sablierEnCours;end;
{-----------------------------------------------------------------}
procedure PrendCrayonPourLigne(fig:PfigureGeospace;var GD:TgroupeDessin;col:longint);
var ancienCrayon:Hpen;epaisseur,style:integer;
begin with fig^,PblocDessin(blocAdessiner)^,GD do begin epaisseur:=epaisseurCrayon;
style:=styleCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
if impressionEncours and(styleCrayon<>ps_solid) then epaisseur:=0;
ancienCrayon:=SelectObject(DC,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure PrendCrayonPointillePourLigneCachee(fig:PfigureGeospace;col:longint);
var ancienCrayon:Hpen;style,epaisseur:integer;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if echelleSpecialeEnCours then exit;
epaisseur:=1;
style:=ps_dot;
if impressionEncours then epaisseur:=0;
ancienCrayon:=SelectObject(DC,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure PrendCrayonPourPoint(fig:PfigureGeospace;epaisseur:integer;col:longint);
var ancienCrayon:Hpen;
begin with fig^ do begin
		if AvoirDeLoin then epaisseur:=2*epaisseur;
	ancienCrayon:=SelectObject(DC,createPen(ps_Solid,epaisseur,col));
	if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;
end;
{-----------------------------------------------------------------}
procedure PrendCrayon(fig:PfigureGeospace;var GD:TgroupeDessin;col:longint);
var ancienCrayon:Hpen;epaisseur,style:integer;
begin with fig^,GD do begin epaisseur:=epaisseurCrayon;
style:=styleCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
if impressionEncours and(styleCrayon=ps_dot) then epaisseur:=0;
ancienCrayon:=SelectObject(DC,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure RendCrayon(fig:PfigureGeospace);
begin with fig^ do if crayonCree then begin crayonCree:=false;
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));end;end;
{-----------------------------------------------------------------}
procedure appliqueEchelleX(var X:integer);
begin X:=roundSecurite(X*echelleAappliquer);end;
{-----------------------------------------------------------------}
procedure appliqueEchelleXY(var X,Y:integer);
begin appliqueEchelleX(X);appliqueEchelleX(Y);end;
{-----------------------------------------------------------------}
procedure appliqueEchellePt(var Pt:Tpoint);
begin appliqueEchelleXY(Pt.x,Pt.y);end;
{-----------------------------------------------------------------}
procedure appliqueEchellePC(pc:TpointDeCourbe;var X,Y:integer);
begin with pc do begin if echelleSpecialeEnCours then begin
	X:=roundSecurite(XecR*echelleAappliquer);
	Y:=roundSecurite(YecR*echelleAappliquer);end
	else begin X:=Xec;Y:=Yec;end;end;end;
{-----------------------------------------------------------------}
									{***  CREATIONS DESTRUCTIONS DES ELEMENTS A DESSINER  ***}

procedure newElementAdessiner(genre:byte;var P:pointer);
var i:byte;
begin if P=nil then case genre of
	ge_point:P:=new(PpointAdessiner);
	ge_polyedreConvexe,ge_polygoneConvexe,ge_patronPolyedre:begin P:=new(PpolyedreAdessiner);
		with PpolyedreAdessiner(P)^ do begin NbFHD:=0;
		for i:=1 to NbFacesMax do faceHachureeD[i]:=nil;end;end;
	ge_courbe,ge_cercle,ge_arc:begin P:=new(PcourbeAdessiner);
		with PcourbeAdessiner(P)^ do disqueHachureD:=nil;end;
	ge_sphere:begin P:=new(PsphereAdessiner);
		with PsphereAdessiner(P)^ do sphereHachureeD:=nil;end;
	ge_cylindre,ge_cone,ge_troncDeCone:begin P:=new(PtroncDeConeAdessiner);
		with PtroncDeconeAdessiner(P)^ do begin faceD[1]:=nil;
		faceD[2]:=nil;faceD[3]:=nil;end;end;
	ge_affichage,ge_curseur:P:=new(PaffichageAdessiner);
	ge_droiteGraduee:P:=new(PdroiteGradueeAdessiner);
	ge_calotteSpherique:begin P:=new(PcalotteAdessiner);
		with PcalotteAdessiner(P)^ do calotteHachureeD:=nil;end;
  ge_maillage:begin P:=new(PmaillageAdessiner);end;
	else P:=new(PsegmentAdessiner);
end;end;
{-----------------------------------------------------------------}
procedure disposeElementAdessiner(var P:pointer);
var i:byte;
begin if P<>nil then case PsegmentAdessiner(P)^.typ of
	typ_point:dispose(PpointAdessiner(P));
	typ_polygone:dispose(PpolyedreAdessiner(P));
	typ_polyedre:begin with PpolyedreAdessiner(P)^ do for i:=1 to NbFacesMax do
		if faceHachureeD[i]<>nil then dispose(faceHachureeD[i]);
		dispose(PpolyedreAdessiner(P));end;
	typ_courbe:begin with PcourbeAdessiner(P)^ do
		if disqueHachureD<>nil then dispose(disqueHachureD);
		dispose(PcourbeAdessiner(P));end;
	typ_sphere:begin with PsphereAdessiner(P)^ do
		if sphereHachureeD<>nil then dispose(sphereHachureeD);
		dispose(PsphereAdessiner(P));end;
	typ_calotte:begin with PcalotteAdessiner(P)^ do
		if calotteHachureeD<>nil then dispose(calotteHachureeD);
		dispose(PcalotteAdessiner(P));end;
	typ_troncDeCone:begin with PtroncDeConeAdessiner(P)^ do begin
		if faceD[1]<>nil then dispose(faceD[1]);
		if faceD[2]<>nil then dispose(faceD[2]);
		if faceD[3]<>nil then dispose(faceD[3]);end;
		dispose(PtroncDeConeAdessiner(P));end;
	typ_affichage,typ_curseur:dispose(PaffichageAdessiner(P));
	typ_droiteGraduee:dispose(PdroitegradueeAdessiner(P));
  typ_maillage:dispose(PmaillageAdessiner(P));
	else dispose(PsegmentAdessiner(P));
end;P:=nil;end;
{-----------------------------------------------------------------}
procedure NewCopieElementAdessiner(source:PsegmentAdessiner;var dest:pointer);
var i:byte;
begin if source=nil then exit;
case PsegmentAdessiner(source)^.typ of
	typ_point:begin dest:=new(PpointAdessiner);
		PpointAdessiner(dest)^:=PpointAdessiner(source)^;end;
	typ_polygone:begin dest:=new(PpolyedreAdessiner);
		PpolyedreAdessiner(dest)^:=PpolyedreAdessiner(source)^;end;
	typ_polyedre:begin dest:=new(PpolyedreAdessiner);
		PpolyedreAdessiner(dest)^:=PpolyedreAdessiner(source)^;
		with PpolyedreAdessiner(dest)^ do for i:=1 to NbFacesMax do
		if faceHachureeD[i]<>nil then begin new(faceHachureeD[i]);
			faceHachureeD[i]^:=PpolyedreAdessiner(source)^.faceHachureeD[i]^;
			end;
		end;
	typ_courbe:begin dest:=new(PcourbeAdessiner);
		PcourbeAdessiner(dest)^:=PcourbeAdessiner(source)^;
		with PcourbeAdessiner(dest)^ do if disqueHachureD<>nil then
			begin new(disqueHachureD);
			disqueHachureD^:=PcourbeAdessiner(source)^.disqueHachureD^;end;
		end;
	typ_sphere:begin dest:=new(PsphereAdessiner);
		PsphereAdessiner(dest)^:=PsphereAdessiner(source)^;
		with PsphereAdessiner(dest)^ do if sphereHachureeD<>nil then
			begin new(sphereHachureeD);
			sphereHachureeD^:=PsphereAdessiner(source)^.sphereHachureeD^;end;
		end;
	typ_calotte:begin dest:=new(PcalotteAdessiner);
		PcalotteAdessiner(dest)^:=PcalotteAdessiner(source)^;
		with PcalotteAdessiner(dest)^ do if calotteHachureeD<>nil then
			begin new(calotteHachureeD);
			calotteHachureeD^:=PcalotteAdessiner(source)^.calotteHachureeD^;end;
		end;
	typ_troncDeCone:begin dest:=new(PtroncDeConeAdessiner);
		PtroncDeConeAdessiner(dest)^:=PtroncDeConeAdessiner(source)^;
		with PtroncDeConeAdessiner(dest)^ do for i:=1 to 3 do
			if faceD[i]<>nil then begin new(faceD[i]);
			faceD[i]^:=PtroncDeConeAdessiner(source)^.faceD[i]^;end;
		end;
	typ_affichage,typ_curseur:begin dest:=new(PaffichageAdessiner);
		PaffichageAdessiner(dest)^:=PaffichageAdessiner(source)^;end;
	typ_droiteGraduee:begin dest:=new(PdroiteGradueeAdessiner);
		PdroiteGradueeAdessiner(dest)^:=PdroiteGradueeAdessiner(source)^;end;
  typ_maillage:begin dest:=new(PmaillageAdessiner);
		PmaillageAdessiner(dest)^:=PmaillageAdessiner(source)^;end;
	else begin  dest:=new(PsegmentAdessiner);
		PsegmentAdessiner(dest)^:=PsegmentAdessiner(source)^;end;;
end;end;
{-----------------------------------------------------------------}
procedure DisposeBlocdessin(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PblocDessin(P)^ do begin for i:=premDessinable to 255 do
	disposeElementAdessiner(EL[i]);
  if bitmapAdessiner<>nil then bitmapAdessiner.free;surfaceAdessiner.free;end;
  dispose(PblocDessin(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewBlocDessin(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocDessin(P);
P:=New(PblocDessin);with PblocDessin(P)^ do begin
enregistrementEnCours:=false;bitmapAdessiner:=nil;surfaceAdessiner:=nil;
for i:=premDessinable to 255 do EL[i]:=nil;
end;end;
{-----------------------------------------------------------------}
procedure CopieBlocDessin(source,dest:pointer);
var i:byte;
begin PblocDessin(dest)^:=PblocDessin(source)^;
with PblocDessin(source)^ do for i:=premDessinable to 255 do if EL[i]<>nil
	then NewCopieElementAdessiner(EL[i],PblocDessin(dest)^.EL[i]);
end;
{-----------------------------------------------------------------}
function egalePointAdessiner(P1,P2:PpointAdessiner):boolean;
begin result:=false;{egalePointAdessiner:=(P1^.Pt.x=P2^.Pt.;}

end;
{-----------------------------------------------------------------}
function egaleElementAdessiner(P1,P2:pointer):boolean;
begin result:=false;if (P1=nil)or(P2=nil)then exit;
case PsegmentAdessiner(P1)^.typ of
	typ_point:result:=egalePointAdessiner
		(PpointAdessiner(P1),PpointAdessiner(P2));
	typ_polyedre:;
	typ_courbe:;
	typ_repere:;
	typ_arc:;
	typ_affichage:;
	typ_droiteGraduee:;
end;end;
{-----------------------------------------------------------------}

		{***  GESTION DES CADRAGES  ***}

procedure calculeCadreTotal(fig:PfigureGeospace);
var g,d,b,h:longint;
begin with fig^,PblocDessin(blocAdessiner)^,cadreTotal do begin
left:=0;top:=0;right:=largCadre;bottom:=hautCadre;
cadreTotalAvecBordure:=cadreTotal;
if not figureDeGeoplace and(fenetre=fenetreInterne) then begin
	dec(right,2);dec(bottom,2);end;
if (copieEnCours or impressionEnCours)and(cadreImpressionCopieAffiche) then
	with CadreImpressionCopie do begin
	{on corrige le cadre total pour se limiter au cadre choisi}
	g:=round(XG*largCadre);b:=round(YD*hautCadre);
	d:=round(XD*largCadre);h:=round(YG*hautCadre);
	if g>0 then left:=g;if d<largCadre then right:=d;
	if h>0 then top:=h;if b<bottom then bottom:=b;
  if impressionEnCours then begin inc(left,4);inc(top,4);dec(bottom,2);dec(right,2);
  	end;{pour pas avoir la bordure}
 end;
largCadreImpressionCopie:=right-left+1;
if largCadreImpressionCopie<largCadre then inc(largCadreImpressionCopie);
hautCadreImpressionCopie:=bottom-top+1;
coinGaucheImpressioncopie:=left;coinHautImpressionCopie:=top;
end;end;
{-----------------------------------------------------------------}
procedure calculeCadreImpressionCopie(fig:PfigureGeospace);
var g,d,b,h:integer;
begin with fig^,GPtableDesVariablesPartagees^ do begin
g:=0;h:=0;d:=largCadre;b:=hautCadre;
if CadreImpressionCopieAffiche then with CadreImpressionCopie do begin
	g:=round(XG*largCadre);b:=round(YD*hautCadre);
	d:=round(XD*largCadre);h:=round(YG*hautCadre);
  inc(g,4);inc(h,4);dec(b,3);dec(d,3);{pour pas avoir la bordure}
	end;
if g<0 then g:=0;if h<0 then h:=0;if d>largCadre then d:=largCadre;
if b>hautCadre then b:=hautCadre;
coinGaucheImpressioncopie:=g;coinHautImpressionCopie:=h;
largCadreImpressionCopie:=d-g+1;hautCadreImpressionCopie:=b-h+1;
gaucheAimprimerCopier:=g;{en pixel écran}
HautAimprimerCopier:=h; {en pixel écran}
LargeurAimprimerCopier:=d-g+1; {en pixel écran}
HauteurAimprimerCopier:=b-h+1; {en pixel écran}
end;end;
{-----------------------------------------------------------------}
procedure calculeCadresEcran(fig:PfigureGeospace);
	procedure corrige(var rectang:Trect);
	begin with rectang do begin
	if echelleSpecialeEnCours then begin
		appliqueEchelleXY(left,top);appliqueEchelleXY(right,bottom);end;
	end;end;
	procedure corrigeSpecial(var rectang:Trect);
	begin with rectang do begin
	if echelleSpecialeEnCours then begin
		appliqueEchelleXY(left,top);appliqueEchelleX(right);end;
	end;end;
	procedure corrigeSpecialH(var rectang:Trect);
	begin with rectang do begin
	if echelleSpecialeEnCours then begin
		if (fig^.ycloison=0)or(top>fig^.ycloison+2) then appliqueEchelleX(top);
		appliqueEchelleX(left);appliqueEchelleXY(right,bottom);end;
	end;end;

begin with fig^ do with PblocDessin(blocAdessiner)^ do begin
calculeCadreTotal(fig);
if yCloison>0 then with cadreNumerique do begin
	left:=cadreTotal.left;top:=cadreTotal.top;
	right:=cadreTotal.right;bottom:=yCloison-2;
	if bottom>cadreTotal.bottom then bottom:=cadreTotal.bottom;
	if echelleSpecialeEnCours {and not impressionEncours} then
		corrigeSpecial(cadreNumerique) else corrige(cadreNumerique);
end;
with cadreGraphique do begin left:=cadreTotal.left;
	if Ycloison=0 then top:=cadreTotal.top
	else if ycloison>cadretotal.top then top:=Ycloison+2
	else top:=cadreTotal.top;
	right:=cadreTotal.right;bottom:=cadreTotal.bottom;
end;
if EchelleSpecialeEnCours then corrigeSpecialH(cadreGraphique) else corrige(cadreGraphique);
corrige(cadreTotal);
end;end;
{-----------------------------------------------------------------}
procedure placeChiffres(DC:TSurfaceDessin;texte:chaine10;directionAxe:byte;
												var placeTexte:Tpoint);
{à l'entrée, placeTexte doit correspondre au point sur l'axe}
var largeur,hauteur:word;
begin {dimTex:=getTextExtent(DC,@texte[1],length(texte));}
largeur:=larg*length(texte);hauteur:=haut;
with placeTexte do case directionAxe of
		1:{vertical}dec(X,largeur+2);
		2:{horizontal}begin inc(Y,2);dec(X,largeur div 2);end;
		3:{fortement montant}begin dec(X,largeur+2);dec(Y,hauteur);end;
		4:{fortement descendant}dec(X,largeur+2);
		5:{faiblement montant} inc(Y,2);
		6:{faiblement descendant}begin dec(X,largeur);inc(Y,2);end;
		end;
end;
{-----------------------------------------------------------------}
function codeDirectionAxe(XV,YV:integer):byte;
{XV,YV vecteur de même longueur que l'axe en coordonnées écran}
begin if (abs(XV)<20)and(abs(YV)<20) then codeDirectionAxe:=0
	{de bout: ne pas graduer, ni chiffrer, ni nommer}else
if XV=0 then codeDirectionAxe:=1 {vertical} else
if YV=0 then codeDirectionAxe:=2 {horizontal} else
if abs(YV)>abs(XV){forte pente} then begin
if XV*YV>0{montant} then codeDirectionAxe:=3 else codeDirectionAxe:=4;
end else {faible pente}
if XV*YV>0{montant} then codeDirectionAxe:=5 else codeDirectionAxe:=6;end;
{-----------------------------------------------------------------}
procedure ecritTexteXY(DC:TSurfaceDessin;texte:mot;X,Y:integer);
begin emessG(DC,texte,X,Y);
{textOut(DC,x,y,@texte[1],length(texte));}end;
{-----------------------------------------------------------------}
procedure ecritTexte(DC:TSurfaceDessin;texte:mot;place:Tpoint);
begin with place do ecritTexteXY(DC,texte,x,y);end;
{-----------------------------------------------------------------}
procedure CalculeEchelleAAppliquerImpression(aDC:TSurfaceDessin;fig:PFigureGeospace);
var largPagMm,largPagPix:word;{attention DC est le nom du DC de fig}
begin with fig^ do begin
	{on recherche la largeur de la feuille}
	largPagMm:=getDeviceCaps(aDC,HorzSize);largPagPix:=getDeviceCaps(aDC,HorzRes);
	if largPagMm=0 then begin echelleAAppliquer:=1;exit;end;
	EchelleSpecialeEncours:=true;
	if not copieImpressionLargeurImageDefaut then
		echelleAAppliquer:=(copieImpressionMMdefaut/coefReelsPixels)*(largPagPix/largPagMm)/3
	else echelleAAppliquer:=(copieImpressionMMdefaut/largCadre)*(largPagPix/largPagMm)/3;
end;end;
{-----------------------------------------------------------------}
function PbAvecAffichages(aDC:TSurfaceDessin;fig:PfigureGeospace):byte;
{valeurs: 0 si pas de pb, 1 si affichages trop serrés et 2 si la cloison est trop haute,}
{fonction utilisée pour l'impression ou la copie}
var i,j,NbAff:byte;
		Aff:array[1..50] of byte;
		RectI,RectJ,RectInter:TRect;
		IntersectionVide:boolean;
	procedure Rectangle(var Rect:TRect;x,y,dx:integer);
	var xx,yy:integer;
	begin
		xx:=x;yy:=y;
		AppliqueEchelleX(xx);setRect(Rect,xx,yy,xx+dx,yy+haut-1);
	end;
begin with fig^,PBlocDessin(blocADessiner)^ do begin
	PbAvecAffichages:=0;
	NbAff:=0;
	for i:=premOC to NbOC do with OC[i] do if (genre=ge_affichage) {and not HS} and GD.Adessiner then begin
		inc(NbAff);Aff[nbAff]:=i;{on stocke tous les affichages dans un tableau}
	end;
	if NbAff<=1 then exit;
	CalculeEchelleAAppliquerImpression(aDC,fig);
	for i:=1 to NbAff-1 do begin
		 with PAffichageADessiner(EL[Aff[i]])^ do begin
			 if yH>yCloison-haut then begin PbAvecAffichages:=2;EchelleSpecialeEnCours:=false;exit;end;
			 Rectangle(RectI,XG,YH,largeurAffichage);
		 end;
		 for j:=i+1 to NbAff do begin
			 with PAffichageADessiner(EL[Aff[j]])^ do begin
				 if yH>yCloison-haut then begin PbAvecAffichages:=2;EchelleSpecialeEnCours:=false;exit;end;
				 Rectangle(RectJ,XG,YH,largeurAffichage);
			 end;
			 intersectRect(RectInter,RectI,RectJ);
			 with RectInter do IntersectionVide:=(top=0) and (bottom=0) and (right=0) and (left=0);
			 if not IntersectionVide then begin
				 PbAvecAffichages:=1;EchelleSpecialeEnCours:=false;exit;
			 end;
		 end;
	end;
end;end;
{-----------------------------------------------------------------}

{**** Procédures de dessin corrigées par un éventuel changement d'échelle}
function pointDehors(X,Y:integer):boolean;
begin with cadreEnCours do
pointDehors:=(X<left)or(X>right)or(Y<top)or(Y>bottom);end;
{-----------------------------------------------------------------}
procedure lineSi(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
begin if interLigneRectangle(X1,Y1,X2,Y2,cadreEnCours)>0 then line(DC,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure lineCorrige(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
begin if echelleSpecialeEnCours then begin appliqueEchelleXY(X1,Y1);
appliqueEchelleXY(X2,Y2);end;lineSi(DC,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure lineCorrigePC(DC:TSurfaceDessin;pc1,pc2:TpointDeCourbe);
var X1,Y1,X2,Y2:integer;
begin appliqueEchellePC(pc1,X1,Y1);appliqueEchellePC(pc2,X2,Y2);
lineSi(DC,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure lineCorrigeSpecial(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
{Pour une cloison à ne pas déplacer verticalement malgré l'échelle spéciale}
begin if echelleSpecialeEnCours then begin appliqueEchelleX(X1);
appliqueEchelleX(X2);end;lineSi(DC,X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure lineCorrigeImpression(DC:TSurfaceDessin;X,Y,dX,dY:integer);
{Pour les traits de graduation : on ne fait pas l'homothétie sur le dX et dY}
begin if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
 lineSi(DC,X,Y,X+dX,Y+dY);end;
{-----------------------------------------------------------------}
procedure dessinePartiesVisiblesDeLigneEmiettee(DC:TSurfaceDessin;ligneEmiettee:PligneEmiettee);
var i:byte;
begin with ligneEmiettee^ do begin i:=1;if debutCache then inc(i);
while i<=NbBouts do begin
lineCorrige(DC,Xec[i-1],Yec[i-1],Xec[i],Yec[i]);inc(i,2);end;
end;end;
{-----------------------------------------------------------------}
procedure linePointilleAlaMain(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
var no:real;i,NbBouts:word;xbout,ybout,xx1,yy1:real;
begin appliqueEchelleXY(X1,Y1);appliqueEchelleXY(X2,Y2);
if interLigneRectangle(X1,Y1,X2,Y2,cadreEnCours)=0 then exit;
no:=hypot(X2-X1,Y2-Y1);NbBouts:=round(no/4);if NbBouts<3 then NbBouts:=3;
if NbBouts mod 2 = 0 then dec(NbBouts);
xbout:=(X2-X1)/NbBouts;ybout:=(Y2-Y1)/NbBouts;
dec(NbBouts);NbBouts:=NbBouts div 2;
for i:=1 to NbBouts do begin xx1:=X1+xbout*(2*i-1);yy1:=Y1+yBout*(2*i-1);
	line(DC,round(xx1+0.1*xbout),round(yy1+0.1*ybout),
		round(xx1+0.8*xbout),round(yy1+0.8*ybout));end;
end;
{-----------------------------------------------------------------}
procedure dessinePartiesCacheesDeLigneEmiettee(DC:TSurfaceDessin;ligneEmiettee:PligneEmiettee);
var i:byte;
begin with ligneEmiettee^ do begin i:=2;if debutCache then dec(i);
while i<=NbBouts do begin if echelleSpecialeEnCours then
	linePointilleAlaMain(DC,Xec[i-1],Yec[i-1],Xec[i],Yec[i])
	else lineCorrige(DC,Xec[i-1],Yec[i-1],Xec[i],Yec[i]);inc(i,2);end;
end;end;
{-----------------------------------------------------------------}
procedure dessineLigneEmiettee(fig:PfigureGeospace;DC:TSurfaceDessin;epaisseur:integer;
	col:longint;ligneEmiettee:PligneEmiettee);
begin with fig^,ligneEmiettee^ do begin
dessinePartiesVisiblesDeLigneEmiettee(DC,ligneEmiettee);
if partiesCacheesEnPointille then begin
	PrendCrayonPointillePourLigneCachee(fig,col);
	dessinePartiesCacheesDeLigneEmiettee(DC,ligneEmiettee);end;
end;end;
{-----------------------------------------------------------------}
procedure ecritTexteXYCorrige(DC:TSurfaceDessin;texte:mot;X,Y:integer);
begin if pointDehors(X,Y) then exit;if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
ecritTexteXY(DC,texte,X,Y);end;
{-----------------------------------------------------------------}
procedure ecritTexteCorrige(DC:TSurfaceDessin;texte:mot;place:Tpoint);
begin if echelleSpecialeEnCours then with place do appliqueEchelleXY(X,Y);
ecritTexte(DC,texte,place);end;
{-----------------------------------------------------------------}
{-----------------------------------------------------------------}
procedure rectangleCorrige(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer;Aremplir:boolean);
var rect1,rect2:Trect;
begin if echelleSpecialeEnCours then begin appliqueEchelleXY(X1,Y1);
	appliqueEchelleXY(X2,Y2);end;
lineSi(DC,X1,Y1,X2,Y1);lineSi(DC,X1,Y2,X2,Y2);
lineSi(DC,X1,Y1,X1,Y2);lineSi(DC,X2,Y1,X2,Y2);
if not Aremplir then exit;
with rect1 do begin
	if X1<X2 then begin left:=X1;right:=X2;end
		else begin left:=X2;right:=X1;end;
	if Y1<Y2 then begin top:=Y1;bottom:=Y2;end
		else begin top:=Y2;bottom:=Y1;end;
	end;
if intersectRect(rect2,rect1,cadreEnCours) then begin  {D2}
	selectObject(DC,GetStockObject(null_pen));
	with rect2 do rectangle(DC,left+1,top+1,right-1,bottom-1);
	end;
end;
{-----------------------------------------------------------------}
procedure polyedrCorrige(DC:TSurfaceDessin;P:PpolyedreAdessiner;fig:PfigureGeospace;
	epaisseur:integer;col:longint);
var i,j:byte;
begin with fig^,P^ do begin
for i:=1 to NbAr do if not areteDHS[i] then dessinePartiesVisiblesDeLigneEmiettee(DC,@areteEmiettee[i]);
for i:=1 to NbFHD do if faceHachureeD[i]<>nil then with faceHachureeD[i]^ do
	for j:=1 to NbHD do
	dessinePartiesVisiblesDeLigneEmiettee(DC,@hachureEmiettee[j]);
if partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
	then begin prendCrayonPointillePourLigneCachee(fig,col);
	for i:=1 to NbAr do if not areteDHS[i] then dessinePartiesCacheesDeLigneEmiettee(DC,@areteEmiettee[i]);
	for i:=1 to NbFHD do with faceHachureeD[i]^ do for j:=1 to NbHD do
		dessinePartiesCacheesDeLigneEmiettee(DC,@hachureEmiettee[j]);
	end;
end;end;
{-----------------------------------------------------------------}
{procedure polyLigneCorrige(DC:TSurfaceDessin;P:PpolyLigneAdessiner;fig:PfigureGeospace;
	epaisseur:integer;col:longint);
var i,j:byte;
begin with fig^,P^ do begin
for i:=1 to NbLg do if not ligneDHS[i] then
	dessinePartiesVisiblesDeLigneEmiettee(DC,@ligneDEmiettee[i]);
if partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
	then begin prendCrayonPointillePourLigneCachee(fig,col);
	for i:=1 to NbLg do if not ligneDHS[i] then
		dessinePartiesCacheesDeLigneEmiettee(DC,@ligneDEmiettee[i]);
	end;
end;end;
{-----------------------------------------------------------------}
procedure marqueNomCorrige(DC:TSurfaceDessin;X,Y:integer;nom:mot;alias,enGros:boolean);
begin if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);if pointDehors(X,Y) then exit;
marqueNom(DC,X,Y,nom,alias,enGros);end;
{-----------------------------------------------------------------}
procedure marqueNomPointImpression(DC:TSurfaceDessin;Pt,Pn:TPoint;nom:mot;alias,enGros:boolean);
{on fait le changement avec EchelleAAppliquer sur Pt, mais de la même façon sur Pn}
var xP,yP,dx,dy:integer;{coordonnées du point et du coin haut gauche du nom,
écarts entre les deux}
begin xP:=Pt.X;yP:=Pt.Y;dx:=Pn.X-xP;dy:=Pn.Y-yP;
if echelleSpecialeEnCours then appliqueEchelleXY(xP,yP);
if pointDehors(xP,yP) then exit;
marqueNom(DC,xP+dx,yP+dy,nom,alias,enGros);end;
{-----------------------------------------------------------------}
procedure marqueGraduationImpression(DC:TSurfaceDessin;Pt,Pn:TPoint;nom:chaine10);
{on fait le changement avec EchelleAAppliquer sur Pt, mais de la même façon sur Pn}
var xP,yP,dx,dy:integer;{coordonnées du point et du coin haut gauche du nom,
écarts entre les deux}
begin xP:=Pt.X;yP:=Pt.Y;dx:=Pn.X-xP;dy:=Pn.Y-yP;
if echelleSpecialeEnCours then appliqueEchelleXY(xP,yP);
if pointDehors(xP,yP) then exit;ecritTexteXY(DC,nom,xP+dx,yP+dy);end;
{-----------------------------------------------------------------}
procedure setPixelCorrige(DC:TSurfaceDessin;X,Y:integer{;color:TcolorRef});
begin if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
if pointDehors(X,Y) then exit;
 {if epaisseurPoint=1 then setPixel(DC,X,Y,color)
 else }line(DC,X,Y,X,Y);
end;
{-----------------------------------------------------------------}
procedure setPointIsoleSurCourbeCorrige(DC:TSurfaceDessin;pc:TpointDeCourbe;color:TcolorRef);
var X,Y:integer;
begin with pc do begin appliqueEchellePC(pc,X,Y);if pointDehors(X,Y) then exit;
 setPixel(DC,X,Y,color);if not cache then rectangle(DC,X-1,Y-1,X+1,Y+1)
 else line(DC,X,Y,X,Y);
 if not cache and(epaisseurPoint>2) then rectangle(DC,X-2,Y-2,X+2,Y+2);
end;end;
{-----------------------------------------------------------------}

				{***  DESSIN DES OBJETS  ***}

procedure dessineDroiteGraduee(fig:PfigureGeospace;drg:PdroiteGradueeAdessiner;
		 epaisseur:integer;col:longint);
var i:byte;
begin with fig^ do with drg^ do with EGD do begin
dessineLigneEmiettee(fig,DC,epaisseur,col,@ligneEmiettee);
if (nom in ['x','y','z'])and(nomVisible or partiesCacheesEnPointille)
	and(Pn.y>Ycloison) then
	begin setTextColor(DC,col);ecritTexteCorrige(DC,nom,Pn);end;
if not Agraduer or(NbGrD=0) then exit;
prendCrayonPourPoint(fig,epaisseurCrayon+2,col);
if filDeFer or (NbObjetsCachants=0)or partiesCacheesEnPointille then
	for i:=1 to NbGrD do with PtD[i] do  lineCorrige(DC,x,y,x,y)
else for i:=1 to NbGrD do if not grcache[i] then with PtD[i] do
	lineCorrige(DC,x,y,x,y);
end;end;
{-----------------------------------------------------------------}
procedure choixPlaceNom(fig:PfigureGeospace;numPoint:byte;P:pointer);
var largeur,hauteur:integer;yHaut:integer;OkSyntax:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PpointAdessiner(P)^,EGD
do begin yHaut:=0;
if not avecAlias then dimNomEcran(nomD,largeur,hauteur)
	else begin encombrementExpG(nomD,Yhaut,hauteur,largeur,OkSyntax);
		if AvoirDeLoin then if Achiffrer{taille géante} then begin largeur:=round(largeur*16/8);
			hauteur:=round(hauteur*30/15);Yhaut:=round(Yhaut*30/15);end
			else begin {taille grande} largeur:=round(largeur*14/8);
			hauteur:=round(hauteur*18/15);Yhaut:=round(Yhaut*18/15);end;
		end;
if nomAuDessus then begin
	if nomAgauche then begin Pn.y:=Pt.y-hauteur-2;Pn.x:=Pt.x-largeur-2;
	end else if nomAdroite then begin Pn.y:=Pt.y-hauteur-2;Pn.x:=Pt.x+2;
	end else begin Pn.y:=Pt.y-hauteur-4;Pn.x:=Pt.x-largeur div 2;end;
end else if nomAuDessous then begin
	if nomAgauche then begin Pn.y:=Pt.y+2;Pn.x:=Pt.x-largeur-2;
	end else if nomAdroite then begin Pn.y:=Pt.y+2;Pn.x:=Pt.x+2
	end else begin Pn.y:=Pt.y+4;Pn.x:=Pt.x- largeur div 2;end;
end else if nomAgauche then begin Pn.y:=Pt.y-hauteur div 2;
	Pn.x:=Pt.x-largeur-4;
end else if nomAdroite then begin Pn.y:=Pt.y-hauteur div 2;Pn.x:=Pt.x+4
end else begin
	if Pt.x>largCadre div 2 then Pn.x:=Pt.x+2 else Pn.x:=Pt.x-largeur-2;
	if Pt.y>hautCadre div 2 then Pn.y:=Pt.y+2 else Pn.y:=Pt.y-hauteur-2;
	end;
end;end;
{-----------------------------------------------------------------}
procedure dessineAffichage(fig:PfigureGeospace;num:byte;col:longInt);
var xG2:integer;{début de l'écriture de l'affichage}
		EchelleSpecialeEnCoursMemo:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PaffichageAdessiner(El[num])^ do begin
setTextColor(DC,col);rendCrayon(fig);
if yH-yHautAffichage+hauteurAffichage>Ycloison then exit;
{if avecClippingAlaMain and (yH-yHautAffichage+hauteurAffichage>Ycloison) then exit;}
xG2:=xG;if EchelleSpecialeEnCours then AppliqueEchelleX(xG2);
EchelleSpecialeEnCoursMemo:=EchelleSpecialeEnCours;
EchelleSpecialeEnCours:=false; {pour qu'il n'y ait plus de changement d'échelle}
marqueNomCorrige(DC,xG2,yH-yHautAffichage,texteAafficher,true,true);
EchelleSpecialeEnCours:=EchelleSpecialeEnCoursMemo;
end;end;
{-----------------------------------------------------------------}
procedure dessineCurseur(fig:PfigureGeospace;num:byte;col:longInt);
{portage : barre, bouton (absent si la variable n'existe pas, gris si elle est bloquée), puis nom
et valeur}
const coulBarre=$00A0A0A0;coulBouton=$00C85A1E;
var pinceau:TlogBrush;ancienPinceau:Thandle;coulB:longint;X1,Y1,X2,Y2:integer;
begin with fig^ do with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(El[num])^ do begin
if yH+hauteurAffichage>Ycloison then exit;
if optionCopieNB then coulB:=col else coulB:=coulBarre;
PrendCrayonPourPoint(fig,4,coulB);
lineCorrige(DC,xG+xBarre1,yH+yBarre,xG+xBarre2,yH+yBarre);
X1:=xG+xBouton-rayonBouton;X2:=xG+xBouton+rayonBouton;
Y1:=yH+yBarre-rayonBouton;Y2:=yH+yBarre+rayonBouton;
if echelleSpecialeEnCours then begin appliqueEchelleXY(X1,Y1);appliqueEchelleXY(X2,Y2);end;
if avecBouton and not pointDehors(X1,Y1) and not pointDehors(X2,Y2) then begin
	if boutonLibre and not optionCopieNB then coulB:=coulBouton;
	PrendCrayonPourPoint(fig,1,coulB);
	with pinceau do begin lbStyle:=bs_Solid;lbHatch:=0;lbColor:=coulB;end;
	ancienPinceau:=SelectObject(DC,createBrushIndirect(pinceau));
	ellipse(DC,X1,Y1,X2,Y2);
	deleteObject(SelectObject(DC,ancienPinceau));
	end;
setTextColor(DC,col);rendCrayon(fig);
marqueNomCorrige(DC,xG+xTexte,yH+yTexte,texteAafficher,true,true);
end;end;
{-----------------------------------------------------------------}
procedure DessinePoint(fig:PFigureGeospace;DC:TSurfaceDessin;X,Y,epaisseur:integer;col:longint);
begin PrendCrayonPourPoint(fig,epaisseur,col);
setPixelCorrige(DC,X,Y{,col});rendCrayon(fig);end;
{-----------------------------------------------------------------}
procedure dessineCourbe(fig:PfigureGeospace;num:byte;col:longInt);
var jj:word;j:byte;
begin with fig^,PblocDessin(blocAdessiner)^,PcourbeAdessiner(El[num])^ do begin
epaisseurPoint:=EGD.epaisseurCrayon+1;
if filDeFer or(NbObjetsCachants=0) then begin
	if EGD.pointsNonLies then begin
			prendCrayonPourPoint(fig,EGD.epaisseurCrayon+1,col);
			for jj:=1 to NbPt do with pcd[jj] do setPixelCorrige(DC,Xec,Yec{,col})
	end else for jj:=2 to NbPt do with pcd[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcd[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
			 if jj=NbPt then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
			 {pour le dernier}
	end;
end else begin {il faut tenir compte en plus des parties cachées}
	if EGD.pointsNonLies then begin
			prendCrayonPourPoint(fig,EGD.epaisseurCrayon+1,col);
			for jj:=1 to NbPt do with pcd[jj] do if not cache or partiesCacheesEnPointille
				then setPixelCorrige(DC,Xec,Yec{,col})
	end else for jj:=2 to NbPt do with pcd[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcd[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
			 if jj=NbPt then if not pcd[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
			 {pour le dernier}
	end;
end;
if disqueHachureD<>nil then with disqueHachureD^ do begin
	for j:=1 to NbHD do
		dessinePartiesVisiblesDeLigneEmiettee(DC,@hachureEmiettee[j]);
	if partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
		then begin prendCrayonPointillePourLigneCachee(fig,col);
			for j:=1 to NbHD do dessinePartiesCacheesDeLigneEmiettee(DC,@hachureEmiettee[j]);
		end;end;
end;end;
{-----------------------------------------------------------------}
procedure dessineMaillage(fig:PfigureGeospace;num:byte;col:longInt);
var ii,jj,nuPt:word;j:byte;precedentLiable:boolean;boucle1Seule,boucle2Seule:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PmaillageAdessiner(El[num])^ do begin
epaisseurPoint:=EGD.epaisseurCrayon+1;
if pilotesInversesD then begin boucle1Seule:=EGD.maillageLiePilote2Seul;
	boucle2Seule:=EGD.maillageLiePilote1Seul;
  end else begin boucle1Seule:=EGD.maillageLiePilote1Seul;
	boucle2Seule:=EGD.maillageLiePilote2Seul;end;
if EGD.pointsNonLies then begin prendCrayonPourPoint(fig,EGD.epaisseurCrayon+1,col);
  if filDeFer or(NbObjetsCachants=0)or partiesCacheesEnPointille then
    for jj:=1 to NbValXD*NbValYD do with NMD[jj] do setPixelCorrige(DC,Xec,Yec)
  else for jj:=1 to NbValXD*NbValYD do with NMD[jj] do
    if not cache then setPixelCorrige(DC,Xec,Yec);
	exit;end;
{à partir d'ici les points sont liés si possible}
if tousValidesD and(filDeFer or(NbObjetsCachants=0)){on relie tout} then begin
  if not boucle2Seule then for ii:=1 to NbValXD do for jj:=2 to NbValYD do
  	lineCorrigePC(DC,NMD[(ii-1)*NbValYD+jj-1],NMD[(ii-1)*NbValYD+jj]);
  if not boucle1Seule then for ii:=1 to NbValYD do for jj:=2 to NbValXD do
  	lineCorrigePC(DC,NMD[(jj-2)*NbValYD+ii],NMD[(jj-1)*NbValYD+ii]);
	exit;end;
{à partir d'ici, on fait du point par point pour prendre les décisions}

{balayage 1} if not boucle2Seule then
for ii:=1 to NbValXD do begin precedentLiable:=false;{debut de ligne}
	for jj:=1 to NbValYD do begin nuPt:=(ii-1)*NbValYD+jj;
    if not NMD[nuPt].noeudValide then begin precedentLiable:=false;continue;end;
    if NMD[nuPt].cache then begin precedentLiable:=false;
      if partiesCacheesEnPointille then setPointIsoleSurCourbeCorrige(DC,NMD[nuPt],col);
    	continue;end;
  	if precedentLiable then begin lineCorrigePC(DC,NMD[nuPt-1],NMD[nuPt]);continue;end;
    precedentLiable:=true;
    end;
	end;
{balayage 2} if not boucle1Seule then
for ii:=1 to NbValYD do begin precedentLiable:=false;{debut de ligne}
	for jj:=1 to NbValXD do begin nuPt:=(jj-1)*NbValYD+ii;
    if not NMD[nuPt].noeudValide then begin precedentLiable:=false;continue;end;
    if NMD[nuPt].cache then begin precedentLiable:=false;
      if boucle2seule and partiesCacheesEnPointille then
      	setPointIsoleSurCourbeCorrige(DC,NMD[nuPt],col);
    	continue;end;
  	if precedentLiable then lineCorrigePC(DC,NMD[nuPt-NbValYD],NMD[nuPt]);
    precedentLiable:=true;
    end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure rafraichitToutesTracesDunMaillage(fig:PfigureGeospace;num:byte;col:longInt);
var i,ii,jj,nuPt:word;toutesTracesValides,precedentLiable:boolean;
  boucle1Seule,boucle2Seule:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PtracesTournables(tracesTournables)^,
	OC[num],GD,PtracesTournablesDunMaillage(TT[num])^ do begin
if maillageTD[1]^.maillageD.pilotesInversesD then begin
	boucle1Seule:=GD.maillageLiePilote2Seul;
	boucle2Seule:=GD.maillageLiePilote1Seul;
  end else begin boucle1Seule:=GD.maillageLiePilote1Seul;
	boucle2Seule:=GD.maillageLiePilote2Seul;end;  
if pointsNonLies then begin
  if optionCopieNB or not couleurChangeante then
		prendCrayonPourPoint(fig,epaisseurCrayon,col);
	if filDeFer or(NbObjetsCachants=0)or partiesCacheesEnPointille then begin
	for i:=1 to NbTracesT do with maillageTD[i]^,maillageD do begin
    if couleurChangeante and not optionCopieNB then
      PrendCrayonPourPoint(fig,epaisseurCrayon+1,couleurTrace);
		for jj:=1 to NbValXD*NbValYD do with NMD[jj] do setPixelCorrige(DC,Xec,Yec);end;
	end else begin {ne pas marquer les points cachés}
		for i:=1 to NbTracesT do with maillageTD[i]^,maillageD do begin
      if couleurChangeante and not optionCopieNB then
      	PrendCrayonPourPoint(fig,epaisseurCrayon+1,couleurTrace);
			for jj:=1 to NbValXD*NbValYD do with NMD[jj] do
    		if not cache then setPixelCorrige(DC,Xec,Yec);end;
		end;
  exit;end;
{points liés à partir d'ici}
toutesTracesValides:=true;
for i:=1 to NbTracesT do with maillageTD[i]^,maillageD do
  if not tousValidesD then begin toutesTracesValides:=false;end;
if toutesTracesValides and(filDeFer or(NbObjetsCachants=0)){on relie tout} then begin
	for i:=1 to NbTracesT do with maillageTD[i]^,maillageD do begin
    if couleurChangeante and not optionCopieNB then
    	begin PrendCrayon(fig,GD,couleurTrace);col:=couleurTrace;end;
    if not boucle2Seule then for ii:=1 to NbValXD do for jj:=2 to NbValYD do
  		lineCorrigePC(DC,NMD[(ii-1)*NbValYD+jj],NMD[(ii-1)*NbValYD+jj-1]);
  	if not boucle1Seule then for ii:=1 to NbValYD do for jj:=2 to NbValXD do
  		lineCorrigePC(DC,NMD[(jj-2)*NbValYD+ii],NMD[(jj-1)*NbValYD+ii]);
    end;
  exit;end;
{point par point}
for i:=1 to NbTracesT do with maillageTD[i]^,maillageD do begin
  if couleurChangeante and not optionCopieNB then
    begin PrendCrayon(fig,GD,couleurTrace);col:=couleurTrace;end;
	{balayage 1}if not boucle2Seule then
	for ii:=1 to NbValXD do begin precedentLiable:=false;{debut de ligne}
		for jj:=1 to NbValYD do begin nuPt:=(ii-1)*NbValYD+jj;
    	if not NMD[nuPt].noeudValide then begin precedentLiable:=false;continue;end;
    	if NMD[nuPt].cache then begin precedentLiable:=false;
      	if partiesCacheesEnPointille then setPointIsoleSurCourbeCorrige(DC,NMD[nuPt],col);
    		continue;end;
  		if precedentLiable then begin lineCorrigePC(DC,NMD[nuPt-1],NMD[nuPt]);continue;end;
    	precedentLiable:=true;
    	end;
		end;
	{balayage 2}if not boucle1Seule then
	for ii:=1 to NbValYD do begin precedentLiable:=false;{debut de ligne}
		for jj:=2 to NbValXD do begin nuPt:=(jj-1)*NbValYD+ii;
      if not NMD[nuPt].noeudValide then begin
    		precedentLiable:=false;continue;end;
    	if NMD[nuPt].cache then begin precedentLiable:=false;
        if boucle2seule and partiesCacheesEnPointille then
        	setPointIsoleSurCourbeCorrige(DC,NMD[nuPt],col);
      	continue;end;
  		if precedentLiable then lineCorrigePC(DC,NMD[nuPt-NbValYD],NMD[nuPt]);
    	precedentLiable:=true;
    	end;
		end;
  end;
end;end;
{-----------------------------------------------------------------}
procedure dessineSphere(fig:PfigureGeospace;num:byte;col:longInt);
var jj:word;
begin with fig^,PblocDessin(blocAdessiner)^,PsphereAdessiner(El[num])^ do begin
epaisseurPoint:=EGD.epaisseurCrayon+1;
if filDeFer or(NbObjetsCachants=0) then begin
	for jj:=2 to NbPtS do with pcdS[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdS[jj-1],pcdS[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcdS[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcdS[jj-1],col);
			 if jj=NbPtS then setPointIsoleSurCourbeCorrige(DC,pcdS[jj],col);
			 {pour le dernier}
	end;
end else begin {il faut tenir compte en plus des parties cachées}
	for jj:=2 to NbPtS do with pcdS[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdS[jj-1],pcdS[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcdS[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdS[jj-1],col);
			 if jj=NbPtS then if not pcdS[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdS[jj],col);
			 {pour le dernier}
	end;
end;
if not filDeFer and(sphereHachureeD<>nil) then with sphereHachureeD^ do begin
	 for jj:=2 to NbPtD do with pcd[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcd[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
			 if jj=NbPtD then if not pcd[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
			 {pour le dernier}
	end;

	end;
end;end;
{-----------------------------------------------------------------}
procedure dessineCalotte(fig:PfigureGeospace;num:byte;col:longInt);
var jj:word;
begin with fig^,PblocDessin(blocAdessiner)^,PcalotteAdessiner(El[num])^ do begin
epaisseurPoint:=EGD.epaisseurCrayon+1;
if filDeFer or(NbObjetsCachants=0) then begin
	for jj:=2 to NbPtDS do with pcdDS[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdDS[jj-1],pcdDS[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcdDS[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcdDS[jj-1],col);
			 if jj=NbPtDS then setPointIsoleSurCourbeCorrige(DC,pcdDS[jj],col);
			 {pour le dernier}
	end;
	for jj:=2 to NbPtDC do with pcdDC[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdDC[jj-1],pcdDC[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcdDC[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcdDC[jj-1],col);
			 if jj=NbPtDC then setPointIsoleSurCourbeCorrige(DC,pcdDC[jj],col);
			 {pour le dernier}
	end;
end else begin {il faut tenir compte en plus des parties cachées}
	for jj:=2 to NbPtDS do with pcdDS[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdDS[jj-1],pcdDS[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcdDS[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdDS[jj-1],col);
			 if jj=NbPtDS then if not pcdDS[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdDS[jj],col);
			 {pour le dernier}
	end;
	for jj:=2 to NbPtDC do with pcdDC[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcdDC[jj-1],pcdDS[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcdDC[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdDC[jj-1],col);
			 if jj=NbPtDC then if not pcdDC[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcdDC[jj],col);
			 {pour le dernier}
	end;
end;
if not filDeFer and(calotteHachureeD<>nil) then with calotteHachureeD^ do begin
	 for jj:=2 to NbPtD do with pcd[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcd[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
			 if jj=NbPtD then if not pcd[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
			 {pour le dernier}
	end;
	if not casSphereD then begin end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure dessineTroncDecone(fig:PfigureGeospace;num:byte;col:longInt);
var jj:word;i,j:byte;
begin with fig^,PblocDessin(blocAdessiner)^,PtroncDeConeAdessiner(El[num])^ do begin
epaisseurPoint:=EGD.epaisseurCrayon+1;
if filDeFer or(NbObjetsCachants=0) then begin
	{face 1}
	for jj:=2 to NbPt1 do with pcd1[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd1[jj-1],pcd1[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcd1[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcd1[jj-1],col);
			 if jj=NbPt1 then setPointIsoleSurCourbeCorrige(DC,pcd1[jj],col);
			 {pour le dernier}
	end;
	{face 2}
	for jj:=2 to NbPt2 do with pcd2[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd2[jj-1],pcd2[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcd2[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DC,pcd2[jj-1],col);
			 if jj=NbPt2 then setPointIsoleSurCourbeCorrige(DC,pcd2[jj],col);
			 {pour le dernier}
	end;
end else begin {il faut tenir compte en plus des parties cachées}
	{face 1}
	for jj:=2 to NbPt1 do with pcd1[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd1[jj-1],pcd1[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcd1[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd1[jj-1],col);
			 if jj=NbPt1 then if not pcd1[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd1[jj],col);
			 {pour le dernier}
	end;
	{face 2}
	for jj:=2 to NbPt2 do with pcd2[jj] do {points liés}
		 if not debut then lineCorrigePC(DC,pcd2[jj-1],pcd2[jj])
		 else begin {le point n'est pas lié au précédent}
			 with pcd2[jj-1] do if debut then {le précédent non plus}
				 if not cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd2[jj-1],col);
			 if jj=NbPt2 then if not pcd2[jj].cache or partiesCacheesEnPointille
				then setPointIsoleSurCourbeCorrige(DC,pcd2[jj],col);
			 {pour le dernier}
	end;
end;
{dessin des génératrices de contour et des hachures}
for j:=1 to 2 do if not GHS[j] then dessinePartiesVisiblesDeLigneEmiettee
	(DC,@bordEmiette[j]);
for i:=1 to 3 do if faceD[i]<>nil then with faceD[i]^ do
	for j:=1 to NbHD do dessinePartiesVisiblesDeLigneEmiettee(DC,@hachureEmiettee[j]);
if partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
	then begin prendCrayonPointillePourLigneCachee(fig,col);
	for j:=1 to 2 do if not GHS[j] then dessinePartiesCacheesDeLigneEmiettee(DC,@bordEmiette[j]);
	for i:=1 to 3 do if faceD[i]<>nil then with faceD[i]^ do
		for j:=1 to NbHD do dessinePartiesCacheesDeLigneEmiettee(DC,@hachureEmiettee[j]);
	end;
end;end;
{-----------------------------------------------------------------}
procedure DessineObjet(fig:PfigureGeospace;num:byte);
var coulD:longInt;coulLoc:integer;epaisseur:integer;
begin with fig^,PblocDessin(blocAdessiner)^,PsegmentAdessiner(El[num])^
	do if DC<>nil then begin setBkMode(DC,transparent);
coulLoc:=EGD.couleurRVB;if optionCopieNB then coulLoc:=noirFR;
if GPtableDesVariablesPartagees^.fondNoirDansGeoplace and(coulLoc=noirFR) then coulLoc:=blancCR;
setTexteCoul(DC,coulLoc);
if optionCopieNB then coulD:=AdapteCouleurRVB(noirFR)
	else coulD:=AdapteCouleurRVB(EGD.couleurRVB);
if typ in [typ_affichage,typ_curseur] then cadreEnCours:=cadreNumerique
	else cadreEnCours:=cadreGraphique;
prendCrayonPourLigne(fig,EGD,coulD);
epaisseur:=EGD.epaisseurCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
{if EGD.Aremplir then prendPinceau(fig,EGD,coulD) else rendPinceau(fig);}
passageEnGrosCaracteres:=
	AvoirDeLoin and(typ in [typ_point,typ_repere,typ_droiteGraduee,typ_affichage,typ_curseur]);
passageEnGrosCaracteres:=
	AvoirDeLoin and(typ in [typ_point,typ_repere,typ_droiteGraduee,typ_affichage,typ_curseur]);
if passageEnGrosCaracteres then
	if (typ in [typ_affichage,typ_curseur])or((typ=typ_point)and PpointAdessiner(EL[num])^.avecAlias and EGD.Achiffrer) then
		SetFontTailleEtType(TailleGeante,gras)
		else SetFontTailleEtType(TailleGrande,gras);
case typ of
	typ_point:with PpointAdessiner(EL[num])^ do begin
		if EGD.Amarquer then DessinePoint(fig,DC,Pt.x,Pt.y,EGD.epaisseurMarque,coulD);
		if EGD.Anommer and OkLettres then begin  rendCrayon(fig);
    	setTextColor(DC,coulD);{D2}{j'ai des doutes sur l'opportunité de cette instruction}
      if impressionEncours or copieEnCours then
				MarqueNomPointImpression(DC,Pt,Pn,nomD,avecAlias,EGD.Achiffrer)
				else marqueNomCorrige(DC,Pn.x{left},Pn.y{top},nomD,avecAlias,EGD.Achiffrer);
		end;end;
	typ_ligne:with PsegmentAdessiner(EL[num])^ do
		dessineLigneEmiettee(fig,DC,epaisseur,coulD,@ligneEmiettee);
	typ_courbe:dessineCourbe(fig,num,coulD);
  typ_maillage:dessineMaillage(fig,num,coulD);
	typ_sphere:dessineSphere(fig,num,coulD);
	typ_calotte:dessineCalotte(fig,num,coulD);
	typ_troncDeCone:dessineTroncDeCone(fig,num,coulD);
	typ_polyedre,typ_polygone:with PpolyedreAdessiner(EL[num])^,OC[num] do
		polyedrCorrige(DC,PpolyedreAdessiner(EL[num]),fig,epaisseur,coulD);
	typ_affichage:dessineAffichage(fig,num,coulD);
	typ_curseur:dessineCurseur(fig,num,coulD);
	typ_droiteGraduee:dessineDroiteGraduee
		(fig,PdroiteGradueeAdessiner(EL[num]),epaisseur,coulD);
	end;{case typ of}
if passageEnGrosCaracteres then SetFontTailleEtType(TailleNormale,normal);
rendCrayon(fig);
end;end;
{-----------------------------------------------------------------}
procedure rafraichitToutesTracesDunePolyLigne(fig:PfigureGeospace;num:byte;col:longint);
var i,j:word;
begin with fig^,PblocDessin(blocAdessiner)^,PtracesTournables(tracesTournables)^,
	OC[num],GD,PtracesTournablesDunePolyLigne(TT[num])^ do begin
	if optionCopieNB or not couleurChangeante then prendCrayon(fig,GD,col);
	{parties cachées}
if partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
	then begin
  if optionCopieNB or not couleurChangeante then
  	prendCrayonPointillePourLigneCachee(fig,col);
	for j:=1 to NbTracesT do with polyligneTD[j]^,polyligneD do begin
    if couleurChangeante and not optionCopieNB then
      	prendCrayonPointillePourLigneCachee(fig,couleurTrace);
		for i:=1 to NbLg do if not ligneDHS[i] then
			dessinePartiesCacheesDeLigneEmiettee(DC,@ligneDEmiettee[i]);
    end;
	end;
{parties visibles}
if optionCopieNB or not couleurChangeante then prendCrayon(fig,GD,col);
for j:=1 to NbTracesT do with polyligneTD[j]^,polyligneD do begin
  if couleurChangeante and not optionCopieNB then prendCrayon(fig,GD,couleurTrace);
	for i:=1 to NbLg do if not ligneDHS[i] then
		dessinePartiesVisiblesDeLigneEmiettee(DC,@ligneDEmiettee[i]);
  end;
end;end;
{-----------------------------------------------------------------}
procedure rafraichitToutesTracesDuneCourbe(fig:PfigureGeospace;num:byte;col:longInt);
var i,jj:word;
begin with fig^,PblocDessin(blocAdessiner)^,PtracesTournables(tracesTournables)^,
	OC[num],GD,PtracesTournablesDuneCourbe(TT[num])^ do begin 
if pointsNonLies then begin
  if optionCopieNB or not couleurChangeante then
		prendCrayonPourPoint(fig,epaisseurCrayon+1,col);
  if filDeFer or(NbObjetsCachants=0)or partiesCacheesEnPointille then begin 
    for i:=1 to NbTracesT do with courbeTD[i]^,courbeD do begin  
      if couleurChangeante and not optionCopieNB then
        PrendCrayonPourPoint(fig,epaisseurCrayon+1,couleurTrace);
      for jj:=1 to NbPt do with pcd[jj] do setPixelCorrige(DC,Xec,Yec);end;
	end else begin {ne pas marquer les points cachés}
		for i:=1 to NbTracesT do with courbeTD[i]^,courbeD do begin
      if couleurChangeante and not optionCopieNB then
      	PrendCrayonPourPoint(fig,epaisseurCrayon+1,couleurTrace);
			for jj:=1 to NbPt do with pcd[jj] do if not cache then setPixelCorrige(DC,Xec,Yec);end;
	end;
end else begin {points liés}
	if filDeFer or(NbObjetsCachants=0) then begin
		for i:=1 to NbTracesT do with courbeTD[i]^,courbeD do begin
      if couleurChangeante and not optionCopieNB then
      	begin PrendCrayon(fig,GD,couleurTrace);col:=couleurTrace;end;
			for jj:=2 to NbPt do with pcd[jj] do {points liés}
				if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
				else begin {le point n'est pas lié au précédent}
					if pcd[jj-1].debut then {le précédent non plus}
						setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
					if jj=NbPt then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
					{pour le dernier}
				end;
      end;{for i:=}
	end else begin {il faut tenir compte en plus des parties cachées}
		for i:=1 to NbTracesT do with courbeTD[i]^,courbeD do begin
      if couleurChangeante and not optionCopieNB then
      	begin PrendCrayon(fig,GD,couleurTrace);col:=couleurTrace;end;
			for jj:=2 to NbPt do with pcd[jj] do {points liés}
				if not debut then lineCorrigePC(DC,pcd[jj-1],pcd[jj])
				else begin {le point n'est pas lié au précédent}
					with pcd[jj-1] do if debut then {le précédent non plus}
						if not cache or partiesCacheesEnPointille
						then setPointIsoleSurCourbeCorrige(DC,pcd[jj-1],col);
						if jj=NbPt then if not pcd[jj].cache or partiesCacheesEnPointille
					then setPointIsoleSurCourbeCorrige(DC,pcd[jj],col);
				{pour le dernier}
				end;
      end;{for i:=}
	end;
end;{points liés}
end;end;
{-----------------------------------------------------------------}
procedure rafraichitTraces(fig:PfigureGeospace);
var i:integer;j:byte;coulD:longInt;
begin with fig^,PtracesTournables(tracesTournables)^,PblocDessin(blocAdessiner)^ do
for j:=premOC to NbOC do if TT[j]<>nil then with OC[j],GD do begin
	if optionCopieNB then coulD:=AdapteCouleurRVB(noirFR)
  	else coulD:=AdapteCouleurRVB(PtracesTournablesDunObjet(TT[j])^.premiereCouleur);
	cadreEnCours:=cadreGraphique;
	if optionCopieNB or not PtracesTournablesDunObjet(TT[j])^.couleurChangeante then
   prendCrayon(fig,GD,coulD);
	case genre of
		ge_point:with PtracesTournablesDunPoint(TT[j])^ do begin
      if optionCopieNB or not PtracesTournablesDunObjet(TT[j])^.couleurChangeante then
			  PrendCrayonPourPoint(fig,epaisseurMarque,coulD);
			if vuePlanIsole then begin 	for i:=1 to NbTracesT do with trace[i] do
					if dansPlanIsole then begin
            if couleurChangeante and not optionCopieNB then
              PrendCrayonPourPoint(fig,epaisseurMarque,couleurTrace);
          	lineCorrige(DC,Xec,Yec,Xec,Yec);end;
			end else
			if filDeFer or(NbObjetsCachants=0)or partiesCacheesEnPointille then
				begin for i:=1 to NbTracesT do with trace[i] do begin
          if couleurChangeante and not optionCopieNB then
              PrendCrayonPourPoint(fig,epaisseurMarque,couleurTrace);
        	lineCorrige(DC,Xec,Yec,Xec,Yec);end;
				;
			end else{dessiner seulement les points non cachés}
				 for i:=1 to NbTracesT do with trace[i] do
					if not cache then begin
            if couleurChangeante and not optionCopieNB then
              PrendCrayonPourPoint(fig,epaisseurMarque,couleurTrace);
          	lineCorrige(DC,Xec,Yec,Xec,Yec);end;
			rendCrayon(fig);end;
		ge_droite,ge_demiDroite,ge_segment:
			with PtracesTournablesDuneLigne(TT[j])^ do begin
				for i:=1 to NbTracesT do with trace[i] do
					if not vuePlanIsole or dansPlanIsole then begin
            if couleurChangeante and not optionCopieNB then
              PrendCrayon(fig,GD,couleurTrace);
						dessinePartiesVisiblesDeLigneEmiettee(DC,@ligne);end;
				if not vuePlanIsole and partiesCacheesEnPointille and not filDeFer and(NbObjetsCachants>0)
					then begin
          if optionCopieNB or not PtracesTournablesDunObjet(TT[j])^.couleurChangeante then
          	prendCrayonPointillePourLigneCachee(fig,coulD);
					for i:=1 to NbTracesT do with trace[i] do begin
            if couleurChangeante and not optionCopieNB then
              prendCrayonPointillePourLigneCachee(fig,couleurTrace);
						dessinePartiesCacheesDeLigneEmiettee(DC,@ligne);end;
					end;
			end;
		ge_courbe,ge_cercle,ge_arc:rafraichitToutesTracesDuneCourbe(fig,j,coulD);
    ge_maillage:rafraichitToutesTracesDunMaillage(fig,j,coulD);
		ge_polygoneConvexe,ge_polyedreConvexe:
			rafraichitToutesTracesDunePolyLigne(fig,j,coulD);
	end;
end;end;
{-----------------------------------------------------------------}
procedure DessineCadreImpressionCopie(fig:PFigureGeospace);
var X1,Y1,X2,Y2:integer;
begin with fig^, CadreImpressionCopie do begin
X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
lineSi(DC,X1,Y1,X2,Y1);lineSi(DC,X1,Y2,X2,Y2);
lineSi(DC,X1,Y1,X1,Y2);lineSi(DC,X2,Y1,X2,Y2);
inc(X1,2);inc(Y1,2);dec(X2,2);dec(Y2,2);
lineSi(DC,X1,Y1,X2,Y1);lineSi(DC,X1,Y2,X2,Y2);
lineSi(DC,X1,Y1,X1,Y2);lineSi(DC,X2,Y1,X2,Y2);
end;end;
{-----------------------------------------------------------------}
procedure cadreDessinAimprimer(fig:PfigureGeospace);
var largPagEnMillimetres,largPagEnPixels,hautPagEnPixels:word;
		X,Y,W,H:word;
		EntierLong:LongInt;
		Rgn:hRgn;
{pour impression par GEOPLANW}
begin with fig^ do begin
{on recherche les dimensions de la feuille en pixels et en mm}
largPagEnMillimetres:=getDeviceCaps(DC,HorzSize);
largPagEnPixels:=getDeviceCaps(DC,HorzRes);
{hautPagEnMillimetres:=getDeviceCaps(DC,VertSize);}
hautPagEnPixels:=getDeviceCaps(DC,VertRes);
{on divise par 3 l'échelle avec laquelle va calculer le logiciel pour que windows
fasse une multiplication par 3 (le 3 est a été déterminé expérimentalement !)
 pour que les traits ne soient pas trop petits}
calculeCadreTotal(fig);
if not copieImpressionLargeurImageDefaut then begin
	echelleAAppliquer:=(copieImpressionMMdefaut/CoefReelsPixels)*(largPagEnPixels/largPagEnMillimetres)/3;
end else begin
	echelleAAppliquer:=(copieImpressionMMdefaut/largCadreImpressionCopie)*(largPagEnPixels/largPagEnMillimetres)/3;
end;
entierLong:=getWindowExt(DC);
SetWindowExt(DC,round(EchelleAAppliquer*LoWord(EntierLong)),round(EchelleAAppliquer*HiWord(EntierLong)));
W:=round(3*EchelleAAppliquer*LoWord(EntierLong));
H:=round(3*EchelleAAppliquer*HiWord(EntierLong));
SetViewportExt(DC,W,H);
SetWindowOrg(DC,round(EchelleAAppliquer*coinGaucheImpressionCopie),
		round(EchelleAAppliquer*coinHautImpressionCopie));
{  pour les marges (1/20 de la page}
X:=round(0.05*largPagEnPixels);Y:=round(0.05*HautPagEnPixels);
offSetViewPortOrg(DC,X,Y);
{on clippe au cadre principal si l'imprimante le permet}
Rgn:=createRectRgn(X,Y,W+X,H+Y);if Rgn<>0 then selectclipRgn(DC,Rgn);
deleteObject(Rgn);
end;end;
{-----------------------------------------------------------------}
{portage : zone des affichages en paragraphes, pour les situations d'Interesp (affichagesTasses),
 où l'énoncé (touche E) et l'aide (touche A) sont des affichages placés l'un sous l'autre, coupés
 à la ligne pour les écrans de l'époque. Dans Geospace, chaque affichage a une position fixe et la
 zone une hauteur fixe : un affichage caché laisse un blanc, et le texte n'occupe que la largeur
 de l'époque. Ici :
 - les affichages visibles, pris de haut en bas, sont recollés en paragraphes : un affichage qui
   ne se termine pas par « . », « : », « ? » ou « ! » continue dans le suivant (un affichage caché
   termine aussi le paragraphe ; un affichage mis en forme, avec « \ », reste une ligne seule) ;
 - chaque paragraphe est recoupé entre deux mots selon la largeur de la fenêtre (police à pas
   fixe : largeur = nombre de caractères × larg) ; un texte affiché ne dépassant pas 160 octets
   (type mot), une ligne n'en dépasse pas non plus ;
 - les curseurs des variables sont placés sous les lignes, l'un sous l'autre ;
 - les lignes se suivent à partir de la position du premier affichage, au pas de 16 pixels des
   figures (32 en « voir de loin »), et la zone prend leur hauteur (rien de visible : plus de
   zone), sans dépasser la fenêtre moins 60 pixels.
 Les lignes sont rangées dans lignesBande et dessinées par DessineFigure. Les textes, les positions
 et la hauteur lus dans la figure (CR, yCloisonRef) ne changent pas, et sont ceux qui sont
 enregistrés : seuls changent ceux de l'écran (yH des éléments à dessiner, yCloison).}
const maxLignesBande=255;
var lignesBande:array[1..maxLignesBande] of record num:byte;y:integer;texte:mot;end;
	nbLignesBande:integer=0;

procedure tasseAffichages(fig:PfigureGeospace);
const octetsMax=sizeof(mot)-1;
var liste:array[1..255] of byte;ys:array[1..255] of integer;
	n,k,j,y,y0,pas,largeurCar,maxCar,hauteur,yParagraphe,yCurs:integer;i,t,premier:byte;
	paragraphe:string;
	procedure ajouteLigne(const ligne:string);
	begin if nbLignesBande>=maxLignesBande then exit;inc(nbLignesBande);
	with lignesBande[nbLignesBande] do begin num:=premier;texte:=ligne;
		y:=y0+(nbLignesBande-1)*pas;if y<2 then y:=2;end;end;
	function tient(const ligne:string):boolean;
	begin result:=(UTF8Length(ligne)<=maxCar)and(length(ligne)<=octetsMax);end;
	procedure coupeParagraphe;
	var p,q:integer;ligne,essai,leMot,morceau:string;
	begin if paragraphe='' then exit;
	ligne:='';p:=1;
	while p<=length(paragraphe) do begin
		while (p<=length(paragraphe))and(paragraphe[p]=' ') do inc(p);
		q:=p;while (q<=length(paragraphe))and(paragraphe[q]<>' ') do inc(q);
		leMot:=copy(paragraphe,p,q-p);p:=q;
		if leMot='' then break;
		if ligne='' then essai:=leMot else essai:=ligne+' '+leMot;
		if tient(essai) then ligne:=essai
		else begin
			if ligne<>'' then ajouteLigne(ligne);
			ligne:=leMot;
			while not tient(ligne) do begin {mot plus long qu'une ligne}
				morceau:=UTF8Copy(ligne,1,maxCar);
				while length(morceau)>octetsMax do morceau:=UTF8Copy(morceau,1,UTF8Length(morceau)-1);
				ajouteLigne(morceau);delete(ligne,1,length(morceau));
				end;
			end;
		end;
	if ligne<>'' then ajouteLigne(ligne);
	paragraphe:='';
	end;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if not affichagesTasses then exit;
nbLignesBande:=0;
n:=0;
for i:=premOC to NbOC do if OC[i].genre=ge_affichage then begin
	inc(n);liste[n]:=i;ys[n]:=round(CR2(i));j:=n;
	while (j>1)and(ys[j-1]>ys[j]) do begin
		t:=liste[j];liste[j]:=liste[j-1];liste[j-1]:=t;
		y:=ys[j];ys[j]:=ys[j-1];ys[j-1]:=y;dec(j);end;
	end;
if n>0 then y0:=ys[1] else y0:=1;
if AvoirDeLoin then pas:=32 else pas:=16;
if AvoirDeLoin then SetFontTailleEtType(TailleGeante,gras) else SetFontTailleEtType(TailleNormale,normal);
largeurCar:=larg;if largeurCar<1 then largeurCar:=8;
SetFontTailleEtType(TailleNormale,normal);
paragraphe:='';premier:=0;maxCar:=10;yParagraphe:=y0;
for k:=1 to n do begin i:=liste[k];
	if (EL[i]<>nil)and OC[i].GD.Adessiner then with PaffichageAdessiner(EL[i])^ do begin
		if pos('\',texteAafficher)>0 then begin {mis en forme : ligne seule, telle quelle}
			coupeParagraphe;premier:=i;yH:=y0+nbLignesBande*pas;ajouteLigne(texteAafficher);end
		else begin
			if paragraphe='' then begin premier:=i;yParagraphe:=y0+nbLignesBande*pas;
				maxCar:=(largCadre-xG-4) div largeurCar;if maxCar<10 then maxCar:=10;end;
			yH:=yParagraphe;
			if paragraphe='' then paragraphe:=Trim(texteAafficher)
				else paragraphe:=paragraphe+' '+Trim(texteAafficher);
			if (paragraphe<>'')and(paragraphe[length(paragraphe)] in ['.',':','?','!']) then
				coupeParagraphe;
			end;
		if yH<2 then yH:=2;
		end
	else coupeParagraphe;
	end;
coupeParagraphe;
yCurs:=0;
for i:=premOC to NbOC do if OC[i].avecCurseur and(EL[i]<>nil) then with PaffichageAdessiner(EL[i])^ do begin
	if yCurs=0 then if nbLignesBande>0 then yCurs:=y0+nbLignesBande*pas+4 else yCurs:=4;
	yH:=yCurs;yCurs:=yCurs+hauteurAffichage+4;end;
if (nbLignesBande>0)or(yCurs>0) then begin
	if yCurs>0 then hauteur:=yCurs+2 else hauteur:=y0+nbLignesBande*pas+5;
	if (hautCadre>120)and(hauteur>hautCadre-60) then hauteur:=hautCadre-60;
	end
else hauteur:=0;
if hauteur<>yCloison then begin yCloison:=hauteur;calculeCadresEcran(fig);end;
end;end;
{-----------------------------------------------------------------}
{portage : mémoire de l'image de la zone des affichages. Le texte est dessiné caractère par
 caractère, avec lissage, par BGRABitmap : environ 12 ms par ligne d'affichage (davantage sous
 wine), à chaque image d'un déplacement de la figure. La zone est donc gardée après son dessin à
 l'écran et recopiée telle quelle tant que rien de ce qui la compose ne change : textes, positions,
 couleurs, tailles, fond, hauteur de la zone, surface de dessin. La clé ci-dessous décrit tout
 cela ; l'impression, la copie et les exports (autres surfaces, autres échelles) ne s'en servent
 pas.}
var memoBande:TSurfaceBGRA=nil;cleMemoBande:string='';

function cleBandeAffichages(fig:PfigureGeospace;dernier:byte):string;
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
result:=format('%p %d %d %d %d %d %d %d %d %d %p %s|',[pointer(DC),TSurfaceBGRA(DC).Bitmap.Width,
	TSurfaceBGRA(DC).Bitmap.Height,yCloison,largCadre,couleurFond,
	ord(GPtableDesVariablesPartagees^.fondNoirDansGeoplace),ord(AvoirDeLoin),larg,haut,
	pointer(bitmapDeFond),NomFichierImage]);
for i:=premOC to dernier do if (EL[i]<>nil)and dansZoneDesAffichages(OC[i]) then
	with PaffichageAdessiner(EL[i])^ do begin result:=result+format('%d %d %d %d %d %d %d:',
		[i,typ,xG,yH,yHautAffichage,hauteurAffichage,AdapteCouleurRVB(EGD.couleurRVB)])
		+texteAafficher+#0;
	if typ=typ_curseur then
		result:=result+format('%d %d %d %d:',[xBarre2,xBouton,ord(avecBouton),ord(boutonLibre)]);
	end;
end;end;

procedure DessineFigure(fig:PfigureGeospace);
var i:byte;rh,rv:integer;dernierAdessiner:byte;
	yCloisonMemo:integer;
	avecMemo:boolean;cle:string;k,memoY:integer;memoTexte:mot;
	FondNoirMemo:boolean;
	couleurFondMemo:TcolorRef;oldBkMode:integer;OldBkColor:LongInt;OldBrush:Thandle;
  theLogBrush:TlogBrush;ColTexte:integer;TypTexte,typExp:FontType;
begin with fig^,PblocDessin(blocAdessiner)^ do if DC<>nil then begin cadreEnCours:=cadreTotal;
if copieEnCours then setSaveDCautorise(false);
FondNoirMemo:=GPtableDesVariablesPartagees^.fondNoirDansGeoplace;
couleurFondMemo:=couleurFond;
if chaineCouleurFond<>'' then couleurFond:=couleurFondParTexte;
GPtableDesVariablesPartagees^.fondNoirDansGeoplace:=
	GPtableDesVariablesPartagees^.fondNoirDansGeoplace and not copieEnCours and not impressionEnCours
	and figureDeGeoplace and(chaineCouleurFond='');
if GPtableDesVariablesPartagees^.fondNoirDansGeoplace then couleurFond:=noirFR;  
{dessin du rectangle couleur du fond}
OldBkMode:=setbkMode(DC,Opaque);
OldBkColor:=SetBkColor(DC,couleurFond);
TheLogBrush.lbstyle:=bs_Solid;
TheLogBrush.lbcolor:=couleurFond;
OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
SelectObject(DC,GetStockObject(Null_Pen));
Rectangle(DC,0,0,largCadre+1,hautCadre+1);
selectObject(DC,GetStockObject(black_Pen));
setbkMode(DC,oldBkMode);
setbkColor(DC,OldBkColor);
DeleteObject(SelectObject(DC,OldBrush));
{dessin du bitMap de fond}
if (bitmapDeFond<>nil) then
  bitblt(DC,0,0,bitmapDeFond.width,bitmapDeFond.height,
  	bitmapDeFond.canvas.handle,0,0,SRCcopy);
{suite}
SetBkMode(DC,transparent);
if historiqueEnCours then dernierAdessiner:=listeHistorique[posDansListeHistorique]
	else dernierAdessiner:=NbOC;
{zone des affichages}
tasseAffichages(fig);
yCloisonMemo:=yCloison;
if not IlyaUnAffichageAdessiner(fig) then Ycloison:=0;
{portage : sans affichage visible (aide cachée par la touche A…), la zone des affichages n'est
 pas dessinée, mais les cadres de découpage avaient été calculés avec elle : le haut de la
 figure était coupé sur la hauteur de la zone (bande blanche). Cadres recalculés sans elle.}
if Ycloison<>yCloisonMemo then calculeCadresEcran(fig);
if Ycloison<>0 then begin cadreEnCours:=cadreTotal;
  {portage : mémoire de la zone (voir cleBandeAffichages)}
  avecMemo:=(DC.ClassType=TSurfaceBGRA)and(Ycloison>1)and not copieEnCours
  	and not impressionEnCours and not optionCopieNB and not EchelleSpecialeEnCours;
  if avecMemo then cle:=cleBandeAffichages(fig,dernierAdessiner);
  if avecMemo and(memoBande<>nil)and(cle=cleMemoBande) then
  	bitblt(DC,0,0,memoBande.Bitmap.Width,memoBande.Bitmap.Height,memoBande,0,0,SRCcopy)
  else begin
  	if affichagesTasses then begin {lignes calculées par tasseAffichages}
  		for k:=1 to nbLignesBande do with lignesBande[k] do
  			if EL[num]<>nil then with PaffichageAdessiner(EL[num])^ do begin
  			memoTexte:=texteAafficher;memoY:=yH;texteAafficher:=texte;yH:=y;
  			dessineObjet(fig,num);
  			texteAafficher:=memoTexte;yH:=memoY;
  			end;
  		for i:=premOC to dernierAdessiner do if (EL[i]<>nil)and OC[i].avecCurseur then dessineObjet(fig,i);
  		end
  	else for i:=premOC to dernierAdessiner do if (EL[i]<>nil)and dansZoneDesAffichages(OC[i])
	 		then dessineObjet(fig,i);
    if avecMemo then begin
    	if (memoBande=nil)or(memoBande.Bitmap.Width<>TSurfaceBGRA(DC).Bitmap.Width)
      	or(memoBande.Bitmap.Height<>Ycloison-1) then begin
      	FreeAndNil(memoBande);
        memoBande:=TSurfaceBGRA.Create(TSurfaceBGRA(DC).Bitmap.Width,Ycloison-1);
        end;
      bitblt(memoBande,0,0,memoBande.Bitmap.Width,Ycloison-1,DC,0,0,SRCcopy);
      cleMemoBande:=cle;
      end;
    end;
  rendCrayon(fig);
  {dessin du rectangle couleur du fond sous la zone des affichages pour gommer
  d'éventuels débordements de texte}
	OldBkMode:=setbkMode(DC,Opaque);
	OldBkColor:=SetBkColor(DC,couleurFond);
	TheLogBrush.lbstyle:=bs_Solid;
	TheLogBrush.lbcolor:=couleurFond;
	OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
	SelectObject(DC,GetStockObject(Null_Pen));
	Rectangle(DC,0,Ycloison-1,largCadre+1,hautCadre+1);
	selectObject(DC,GetStockObject(black_Pen));
	setbkMode(DC,oldBkMode);
	setbkColor(DC,OldBkColor);
	DeleteObject(SelectObject(DC,OldBrush));
  end;
if impressionEnCours then begin
	if (yCloison>0) and (yCloison<5) then	yCloison:=0;
	EchelleSpecialeEnCours:=true;
	cadreDessinAimprimer(fig);
	calculeCadresEcran(fig);{pour faire le changement d'échelle sur le cadre de clipping à la main}
	optionCopieNB:=copieImpressionNBDefaut;
end;
SetFontTailleEtType(tailleNormale,normal);
if tracesTournables<>nil then rafraichitTraces(fig);
for i:=premDessinable to dernierAdessiner do
	if (EL[i]<>nil)	and not (OC[i].genre=ge_point) and not dansZoneDesAffichages(OC[i]) then
	dessineObjet(fig,i);
for i:=premDessinable to dernierAdessiner do if (EL[i]<>nil)and(OC[i].genre=ge_point) then
	dessineObjet(fig,i);
rendCrayon(fig);
if Ycloison>0 then begin 	cadreEnCours:=cadreTotal;
	if echelleSpecialeEnCours then begin
		lineCorrigeSpecial(DC,0,yCloison-1,largCadre,yCloison-1);
		lineCorrigeSpecial(DC,0,yCloison+1,largCadre,yCloison+1);
	end else begin
		lineCorrige(DC,0,yCloison-1,largCadre,yCloison-1);
		lineCorrige(DC,0,yCloison+1,largCadre,yCloison+1);
		end;
	end;{if Ycloison>0}
if not CopieEnCours and not ImpressionEnCours and cadreImpressionCopieAffiche then begin
	selectObject(DC,GetStockObject(null_Brush));
	if GPtableDesVariablesPartagees^.FondNoirDansGeoplace then selectObject(DC,GetStockObject(white_Pen))
	else selectObject(DC,GetStockObject(black_Pen));
	dessineCadreImpressionCopie(fig);
end;
{gestion de la modification du pas de pilotage au clavier}
plusMoinsAffiche:=false;
if (not CopieEnCours) and (not ImpressionEnCours) and plusMoinsAafficher then begin
  SetFontTaille(TailleNormale);
  if casControlPlusMoins then EmessStylePave(DC,chainePas,0,0,
  	length(chainePas)*larg+10,haut+10,bleuCR,jauneCR,gras)
  else EmessStylePave(DC,chainePas,0,0,
  	length(chainePas)*larg+10,haut+10,jauneCR,noirFR,gras);
	SetFontTailleEtType(TailleNormale,normal);
  plusMoinsAffiche:=true;
	end;
plusMoinsAafficher:=false;
{fin de la gestion de la modification du pas de pilotage au clavier}
if not figureDeGeoplace and(fenetre=fenetreInterne) then begin
	if (not copieEnCours)and(not impressionEnCours) then
  	dessineRectangle(DC,0,0,largCadre-1,hautCadre-1,1,bleuCR);
  end;
{gestion de l'historique}
if historiqueEnCours then begin
  phraseHistorique:=phraseObjetSansAttributs(fig,listeHistorique[posDansListeHistorique]);
  if AvoirDeLoin then SetFontTailleEtType(tailleGrande,gras);
  EncombrementExpG(phraseHistorique,AudessusHistorique,AudessousHistorique,
  	LargeurHistorique,OkSyntaxHistorique);
  if AvoirDeLoin then SetFontTailleEtType(tailleNormale,normal);
  HauteurHistorique:=AudessousHistorique-AudessusHistorique+8;
  {if Ycloison>0 then }hautHistorique:=HautCadre-hauteurHistorique{ else hautHistorique:=0};
  basHistorique:=hautHistorique+hauteurHistorique;
  {if Ycloison>0 then }ligneHistorique:=hautHistorique{ else ligneHistorique:=basHistorique};
  {dessin du rectangle jaune clair}
	OldBkMode:=setbkMode(DC,Opaque);
	TheLogBrush.lbstyle:=bs_Solid;
	TheLogBrush.lbcolor:=255+256*(255+256*192);
	OldBrush:=SelectObject(DC,createBrushIndirect(TheLogBrush));
	SelectObject(DC,GetStockObject(Null_Pen));
	Rectangle(DC,0,hautHistorique,largCadre+1,basHistorique);
	selectObject(DC,GetStockObject(black_Pen));
	setbkMode(DC,oldBkMode);
	DeleteObject(SelectObject(DC,OldBrush));
  {ligne de séparation}
  if GPtableDesVariablesPartagees^.fondNoirDansGeoplace then
    	selectObject(DC,GetStockObject(white_Pen));
	lineCorrige(DC,0,ligneHistorique,largCadre,ligneHistorique);
	if GPtableDesVariablesPartagees^.fondNoirDansGeoplace then selectObject(DC,GetStockObject(black_Pen));
  {texte}
  ColTexte:=bleuCR;TypTexte:=normal;TypExp:=gras;
  if AvoirDeLoin then begin
    setFontTaille(tailleGrande);
  	ExpFormColExpColTxtTypExpTypTxtTaille(DC,phraseHistorique,
  		4/larg,(hautHistorique+4-AudessusHistorique)/haut,colTexte,ColTexte,
    	TypExp,TypTexte,tailleGrande);
    setFontTaille(tailleNormale);
	end else ExpFormColExpColTxtTypExpTypTxtTaille(DC,phraseHistorique,4/larg,
  	(hautHistorique+4-AudessusHistorique)/haut,colTexte,ColTexte,TypExp,TypTexte,tailleNormale);
	end;
{fin de la gestion de l'historique}
cadreEnCours:=cadreTotal;
if impressionEncours then begin
	rv:=largCadreImpressionCopie;rh:=hautCadreImpressioncopie;appliqueEchelleXY(rv,rh);
	with cadreTotal do dessineRectangle(DC,left,top,right,bottom,1,noirFR);
	optionCopieNB:=false;impressionEncours:=false;
	EchelleSpecialeEnCours:=false;
	calculeCadresEcran(fig);
end;
rendCrayon(fig);
if yCloison<>yCloisonMemo then begin yCloison:=yCloisonMemo;calculeCadresEcran(fig);end;
GPtableDesVariablesPartagees^.fondNoirDansGeoplace:=fondNoirMemo;
couleurFond:=couleurFondMemo;
if copieEnCours then setSaveDCautorise(true);
end;end;
{-----------------------------------------------------------------}

			 {***  PREPARATION DES DESSINS PAR GENRE D'OBJET ***}

procedure prepareDessinPoint(fig:PfigureGeospace;num:byte;P:pointer;var dessinHS:boolean);
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PpointTournable(ELT[num])^,PpointAdessiner(P)^,Pt do begin
EGD:=GD;typ:=typ_point;x:=Xecra(PtT);y:=Yecra(PtT);
dessinHS:=pointHorsEcran(x,y)or(not filDeFer
	and not partiesCacheesEnPointille and calculPointCache(fig,PtT));
if dessinHS then exit;
nomD:=alias(num);avecAlias:=nomD<>'';if not avecAlias then nomD:=nomOC(num);
if avecAlias and(pos('val(',nomD)>0) then remplacePartiesVariables(fig,nomD,dessinHS);
if dessinHS then exit;
if EGD.Anommer and OKLettres then choixPlaceNom(fig,num,P);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinSphere(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3DEntier;
		niv:real;
		xH,yH,zH:real;
		cosi,sinu:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		cach,cachPrecedent:boolean;
		PtT:array[1..NbPCmaxPC] of TpointDeCourbeTournable;
		end;
var i:word;varLoc:PvarLoc;numH:integer;
begin with fig^,PdessinTournable(dessinTournable)^,OC[num],
	PsphereTournable(ELT[num])^,GD,PsphereAdessiner(P)^,
	PblocConvexe(blocConvexe)^,PsphereConvexe(convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
EGD:=GD;typ:=typ_sphere;
vecteurOrthogonalUnitaire(Xdebout,Ydebout,Zdebout,X1,Y1,Z1);
produitVectoriel(Xdebout,Ydebout,Zdebout,X1,Y1,Z1,X2,Y2,Z2);
NbPtS:=0;precedentInvalide:=true;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	{calcul contour tournable}
for i:=0 to NbS do begin
	cosi:=co[i];sinu:=si[i];
	xH:=sph_XC+X1*cosi+X2*sinu;if dehors(xH)then begin precedentInvalide:=true;continue;end;
	yH:=sph_YC+Y1*cosi+Y2*sinu;if dehors(yH) then begin precedentInvalide:=true;continue;end;
	zH:=sph_ZC+Z1*cosi+Z2*sinu;if dehors(zH) then begin precedentInvalide:=true;continue;end;
	if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
		precedentInvalide:=true;continue;end;
	if NbPtS=NbPCmaxPC then begin dessinHS:=true;dispose(VarLoc);exit;end;
	inc(NbPtS);
	with PtT[NbPtS],Pt do begin debutT:=precedentInvalide;
		x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
	precedentInvalide:=false;
	end;
	{calcul contour à dessiner}
cachPrecedent:=true;
if filDeFer or (NbObjetsCachants=0) then for i:=1 to NbPtS do
	with PtT[i],pcdS[i] do	setPC(Xecra(pt),Yecra(pt),debutT)
else for i:=1 to NbPtS do with PtT[i],pcdS[i] do begin
	cach:=calculPointCache(fig,Pt);
	setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
	setCache(cach);cachPrecedent:=cach;end;
{calcul des hechures à dessiner}
if hachure and not filDeFer  then
	if (NbObjetsCachants=1)and(numConvexeCachant[1]=nuCvx) then begin
		new(sphereHachureeD);
		with sphereHachureeT^,sphereHachureeD^ do begin NbPtD:=0;
			for numH:=-demiNbH to demiNbH do with hachureCirculaire[numH] do begin
				precedentInvalide:=true;
				for i:=1 to NbPtHCT do with PtHCT[i],Pt do if sph_u*X+sph_v*Y+sph_w*Z+sph_t>-1 then begin
					inc(NbPtD);with pcd[NbPtD] do begin
					setPC(Xecra(pt),Yecra(pt),debutT or precedentInvalide);
					setcache(false);end;
					precedentInvalide:=false;
					end else precedentInvalide:=true;
				end;
			end;
		end
	else calculSphereHachureeCachee(fig,num,PsphereAdessiner(P));
dispose(varLoc);
end;end;end;
{-----------------------------------------------------------------}
procedure prepareDessinCalotte(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3DEntier;
		niv:real;
		xH,yH,zH:real;
		cosi,sinu:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		end;
var i:word;varLoc:PvarLoc;
begin with fig^,PdessinTournable(dessinTournable)^,OC[num],
	PcalotteTournable(ELT[num])^,GD,PcalotteAdessiner(P)^,
	PblocConvexe(blocConvexe)^,PcalotteConvexe(convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
EGD:=GD;typ:=typ_sphere;casSphereD:=casSphere;
{calcul contour apparent tournable}
vecteurOrthogonalUnitaire(Xdebout,Ydebout,Zdebout,X1,Y1,Z1);
produitVectoriel(Xdebout,Ydebout,Zdebout,X1,Y1,Z1,X2,Y2,Z2);
NbPtS:=0;precedentInvalide:=true;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
for i:=0 to NbSS do begin
	cosi:=co[i];sinu:=si[i];
	xH:=XC+X1*cosi+X2*sinu;if dehors(xH)then begin precedentInvalide:=true;continue;end;
	yH:=YC+Y1*cosi+Y2*sinu;if dehors(yH) then begin precedentInvalide:=true;continue;end;
	zH:=ZC+Z1*cosi+Z2*sinu;if dehors(zH) then begin precedentInvalide:=true;continue;end;
	if a*XH+b*YH+c*ZH+d>1E-6 then begin
		precedentInvalide:=true;continue;end;
	if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
		precedentInvalide:=true;continue;end;
	if NbPtS=NbPCmaxPC then begin dessinHS:=true;dispose(VarLoc);exit;end;
	inc(NbPtS);
	with PtTS[NbPtS],Pt do begin debutT:=precedentInvalide;
		x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
	precedentInvalide:=false;
	end;
calculSphereHachureeCachee(fig,num,PsphereAdessiner(P));
dispose(varLoc);
end;end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTroncDeCone(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var j:byte;
begin with fig^,PdessinTournable(dessinTournable)^,OC[num],
	PtroncDeConeTournable(ELT[num])^,GD,PtroncDeConeAdessiner(P)^,
	PblocConvexe(blocConvexe)^,PtroncDeConeConvexe(convexe[nuCvx])^ do begin
EGD:=GD;typ:=typ_troncDeCone;NbPt1:=0;NbPt2:=0;
{calcul des génératrices de contour en coordonnées tournables, qui est
fait dans la procédure prepareCalculPartiesCachees. En principe, elle a été
exécutée avant, sauf si l'objet était transparent ou le mode fil de fer}
if not opaque or filDeFer then prepareCalculPartiesCachees(fig);
{limitation éventuelle sur les génératrices de contour}
{cette limitation n'a pas pu être faite dans GEpredes car les génératrices
de contour n'étaient pas encore connues à ce moment là}
GHS[1]:=true;GHS[2]:=true;
if not vuePlanIsole and not sommetDansContourBase then for j:=1 to 2 do
	partieVisibleSegment
		(fig,X1G[j],Y1G[j],Z1G[j],X2G[j],Y2G[j],Z2G[j],nuCdr,P1T[j],P2T[j],GHS[j]);
{procédure à exécuter dans tous les cas}
calcultroncDeConeCache(fig,num,PtroncDeConeAdessiner(P));end;end;
{-----------------------------------------------------------------}
procedure prepareDessinCourbe(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:word;cach,cachPrecedent:boolean;
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PcourbeTournable(ELT[num])^,PcourbeAdessiner(P)^,GD do begin
EGD:=GD;typ:=typ_courbe;NbPt:=NbPtT;cachPrecedent:=true;
if filDeFer or (NbObjetsCachants=0) then for i:=1 to NbPtT do
	with PtT[i],pcd[i] do	setPC(Xecra(pt),Yecra(pt),debutT)
else for i:=1 to NbPtT do with PtT[i],pcd[i] do begin
	cach:=calculPointCache(fig,Pt);
	setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
	setCache(cach);cachPrecedent:=cach;end;
if nuCvx<>0 then  calculDisqueCache(fig,num,PcourbeAdessiner(P));
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinMaillage(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:word;
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PmaillageTournable(ELT[num])^,PmaillageAdessiner(P)^,GD do begin
EGD:=GD;typ:=typ_maillage;tousValidesD:=tousValidesT;
pilotesInversesD:=pilotesInversesT;
monoligneD:=monoligneT;NbValD:=NbValT;NbValXD:=NbValXT;NbValYD:=NbValYT;
{on calcule les coordonnées écran des points valides}
for i:=1 to NbValXT*NbValYT do with NMT[i],NMD[i] do begin
  if NMTinvalide then setNM(0,0,true) else setNM(Xecra(NMTpt),Yecra(NMTpt),false);
	end;
if not filDeFer and (NbObjetsCachants>0) then
   for i:=1 to NbValXT*NbValYT do with NMT[i],NMD[i] do
     if noeudValide then setCache(calculPointCache(fig,NMTPt));
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTraceMaillage(fig:PfigureGeospace;num:byte;P:PtraceMaillage);
var i:word;
begin with fig^,OC[num],P^,maillageT,maillageD do begin
EGD:=GD;typ:=typ_maillage;tousValidesD:=tousValidesT;
monoligneD:=monoligneT;NbValD:=NbValT;NbValXD:=NbValXT;NbValYD:=NbValYT;
{on calcule les coordonnées écran des points valides}
for i:=1 to NbValXT*NbValYT do with NMT[i],NMD[i] do begin
  if NMTinvalide then setNM(0,0,true) else setNM(Xecra(NMTpt),Yecra(NMTpt),false);
	end;
if not filDeFer and (NbObjetsCachants>0) then
   for i:=1 to NbValXT*NbValYT do with NMT[i],NMD[i] do
     if noeudValide then setCache(calculPointCache(fig,NMTPt));
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTraceCourbe(fig:PfigureGeospace;num:byte;P:Ptracecourbe);
var i:word;cach,cachPrecedent:boolean;
begin with fig^,OC[num],P^,courbeT,courbeD do begin
EGD:=GD;typ:=typ_courbe;NbPt:=NbPtT;cachPrecedent:=true;
if vuePlanIsole and not dansPlanIsole then begin NbPt:=0;exit;end;
if filDeFer or (NbObjetsCachants=0) then for i:=1 to NbPtT do
	with PtT[i],pcd[i] do	setPC(Xecra(pt),Yecra(pt),debutT)
else for i:=1 to NbPtT do with PtT[i],pcd[i] do begin
	cach:=calculPointCache(fig,Pt);
	setPC(Xecra(pt),Yecra(pt),debutT or cach or cachPrecedent);
	setCache(cach);cachPrecedent:=cach;end;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTracePolyLigne(fig:PfigureGeospace;num:byte;P:PtracePolyLigne);
var i:word;
begin with fig^,OC[num],P^,polyLigneT,polyLigneD do begin EGD:=GD;NbLg:=NbLigne;
if vuePlanIsole and not dansPlanIsole then begin NbLg:=0;exit;end;
for i:=1 to NbLigne do ligneDHS[i]:=ligneHS[i];
if vuePlanIsole then for i:=1 to NbLigne do
	ligneDHS[i]:=ligneDHS[i] or not ligneDansPlanIsole[i];
	calculPolyLigneCachee(fig,@polyLigneT,@polyLigneD);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinSegment(fig:PfigureGeospace;num:byte;P:pointer;dessinHS:boolean);
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PligneTournable(ELT[num])^,PsegmentAdessiner(P)^ do begin
EGD:=GD;typ:=typ_ligne;
CalculSegmentCache(fig,P1T,P2T,@ligneEmiettee);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinDroiteGraduee(fig:PfigureGeospace;num:byte;P:pointer;dessinHS:boolean);
var i:byte;Pt:Tpoint;
	 largeur,hauteur:integer;
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PdroiteGradueeTournable(ELT[num])^,PdroiteGradueeAdessiner(P)^ do begin
EGD:=GD;typ:=typ_droiteGraduee;
CalculSegmentCache(fig,P1,P2,@ligneEmiettee);
NbGrD:=NbGr;
for i:=1 to NbGr do with PtD[i] do begin grCache[i]:=calculPointCache(fig,PtT[i]);
	x:=Xecra(PtT[i]);y:=Yecra(PtT[i]);end;
if num in [numOx,numOy,numOz] then begin
	case num of numOx:nom:='x';numOy:nom:='y';numOz:nom:='z';end;
	nomVisible:=not calculPointCache(fig,P2);
	with Pt do begin X:=Xecra(P2);Y:=Yecra(P2);end;
	dimNomEcran(nom,largeur,hauteur);
	if Pt.x>largCadre div 2 then Pn.x:=Pt.x+2 else Pn.x:=Pt.x-largeur-2;
	if Pt.y>hautCadre div 2 then Pn.y:=Pt.y+2 else Pn.y:=Pt.y-hauteur-2;
end else nom:=' ';
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinPolyedre(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:byte;
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PpolyedreTournable(ELT[num])^,PpolyedreAdessiner(P)^,
	PblocConvexe(blocConvexe)^,GD,PpolyedreConvexe(convexe[nuCvx])^
		do begin
{dessinHS:=vuePlanIsole and not casPolygone;if dessinHS then exit;}
EGD:=GD;typ:=typ_polyedre;NbAr:=NbAret;
for i:=1 to NbAret do areteDHS[i]:=areteHS[i];
if vuePlanIsole then for i:=1 to NbAret do
	areteDHS[i]:=areteDHS[i] or not areteDansPlanIsole[i];
calculPolyedreCache(fig,num,PpolyedreAdessiner(P));
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinPatronPolyedre(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:byte;
begin with fig^,OC[num],PdessinTournable(dessinTournable)^,
	PPolyedreTournable(ELT[num])^,PpolyedreAdessiner(P)^,
	PblocConvexe(blocConvexe)^,GD,PpatronPolyedreConvexe(convexe[nuCvx])^
		do begin
{dessinHS:=vuePlanIsole and not Aplat;if dessinHS then exit;}
EGD:=GD;typ:=typ_polyedre;NbAr:=NbAret;
for i:=1 to NbAret do areteDHS[i]:=areteHS[i];
if vuePlanIsole then for i:=1 to NbAret do
	areteDHS[i]:=areteDHS[i] or not areteDansPlanIsole[i];
calculPatronPolyedreCache(fig,num,PpolyedreAdessiner(P));
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinAffichage(fig:PfigureGeospace;num:byte;P:pointer;var dessinHS:boolean);
var NbDec:integer;partieVariable:mot;OkSyntax:boolean;
  function noS(n:byte):mot; {cas d'un identificateur à écrire seul}
	begin with fig^ do if (OC[n].genre=ge_vecteur)or(n in [2,3]) then
  	noS:='\'+nomOCavecVec(n)+'\' else noS:='\'+nomOCavecVec(n)+';s:'+nomOCavecVec(n)+'\';end;
begin with fig^ do with OC[num] do with PaffichageAdessiner(P)^ do begin
EGD:=GD;typ:=typ_affichage;xG:=round(CR1(num));NbDec:=0;yH:=round(CR2(num));
if code<>cm_affichageTexte then begin NbDec:=round(CR3(num));if HS then partieVariable:=' *';end;
case code of
	cm_F9scalaireDejaDefini:begin texteAafficher:=noS(AN1(num));
		if not HS then partieVariable:=chaineArrondieS(CR1(AN1(num)),NbDec);end;
	cm_F9CoordonneesPoint:begin texteAafficher:=noS(AN2(num));
		if not repereUnique then texteAafficher:=texteAafficher+'/'+noS(AN1(num));
    if not HS then partieVariable:='('+chaineArrondieS(CR4(num),NbDec)
			+','+chaineArrondieS(CR5(num),NbDec)+','+chaineArrondieS(CR6(num),NbDec)+')';
		end;
	cm_AffichageEquationPlan:begin texteAafficher:=noS(AN2(num));
		if AN3(num)<>0 then texteAafficher:=texteAafficher+noS(AN3(num))+noS(AN4(num));
    if not repereUnique then texteAafficher:=texteAafficher+'/'+noS(AN1(num));
		if not HS then partieVariable:=texteEquationPlan(fig,num);end;
	cm_affichageLongueurSegment:begin texteAafficher:=noS(AN1(num))+noS(AN2(num));
    if not unitelongueurUnique then texteAafficher:=texteAafficher+'/'+noS(nuUL);
		if not HS then partieVariable:=chaineArrondieS(CR4(num),NbDec);end;
	cm_affichageTexte:texteAafficher:=alias(num);
  end;
if (code=cm_affichageTexte) then remplacePartiesVariables(fig,texteAafficher,dessinHS)
	else texteAafficher:=texteAafficher+':'+partieVariable;
encombrementExpG(texteAafficher,YhautAffichage,hauteurAffichage,largeurAffichage,OkSyntax);
if AvoirDeLoin then {taille géante} begin largeurAffichage:=round(largeurAffichage*16/8);
	hauteurAffichage:=round(hauteurAffichage*30/15);
	YhautAffichage:=round(YhautAffichage*30/15);
	end;
hauteurAffichage:=hauteurAffichage-YhautAffichage;
if xG+50>largCadre then xG:=largCadre-50;if xG<1 then xG:=1;
if yH+14>yCloison then yH:=yCloison-14;if yH<2 then yH:=2;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinToutesLesTraces(fig:PfigureGeospace);
var num:byte;i:word;
begin with fig^ do begin if tracesTournables=nil then exit;
with PtracesTournables(tracesTournables)^ do begin
for num:=premDessinable to 255 do if TT[num]<>nil then with TT[num]^ do
	case typTrace of
	typ_PointTournable:with PtracesTournablesDunPoint(TT[num])^ do begin
		if not filDeFer and not partiesCacheesEnPointille then
			for i:=1 to NbTracesT do with trace[i] do begin
				cache:=calculPointCache(fig,Pt);Xec:=Xecra(Pt);Yec:=Yecra(Pt);end
		else for i:=1 to NbTracesT do with trace[i] do begin
			Xec:=Xecra(Pt);Yec:=Yecra(Pt);cache:=false;end;
		end;
	typ_LigneTournable:with PtracesTournablesDuneLigne(TT[num])^ do
		for i:=1 to NbTracesT do with trace[i] do
		calculSegmentCache(fig,pt1,pt2,@ligne);
	typ_courbeTournable:with PtracesTournablesDuneCourbe(TT[num])^ do
		for i:=1 to NbTracesT do prepareDessinTraceCourbe(fig,num,courbeTD[i]);
  typ_maillageTournable:with PtracesTournablesDunMaillage(TT[num])^ do
		for i:=1 to NbTracesT do prepareDessinTraceMaillage(fig,num,maillageTD[i]);
	typ_polyLigneTournable:with PtracesTournablesDunePolyLigne(TT[num])^ do
		for i:=1 to NbTracesT do prepareDessinTracePolyLigne(fig,num,polyLigneTD[i]);
	end;
end;end;end;
{-----------------------------------------------------------------}
procedure prepareDessinNouvellesTraces(fig:PfigureGeospace);
var num:byte;
begin with fig^ do begin if tracesTournables=nil then exit;
with PtracesTournables(tracesTournables)^ do begin
for num:=premDessinable to 255 do if TT[num]<>nil then with TT[num]^ do
	if nouvelleTrace then
	case typTrace of
	typ_PointTournable:with PtracesTournablesDunPoint(TT[num])^ do begin
		if not filDeFer and not partiesCacheesEnPointille and(NbObjetsCachants>0)
		then with trace[dernierT] do begin
				cache:=calculPointCache(fig,Pt);Xec:=Xecra(Pt);Yec:=Yecra(Pt);
				end
		else with trace[dernierT] do begin
			Xec:=Xecra(Pt);Yec:=Yecra(Pt);cache:=false;end;
		end;
	typ_LigneTournable:with PtracesTournablesDuneLigne(TT[num])^ do
		with trace[dernierT] do calculSegmentCache(fig,pt1,pt2,@ligne);
	typ_courbeTournable:with PtracesTournablesDuneCourbe(TT[num])^ do
		prepareDessinTraceCourbe(fig,num,courbeTD[dernierT]);
  typ_maillageTournable:with PtracesTournablesDunMaillage(TT[num])^ do
		prepareDessinTraceMaillage(fig,num,maillageTD[dernierT]);
	typ_polyLigneTournable:with PtracesTournablesDunePolyLigne(TT[num])^ do
		prepareDessinTracePolyLigne(fig,num,polyLigneTD[dernierT]);
	end;
end;end;end;
{-----------------------------------------------------------------}

{**********  PREPARE DESSIN GENERAL  *************}

procedure prepareDessinOC(fig:PfigureGeospace;num:byte);
var dessinHS:boolean;genreObjLocal:byte;

	procedure effacePrecedent;
	begin with fig^,PblocDessin(blocAdessiner)^ do begin
	if (EL[num]<>nil) then begin
		disposeElementAdessiner(EL[num]);EL[num]:=nil;end;
	end;end;

begin with fig^,PblocDessin(blocAdessiner)^,PdessinTournable(dessinTournable)^,
	OC[num],GD do begin
if not dessinable then begin {portage : curseur d'une variable}
	effacePrecedent;
	if avecCurseur then begin newElementAdessiner(ge_curseur,EL[num]);
		prepareDessinCurseur(fig,num,EL[num]);end;
	exit;end;
nouveau:=nil;
if HS and (genre<>ge_affichage) then begin effacePrecedent;exit;end;
genreObjLocal:=genre;
if (genreObjLocal=ge_droite)and(code=cm_DroiteAvecRepere) then
	genreObjLocal:=ge_droiteGraduee;
{if ((lieAuLibreActif or ((nuCdr<>0)and OC[nuCdr].lieAuLibreActif))
	Xor casMobile) then exit;}
if genreObjLocal=ge_point then begin if not Alaisser and
	 ((not Adessiner)or(not OkLettres and(not Amarquer))) then begin
		 effacePrecedent;exit;end;
end else if not Adessiner then begin effacePrecedent;exit;end;
if (ELT[num]=nil)and(genreObjLocal<>ge_affichage) then
	begin effacePrecedent;exit;end;
if vuePlanIsole and(genreObjLocal<>ge_affichage) and
	(planIsoleHS or not (code in ensCmDessinablesDansPlanIsole)
		or not PObjetTournable(ELT[num])^.dansPlanIsole)
		then begin effacePrecedent;exit;end;
if genre=ge_affichage then begin actualiseCouleur(fig,num);
	if couleurHS then begin effacePrecedent;exit;end;end;
newElementAdessiner(genreObjLocal,nouveau);
dessinHS:=false;
{info('point 1','objet '+nomOC(num));}
case genreObjLocal of
	ge_point:PrepareDessinPoint(fig,num,nouveau,dessinHS);
	ge_segment,ge_droite:prepareDessinSegment(fig,num,nouveau,dessinHS);
	ge_polyedreConvexe,ge_polygoneConvexe:PrepareDessinPolyedre(fig,num,nouveau,dessinHS);
	ge_patronPolyedre:PrepareDessinPatronPolyedre(fig,num,nouveau,dessinHS);
	ge_droitegraduee:prepareDessinDroiteGraduee(fig,num,nouveau,dessinHS);
	ge_demiDroite:PrepareDessinSegment(fig,num,nouveau,dessinHS);
	ge_courbe,ge_cercle,ge_arc:PrepareDessinCourbe(fig,num,nouveau,dessinHS);
	ge_sphere:PrepareDessinSphere(fig,num,nouveau,dessinHS);
	ge_calotteSpherique:PrepareDessinCalotte(fig,num,nouveau,dessinHS);
	ge_cylindre,ge_cone,ge_troncDeCone:
		PrepareDessinTroncDeCone(fig,num,nouveau,dessinHS);
	ge_affichage:prepareDessinAffichage(fig,num,nouveau,dessinHS);
  ge_maillage:PrepareDessinMaillage(fig,num,nouveau,dessinHS);
	end;
if dessinHS then begin disposeElementAdessiner(nouveau);effacePrecedent;
	exit;end;
disposeElementAdessiner(EL[num]){sans gommer};
EL[num]:=nouveau;nouveau:=nil;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinEcran(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin calculeCadresEcran(fig);
if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
for i:=premDessinable to NbOC do prepareDessinOC(fig,i);end;end;
{-----------------------------------------------------------------}
procedure prepareDessin(fig:PfigureGeospace);
begin try prepareDessinTournable(fig);prepareObjetsCachants(fig);
metAjourGeneralDansPlanIsole(fig);prepareDessinEcran(fig);except end;end;
{-----------------------------------------------------------------}
procedure dessineFigureDansBitmapAdessiner(fig:PfigureGeospace);
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
{portage : les variables ne sont pas des objets dessinables ; leurs curseurs sont remis à jour ici,
 quel que soit ce qui a fait changer leur valeur (souris, clavier, animation, commande)}
for i:=premOC to NbOC do if OC[i].avecCurseur then prepareDessinOC(fig,i);
if bitmapAdessiner=nil then bitmapAdessiner:=Tbitmap.create;
if (bitmapAdessiner.width<>largCadre)or(bitmapAdessiner.height<>hautCadre) then begin
  bitmapAdessiner.width:=largCadre;bitmapAdessiner.height:=hautCadre;
  FreeAndNil(surfaceAdessiner);end;
{portage : dessin dans la surface, puis recopie dans le TBitmap utilisé par le reste du programme}
if surfaceAdessiner=nil then surfaceAdessiner:=CreeSurfaceImage(largCadre,hautCadre);
DC:=surfaceAdessiner;
SetSaveDCautorise(false);dessineFigure(fig);SetSaveDCautorise(true);
DC:=nil;
BitBlt(bitmapAdessiner.canvas.handle,0,0,largCadre,hautCadre,surfaceAdessiner,0,0,SRCCOPY);
end;end;
{-----------------------------------------------------------------}
procedure miseAjourFenetre(fig:PfigureGeospace);
begin with fig^ do begin dessineFigureDansBitMapAdessiner(fig);
invalidateRect(fenetre,nil,false);updateWindow(fenetre);end;end;
{-----------------------------------------------------------------}
procedure GEmetAjourFenetre(numFig:integer);
begin if existefigureDeNumero(NumFig) then miseAjourFenetre(tableDesFigures[numFig]);end;
{-----------------------------------------------------------------}
procedure redessineBrutal(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
if dessinTournable<>nil then with PdessinTournable(dessintournable)^ do
	for i:=premDessinable to NbOC do if ELT[i]<>nil then disposeElementTournable(ELT[i]);
with PblocDessin(blocAdessiner)^ do for i:=premDessinable to 255 do if EL[i]<>nil
	then disposeElementAdessiner(EL[i]);
prepareDessin(fig);miseAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}
procedure DeplaceAffichage(fig:PfigureGeospace;num:byte;nouvX,nouvY:integer);
begin with fig^ do with PblocDessin(blocAdessiner)^ do with
	PaffichageAdessiner(EL[num])^ do begin
if affichagesTasses then exit;{portage : positions calculées (tasseAffichages)}
if nouvX+largeuraffichage>largCadre then nouvX:=largCadre-largeurAffichage;
if nouvY+hauteurAffichage>yCloison then nouvY:=yCloison-hauteurAffichage;
if (typ=typ_curseur)and(nouvY+hauteurAffichage+2>yCloison) then nouvY:=yCloison-hauteurAffichage-2;
if nouvX<2 then nouvX:=2;if nouvY<1 then nouvY:=1;
if (nouvX=xG)and(nouvY=yH) then exit;
figureModifiee:=true;xG:=nouvX;yH:=nouvY;
with OC[num] do if avecCurseur then begin xCurseur:=xG;yCurseur:=yH;end;{portage}
miseAjourFenetre(fig);end;end;
{-----------------------------------------------------------------}
procedure DeplaceCloison(fig:PfigureGeospace;nouvY:integer);
begin with fig^ do begin
if affichagesTasses then exit;{portage : hauteur calculée (tasseAffichages)}
if nouvY+5>hautCadre then nouvY:=hautCadre-5;if nouvY<3 then nouvY:=3;
if nouvY=yCloison then exit;
figureModifiee:=true;yCloison:=nouvY;redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure DeplaceCadreImpressionCopie(fig:PfigureGeospace;nouvX,nouvY:integer;NumCote:byte);
var X1,Y1,X2,Y2,k:integer;
begin with fig^,cadreImpressionCopie do begin
	X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
	X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
	case NumCote of
		1:if nouvY=Y1 then exit else Y1:=nouvY;
		2:if nouvX=X1 then exit else X1:=nouvX;
		3:if nouvY=Y2 then exit else Y2:=nouvY;
		4:if nouvX=X2 then exit else X2:=nouvX;
	end;
	if X1>X2 then begin k:=X2;X2:=X1;X1:=k;end;
	if Y1>Y2 then begin k:=Y2;Y2:=Y1;Y1:=k;end;
	if X1<2 then X1:=2;if X2>largCadre then X2:=largCadre-2;
	if Y1<2 then Y1:=2;if Y2>hautCadre then Y2:=hautCadre-2;
	if (X2-X1<20) or (Y2-Y1<20) then exit;
	XG:=round(100*(X1/largCadre))/100;YG:=round(100*(Y1/hautCadre))/100;
	XD:=round(100*(X2/largCadre))/100;YD:=round(100*(Y2/hautCadre))/100;
	figureModifiee:=true;redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure redessine(fig:PfigureGeospace);
begin if fig^.modeTrace or fig^.modeTraceAlaDemande then begin
	prepareDessin(fig);miseAjourFenetre(fig);
end else redessineBrutal(fig);end;
{-----------------------------------------------------------------}
procedure redessinePartieMobile(fig:PfigureGeospace);
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^  do begin
prepareDessinTournablePartieMobile(fig);
if vuePlanIsole and planIsoleModifie then begin
	if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable then prepareDessinOC(fig,i);
	miseAjourFenetre(fig);
	exit;end;
if partiesCachantesModifiees and not vuePlanIsole then begin
	prepareObjetsCachants(fig);
	if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable then prepareDessinOC(fig,i);
	miseAjourFenetre(fig);
end else begin
	if tracesTournables<>nil then prepareDessinNouvellesTraces(fig);
	for i:=premDessinable to NbOC do with OC[i] do if dessinable and
	(lieAuLibreActif
  or(OC[i].GD.numRouge>0)and OC[OC[i].GD.numRouge].lieAuLibreActif
  or(OC[i].GD.numVert>0)and OC[OC[i].GD.numVert].lieAuLibreActif
  or(OC[i].GD.numBleu>0)and OC[OC[i].GD.numBleu].lieAuLibreActif
  or((pos('val(',alias(i))>0)and(OC[i].GD.Adessiner)))then prepareDessinOC(fig,i);
	miseAjourFenetre(fig);end;
	figureModifiee:=true;
end;end;
{-----------------------------------------------------------------}
procedure initialisationCoefficientsPourDessin(fig:PfigureGeospace);
{à faire à l'initialisation
	ou après exécution d'une phrase concernant le repère
	ou en cas de changement de dimension de fenêtre
	ou en cas de zoom
	ou en cas de rotation du repère}
var U3D:real;{pour passer des entiers 3D aux pixels}
		xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real;
begin with fig^ do begin
coordMax:=coefDeVisibilite/2/UxyzParRapportAfenetre;coordMin:=-coordMax;
coefReelsEntiers:=512000/coordMax;
{les coordonnées entières varient de -512000 à 512000}
espacementStandard:=0.035/UxyzParRapportAfenetre;
XorigEcr:=largCadre*XorigRel;YorigEcr:=hautCadre*YorigRel;
if largCadre>hautCadre then coefReelsPixels:=hautCadre*UxyzParRapportAFenetre
	else coefReelsPixels:=largCadre*UxyzParRapportAFenetre;
U3D:=coefReelsPixels/coefReelsEntiers;
	{on calcule les coordonnées des vecteurs i, j, k après rotations}
matriceDapresAngles(rotVerticale,rotHorizontale,rotFrontale,
	xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
produitVectoriel(yI,yJ,yK,zI,zJ,zK,XperpDeFace,YperpDeFace,ZperpDeFace);
unitarise3D(XperpDeFace,YperpDeFace,ZperpDeFace);
if projectionOblique then begin
	yI:=yI+abscisseProjete*xI;yJ:=yJ+abscisseProjete*xJ;yK:=yK+abscisseProjete*xK;
	zI:=zI+ordonneeProjete*xI;zJ:=zJ+ordonneeProjete*xJ;zK:=zK+ordonneeProjete*xK;end;
coefHx:=yI*U3D;coefHy:=yJ*U3D;coefHz:=yK*U3D;
coefVx:=-zI*U3D;coefVy:=-zJ*U3D;coefVz:=-zK*U3D;
produitVectoriel(coefHx,coefHy,coefHz,-coefVx,-coefVy,-coefVz,Xdebout,Ydebout,Zdebout);
unitarise3D(Xdebout,Ydebout,Zdebout);
if vuePlanIsole then dPIT:=dPI*coefReelsEntiers;
end;end;
{-----------------------------------------------------------------}
procedure appliqueOrientationSansTransmettre(fig:PfigureGeospace;angV,angH,angF:real);
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^  do begin
rotVerticale:=angV;rotHorizontale:=angH;rotFrontale:=angF;
initialisationCoefficientsPourDessin(fig);prepareObjetsCachants(fig);
for i:=premDessinable to NbOC do
	if (EL[i]<>nil)and(OC[i].genre<>ge_affichage) then
		disposeElementAdessiner(EL[i]);
prepareDessinEcran(fig);
miseAjourFenetre(fig);
fig^.figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure transmetOrientation(fig:PfigureGeospace);
var i:byte;
begin with fig^ do if ExporterRotations then for i:=1 to numeroFigMax do
if(TableDesFigures[i]<>Nil)and(TableDesFigures[i]^.ImporterRotations)and(NumeroFigure<>i)then
 	appliqueOrientationSansTransmettre(TableDesFigures[i],rotverticale,rotHorizontale,rotFrontale);
end;
{-----------------------------------------------------------------}
procedure appliqueOrientation(fig:PfigureGeospace;angV,angH,angF:real);
begin appliqueOrientationSansTransmettre(fig,angV,angH,angF);transmetOrientation(fig);end;
{-----------------------------------------------------------------}
procedure prepareTourneFigure(fig:PfigureGeospace;xn,yn,zn,ang:real);
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
tourneAngles(xn,yn,zn,ang,rotVerticale,rotHorizontale,rotFrontale);
initialisationCoefficientsPourDessin(fig);prepareObjetsCachants(fig);
for i:=premDessinable to NbOC do
	if (EL[i]<>nil)and(OC[i].genre<>ge_affichage) then
		disposeElementAdessiner(EL[i]);
prepareDessinEcran(fig);end;end;
{-----------------------------------------------------------------}
function tourneFigure(fig:PfigureGeospace;xn,yn,zn,ang:real):boolean;
begin tourneFigure:=true;prepareTourneFigure(fig,xn,yn,zn,ang);
miseAjourFenetre(fig);fig^.figureModifiee:=true;transmetOrientation(fig);end;
{-----------------------------------------------------------------}
function tourneFigureEtEnregistre(fig:PfigureGeospace;xn,yn,zn,ang:real):boolean;
var i:byte;
begin result:=false;if ang=0 then exit;result:=TourneFigure(fig,xn,yn,zn,ang);
enregistreVue(fig);
end;
{-----------------------------------------------------------------}
procedure initTableDesVues(fig:PfigureGeospace);
begin with fig^ do begin if tableDesVues<>nil then dispose(tableDesVues);
new(tableDesVues);with tableDesVues^ do begin numeroVue:=0;numeroDerniereVue:=0;
end;end;end;
{-----------------------------------------------------------------}
procedure enregistreVue(fig:PfigureGeospace);
var i:integer;
begin with fig^ do begin if tableDesvues=nil then initTableDesVues(fig);
with tableDesVues^ do begin
if numeroVue=NbVuesMax then begin
	for i:=101 to NbVuesMax do vue[i-100]:=vue[i];dec(numeroVue,100);end;
inc(numeroVue);numeroDerniereVue:=numeroVue;
with vue[numeroVue] do begin rotH:=rotHorizontale;rotV:=rotVerticale;
	rotF:=rotFrontale;end;
end;end;end;
{-----------------------------------------------------------------}
procedure tourneFigureRelatif(fig:PfigureGeospace;xn,yn,zn,ang:real);
var xI,yI,zI,xJ,yJ,zJ,xK,yK,zK:real;
begin {if ang=0 then exit;}with fig^ do matriceDapresAngles
	(rotVerticale,rotHorizontale,rotFrontale,xI,yI,zI,xJ,yJ,zJ,xK,yK,zK);
TourneFigure(fig,xn*xI+yn*xJ+zn*xK,xn*yI+yn*yJ+zn*yK,xn*zI+yn*zJ+zn*zK,ang);end;
{-----------------------------------------------------------------}
{procedure metPlanDeFaceV(fig:PfigureGeospace;xn,yn,zn:real);
var ps:real;
begin with fig^ do begin
ps:=produitScalaire3D(xn,yn,zn,XperpDeFace,YperpDeFace,ZperpDeFace);
if ps>1-1E-6 then exit;
if ps<-1+1E-6 then begin tourneFigure(fig,0,0,1,pi);exit;end;
produitVectoriel(xn,yn,zn,XperpDeFace,YperpDeFace,ZperpDeFace,xn,yn,zn);
unitarise3D(xn,yn,zn);TourneFigureRelatif(fig,xn,yn,zn,arccos(ps));end;end;
{-----------------------------------------------------------------}
procedure metVecteurDeBout(fig:PfigureGeospace;xn,yn,zn:real);
var ps:real;
begin with fig^ do begin
ps:=produitScalaire3D(xn,yn,zn,Xdebout,Ydebout,Zdebout);
if ps>1-1E-6 then exit;
if ps<-1+1E-6 then begin tourneFigure(fig,0,0,1,pi);exit;end;
produitVectoriel(xn,yn,zn,Xdebout,Ydebout,Zdebout,xn,yn,zn);
unitarise3D(xn,yn,zn);TourneFigureRelatif(fig,xn,yn,zn,arccos(ps));end;end;
{-----------------------------------------------------------------}
procedure metVecteurDeBoutParEtapes(fig:PfigureGeospace;xn,yn,zn:real;NbFois:byte);
var ps,ang:real;i:byte;temps,precedent:real;
	heure,minute,seconde,centieme:word;
	procedure temporise;
	begin repeat  {D2}
			temps:=TempsEnSecondes;      {D2}
	until (temps>precedent+fig^.delaiTemps/1000)or(temps<precedent);{sécurité de minuit}
	precedent:=temps;end;
begin with fig^ do begin ps:=produitScalaire3D(xn,yn,zn,Xdebout,Ydebout,Zdebout);
if abs(ps)>1-1E-6 then exit;
    {D2}
precedent:=TempsEnSecondes;     {D2}
produitVectoriel(xn,yn,zn,Xdebout,Ydebout,Zdebout,xn,yn,zn);
unitarise3D(xn,yn,zn);ang:=arcCos(ps)/NbFois;
for i:=1 to NbFois do begin TourneFigureRelatif(fig,xn,yn,zn,ang);temporise;end;
end;end;
{-----------------------------------------------------------------}
procedure metPlanDeFaceParEtapes(fig:PfigureGeospace;xn,yn,zn:real;NbFois:byte);
var ps,ang:real;i:byte;temps,precedent:real;
	heure,minute,seconde,centieme:word;
	procedure temporise;
	begin repeat   {D2}
			temps:=TempsEnSecondes;
	until (temps>precedent+fig^.delaiTemps/1000)or(temps<precedent);{sécurité de minuit}
	precedent:=temps;end;
begin with fig^ do begin
ps:=produitScalaire3D(xn,yn,zn,XperpDeFace,YperpDeFace,ZperpDeFace);
if ps<0 then begin xn:=-xn;yn:=-yn;zn:=-zn;ps:=-ps;end;
if ps>1-1E-6 then begin TourneFigureRelatif(fig,1,0,0,0);{force la mise à jour}exit;end;
produitVectoriel(xn,yn,zn,XperpDeFace,YperpDeFace,ZperpDeFace,xn,yn,zn);
unitarise3D(xn,yn,zn);ang:=arcCos(ps)/NbFois;
for i:=1 to NbFois do begin TourneFigureRelatif(fig,xn,yn,zn,ang);temporise;end;
end;end;
{-----------------------------------------------------------------}
function glisseFigure(fig:PfigureGeospace;dx,dy:real):boolean;
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if changementDeCadrageInterdit then begin glisseFigure:=false;exit;end;
dx:=dx/largCadre;dy:=dy/hautCadre;
if (XorigRel+dx>1)or(XorigRel+dx<0)or(YorigRel+dy<0)or(YorigRel+dy>1)
	then begin glisseFigure:=false;exit;end;
XorigRel:=XorigRel+dx;YorigRel:=YorigRel+dy;
glisseFigure:=true;
initialisationCoefficientsPourDessin(fig);
for i:=premDessinable to NbOC do
	if (EL[i]<>nil)and(OC[i].genre<>ge_affichage) then
		disposeElementAdessiner(EL[i]);
prepareDessinEcran(fig);
miseAjourFenetre(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure AppliqueZOOM(fig:PfigureGeospace);
begin with fig^ do begin
initialisationCoefficientsPourDessin(fig);
ConstruitObjetsLiesAuZoom(fig);
redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
function CalculeAvecNouveauCadre(fig:PfigureGeospace):boolean;
{c'est le début de ce que faisait appliqueNouveauCadre mais
 sans le redessineBrutal}
var l,h:integer;i:byte;
begin with fig^ do begin if fenetre=0 then exit;
try if not figureDeGeoplace then getClientRect(fenetreControle,cadrePrincipal)
	else getClientRect(fenetre,CadrePrincipal);except
  initialisationCoefficientsPourDessin(fig);result:=false;exit;end;
	with cadrePrincipal do begin l:=right-left;h:=bottom-top;end;
  if not figureDeGeoplace then begin dec(l);dec(h);end;
	if (l<=0)or(h<=0)or((largCadre=l)and(hautCadre=h)) then begin result:=false;exit;end;
	largCadre:=l;hautCadre:=h;
  result:=true;
initialisationCoefficientsPourDessin(fig);
end;end;
{-----------------------------------------------------------------}
procedure AppliqueNouveauCadre(fig:PfigureGeospace);
begin with fig^ do begin  calculeAvecNouveauCadre(fig);
if not modeTrace or modeTraceAlaDemande then begin prepareDessinTournable(fig);
	prepareObjetsCachants(fig);end;
prepareDessinEcran(fig);miseAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}
function AgranditFigure(fig:PfigureGeospace;rapport:real):boolean;
begin with fig^ do begin AgranditFigure:=false;
if modetrace or modeTraceAlaDemande or changementDeCadrageInterdit then exit;
UxyzParRapportAfenetre:=UxyzParRapportAfenetre*rapport;AgranditFigure:=true;
appliqueZoom(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure repeintFigureGE(fig:PfigureGeospace;DCfourni:HDC);
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if bitmapAdessiner=nil then dessineFigureDansBitmapAdessiner(fig);
BitBlt(DCfourni,0,0,largCadre,hautCadre,bitmapAdessiner.Canvas.handle,0,0,SRCCOPY);
if not figureDeGeoplace then begin
	if fenetre=fenetreCourrier then SelectObject(DCfourni,createPen(ps_solid,1,bleuCR))
  	else SelectObject(DCfourni,createPen(ps_solid,1,cielCR));
  selectObject(Dcfourni,getStockObject(Null_brush));  
  Rectangle(DCfourni,0,0,largCadre-1,hautCadre-1);
  Rectangle(DCfourni,0,0,largCadre,hautCadre);
  deleteObject(selectObject(DCfourni,GetStockObject(black_Pen)));
  end;
end;end;
{-----------------------------------------------------------------}
procedure repeintFigureGEparNumero(numFig:integer;DCfourni:hDC);
begin if existeFigureDeNumero(numFig) then
	repeintFigureGE(tableDesFigures[numFig],DCfourni);end;
{-----------------------------------------------------------------}
procedure changeTaille(fig:PfigureGeospace;cadre:Trect);
begin with cadre do MoveWindow(fig^.fenetre,0,0,right-left,bottom-top,false);
AppliqueNouveauCadre(fig);end;
{-----------------------------------------------------------------}
function optionLettres(fig:PfigureGeospace):boolean;
var i:byte;
begin with fig^ do begin optionLettres:=true;
if not(cm_lettres in ensembleOptions) then begin optionLettres:=false;exit;end;
OkLettres:=not OkLettres;
for i:=premDessinable to NbOC do with OC[i],GD do if (genre=ge_point) and Adessiner
	and Anommer then begin prepareDessinTournableOC(fig,i);prepareDessinOC(fig,i);end;
miseAjourFenetre(fig);
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
function optionDessinRoxy(fig:PfigureGeospace):boolean;
begin with fig^ do begin optionDessinRoxy:=true;
if not(cm_oxyDessine in ensembleOptions)
	then begin optionDessinRoxy:=false;exit;end;
with OC[numRxyz],GD do if ADessiner then
	recoitStyle(Sty_NonDessine)	else recoitStyle(Sty_Dessine);
preparedessinTournableOC(fig,numo);preparedessinTournableOC(fig,numox);
preparedessinTournableOC(fig,numoy);preparedessinTournableOC(fig,numoz);
preparedessinOC(fig,numo);preparedessinOC(fig,numox);
preparedessinOC(fig,numoy);preparedessinOC(fig,numoz);
FigureModifiee:=true;miseAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}

procedure appliqueOrientationEtEnregistre(fig:PfigureGeospace;angV,angH,angF:real);
var i:byte;
begin appliqueOrientation(fig,angV,angH,angF);enregistreVue(fig);end;
{-----------------------------------------------------------------}
function vuePrecedente(fig:PfigureGeospace):boolean;
begin with fig^ do begin vuePrecedente:=false;if tableDesVues=nil then exit;
with tableDesVues^ do begin if numeroVue=1 then exit;
dec(numeroVue);with vue[numeroVue] do appliqueOrientation(fig,rotV,rotH,rotF);
vuePrecedente:=true;end;end;end;
{-----------------------------------------------------------------}
function vueSuivante(fig:PfigureGeospace):boolean;
begin with fig^ do begin vueSuivante:=false;if tableDesVues=nil then exit;
with tableDesVues^ do begin if numeroVue=numeroDerniereVue then exit;
inc(numeroVue);with vue[numeroVue] do appliqueOrientation(fig,rotV,rotH,rotF);
vueSuivante:=true;end;end;end;
{-----------------------------------------------------------------}
procedure SelectionneCoefPourHiMetric;
var ADC:HDC;
begin ADC:=GetDC(0);echelleAappliquer:=2540/GetDeviceCaps(ADC,LogPixelsX);
ReleaseDC(0,ADC);echelleSpecialeEnCours:=true;end;
{-----------------------------------------------------------------}
procedure copieVectoriseeWin32(fig:PfigureGeospace;NoirEtBlanc:boolean);
{portage : le métafichier Windows (EMF) est remplacé par une image SVG, accompagnée dans le
 presse-papiers d'une image PNG du même dessin (voir GPDesFig)}
var S:TSurfaceSVG;
begin with fig^,PblocDessin(blocAdessiner)^,GPtableDesVariablesPartagees^ do begin
S:=TSurfaceSVG.Create(largeurAimprimerCopier,HauteurAimprimerCopier);
DC:=S;copieEnCours:=true;
optionCopieNB:=NoirEtBlanc;
calculeCadresEcran(fig);
SetWindowOrgEx(DC,gaucheAimprimerCopier,hautAimprimerCopier,nil);{translation de l'origine}
setSaveDCautorise(false);dessineFigure(fig);setSaveDCautorise(true);
DC:=nil;copieEnCours:=false;optionCopieNB:=false;
calculeCadresEcran(fig);
S.CopieDansPressePapiers(largeurImageVoulueEnMM);S.Free;
end;end;
{-----------------------------------------------------------------}
procedure copieFigure(fig:PfigureGeospace;typeDeCopie:byte);
begin with fig^,PblocDessin(blocAdessiner)^,GPtableDesVariablesPartagees^ do begin
calculeCadreImpressionCopie(fig);
if typeDeCopie<>typCopie_BitmapCouleurNonAjustee then begin
	if copieImpressionLargeurImageDefaut then largeurImageVoulueEnMM:=copieImpressionMMdefaut
  else largeurImageVoulueEnMM:=
  	round(copieImpressionMMdefaut*largCadreImpressionCopie/CoefReelsPixels);
  end;
if typeDeCopie=typCopie_VectoriseeAutomatique then largeurImageVoulueEnMM:=LargeurCopieAutomatiqueMM;
case typeDeCopie of
	typCopie_BitmapCouleurAjustee:begin remplitBitmapImpressionCopie(bitmapAdessiner);
 		copieAjusteeBitmapFigureGeoplace;end;
  typCopie_BitmapCouleurNonAjustee:begin remplitBitmapImpressionCopie(bitmapAdessiner);
 		copieBitmapFigureGeoplace;end;
  else copieVectoriseeWin32(fig,typeDeCopie=typCopie_VectoriseeNoirEtBlanc);
  end;
end;end;
{-----------------------------------------------------------------}
function hmetadessin(fig:PfigureGeospace;Ajuster:boolean):Thandle; {D2}
var DClocal:HDC;
begin with fig^,PblocDessin(blocAdessiner)^ do begin result:=0;
if bitmapAdessiner=nil then exit;
DClocal:=createMetafile(nil);
bitblt(DClocal,0,0,bitmapAdessiner.width,bitmapAdessiner.height,
	bitmapAdessiner.canvas.handle,0,0,SRCcopy);
result:=closeMetaFile(DClocal);
end;end;
{-----------------------------------------------------------------}
procedure QuitteModeTrace(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin  
if not (modeTrace or modeTraceAlaDemande)then exit;
modeTrace:=false;modeTraceAlaDemande:=false;
for i:=premOC to NbOC do with OC[i].GD do
	donneesGroupees:=donneesGroupees and $EFFF;{bit 13 à 0}
disposeTracesTournables(tracesTournables);
miseAjourFenetre(fig);end;end;
{-----------------------------------------------------------------}
procedure PrepareTracesCommande(fig:PfigureGeospace;numCom:byte);
var i:byte;
begin with fig^,OC[numCom] do begin EnsSelectionTrace:=[];
for i:=1 to NoAn do include(EnsSelectionTrace,AN[NuAN+i-1]);end;end;
{-----------------------------------------------------------------}
procedure prepareObjetsALaisser(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin if EnsSelectionTrace=[] then exit;
for i:=1 to NbOC do if (i in EnsSelectionTrace) then
	with OC[i],GD do donneesGroupees:=donneesGroupees or $1000;{bit 13 à 1}
end;end;
{-----------------------------------------------------------------}
procedure prepareTraces(fig:PfigureGeospace);
begin with fig^ do begin if modeTrace or (EnsSelectionTrace=[]) then exit;
modeTrace:=true;NewTracesTournables(tracesTournables);
prepareObjetsAlaisser(fig);
end;end;
{-----------------------------------------------------------------}
procedure prepareTracesAlaDemande(fig:PfigureGeospace);
begin with fig^ do begin
if modeTraceAlaDemande or (EnsSelectionTrace=[]) then exit;
modeTraceAlaDemande:=true;NewTracesTournables(tracesTournables);
end;end;
{-----------------------------------------------------------------}
procedure completeAvecDescendants(fig:PfigureGeospace;var ens:byteSet);
var i:byte;ante:byteSet;
begin with fig^ do for i:=premOC to NbOC do if not(i in ens) then begin
ensembleAntecedents(fig,i,ante);if ante*ens<>[] then include(ens,i);end;end;
{-----------------------------------------------------------------}
procedure reconstruitEtRedessineAvecDescendants(fig:PfigureGeospace;
	ens:byteSet);
var i:byte;EnsAffichages:byteSet;j,k:byte;ens2:byteSet;Xprec,Yprec,Zprec:real;
begin with fig^ do begin if ens=[] then exit;
completeAvecDescendants(fig,ens);EnsAffichages:=[];
for i:=premOC to NbOC do if not(i in ens)and(OC[i].genre in[ge_affichage])
	and(pos('val(',alias(i))>0)and(OC[i].GD.Adessiner) then include(ens,i);
for i:=premOC to NbOC do if i in ens then begin construitObjet(fig,i);
	if OC[i].genre=ge_affichage then include(ensAffichages,i);end;
{s'occuper ici de recoller si possible les points collés}
for j:=premOC to NbOC do with OC[j] do if (code=cm_pointLibre)and(numeroAimant<>0)
	and(numeroAimant in ens)and not OC[numeroAimant].HS
	and not pointsConfondus(fig,j,numeroAimant) then begin
	Xprec:=CR[nuCR];Yprec:=CR[nuCR+1];Zprec:=CR[nuCR+2];
	ens2:=[j];completeAvecDescendants(fig,ens2);
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);CR[nuCR+2]:=CR3(numeroAimant);
	for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
	if not OC[numeroAimant].HS and pointsConfondus(fig,j,numeroAimant) then
		{on accepte}ens:=ens+ens2
	else begin {on renonce et on remet comme avant}
		CR[nuCR]:=Xprec;CR[nuCR+1]:=Yprec;CR[nuCR+2]:=Zprec;
		for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
		end;
	end;
{fin du traitement des points collés}
{for i:=premOC to NbOC do with OC[i] do
	if (genre=ge_courbe)and(nuCdr in ens)and GD.Adessiner and not(i in ens) then
		construitObjet(fig,i);}
partiesCachantesModifiees:=false;
if vuePlanIsole then controleSiPlanIsoleModifie(fig);
for i:=premOC to NbOC do with OC[i] do
	if dessinable {and(genre<>ge_affichage)}
		and((i in ens) or((nuCdr<>0)and(nuCdr in ens)))
	 then begin prepareDessinTournableOC(fig,i);include(ens,i);end;
metAjourGeneralDansPlanIsole(fig);
if partiesCachantesModifiees then begin prepareObjetsCachants(fig);
	if tracesTournables<>nil then prepareDessinToutesLesTraces(fig);
  for i:=premDessinable to NbOC do with OC[i] do if dessinable then prepareDessinOC(fig,i);
  miseAjourFenetre(fig);
end else begin
	if tracesTournables<>nil then prepareDessinNouvellesTraces(fig);
   for i:=premOC to NbOC do if not(i in ens)and(OC[i].genre in[ge_point])
	and(pos('val(',alias(i))>0)and(OC[i].GD.Adessiner) then include(ens,i);
	for i:=premOC to NbOC do with OC[i] do if dessinable and
	((i in ens)
  or((OC[i].GD.numRouge>0)and(OC[i].GD.numRouge in ens))
  or((OC[i].GD.numVert>0)and(OC[i].GD.numVert in ens))
  or((OC[i].GD.numBleu>0)and(OC[i].GD.numBleu in ens)))
   then prepareDessinOC(fig,i);
	calculeCadresEcran(fig);
  miseAjourFenetre(fig);end;
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure agite(fig:PfigureGeospace;ens:byteSet;var coef:array40real;
	enDessinant:boolean);
var i,numCR:byte;
begin with fig^ do begin if ens=[] then exit;numCR:=1;
for i:=premOC to NbOC do if i in ens then with OC[i] do begin
	case code of
		cm_PointLibre:begin CR[nuCR]:=coef[numCR];inc(numCR);
			CR[nuCR+1]:=coef[numCR];inc(numCR);CR[nuCR+2]:=coef[numCR];inc(numCR);end;
		cm_PointAcoordonneesEntieres:begin CR[nuCR+3]:=coef[numCR];
			inc(numCR);CR[nuCR+4]:=coef[numCR];inc(numCR);CR[nuCR+5]:=coef[numCR];inc(numCR);end;
		cm_PointMobileDansPlan,cm_pointLibreDansPolygone,cm_pointLibreSurSphere:begin
			 CR[nuCR+3]:=coef[numCR];inc(numCR);CR[nuCR+4]:=coef[numCR];inc(numCR);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
			begin CR[nuCR+3]:=coef[numCR];inc(numCR);end;
		cm_VariableEntiere,cm_VariableReelle:
			begin CR[nuCR+3]:=coef[numCR];inc(numCR);end;
		cm_VariableEntiereLibre,cm_VariableReelleLibre:
			begin CR[nuCR]:=coef[numCR];inc(numCR);end;
	end;{of case}
if numCR>39 then exit;
end;{for}
if enDessinant then
	reconstruitEtRedessineAvecDescendants(fig,ens)
else begin completeAvecDescendants(fig,ens);
	for i:=premOC to NbOC do if i in ens then construitObjet(fig,i);end;
end;end;
{-----------------------------------------------------------------}
procedure litCoef(fig:PfigureGeospace;ens:byteSet;var coef:array40real;var NbCoef:byte);
var i,numCR:byte;
begin with fig^ do begin numCR:=1;
for i:=premOC to NbOC do if i in ens then with OC[i] do begin
	case code of
		cm_PointLibre:begin coef[numCR]:=CR1(i);inc(numCR);
			coef[numCR]:=CR2(i);inc(numCR);	coef[numCR]:=CR3(i);inc(numCR);end;
		cm_PointMobileDansPlan,cm_pointLibreDansPolygone,cm_pointLibreSurSphere:begin
			coef[numCR]:=CR4(i);inc(numCR);coef[numCR]:=CR5(i);inc(numCR);end;
		cm_PointAcoordonneesEntieres:begin coef[numCR]:=CR4(i);
			inc(numCR);coef[numCR]:=CR5(i);inc(numCR);coef[numCR]:=CR6(i);inc(numCR);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
			begin coef[numCR]:=CR4(i);inc(numCR);end;
		cm_VariableEntiere,cm_VariableReelle:
			begin coef[numCR]:=CR4(i);inc(numCR);end;
		cm_VariableEntiereLibre,cm_VariableReelleLibre:
			begin coef[numCR]:=CR1(i);inc(numCR);end;
	end;{of case}

if numCR>39 then begin nbcoef:=39;exit;end;
end;{for}nbcoef:=numcr-1;
end;end;
{-----------------------------------------------------------------}
procedure basculeTaille(fig:PfigureGeospace);
begin with fig^ do AvoirDeLoin:=not AvoirDeLoin;redessineBrutal(fig);end;
{-----------------------------------------------------------------}
function enregistreImageVectorisee(fig:PfigureGeospace;NomFichImage:Pchar):boolean;
{portage : image SVG au lieu du métafichier EMF}
var S:TSurfaceSVG;
begin with fig^,PblocDessin(blocAdessiner)^,GPtableDesVariablesPartagees^ do begin
S:=TSurfaceSVG.Create(LargeurAimprimerCopier,HauteurAimprimerCopier);
DC:=S;copieEnCours:=true;
calculeCadresEcran(fig);{pour faire le changement d'échelle sur les cadres de clipping}
SetWindowOrgEx(DC,gaucheAimprimerCopier,
	hautAimprimerCopier,nil);{translation de l'origine}
SetSaveDCautorise(false);dessineFigure(fig);SetSaveDCautorise(true);
DC:=nil;copieEnCours:=false;
calculeCadresEcran(fig);{remise en état des cadres de clipping}
result:=S.EnregistreImage(strpas(NomFichImage),0);
S.Free;
end;end;
{-----------------------------------------------------------------}
function enregistreTikz(fig:PfigureGeospace;NomFichImage:Pchar):boolean;
{portage : la figure n'est pas redessinée, ExportTikzEspace lit les objets préparés pour le dessin}
begin with fig^ do begin
copieEnCours:=true;calculeCadresEcran(fig);{cadres limités à la partie à copier}
result:=EcritTikzEspace(fig,strpas(NomFichImage));
copieEnCours:=false;calculeCadresEcran(fig);
end;end;
{-----------------------------------------------------------------}
procedure GEtailleTikz(numFig:integer;var largeur,hauteur:double);
var fig:PfigureGeospace;
begin fig:=tableDesFigures[numFig];calculeCadreImpressionCopie(fig);
with fig^ do begin copieEnCours:=true;calculeCadresEcran(fig);
with PblocDessin(blocAdessiner)^.cadreGraphique do begin
	largeur:=(right-left)/coefReelsPixels;hauteur:=(bottom-top)/coefReelsPixels;end;
copieEnCours:=false;calculeCadresEcran(fig);end;end;
{-----------------------------------------------------------------}
function GEcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
var fig:PfigureGeospace;
begin fig:=tableDesFigures[numFig];calculeCadreImpressionCopie(fig);
with fig^ do begin copieEnCours:=true;calculeCadresEcran(fig);
result:=CodeTikzEspace(fig,options);
copieEnCours:=false;calculeCadresEcran(fig);end;end;
{-----------------------------------------------------------------}
function GEenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
var suff:mot;
begin with tableDesFigures[numFig]^,GPtableDesVariablesPartagees^ do begin
calculeCadreImpressionCopie(tableDesFigures[numFig]);
suff:=majuscule(copy(NomFichImage,length(nomFichImage)-3,4));
if suff='.JPG' then begin remplitBitmapImpressionCopie(PblocDessin(blocAdessiner)^.bitmapAdessiner);
	result:=enregistreImageJpegFigureGeoplace(NomFichImage);end
else if (suff='.SVG')or(suff='.EMF') then {portage : SVG, ou EMF écrit par EcritureEMF}
	result:=enregistreImageVectorisee(tableDesFigures[numFig],NomFichImage)
else if suff='.TEX' then {portage : dessin TikZ pour LaTeX}
	result:=enregistreTikz(tableDesFigures[numFig],NomFichImage)
else result:=false;
end;end;
{-----------------------------------------------------------------}
initialization
dessinPartiel:=false;curseurPrecedent:=0;sablierEnCours:=false;
echelleSpecialeEncours:=false;echelleAappliquer:=1;
epaisseurPoint:=1;passageEnGrosCaracteres:=false;
finalization
memoBande.Free;
end.
