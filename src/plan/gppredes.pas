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
{version delphi du 05-01-2003}
unit GPpreDes;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,classes,graphics,SysUtils,GCconst,GPconst,baseType,BaseProc,
	Arbana,Desexp,Destext,GPbasCal,Gpenscm,GPnumero,GPType,GPconstr,fenExpr,GPAnobj, Types, WinCompat, SurfaceDessin, SurfaceBGRA;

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
			typ_curseur=12;{portage : curseur d'une variable, dans la zone des affichages}
			typ_cadre=11;
			ge_droiteGraduee=50;
			ge_curseur=51;
const maxTracesCourbe=100;
			maxTracesPoint={1}5000;
			maxTracesLigne=200;
			maxTracesArc=100;
			maxTracesPolygone=400;


type PpointAdessiner=^TpointAdessiner;
		 TpointAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 Pt:Tpoint;{positions du point et du nom}
			 Pn:Tpoint{Trect};
			 nomD:shortString;
       avecAlias:boolean;
			 end;{17 octets}

		 PsimpleAdessiner=^TsimpleAdessiner;
		 TsimpleAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 P1,P2:Tpoint;
			 end;{12 octets pour ligne, cercle, rectangle}

		 TarrayPC=array[1..NbPCmaxPC] of TpointDeCourbe;

		 PcourbeAdessiner=^TcourbeAdessiner;
		 TcourbeAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 NbPt:word;
			 pcd:TarrayPC;
			 end;{5+5*NbPCmaxPC octets}

			TindicationChiffree=record
				texte:chaine10;
				placeMarque:Tpoint;
				directionAxe:byte;
	{1 vertical 2 horizontal 3 fortement montant 4 fortement descendant
	 5 faiblement montant 6 faiblement descendant}
			end;{19 octets}

		 PrepereAdessiner=^TrepereAdessiner;
		 TrepereAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 P1,P2,P3,P4:Tpoint;{P1P2 axe des abscisses, P3P4 axe des ordonnées}
			 NbG1,NbG2:word;{nombre de graduation dans chaque sens}
			 XG1,XG2,YG1,YG2:integer;{amplitude des graduations}
			 Pt1,Pt2:array[1..50] of Tpoint;{points de départ pour au maximum
						50 graduations ou ligne de quadrillage dans chaque sens}
			 NbChif:byte;
			 chif:array[1..20] of TindicationChiffree;
       quadrillageAdapteAuChiffrage:boolean;
       chiffrageHorizontalEnBordure:boolean;
       chiffrageVerticalEnBordure:boolean;
       pasExact1,pasExact2:real;{portage : écart entre deux graduations sur chaque axe, pour l'export TikZ}
			 end;{600 octets}

	 PdroitegradueeAdessiner=^TdroiteGradueeAdessiner;
	 TdroitegradueeAdessiner=record
		 EGD:TgroupeDessin;
		 EnuCdr:byte;
		 typ:byte;
		 P1,P2:Tpoint;{extrémités de l'axe}
		 directionAxe:byte;{code de 1 à 6}
		 Pt1:array[1..50] of Tpoint;{graduations ordinaires}
		 NbG1:byte;{nombre de graduations ordinaires}
		 NbChif:byte;{nombre de graduations chiffrées}
		 placeMarque:array[1..10] of Tpoint;
		 texte:array[1..10] of chaine10;
	 end;{300 octets}

		 PpolygoneAdessiner=^TpolygoneAdessiner;
		 TpolygoneAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 NbPt:word;
			 Pt:array40Pt;
			 {casDemiPlan,avecBordure:boolean;}
			 end;{174 octets}

		 ParcAdessiner=^TarcAdessiner;
		 TarcAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 X1,Y1,X2,Y2,X3,Y3,X4,Y4:integer;
			 end;{20 octets}

		 PaffichageAdessiner=^TaffichageAdessiner;
		 TaffichageAdessiner=record
			 EGD:TgroupeDessin;
			 EnuCdr:byte;
			 typ:byte;
			 xG,yH:integer;{coordonnées écran du coin haut-gauche de l'affichage}
			 largeurAffichage,hauteurAffichage,yHautAffichage:integer;
			 texteAafficher:shortString;
			 {portage : pour un curseur (typ_curseur), dont la barre est à gauche du texte ; positions
			 par rapport à xG,yH}
			 xBarre1,xBarre2,yBarre,xBouton,rayonBouton,xTexte,yTexte:integer;
			 avecBouton,boutonLibre:boolean;
			end;

		 Tcadre=record
			 rec:Trect;
			 cadreHS:boolean;
			 end;

		 PBlocDessin=^TBlocDessin;
		 TblocDessin=record
			 cadreNumerique,cadreGraphique,cadreTotal,cadreTotalAvecBordure:Trect;
       phraseHistorique:ANSIstring;
       largeurHistorique,auDessusHistorique,auDessousHistorique,
       hauteurHistorique,ligneHistorique,hautHistorique,basHistorique:integer;
       OkSyntaxHistorique:boolean;
			 EL:array[4..255] of  Pointer;{4x252=1004 octets}
			 cadre:array[premOC..255] of Tcadre;{Si l'élément construit numéro i n'est
					pas un cadre, cadre[i] est HS...pas très économique mais pratique}
       bitmapAdessiner:Tbitmap;
       surfaceAdessiner:TSurfaceDessin;{portage : image où la figure est dessinée, recopiée ensuite dans bitmapAdessiner}   
			 end;
					{14x200+4x400=5200 octets}

type
	PpointArafraichir=^TpointArafraichir;
	TpointArafraichir=record NbTraces,numProchain:integer;
		X1,Y1,coulTrace:array[1..maxTracesPoint] of integer;end;

	PligneArafraichir=^TligneArafraichir;{ou cercle,rectangle,cadre}
	TligneArafraichir=record NbTraces,numProchain:integer;
		X1,Y1,X2,Y2,coulTrace:array[1..maxTracesLigne] of integer;end;

	ParcArafraichir=^TarcArafraichir;
	TarcArafraichir=record NbTraces,numProchain:integer;
		Z1,T1,Z2,T2,Z3,T3,Z4,T4,coulTrace:array[1..maxTracesArc] of integer;end;

	PpolygoneArafraichir=^TpolygoneArafraichir;
	TpolygoneArafraichir=record NbTraces,numProchain:integer;
		NbPtR:array[1..maxTracesPolygone] of byte;
    coulTrace:array[1..maxTracesPolygone] of integer;
		PtR:array[1..maxTracesPolygone] of array40Pt;end;

	PUneCourbeArafraichir=^TUneCourbeArafraichir;
		 TUneCourbeArafraichir=record NbPtR:word;
			 pcdR:TarrayPC;end;

	PcourbeArafraichir=^TcourbeArafraichir;
	TcourbeArafraichir=record NbTraces,numProchain:integer;
    coulTrace:array[1..maxTracesCourbe] of integer;
		courbe:array[1..maxTracesCourbe] of PUneCourbeArafraichir;end;
{-----------------------------------------------------------------}
		 PtracesArafraichir=^TtracesArafraichir;
		 TtracesArafraichir=record
      {pour les traces en bitmap}
    	TracesBitMap,OldTracesBitMap:hBitMap;
    	TracesDC:TSurfaceDessin;largTraces,HautTraces:integer;
      correctionEnCours:boolean;
			ElAraf:array[premOC..255] of pointer;
			NombreDeTraces:word;
			end;

var deplacementAffichageEnCours:boolean;numeroAffichageAdeplacer:byte;
		{variables utilisées par GPsouris}
		dessinPartiel:boolean;
		decalageHorizontal,decalageVertical:integer;{si dessin partiel}
		{utilisés pour du simple dessin dans un DC
		par la procédure dessineFigureDapresTexte de GPcharge}
		echelleSpecialeEnCours:boolean;echelleAappliquer:real;
			{pour un changement d'échelle dans une copie ou une impression}
    tireteAlaMainAvenir:boolean;
		largCadreImpressionCopie,hautCadreImpressionCopie:integer;
		coinGaucheImpressionCopie,coinHautImpressionCopie:integer;
		nouveau:pointer;
    enregistrementTraceEnCours:boolean;

function dansZoneDesAffichages(var obj:TobjetConstruit):boolean;
procedure calculeCadresEcran(fig:PfigureGeoplan);
procedure DessineObjet(fig:PfigureGeoplan;num:byte);
procedure DessineFondFigure(fig:PfigureGeoplan);
procedure dessineFigure(fig:PfigureGeoplan);
procedure newElementAdessiner(genre:byte;var P:pointer);
procedure disposeElementAdessiner(var P:pointer);
procedure disposeElementArafraichir(fig:PfigureGeoplan;num:byte;var P:pointer);
procedure newElementArafraichir(fig:PfigureGeoplan;num:byte;var P:pointer);
procedure calculeCadreTotal(fig:PfigureGeoplan);
procedure appliqueEchelleX(var X:integer);
procedure dimNomEcran(nom:chaine10;var largeur,hauteur:integer);
procedure rafraichitTraces(fig:PfigureGeoplan);
procedure calculeCadreImpressionCopie(fig:PfigureGeoplan);

implementation


var coefreglage:real;
    passageEnGrosCaracteres:boolean;
		cadreEnCours:Trect;
		epaisseurPoint:integer;
    

							{**********  COULEUR *********}
{procedure concernant la couleur qui tient compte du fond}
function AdapteCouleurRVB(color:integer):longInt;
begin if not tableDesVariablesPartagees^.fondNoirDansGeoplace then result:=color
	else case color of
		BlancCR:result:=NoirFR;
		NoirFR:result:=BlancCR;
	 {pour l'instant, on ne change que blanc et noir selon la couleur du fond,
		éventuellemnt il faudra en changer d'autres.}
		else    result:=color;end;
end;
{-----------------------------------------------------------------}

{********* Bloc de Programme concernant le mode TRACE  ***********}


procedure newElementArafraichir(fig:PfigureGeoplan;num:byte;var P:pointer);
var i:word;
begin if P=nil then with fig^ do begin
case OC[num].genre of
	ge_point:P:=new(PpointArafraichir);
	ge_droite,ge_demidroite,ge_segment,ge_cadre,ge_rectangle,ge_cercle:
		P:=new(PligneArafraichir);
	ge_polygone,ge_demiPlan:P:=new(PpolygoneArafraichir);
	ge_courbe:begin P:=new(PcourbeArafraichir);
		with PcourbeArafraichir(P)^ do for i:=1 to maxTracesCourbe do
			courbe[i]:=nil;end;
	ge_arc:P:=new(ParcArafraichir);
	end;
with PpointArafraichir(P)^ do begin NbTraces:=0;numProchain:=1;end;
end;end;
{-----------------------------------------------------------------}
procedure disposeElementArafraichir(fig:PfigureGeoplan;num:byte;var P:pointer);
var i:word;
begin if P<>nil then with fig^ do begin
case OC[num].genre of
	ge_point:dispose(PpointArafraichir(P));
	ge_droite,ge_demidroite,ge_segment,ge_cadre,ge_rectangle,ge_cercle:
		dispose(PligneArafraichir(P));
	ge_polygone,ge_demiPlan:dispose(PpolygoneArafraichir(P));
	ge_courbe:begin with PcourbeArafraichir(P)^ do
		for i:=1 to maxTracesCourbe do if courbe[i]<>nil then begin
			dispose(courbe[i]);courbe[i]:=nil;end;
		dispose(PcourbeArafraichir(P));end;
	ge_arc:dispose(ParcArafraichir(P));
	end;
P:=nil;
end;end;
{-----------------------------------------------------------------}

	 {******  PROCEDURES DE TRACE  (indépendantes de la figure) }

procedure lineTireteAlaMain(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
const lTiret=3;
var lseg,dm,m:real;X,Y,dX,dY:integer;
begin lseg:=hypot(X2-X1,Y2-Y1);
if lseg<lTiret then begin moveTo(DC,X1,Y1);lineTo(DC,X2,Y2);exit;end;
dm:=3*lTiret/lseg;dX:=round((X2-X1)*lTiret/lseg);dY:=round((Y2-Y1)*lTiret/lseg);
m:=0;
while m+dm/3<1 do begin X:=round(X1+m*(X2-X1));Y:=round(Y1+m*(Y2-Y1));
	moveTo(DC,X,Y);lineTo(DC,X+dX,Y+dY);m:=m+dm;end;
if m<1 then begin  X:=round(X1+m*(X2-X1));Y:=round(Y1+m*(Y2-Y1));
	moveTo(DC,X,Y);lineTo(DC,X2,Y2);end;
end;
{-----------------------------------------------------------------}
procedure line(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer);
begin
if tireteAlaMainAvenir then lineTireteAlamain(DC,X1,Y1,X2,Y2) else begin
moveTo(DC,X1,Y1);lineTo(DC,X2,Y2);end;end;
{-----------------------------------------------------------------}
{procedure biline(DC:TSurfaceDessin;X1,Y1,X2,Y2,X3,Y3:integer);
begin line(DC,X1,Y1,X2,Y2);lineTo(DC,X3,Y3);end;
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


	 {******  PROCEDURES UTILITAIRES ******}

procedure PrendCrayonPourLigne(fig:PfigureGeoplan;var GD:TgroupeDessin;col:longint);
var ancienCrayon:Hpen;epaisseur,style:integer;
begin with fig^,GD do begin epaisseur:=epaisseurCrayon;
style:=styleCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
if (style=ps_dot) then begin tireteAlaMainAvenir:=true;
	style:=ps_solid;end;
if impressionEncours and(styleCrayon=ps_dot) then epaisseur:=0;
ancienCrayon:=SelectObject(DCdeLaFigure,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure PrendCrayonPourPoint(fig:PfigureGeoplan;epaisseur:integer;col:longint);
var ancienCrayon:Hpen;
begin with fig^ do begin
	epaisseurPoint:=epaisseur;
	if AvoirDeLoin then epaisseurPoint:=2*epaisseurPoint;
	ancienCrayon:=SelectObject(DCdeLaFigure,createPen(ps_Solid,epaisseurPoint,col));
	if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;
end;
{-----------------------------------------------------------------}
procedure PrendCrayon(fig:PfigureGeoplan;var GD:TgroupeDessin;col:longint);
var ancienCrayon:Hpen;epaisseur,style:integer;
begin with fig^,GD do begin epaisseur:=epaisseurCrayon;
style:=styleCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
if (style=ps_dot) then begin tireteAlaMainAvenir:=true;
	style:=ps_solid;end;
if styleCrayon=ps_dot then if impressionEnCours then epaisseur:=0 else epaisseur:=1;
ancienCrayon:=SelectObject(DCdeLaFigure,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure PrendCrayonPourCercle(fig:PfigureGeoplan;var GD:TgroupeDessin;col:longint);
var ancienCrayon:Hpen;epaisseur,style:integer;
begin with fig^,GD do begin epaisseur:=epaisseurCrayon;
style:=styleCrayon;
if AvoirDeLoin then epaisseur:=2*epaisseur;
if impressionEncours and(styleCrayon=ps_dot) then epaisseur:=0;
ancienCrayon:=SelectObject(DCdeLaFigure,createPen(style,epaisseur,col));
if crayonCree then deleteObject(ancienCrayon);crayonCree:=true;end;end;
{-----------------------------------------------------------------}
procedure RendCrayon(fig:PfigureGeoplan);
begin with fig^ do if crayonCree then begin crayonCree:=false;
	deleteObject(selectObject(DCdeLaFigure,GetStockObject(black_Pen)));end;end;
{-----------------------------------------------------------------}
procedure appliqueEchelleX(var X:integer);
begin X:=roundSecurite(X*echelleAappliquer);end;
{-----------------------------------------------------------------}
(*procedure PrendPinceauPourPoint(fig:PfigureGeoplan;col:longInt;epaisseur:integer);
var ancienPinceau:Hbrush;pinceau:TlogBrush;
begin with fig^ do with pinceau do begin
epaisseurPoint:=epaisseur-1;if epaisseurPoint=0 then exit;
{if echelleSpecialeEnCours and (EchelleAAppliquer>1) then appliqueEchelleX(epaisseurPoint);}
lbStyle:=bs_Solid;lbHatch:=0;lbColor:=col;
ancienPinceau:=SelectObject(DC,createBrushIndirect(pinceau));
if pinceauCree then deleteObject(ancienPinceau);pinceauCree:=true;end;end;
*){-----------------------------------------------------------------}
procedure PrendPinceau(fig:PfigureGeoplan;var GD:TgroupeDessin;col:longint);
var ancienPinceau:Hbrush;pinceau:TlogBrush;
begin with fig^ do with pinceau do with GD do begin
lbStyle:=stylePinceau;lbHatch:=styleHachures;
if PleinCoulFond then begin
  if chaineCouleurFond<>'' then lbcolor:=couleurFondParTexte
		else lbColor:=CouleurFond
end else lbColor:=col;     {D2}
ancienPinceau:=SelectObject(DCdeLaFigure,createBrushIndirect(pinceau));
if pinceauCree then deleteObject(ancienPinceau);pinceauCree:=true;end;end;
{-----------------------------------------------------------------}
procedure RendPinceau(fig:PfigureGeoplan);
var ancienPinceau:Hbrush;
begin with fig^ do begin
ancienPinceau:=selectObject(DCdeLaFigure,GetStockObject(null_Brush));
if pinceauCree then deleteObject(ancienPinceau);pinceauCree:=false;end;end;
{-----------------------------------------------------------------}
procedure marqueNom(DC:TSurfaceDessin;Xnom,Ynom:integer;nom:mot;casAffichage,enGros:boolean);
var posi,dcai:byte;{dernier caractère avant indice}ColExp:integer;TypExp:FontType;
begin  TypExp:=gras;ColExp:=couleurTexte;
if casAffichage then begin 
	if passageEnGrosCaracteres then begin
		if enGros then GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleGeante,TypExp,ColExp)
		else GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleGrande,TypExp,ColExp)
	end else GEexpFormTailleTypCol(DC,nom,Xnom/larg,
		Ynom/haut,tailleNormale,normal,ColExp);
	exit;end;
if (length(nom)>1)and(nom[2] in ['''','"']) then dcai:=2 else dcai:=1;
emessG(DC,copy(nom,1,dcai),Xnom,Ynom);if dcai<length(nom) then
		emessG(DC,copy(nom,dcai+1,length(nom)-dcai),Xnom+larg,Ynom+haut/2);end;
{-----------------------------------------------------------------}
procedure appliqueEchelleXY(var X,Y:integer);
begin appliqueEchelleX(X);appliqueEchelleX(Y);end;
{-----------------------------------------------------------------}
procedure appliqueEchellePt(var Pt:Tpoint);
begin appliqueEchelleXY(Pt.x,Pt.y);end;
{-----------------------------------------------------------------}
procedure appliqueEchellePC(pc:TpointDeCourbe;var X,Y:integer);
begin with pc do begin if echelleSpecialeEnCours then begin
	X:=roundSecurite(XecR*echelleAappliquer);Y:=roundSecurite(YecR*echelleAappliquer);end
	else begin X:=Xec;Y:=Yec;end;end;end;
{-----------------------------------------------------------------}


		{***  CREATIONS DESTRUCTIONS DES ELEMENTS A DESSINER  ***}

procedure newElementAdessiner(genre:byte;var P:pointer);
begin if P=nil then case genre of
	ge_point:P:=new(PpointAdessiner);
	ge_polygone,ge_demiPlan:P:=new(PpolygoneAdessiner);
	ge_courbe:P:=new(PcourbeAdessiner);
	ge_repere:P:=new(PrepereAdessiner);
	ge_arc:P:=new(ParcAdessiner);
	ge_affichage,ge_curseur:P:=new(PaffichageAdessiner);
	ge_droiteGraduee:P:=new(PdroiteGradueeAdessiner);
	else P:=new(PsimpleAdessiner);
end;end;
{-----------------------------------------------------------------}
procedure disposeElementAdessiner(var P:pointer);
begin if P<>nil then case PsimpleAdessiner(P)^.typ of
	typ_point:dispose(PpointAdessiner(P));
	typ_polygone:dispose(PpolygoneAdessiner(P));
	typ_courbe:dispose(PcourbeAdessiner(P));
	typ_repere:dispose(PrepereAdessiner(P));
	typ_arc:dispose(ParcAdessiner(P));
	typ_affichage,typ_curseur:dispose(PaffichageAdessiner(P));
	typ_droiteGraduee:dispose(PdroitegradueeAdessiner(P));
	else dispose(PsimpleAdessiner(P));
end;P:=nil;end;
{-----------------------------------------------------------------}


		{***  GESTION DES CADRAGES  ***}

procedure calculeCadreTotal(fig:PfigureGeoplan);
var i:byte;g,d,b,h:longint;{cadreLocal:byte;}
begin with fig^,PblocDessin(blocAdessiner)^,cadreTotal do begin
left:=0;top:=0;right:=largCadre;bottom:=hautCadre;
cadreTotalAvecBordure:=cadreTotal;
if not figureDeGeoplace and(fenetre<>fenetreControle) then begin
  inc(left);inc(top);dec(right,2);dec(bottom,2);end;
if CopieEnCours or ImpressionEnCours then begin
	if CadreImpressionCopieAffiche then with CadreImpressionCopie do begin
		{on corrige le cadre total pour se limiter au cadre choisi}
		g:=round(XG*largCadre);b:=round(YD*hautCadre);
		d:=round(XD*largCadre);h:=round(YG*hautCadre);
		if g>0 then left:=g;if d<largCadre then right:=d;
		if h>0 then top:=h;if b<bottom then bottom:=b;
    if copieEnCours or impressionEnCours then begin
      inc(left,4);inc(top,4);dec(bottom,2);dec(right,2);
    	end;{pour pas avoir la bordure}
    end else if copieImpressionCadreDefaut>0 then begin
		g:=Xecra(CR1(copieImpressionCadreDefaut));b:=Yecra(CR2(copieImpressionCadreDefaut));
		d:=Xecra(CR3(copieImpressionCadreDefaut));h:=Yecra(CR4(copieImpressionCadreDefaut));
		if g>0 then left:=g;if d<largCadre then right:=d;
		if h>0 then top:=h;if b<bottom then bottom:=b;
    end;
end;
largCadreImpressionCopie:=right-left+1;
if largCadreImpressionCopie<largCadre then inc(largCadreImpressionCopie);
hautCadreImpressionCopie:=bottom-top+1;
coinGaucheImpressioncopie:=left;coinHautImpressionCopie:=top;
end;end;
{-----------------------------------------------------------------}
procedure calculeCadreImpressionCopie(fig:PfigureGeoplan);
var g,d,b,h:integer;
begin with fig^,tableDesVariablesPartagees^ do begin
g:=0;h:=0;d:=largCadre;b:=hautCadre;
if CadreImpressionCopieAffiche then with CadreImpressionCopie do begin
	g:=round(XG*largCadre);b:=round(YD*hautCadre);
	d:=round(XD*largCadre);h:=round(YG*hautCadre);
  inc(g,4);inc(h,4);dec(b,3);dec(d,3);{pour pas avoir la bordure}
end else if NumCadreCopieImpressionEnCours>0 then begin
  g:=Xecra(CR1(NumCadreCopieImpressionEnCours));
  b:=Yecra(CR2(NumCadreCopieImpressionEnCours));
	d:=Xecra(CR3(NumCadreCopieImpressionEnCours));
  h:=Yecra(CR4(NumCadreCopieImpressionEnCours));
  end;
if g<0 then g:=0;if h<0 then h:=0;if d>largCadre then d:=largCadre;
if b>hautCadre then b:=hautCadre;
coinGaucheImpressioncopie:=g;coinHautImpressionCopie:=h;
largCadreImpressionCopie:=d-g+1;hautCadreImpressionCopie:=b-h+1;
gaucheAimprimerCopier:=g;{en pixel écran}
HautAimprimerCopier:=h; {en pixel écran}
LargeurAimprimerCopier:=d-g+1; {en pixel écran}
HauteurAimprimerCopier:=b-h+1; {en pixel écran}
numCadreCopieImpressionEnCours:=0;
end;end;
{-----------------------------------------------------------------}
procedure calculeCadresEcran(fig:PfigureGeoplan);
var i:byte;g,d,b,h:longint;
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
	if echelleSpecialeEnCours then
		corrigeSpecial(cadreNumerique) else corrige(cadreNumerique);
end;
with cadreGraphique do begin left:=cadreTotal.left;
	if Ycloison=0 then top:=cadreTotal.top
	else if ycloison>cadretotal.top then top:=Ycloison+2
	else top:=cadreTotal.top;
	right:=cadreTotal.right;bottom:=cadreTotal.bottom;end;
for i:=premOC to NbOC do with OC[i] do with cadre[i] do begin
 cadreHS:=not(genre=ge_cadre) or HS;
 if cadreHS then continue;
 g:=Xecra(CR1(i));b:=Yecra(CR2(i));
 d:=Xecra(CR3(i));h:=Yecra(CR4(i));if h<yCloison+2 then h:=yCloison+2;
 with cadreGraphique do begin if g<left then g:=left;if h<Top then h:=Top;
		if d>right then d:=right;if b>bottom then b:=bottom;end;
 cadreHS:=(d<=g)or(b<=h);
 if not cadreHS then with rec do begin left:=g;top:=h;right:=d;bottom:=b;
	corrige(rec);end;
end;
if EchelleSpecialeEnCours then corrigeSpecialH(cadreGraphique) else corrige(cadreGraphique);
corrige(cadreTotal);
end;end;
{-----------------------------------------------------------------}
procedure rendCadrePrincipal(fig:PfigureGeoplan);
begin with fig^ do begin
if cadreDessin<>0 then deleteObject(cadreDessin);cadreDessin:=0;end;end;
{-----------------------------------------------------------------}
procedure placeChiffres(DC:TSurfaceDessin;texte:chaine10;directionAxe:byte;
												var placeTexte:Tpoint);
{à l'entrée, placeTexte doit correspondre au point sur l'axe}
var dimTex:longint;largeur,hauteur:word;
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
function codeDirectionAxe(XV,YV:real):byte;
begin if XV=0 then codeDirectionAxe:=1 {vertical} else
if YV=0 then codeDirectionAxe:=2 {horizontal} else
if abs(YV)>abs(XV){forte pente} then begin
if XV*YV>0{montant} then codeDirectionAxe:=3 else codeDirectionAxe:=4;
end else {faible pente}
if XV*YV>0{montant} then codeDirectionAxe:=5 else codeDirectionAxe:=6;end;
{-----------------------------------------------------------------}
procedure ecritTexteXY(DC:TSurfaceDessin;texte:mot;X,Y:integer);
begin emessG(DC,texte,X,Y);end;
{-----------------------------------------------------------------}
procedure ecritTexte(DC:TSurfaceDessin;texte:mot;place:Tpoint);
begin with place do ecritTexteXY(DC,texte,x,y);end;
{-----------------------------------------------------------------}

{**** Procédures de dessin corrigées par un éventuel changement d'échelle}

function pointDehors(X,Y:integer):boolean;
begin with cadreEnCours do
pointDehors:=(X<=left)or(X>=right)or(Y<=top)or(Y>=bottom);end;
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
procedure ecritTexteXYCorrige(DC:TSurfaceDessin;texte:mot;X,Y:integer);
begin if pointDehors(X,Y) then exit;if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
ecritTexteXY(DC,texte,X,Y);end;
{-----------------------------------------------------------------}
procedure ecritTexteCorrige(DC:TSurfaceDessin;texte:mot;place:Tpoint);
begin if pointDehors(place.X,place.Y) then exit;
if echelleSpecialeEnCours then with place do appliqueEchelleXY(X,Y);
ecritTexte(DC,texte,place);end;
{-----------------------------------------------------------------}
procedure ellipseCorrige(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer;Aremplir:boolean);
var cercleDecoupe:PcercleDecoupe;i:byte;oldPen:Thandle;
begin if echelleSpecialeEnCours then begin appliqueEchelleXY(X1,Y1);
	appliqueEchelleXY(X2,Y2);end;
new(cercleDecoupe);
with cercleDecoupe^ do begin casAremplir:=Aremplir;casArc:=false;
	XL:=X1;XR:=X2;YT:=Y1;YB:=Y2;rect:=cadreEnCours;
	interCercleRectangle(cercleDecoupe);
	if horsCadre then begin dispose(cercleDecoupe);exit;end;
	if entier then begin ellipse(DC,X1,Y1,X2,Y2);dispose(cercleDecoupe);exit;end;
	for i:=1 to NbArc do arc(DC,X1,Y1,X2,Y2,X1arc[i],Y1arc[i],X2arc[i],Y2arc[i]);
	if casAremplir then begin
		oldPen:=selectObject(DC,GetStockObject(null_pen));
		for i:=1 to NbArc do chord(DC,X1,Y1,X2,Y2,X1arc[i],Y1arc[i],X2arc[i],Y2arc[i]);
		if NbSom>2 then polygon(DC,sommet,NbSom);
		deleteObject(selectObject(DC,oldPen));
		end;
	end;
dispose(cercleDecoupe);end;
{-----------------------------------------------------------------}
procedure arcOuPieCorrige(DC:TSurfaceDessin;X1,Y1,X2,Y2,X3,Y3,X4,Y4:integer;Aremplir:boolean);
var cercleDecoupe:PcercleDecoupe;i:byte;oldPen:Thandle;
begin
if echelleSpecialeEnCours then begin appliqueEchelleXY(X1,Y1);
	appliqueEchelleXY(X2,Y2);appliqueEchelleXY(X3,Y3);appliqueEchelleXY(X4,Y4);
	end;
new(cercleDecoupe);
with cercleDecoupe^ do begin casAremplir:=Aremplir;casArc:=true;
	XL:=X1;XR:=X2;YT:=Y1;YB:=Y2;rect:=cadreEnCours;
	Xdeb:=X3;Ydeb:=Y3;Xfin:=X4;Yfin:=Y4;
	interCercleRectangle(cercleDecoupe);
	if horsCadre then begin dispose(cercleDecoupe);exit;end;
	if entier then begin if aRemplir then pie(DC,X1,Y1,X2,Y2,X3,Y3,X4,Y4)
		else arc(DC,X1,Y1,X2,Y2,X3,Y3,X4,Y4);
		dispose(cercleDecoupe);exit;end;
	for i:=1 to NbArc do arc(DC,X1,Y1,X2,Y2,X1arc[i],Y1arc[i],X2arc[i],Y2arc[i]);
	if casAremplir then begin
		if bord1Atracer then line(DC,X1B,Y1B,X2B,Y2B);
		if bord2Atracer then line(DC,X3B,Y3B,X4B,Y4B);
		oldPen:=selectObject(DC,GetStockObject(null_pen));
		for i:=1 to NbArc do chord(DC,X1,Y1,X2,Y2,X1arc[i],Y1arc[i],X2arc[i],Y2arc[i]);
		if NbSom>2 then polygon(DC,sommet,NbSom);
		deleteObject(selectObject(DC,oldPen));
		end;
	end;
dispose(cercleDecoupe);end;
{-----------------------------------------------------------------}
procedure rectangleCorrige(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer;Aremplir:boolean);
var rect1,rect2:Trect;oldPen:Thandle;
begin if echelleSpecialeEnCours then begin
	appliqueEchelleXY(X1,Y1);appliqueEchelleXY(X2,Y2);
end;
if Aremplir then begin
	with rect1 do begin
		if X1<X2 then begin left:=X1;right:=X2;end
			else begin left:=X2;right:=X1;end;
		if Y1<Y2 then begin top:=Y1;bottom:=Y2;end
			else begin top:=Y2;bottom:=Y1;end;
		end;
	if intersectRect(rect2,rect1,cadreEnCours) then begin
		oldPen:=selectObject(DC,GetStockObject(null_pen));
		with rect2 do rectangle(DC,left,top,right+1,bottom+1);
		selectObject(DC,oldPen);
		end;
  end;
lineSi(DC,X1,Y1,X2,Y1);lineSi(DC,X1,Y2,X2,Y2);
lineSi(DC,X1,Y1,X1,Y2);lineSi(DC,X2,Y1,X2,Y2);
end;
{-----------------------------------------------------------------}
procedure rectangleCorrigeSpecial(DC:TSurfaceDessin;X1,Y1,X2,Y2:integer;Aremplir,CopieImpression:boolean);
{on ne fait pas le changement sur Y2 en cas d'impression pour la zone des affichages}
var rect1,rect2:Trect;var oldPen:Thandle;
begin if echelleSpecialeEnCours then begin
	appliqueEchelleXY(X1,Y1);
	if CopieImpression then appliqueEchelleX(X2) else appliqueEchelleXY(X2,Y2);
end;
if Aremplir then begin
	with rect1 do begin
		if X1<X2 then begin left:=X1;right:=X2;end
			else begin left:=X2;right:=X1;end;
		if Y1<Y2 then begin top:=Y1;bottom:=Y2;end
			else begin top:=Y2;bottom:=Y1;end;
		end;
	if intersectRect(rect2,rect1,cadreEnCours) then begin    {D2}
		oldPen:=selectObject(DC,GetStockObject(null_pen));
		with rect2 do rectangle(DC,left,top,right+1,bottom+1);
		selectObject(DC,oldPen);
    end;
	end;
lineSi(DC,X1,Y1,X2,Y1);lineSi(DC,X1,Y2,X2,Y2);
lineSi(DC,X1,Y1,X1,Y2);lineSi(DC,X2,Y1,X2,Y2);
end;
{-----------------------------------------------------------------}
procedure polygonCorrige(DC:TSurfaceDessin;Pt:array40Pt;NbPt:integer;
	Aremplir,casDemiPlan,ferme:boolean;
	couleur:longint;fig:PfigureGeoplan);
var i:integer;Ptbis:array80Pt;NbPtBis:byte;St:string;
	procedure traceBords;
	var i:integer;
	begin if casDemiPlan and not ferme then exit;
	for i:=1 to NbPt-1 do lineSi(DC,Pt[i].x,Pt[i].y,Pt[i+1].x,Pt[i+1].y);
		lineSi(DC,Pt[NbPt].x,Pt[NbPt].y,Pt[1].x,Pt[1].y);end;
	procedure demiPlan;{non recoupé}
	begin rendCrayon(fig);
	if ferme then begin selectObject(DC,createPen(ps_solid,2,couleur));
		fig^.crayonCree:=true;polygon(DC,Pt,NbPt);rendCrayon(fig);end
	else begin selectObject(DC,getStockObject(null_pen));
		polygon(DC,Pt,NbPt);selectObject(DC,getStockObject(black_pen));end;
	end;
begin if echelleSpecialeEnCours then for i:=1 to NbPt do
	appliqueEchellePt(Pt[i]);
if not Aremplir then  traceBords
	else case interPolygoneRectangle(NbPt,Pt,Ptbis,NbPtbis,cadreEnCours) of
		0:{pas d'intersection}exit;
		1:{inclus}if casDemiPlan then demiPlan else polygon(DC,Pt,NbPt);
		2:{recoupé}begin rendCrayon(fig);
			selectObject(DC,getStockObject(null_pen));
			polygon(DC,PtBis,NbPtBis);
			if casDemiPlan then selectObject(DC,createPen(ps_solid,2,couleur))
				 else selectObject(DC,createPen(ps_solid,1,couleur));
			fig^.crayonCree:=true;traceBords;
			end;
		end;
end;
{-----------------------------------------------------------------}
procedure marqueNomCorrige(DC:TSurfaceDessin;X,Y:integer;nom:mot;alias,enGros:boolean);
begin if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
if pointDehors(X,Y) then exit;marqueNom(DC,X,Y,nom,alias,enGros);end;
{-----------------------------------------------------------------}
procedure marqueNomPointImpression(DC:TSurfaceDessin;Pt,Pn:TPoint;nom:mot;alias,enGros:boolean);
{on fait le changement avec EchelleAAppliquer sur Pt, mais de la même façon sur Pn}
var xP,yP,dx,dy:integer;{coordonnées du point et du coin haut gauche du nom,
écarts entre les deux}
begin
	xP:=Pt.X;yP:=Pt.Y;dx:=Pn.X-xP;dy:=Pn.Y-yP;
	if echelleSpecialeEnCours then appliqueEchelleXY(xP,yP);
	if pointDehors(xP,yP) then exit;
	marqueNom(DC,xP+dx,yP+dy,nom,alias,enGros);
end;
{-----------------------------------------------------------------}
procedure marqueGraduationImpression(DC:TSurfaceDessin;Pt,Pn:TPoint;nom:chaine10);
{on fait le changement avec EchelleAAppliquer sur Pt, mais de la même façon sur Pn}
var xP,yP,dx,dy:integer;{coordonnées du point et du coin haut gauche du nom,
écarts entre les deux}
begin
	xP:=Pt.X;yP:=Pt.Y;dx:=Pn.X-xP;dy:=Pn.Y-yP;
	if echelleSpecialeEnCours then appliqueEchelleXY(xP,yP);
	if pointDehors(xP,yP) then exit;
	ecritTexteXY(DC,nom,xP+dx,yP+dy);
end;
{-----------------------------------------------------------------}
procedure setPixelCorrige(DC:TSurfaceDessin;X,Y:integer;color:TcolorRef);
begin
 if echelleSpecialeEnCours then appliqueEchelleXY(X,Y);
 if pointDehors(X,Y) then exit;
 if epaisseurPoint=1 then setPixel(DC,X,Y,color)
 else line(DC,X,Y,X,Y);
end;
{-----------------------------------------------------------------}
procedure setPointIsoleSurCourbeCorrige(DC:TSurfaceDessin;pc:TpointDeCourbe;color:TcolorRef);
var X,Y:integer;
begin with pc do begin appliqueEchellePC(pc,X,Y);
 if pointDehors(X,Y) then exit;
 setPixel(DC,X,Y,color);rectangle(DC,X-1,Y-1,X+1,Y+1);
 if epaisseurPoint>2 then rectangle(DC,X-2,Y-2,X+2,Y+2);
end;end;
{-----------------------------------------------------------------}

				{***  DESSIN DES OBJETS  ***}

procedure dessineRepere(fig:PfigureGeoplan;rep:PrepereAdessiner;
												col:longint;casOxy:boolean);
var i:byte;GDlocal:TgroupeDessin;X1,Y1:integer;placeTexte:Tpoint;
		lg:integer;{larg local pour ne pas appeler plusieurs fois la fonction}
begin with fig^ do with rep^ do begin GDlocal:=EGD;
with GDlocal do begin setTextColor(DCdeLaFigure,col);prendCrayon(fig,GDlocal,col);
if (NbG1>0)or(NbG2>0) then begin {graduations ou quadrillage}
  if (impressionEncours or copieEnCours) and not AQuadriller then begin
		for i:=1 to NbG1 do with Pt1[i] do lineCorrigeImpression(DCdeLaFigure,x,y,XG1,YG1);
		for i:=1 to NbG2 do with Pt2[i] do lineCorrigeImpression(DCdeLaFigure,x,y,XG2,YG2);
	end else begin tireteAlaMainAvenir:=true;
		for i:=1 to NbG1 do with Pt1[i] do lineCorrige(DCdeLaFigure,x,y,x+XG1,y+YG1);
		for i:=1 to NbG2 do with Pt2[i] do lineCorrige(DCdeLaFigure,x,y,x+XG2,y+YG2);
  	tireteAlaMainAvenir:=false;
		end;
	end;
lineCorrige(DCdeLaFigure,P1.x,P1.y,P2.x,P2.y);
lineCorrige(DCdeLaFigure,P3.x,P3.y,P4.x,P4.y);{axes}
lg:=larg;
if casOxy then begin {o, x, y}
	if impressionEncours or copieEnCours then begin
		X1:=P2.X;Y1:=P2.Y;AppliqueEchelleXY(X1,Y1);
		if not pointDehors(X1-lg-3,Y1+1) then ecritTexteXY(DCdeLaFigure,'x',X1-lg-3,Y1+1);
		X1:=P4.X;Y1:=P4.Y;AppliqueEchelleXY(X1,Y1);
		if not pointDehors(X1-lg-1,ycloison+Y1+3) then
			 ecritTexteXY(DCdeLaFigure,'y',X1-lg-1,yCloison+Y1+2);
		X1:=P3.X;Y1:=P1.Y;AppliqueEchelleXY(X1,Y1);
		if not pointDehors(X1-lg-3,Y1+1) then ecritTexteXY(DCdeLaFigure,'o',X1-lg-3,Y1+1);
	end else begin
		ecritTexteXYcorrige(DCdeLaFigure,'x',P2.x-lg-3,P2.y+1);
		ecritTexteXYcorrige(DCdeLaFigure,'y',P4.x-lg-1,yCloison+P4.y+3);
		ecritTexteXYcorrige(DCdeLaFigure,'o',P3.x-lg-1,P1.y+1);
	end;
end;
if Achiffrer then {indications numériques}
	if impressionEncours or copieEnCours then	for i:=1 to NbChif do with chif[i] do begin
		placeTexte:=placeMarque;placeChiffres(DCdeLaFigure,texte,directionAxe,placeTexte);
    if chiffrageVerticalEnBordure and(directionAxe=1){vertical}
      then placeTexte.X:=2;
    if chiffrageHorizontalEnBordure and(directionAxe=2){horizontal}
      then placeTexte.Y:=hautCadre-haut-1;
		MarqueGraduationImpression(DCdeLaFigure,placeMarque,placeTexte,texte);{pour ne pas faire
			l'homothétie sur l'écart entre placeMarque et PlaceTexte}
		with placeMarque do if directionAxe in [1,3,4] then lineCorrigeImpression(DCdeLaFigure,x,y,2,0)
			else begin X1:=x;Y1:=y;AppliqueEchelleXY(X1,Y1);lineSi(DCdeLaFigure,X1,Y1-2,X1,Y1);end;
	end else for i:=1 to NbChif do with chif[i] do begin
		if pointDehors(placeMarque.X,placeMarque.Y) then continue;
		placeTexte:=placeMarque;placeChiffres(DCdeLaFigure,texte,directionAxe,placeTexte);
    if chiffrageVerticalEnBordure and(directionAxe=1){vertical}
      then placeTexte.X:=2;
    if chiffrageHorizontalEnBordure and(directionAxe=2){horizontal}
      then placeTexte.Y:=hautCadre-haut-1;
		ecritTexteCorrige(DCdeLaFigure,texte,placeTexte);
		with placeMarque do if directionAxe in [1,3,4] then lineCorrige(DCdeLaFigure,x,y,x+2,y)
			else lineCorrige(DCdeLaFigure,x,y-2,x,y);
		end;
end;end;end;
{-----------------------------------------------------------------}
procedure dessineDroiteGraduee(fig:PfigureGeoplan;drg:PdroiteGradueeAdessiner;
												col:longint);
var i:byte;X1,Y1:integer;placeTexte:Tpoint;
begin with fig^ do with drg^ do with EGD do begin
lineCorrige(DCdeLaFigure,P1.x,P1.y,P2.x,P2.y);if not Agraduer then exit;
if impressionEncours or copieEnCours then begin
	for i:=1 to NbG1 do with Pt1[i] do if directionAxe in [1,3,4] then
		lineCorrigeImpression(DCdeLaFigure,x,y,2,0) else begin
			X1:=x;Y1:=y;AppliqueEchelleXY(X1,Y1);lineSi(DCdeLaFigure,X1,Y1-2,X1,Y1);
		end;
end else begin
	for i:=1 to NbG1 do with Pt1[i] do if directionAxe in [1,3,4] then
		lineCorrige(DCdeLaFigure,x,y,x+4,y) else lineCorrige(DCdeLaFigure,x,y-4,x,y);
end;
setTextColor(DCdeLaFigure,col);
if Achiffrer then if impressionEncours or copieEnCours then	for i:=1 to NbChif do begin
	placeTexte:=placeMarque[i];placeChiffres(DCdeLaFigure,texte[i],directionAxe,placeTexte);
	MarqueGraduationImpression(DCdeLaFigure,placeMarque[i],placeTexte,texte[i]);{pour ne pas faire
	l'homothétie sur l'écart entre placeMarque et PlaceTexte}
	with placeMarque[i] do if directionAxe in [1,3,4] then lineCorrigeImpression(DCdeLaFigure,x,y,3,0)
		else begin X1:=x;Y1:=y;AppliqueEchelleXY(X1,Y1);lineSi(DCdeLaFigure,X1,Y1-3,X1,Y1);end;
end else for i:=1 to NbChif do begin
	placeTexte:=placeMarque[i];placeChiffres(DCdeLaFigure,texte[i],directionAxe,placeTexte);
	eCritTexteCorrige(DCdeLaFigure,texte[i],placeTexte);
	with placeMarque[i] do if directionAxe in [1,3,4] then lineCorrige(DCdeLaFigure,x,y,x+4,y)
		else lineCorrige(DCdeLaFigure,x,y-4,x,y);
end;
end;end;
{-----------------------------------------------------------------}
procedure dessineAffichage(fig:PfigureGeoplan;num:byte;col:longInt);
var xG2:integer;{début de l'écriture de l'affichage}
		EchelleSpecialeEnCoursMemo:boolean;
begin with fig^ do with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(El[num])^ do begin
setTextColor(DCdeLaFigure,col);{D2}
{if yH-yHautAffichage+hauteurAffichage>Ycloison then exit;}
xG2:=xG;if EchelleSpecialeEnCours then AppliqueEchelleX(xG2);
EchelleSpecialeEnCoursMemo:=EchelleSpecialeEnCours;
EchelleSpecialeEnCours:=false; {pour qu'il n'y ait plus de changement d'échelle}
rendPinceau(fig);rendCrayon(fig);
marqueNomCorrige(DCdeLaFigure,xG2,yH-yHautAffichage,texteAafficher,true,true);
EchelleSpecialeEnCours:=EchelleSpecialeEnCoursMemo;
end;end;
{-----------------------------------------------------------------}
procedure dessineCurseur(fig:PfigureGeoplan;num:byte;col:longInt);
{portage : barre, bouton (absent si la variable n'existe pas, gris si elle est bloquée), puis nom
et valeur}
const coulBarre=$00A0A0A0;coulBouton=$00C85A1E;
var ancienPinceau:Hbrush;pinceau:TlogBrush;coulB:longint;
begin with fig^ do with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(El[num])^ do begin
if optionCopieNB then coulB:=col else coulB:=coulBarre;
PrendCrayonPourPoint(fig,4,coulB);
lineCorrige(DCdeLaFigure,xG+xBarre1,yH+yBarre,xG+xBarre2,yH+yBarre);
if avecBouton then begin
	if boutonLibre and not optionCopieNB then coulB:=coulBouton;
	PrendCrayonPourPoint(fig,1,coulB);
	with pinceau do begin lbStyle:=bs_Solid;lbHatch:=0;lbColor:=coulB;end;
	ancienPinceau:=SelectObject(DCdeLaFigure,createBrushIndirect(pinceau));
	if pinceauCree then deleteObject(ancienPinceau);pinceauCree:=true;
	ellipseCorrige(DCdeLaFigure,xG+xBouton-rayonBouton,yH+yBarre-rayonBouton,
		xG+xBouton+rayonBouton,yH+yBarre+rayonBouton,true);
	end;
setTextColor(DCdeLaFigure,col);rendPinceau(fig);rendCrayon(fig);
marqueNomCorrige(DCdeLaFigure,xG+xTexte,yH+yTexte,texteAafficher,true,true);
end;end;
{-----------------------------------------------------------------}
procedure DessinePoint(fig:PFigureGeoplan;X,Y,epaisseur:integer;col:longint);
begin PrendCrayonPourPoint(fig,epaisseur,col);
setPixelCorrige(fig^.DCdeLaFigure,X,Y,col);rendCrayon(fig);end;
{-----------------------------------------------------------------}
procedure DessineObjet(fig:PfigureGeoplan;num:byte);
var j:byte;jj:word;coulD:longInt;coulLoc:integer;
begin with fig^,PblocDessin(blocAdessiner)^,PsimpleAdessiner(El[num])^
	do if DCdeLaFigure<>nil then begin
coulLoc:=EGD.couleurRVB;if optionCopieNB then coulLoc:=noirFR;
if tableDesVariablesPartagees^.fondNoirDansGeoplace and(coulLoc=noirFR) then coulLoc:=blancCR;
setTexteCoul(DCdeLaFigure,coulLoc);
if optionCopieNB then coulD:=AdapteCouleurRVB(noirFR)
	else coulD:=AdapteCouleurRVB(EGD.couleurRVB);
if (EnuCdr>0)and cadre[EnuCdr].cadreHS then exit;
if EnuCdr>0 then cadreEnCours:=cadre[EnuCdr].rec
	else if typ in [typ_affichage,typ_curseur] then cadreEnCours:=cadreNumerique
		else cadreEnCours:=cadreGraphique;
if OC[num].genre in [ge_cercle,ge_arc] then prendCrayonPourCercle(fig,EGD,coulD)
	else prendCrayonPourLigne(fig,EGD,coulD);
if EGD.Aremplir then prendPinceau(fig,EGD,coulD) else rendPinceau(fig);
passageEnGrosCaracteres:=
	AvoirDeLoin and(typ in [typ_point,typ_repere,typ_droiteGraduee,typ_affichage,typ_curseur]);
if passageEnGrosCaracteres then
	if (typ in [typ_affichage,typ_curseur])or((typ=typ_point)and PpointAdessiner(EL[num])^.avecAlias and EGD.Aremplir) then
		SetFontTailleEtType(TailleGeante,gras)
		else SetFontTailleEtType(TailleGrande,gras);
case typ of
	typ_point:with PpointAdessiner(EL[num])^ do begin
		if EGD.Amarquer then DessinePoint(fig,Pt.x,Pt.y,EGD.epaisseurMarque,coulD);
		if EGD.Anommer and OkLettres and not enregistrementTraceEnCours then begin
			setTextColor(DCdeLaFigure,coulD);{D2}rendPinceau(fig);rendCrayon(fig);
      if impressionEncours or copieEnCours then
				MarqueNomPointImpression(DCdeLaFigure,Pt,Pn,nomD,avecAlias,EGD.Aremplir)
				else marqueNomCorrige(DCdeLaFigure,Pn.x{left},Pn.y{top},nomD,avecAlias,EGD.Aremplir);
		end;end;
	typ_ligne:with PsimpleAdessiner(EL[num])^ do lineCorrige(DCdeLaFigure,P1.x,P1.y,P2.x,P2.y);
	typ_cercle:with PsimpleAdessiner(EL[num])^ do ellipseCorrige(DCdeLaFigure,P1.x,P1.y,P2.x,P2.y,EGD.aRemplir);
	typ_courbe:with PcourbeAdessiner(EL[num])^ do begin
		epaisseurPoint:=EGD.epaisseurCrayon+1;
		if EGD.pointsNonLies then begin
			prendCrayonPourPoint(fig,EGD.epaisseurCrayon+1,coulD);
			for jj:=1 to NbPt do with pcd[jj] do setPixelCorrige(DCdeLaFigure,Xec,Yec,coulD)
		end else for jj:=2 to NbPt do with pcd[jj] do {points liés}
		 if not debut then lineCorrigePC(DCdeLaFigure,pcd[jj-1],pcd[jj])
		 else begin {le point n'est pas lié au précédent}
			 if pcd[jj-1].debut then {le précédent non plus}
				 setPointIsoleSurCourbeCorrige(DCdeLaFigure,pcd[jj-1],coulD);
{				 SetPixelCorrige(DC,Xec,Yec,coulD);}
			 if jj=NbPt then setPointIsoleSurCourbeCorrige(DCdeLaFigure,pcd[jj],coulD);
			 {SetPixelCorrige(DC,Xec,Yec,coulD);{pour le dernier}
		end;
	end;
	typ_rectangle:with PsimpleAdessiner(EL[num])^ do
		rectangleCorrige(DCdeLaFigure,P1.x,P1.y,P2.x,P2.y,EGD.Aremplir);
	typ_repere:dessineRepere(fig,PrepereAdessiner(EL[num]),coulD,num=4);
	typ_polygone:with PpolygoneAdessiner(EL[num])^,OC[num] do
		polygonCorrige(DCdeLaFigure,Pt,NbPt,EGD.aRemplir,genre=ge_demiPlan,ferme,coulD,fig);
	typ_arc:with ParcAdessiner(EL[num])^ do
		arcOuPieCorrige(DCdeLaFigure,X1,Y1,X2,Y2,X3,Y3,X4,Y4,EGD.Aremplir);
	typ_affichage:dessineAffichage(fig,num,coulD);
	typ_curseur:dessineCurseur(fig,num,coulD);
	typ_droiteGraduee:dessineDroiteGraduee(fig,PdroiteGradueeAdessiner(EL[num]),coulD);
	end;{case typ of}
if passageEnGrosCaracteres then SetFontTailleEtType(TailleNormale,normal);
rendCrayon(fig);rendPinceau(fig);tireteAlaMainAvenir:=false;
end;end;
{-----------------------------------------------------------------}
procedure rafraichitTraces(fig:PfigureGeoplan);
var i,jj:integer;j:byte;coulD:longInt;Aremplir:boolean;eps:integer;
		numInt:integer;{numero de l'entier pointé dans le tableau tabInt}
		msg:Tmsg;ancienCadreDessin:HRgn;

begin with fig^ do with PtracesArafraichir(tracesArafraichir)^ do
	with PblocDessin(blocAdessiner)^ do begin
if not correctionEnCours and(not copieEnCours or(echelleAappliquer=1)) then begin
	if Ycloison=0 then BitBlt(DCdeLaFigure,0,0,largCadre,hautCadre,tracesDC,0,0,SRCCOPY)
		else BitBlt(DCdeLaFigure,0,Ycloison+1,largCadre,hautCadre-Ycloison-1,tracesDC,0,Ycloison+1,SRCCOPY);
    exit;end;
if (nombreDeTraces<500)or(nombreDeTraces>600)
	or((fenetre<>0)and not peekMessage(msg,fenetre,wm_keyfirst,wm_keylast,pm_noRemove)
		and not peekMessage(msg,fenetre,wm_first+wm_timer,wm_first+wm_timer,pm_noRemove))
	 then
for j:=premOC to NbOC do if ElAraf[j]<>nil then with OC[j] do with GD do begin
	if nombreDeTraces>600 then nombreDeTraces:=501;
	if optionCopieNB then coulD:=AdapteCouleurRVB(noirFR)
  	else coulD:=AdapteCouleurRVB(couleurRVB);
	if (nuCdr>0)and not cadre[nuCdr].cadreHS then cadreEnCours:=cadre[nuCdr].rec
		else cadreEnCours:=cadreGraphique;
  if genre<>ge_affichage then prendCrayon(fig,GD,coulD);
	if Aremplir then prendPinceau(fig,GD,coulD) else rendPinceau(fig);
	case genre of
		ge_point:with PpointArafraichir(ElAraf[j])^ do begin
			PrendCrayonPourPoint(fig,epaisseurMarque,coulD);
			for i:=1 to NbTraces do setPixelCorrige(DCdeLaFigure,X1[i],Y1[i],coulD);
			rendCrayon(fig);
		end;
		ge_droite,ge_demiDroite,ge_segment,ge_droiteGraduee:
			with PligneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do lineCorrige(DCdeLaFigure,X1[i],Y1[i],X2[i],Y2[i]);
		ge_cercle:with PligneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do ellipseCorrige(DCdeLaFigure,X1[i],Y1[i],X2[i],Y2[i],aRemplir);
		ge_rectangle,ge_cadre:with PligneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do
				rectangleCorrige(DCdeLaFigure,X1[i],Y1[i],X2[i],Y2[i],Aremplir);
		ge_arc:with ParcArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do arcOuPieCorrige
				(DCdeLaFigure,Z1[i],T1[i],Z2[i],T2[i],Z3[i],T3[i],Z4[i],T4[i],Aremplir);
		ge_polygone,ge_demiPlan:with PpolygoneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do polygonCorrige
				(DCdeLaFigure,PtR[i],nbPtR[i],aRemplir,genre=ge_demiPlan,ferme,coulD,fig);
		ge_courbe:with PcourbeArafraichir(ElAraf[j])^ do begin
			epaisseurPoint:=epaisseurcrayon+1;
			if pointsNonLies then PrendCrayonPourPoint(fig,epaisseurCrayon+1,coulD);
			for i:=1 to NbTraces do with courbe[i]^ do
				if pointsNonLies then begin
					for jj:=1 to NbPtR do with pcdR[jj] do setPixelCorrige(DCdeLaFigure,Xec,Yec,coulD);
				end	else
					for jj:=2 to NbPtR do with pcdR[jj] do {points liés}
						if not debut then lineCorrigePC(DCdeLaFigure,pcdR[jj-1],pcdR[jj])
						else begin {le point n'est pas lié au précédent}
						 if pcdR[jj-1].debut then {le précédent non plus}
							 setPointIsoleSurCourbeCorrige(DCdeLaFigure,pcdR[jj-1],coulD);
						 if jj=NbPtR then setPointIsoleSurCourbeCorrige(DCdeLaFigure,pcdR[jj],coulD);

						end;
		end;{ge_courbe}
	end;
tireteAlaMainAvenir:=false;
end;end;end;
{-----------------------------------------------------------------}
procedure DessineCadreImpressionCopie(fig:PFigureGeoplan);
var X1,Y1,X2,Y2:integer;
begin with fig^, CadreImpressionCopie do begin
if copieEnCours or ImpressionEnCours then exit;
X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
lineSi(DCdeLaFigure,X1,Y1,X2,Y1);lineSi(DCdeLaFigure,X1,Y2,X2,Y2);
lineSi(DCdeLaFigure,X1,Y1,X1,Y2);lineSi(DCdeLaFigure,X2,Y1,X2,Y2);
inc(X1,2);inc(Y1,2);dec(X2,2);dec(Y2,2);
lineSi(DCdeLaFigure,X1,Y1,X2,Y1);lineSi(DCdeLaFigure,X1,Y2,X2,Y2);
lineSi(DCdeLaFigure,X1,Y1,X1,Y2);lineSi(DCdeLaFigure,X2,Y1,X2,Y2);
end;end;
{-----------------------------------------------------------------}
procedure DessineFondFigure(fig:PfigureGeoplan);
var oldBkMode:integer;OldBrush:Thandle;xGimFond,yHImFond:integer;
begin with fig^,PblocDessin(blocAdessiner)^ do if DCdeLaFigure<>nil then begin
{dessin du rectangle couleur du fond}
OldBkMode:=setbkMode(DCdeLaFigure,Opaque);
TheLogBrush.lbstyle:=bs_Solid;
if chaineCouleurFond<>'' then TheLogBrush.lbcolor:=couleurFondParTexte
else if tableDesVariablesPartagees^.fondNoirDansGeoplace then TheLogBrush.lbcolor:=noirFR
else TheLogBrush.lbcolor:=couleurFond;
OldBrush:=SelectObject(DCdeLaFigure,createBrushIndirect(TheLogBrush));
SelectObject(DCdeLaFigure,GetStockObject(Null_Pen));
with cadreTotal do Rectangle(DCdeLaFigure,left,top,right+1,bottom+1);
selectObject(DCdeLaFigure,GetStockObject(black_Pen));
setbkMode(DCdeLaFigure,oldBkMode);
DeleteObject(SelectObject(DCdeLaFigure,OldBrush));
{dessin du bitMap de fond}
if (bitmapDeFond<>nil) then begin
	xGImFond:=(largCadre-bitmapDeFond.width)div 2;if xGImFond<0 then xGImFond:=0;
  yHImFond:=(hautCadre-bitmapDeFond.height)div 2;if yHImFond<0 then yHImFond:=0;
  bitblt(DCdelafigure,xGimFond,yHImfond,bitmapDeFond.width,bitmapDeFond.height,
  	bitmapDeFond.canvas.handle,0,0,SRCcopy);
  end;
end;end;
{-----------------------------------------------------------------}
{portage : mémoire de l'image de la zone des affichages. Le texte est dessiné caractère par
 caractère, avec lissage, par BGRABitmap : environ 12 ms par ligne d'affichage (davantage sous
 wine), à chaque image d'un déplacement de la figure. La zone est donc gardée après son dessin à
 l'écran et recopiée telle quelle tant que rien de ce qui la compose ne change : textes, positions,
 couleurs, cadres, tailles, fond, hauteur de la zone, surface de dessin. La clé ci-dessous décrit
 tout cela ; l'impression, la copie et les exports (autres surfaces, autres échelles) ne s'en
 servent pas.}
var memoBande:TSurfaceBGRA=nil;cleMemoBande:string='';

function dansZoneDesAffichages(var obj:TobjetConstruit):boolean;
begin result:=(obj.genre=ge_affichage)or obj.avecCurseur;end;
{-----------------------------------------------------------------}
function cleBandeAffichages(fig:PfigureGeoplan;dernier:byte):string;
var i:byte;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
result:=format('%p %d %d %d %d %d %d %d %d %d %d %p %s %s|',[pointer(DCdeLaFigure),
	TSurfaceBGRA(DCdeLaFigure).Bitmap.Width,TSurfaceBGRA(DCdeLaFigure).Bitmap.Height,yCloison,
	largCadre,hautCadre,couleurFond,ord(tableDesVariablesPartagees^.fondNoirDansGeoplace),
	ord(AvoirDeLoin),larg,haut,pointer(bitmapDeFond),NomFichierImage,chaineCouleurFond]);
for i:=premOC to dernier do if (EL[i]<>nil)and dansZoneDesAffichages(OC[i]) then
	with PaffichageAdessiner(EL[i])^ do begin
	result:=result+format('%d %d %d %d %d %d %d %d',
		[i,typ,xG,yH,yHautAffichage,hauteurAffichage,AdapteCouleurRVB(EGD.couleurRVB),EnuCdr]);
	if EnuCdr>0 then with cadre[EnuCdr],rec do
		result:=result+format(' %d %d %d %d %d',[ord(cadreHS),left,top,right,bottom]);
	if typ=typ_curseur then result:=result+format(' %d %d %d',[xBouton,ord(avecBouton),ord(boutonLibre)]);
	result:=result+':'+texteAafficher+#0;
	end;
end;end;

procedure DessineFigure(fig:PfigureGeoplan);
var i:byte;j,rh,rv,X2,Y2:integer;dernierAdessiner:byte;
	avecMemo:boolean;cle:string;
	GDcadreAffichage:TgroupeDessin;
	ancienCadreDessin:HRgn;
	Rect:Trect;
	yCloisonMemo:integer;
	FondNoirMemo:boolean;
  memDC:TSurfaceDessin;exBitMap:hBitMap;oldBkMode:integer;OldBrush:Thandle;
  ColTexte:integer;TypTexte,typExp:FontType;
begin with fig^,PblocDessin(blocAdessiner)^ do if DCdeLaFigure<>nil then begin
selectFontTailleEtType(DCdeLaFigure,tailleNormale,normal);cadreEnCours:=cadreTotal;
{on abandonne le temps de la procédure le fond noir provisoire de Geoplace dans les cas suivants:
- la figure n'appartient pas à Geoplace
- Il y a copie ou impression en cours}
fondNoirMemo:=tableDesVariablesPartagees^.fondNoirDansGeoplace;
tableDesVariablesPartagees^.fondNoirDansGeoplace:=
	tableDesVariablesPartagees^.fondNoirDansGeoplace and not copieEnCours and not impressionEnCours
	and(fenetreInterne=0);
dessineFondFigure(fig);
SetBkMode(DCdeLaFigure,transparent);yCloisonMemo:=0;
if impressionEncours then begin
	yCloisonMemo:=yCloison;
	if (yCloison>0) and (yCloison<5) then	yCloison:=0;
	EchelleSpecialeEnCours:=true;
	calculeCadresEcran(fig);{pour faire le changement d'échelle sur le cadre de clipping à la main}
	end;
SetFontTailleEtType(tailleNormale,normal);
if historiqueEnCours then dernierAdessiner:=listeHistorique[posDansListeHistorique]
	else dernierAdessiner:=NbOC;
if Ycloison<>0 then begin cadreEnCours:=cadreTotal;
  {portage : mémoire de la zone (voir cleBandeAffichages)}
  avecMemo:=(DCdeLaFigure.ClassType=TSurfaceBGRA)and(Ycloison>1)and not copieEnCours
  	and not impressionEnCours and not optionCopieNB and not EchelleSpecialeEnCours;
  if avecMemo then cle:=cleBandeAffichages(fig,dernierAdessiner);
  if avecMemo and(memoBande<>nil)and(cle=cleMemoBande) then
  	bitblt(DCdeLaFigure,0,0,memoBande.Bitmap.Width,memoBande.Bitmap.Height,memoBande,0,0,SRCcopy)
  else begin
  	for i:=premOC to dernierAdessiner do if (EL[i]<>nil)and dansZoneDesAffichages(OC[i])
	 		then dessineObjet(fig,i);
    if avecMemo then begin
    	if (memoBande=nil)or(memoBande.Bitmap.Width<>TSurfaceBGRA(DCdeLaFigure).Bitmap.Width)
      	or(memoBande.Bitmap.Height<>Ycloison-1) then begin
      	FreeAndNil(memoBande);
        memoBande:=TSurfaceBGRA.Create(TSurfaceBGRA(DCdeLaFigure).Bitmap.Width,Ycloison-1);
        end;
      bitblt(memoBande,0,0,memoBande.Bitmap.Width,Ycloison-1,DCdeLaFigure,0,0,SRCcopy);
      cleMemoBande:=cle;
      end;
    end;
  rendCrayon(fig);
  {dessin d'un rectangle couleur du fond au-dessous de la zone des affichages}
	OldBkMode:=setbkMode(DCdeLaFigure,Opaque);
	TheLogBrush.lbstyle:=bs_Solid;
  if tableDesVariablesPartagees^.fondNoirDansGeoplace then TheLogBrush.lbcolor:=noirFR
		else if chaineCouleurFond<>'' then TheLogBrush.lbcolor:=couleurFondParTexte
		else TheLogBrush.lbcolor:=couleurFond;
	OldBrush:=SelectObject(DCdeLaFigure,createBrushIndirect(TheLogBrush));
	SelectObject(DCdeLaFigure,GetStockObject(Null_Pen));
  X2:=largCadre+1;Y2:=hautCadre+1;
  if echellespecialeEnCours then appliqueEchelleXY(X2,Y2);
	Rectangle(DCdeLaFigure,0,Ycloison-1,X2,Y2);
	selectObject(DCdeLaFigure,GetStockObject(black_Pen));
	setbkMode(DCdeLaFigure,oldBkMode);
	DeleteObject(SelectObject(DCdeLaFigure,OldBrush));
  end;
if tracesArafraichir<>nil then rafraichitTraces(fig);
if EL[4]<>nil then dessineObjet(fig,4);
for i:=premOC to dernierAdessiner do
	if (EL[i]<>nil)	and not (OC[i].genre=ge_point)and not dansZoneDesAffichages(OC[i]) then
	dessineObjet(fig,i);
for i:=premOC to dernierAdessiner do if (EL[i]<>nil)and(OC[i].genre=ge_point) then
	dessineObjet(fig,i);
if Ycloison>0 then begin
	rendCrayon(fig);rendPinceau(fig);
	cadreEnCours:=cadreTotal;
	if echelleSpecialeEnCours then begin
		lineCorrigeSpecial(DCdeLaFigure,0,yCloison-1,largCadre,yCloison-1);
		lineCorrigeSpecial(DCdeLaFigure,0,yCloison+1,largCadre,yCloison+1);
	end else begin
		if tableDesVariablesPartagees^.fondNoirDansGeoplace then
    	selectObject(DCdeLaFigure,GetStockObject(white_Pen));
		lineCorrige(DCdeLaFigure,0,yCloison-1,largCadre,yCloison-1);
		lineCorrige(DCdeLaFigure,0,yCloison+1,largCadre,yCloison+1);
		if tableDesVariablesPartagees^.fondNoirDansGeoplace then selectObject(DCdeLaFigure,GetStockObject(black_Pen));
		end;
	end;{if Ycloison>0}
rendCrayon(fig);rendPinceau(fig);
rendCadrePrincipal(fig);
if (not CopieEnCours) and (not ImpressionEnCours) and cadreImpressionCopieAffiche then begin
	selectObject(DCdeLaFigure,GetStockObject(null_Brush));
	if tableDesVariablesPartagees^.fondNoirDansGeoplace then selectObject(DCdeLaFigure,GetStockObject(white_Pen))
	else selectObject(DCdeLaFigure,GetStockObject(black_Pen));
	dessineCadreImpressionCopie(fig);
  rendCadrePrincipal(fig);
end;
{gestion de la modification du pas de pilotage au clavier}
plusMoinsAffiche:=plusMoinsAafficher;
if plusMoinsAafficher then begin
  SetFontTaille(TailleNormale);
  EmessStylePave(DCdeLaFigure,chainePas,0,0,
  	length(chainePas)*larg+10,haut+10,jauneCR,noirFR,gras);
	SetFontTailleEtType(TailleNormale,normal);
	end;
{plusMoinsAafficher:=false;}
{fin de la gestion de la modification du pas de pilotage au clavier}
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
	OldBkMode:=setbkMode(DCdeLaFigure,Opaque);
	TheLogBrush.lbstyle:=bs_Solid;
	TheLogBrush.lbcolor:=255+256*(255+256*192);
	OldBrush:=SelectObject(DCdeLaFigure,createBrushIndirect(TheLogBrush));
	SelectObject(DCdeLaFigure,GetStockObject(Null_Pen));
	Rectangle(DCdeLaFigure,0,hautHistorique,largCadre+1,basHistorique);
	selectObject(DCdeLaFigure,GetStockObject(black_Pen));
	setbkMode(DCdeLaFigure,oldBkMode);
	DeleteObject(SelectObject(DCdeLaFigure,OldBrush));
  {ligne de séparation}
  if tableDesVariablesPartagees^.fondNoirDansGeoplace then
    	selectObject(DCdeLaFigure,GetStockObject(white_Pen));
	lineCorrige(DCdeLaFigure,0,ligneHistorique,largCadre,ligneHistorique);
	if tableDesVariablesPartagees^.fondNoirDansGeoplace then selectObject(DCdeLaFigure,GetStockObject(black_Pen));
  {texte}
  ColTexte:=bleuCR;TypTexte:=normal;TypExp:=gras;
  if AvoirDeLoin then begin
    setFontTaille(tailleGrande);
  	ExpFormColExpColTxtTypExpTypTxtTaille(DCdeLaFigure,phraseHistorique,
  		4/larg,(hautHistorique+4-AudessusHistorique)/haut,colTexte,ColTexte,
    	TypExp,TypTexte,tailleGrande);
    setFontTaille(tailleNormale);
	end else ExpFormColExpColTxtTypExpTypTxtTaille(DCdeLaFigure,phraseHistorique,4/larg,
  	(hautHistorique+4-AudessusHistorique)/haut,colTexte,ColTexte,TypExp,TypTexte,tailleNormale);
	end;
{fin de la gestion de l'historique}
{bordure fenetre delphi de contrôle}
rendCadrePrincipal(fig);
if impressionEncours then begin
	rv:=largCadreImpressionCopie;rh:=hautCadreImpressioncopie;appliqueEchelleXY(rv,rh);
	with cadreTotal do dessineRectangle(DCdeLaFigure,left,top,right,bottom,1,noirFR);
	impressionEncours:=false;
	optionCopieNB:=false;
	EchelleSpecialeEnCours:=false;yCloison:=yCloisonMemo;
	calculeCadresEcran(fig);
end;
rendCrayon(fig);rendPinceau(fig);
if cadreDessin<>0 then deleteObject(cadreDessin);cadreDessin:=0;
deleteObject(selectObject(DCdeLaFigure,GetStockObject(system_font)));
tableDesVariablesPartagees^.fondNoirDansGeoplace:=fondNoirMemo;
end;end;
{-----------------------------------------------------------------}
initialization
coefReglage:=1;dessinPartiel:=false;enregistrementTraceEnCours:=false;
nouveau:=nil;echelleSpecialeEncours:=false;echelleAappliquer:=1;
epaisseurPoint:=1;tireteAlaMainAvenir:=false;
finalization
memoBande.Free;
end.








