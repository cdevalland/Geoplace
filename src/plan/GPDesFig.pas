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
{version delphi du 08-05-2002}
unit GPDesFig;
interface
uses Windows,math,Messages,SysUtils,graphics,jpeg,GCconst,GPconst,baseType,baseProc,GPpreDes,
clipbrd,{provisoire}
	arbana,desexp,desText,GPbasCal,GPensCm,GPnumero,GPtype,GPconstr,GPctExpr,fenexpr;

const echelleMin:real=1E-10;echelleMax:real=1E+10;var pourFigurePassive:boolean;

procedure prepareDessinOC(fig:PfigureGeoplan;num:byte);
function IlyaQuelqueChoseADessiner(fig:PFigureGeoplan):boolean;export;
procedure CalculeNouveauRepere(fig:PfigureGeoplan);
procedure redessineBrutal(fig:PfigureGeoplan); export;
procedure AppliqueNouveauRepere(fig:PfigureGeoplan);
function CalculeAvecNouveauCadre(fig:PfigureGeoplan):boolean;
procedure AppliqueNouveauCadre(fig:PfigureGeoplan);
function DeplaceFigure(fig:PfigureGeoplan;DX,DY:real):boolean;
function AgranditFigure(fig:PfigureGeoplan;rapport:real):boolean;
procedure repeintFigureGP(fig:PfigureGeoplan;DCfourni:HDC); export;
procedure repeintFigureGPparNumero(numFig:integer;DCfourni:hDC);export;
procedure changeTaille(fig:PfigureGeoplan;cadre:Trect);
function optionLettres(fig:PfigureGeoplan):boolean;
procedure optionCadrageInitial(fig:PfigureGeoplan);
function optionDessinRoxy(fig:PfigureGeoplan):boolean;
procedure prepareDessin(fig:PfigureGeoplan);
procedure redessine(fig:PfigureGeoplan);
procedure prepareDessinPartieMobile(fig:PfigureGeoplan);
procedure redessinePartieMobile(fig:PfigureGeoplan);
function HmetaDessin(numFig:smallint):LongInt;stdcall;
procedure copieFigure(fig:PfigureGeoplan;typeDeCopie:byte);export;
procedure QuitteModeTrace(fig:PfigureGeoplan);
procedure DisposeBlocdessin(var P:pointer);
procedure NewBlocDessin(var P:pointer);
procedure DeplaceAffichage(fig:PfigureGeoplan;num:byte;nouvX,nouvY:integer);
procedure DeplaceCloison(fig:PfigureGeoplan;nouvY:integer);
procedure DeplaceCadreImpressionCopie(fig:PfigureGeoplan;nouvX,nouvY:integer;NumCote:byte);
procedure prepareTraces(fig:PfigureGeoplan);
procedure prepareTracesAlaDemande(fig:PfigureGeoplan);
procedure PrepareTracesCommande(fig:PfigureGeoplan;numCom:byte);
procedure prepareObjetsALaisser(fig:PfigureGeoplan);
procedure completeAvecDescendants(fig:PfigureGeoplan;var ens:byteSet);
procedure reconstruitEtRedessineAvecDescendants(fig:PfigureGeoplan;
	ens:byteSet);
procedure litCoef(fig:PfigureGeoplan;ens:byteSet;var coef:array40real;var NbCoef:byte);
procedure agite(fig:PfigureGeoplan;ens:byteSet;var coef:array40real;
	enDessinant:boolean);
procedure basculeTaille(fig:PfigureGeoplan);   export;
procedure DisposeTracesArafraichir(fig:PfigureGeoplan);procedure sablier(fenetre:Hwnd); export;
procedure finSablier(fenetre:Hwnd); export;
function LeSablierEstEnCours:boolean; export;
procedure NewTracesArafraichir(fig:PfigureGeoplan);
function raffineAffichageDesNoms(fig:PfigureGeoplan):boolean;
function PbAvecAffichages(fig:PfigureGeoplan):byte;export;
procedure redessineEnsemble(fig:PfigureGeoplan;ens:byteSet);
procedure corrigeTracesArafraichir(fig:PfigureGeoplan);
procedure metAjourFenetre(fig:PfigureGeoplan);
procedure actualiseCouleur(fig:PfigureGeoplan;numObj:byte);
procedure dessineFigureDansBitmapAdessiner(fig:PfigureGeoplan);
function GPenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;export;
procedure GPmetAjourFenetre(numFig:integer);export;

implementation
uses GPmodele,GPfenMer;

var curseurPrecedent:Hcursor;sablierEnCours:boolean;


function TexteEquationDroite(fig:PfigureGeoplan;num:byte):mot;
var A,B,C:real;nul1,nul2,reussi:boolean;
		nbDec:integer;equa:mot;bout:chaine10;
begin with fig^ do with OC[num] do begin
A:=CR4(num);B:=CR5(num);C:=CR6(num);nbDec:=round(CR3(num));
if A=0 then equa:='Y= '+chaineArrondie(C,nbDec)
else if B=0 then equa:='X= '+chaineArrondie(C,nbDec)
else if code=cm_F9equationReduite then begin A:=-A/B;
	bout:=chaineArrondie(A,nbDec)+' ';
	if bout='1 ' then bout:='' else if bout='-1 ' then bout:='-';
	equa:='Y = '+bout+'X';
	bout:=chaineArrondie(C/B,NbDec);
	if bout='0' then bout:='' else if bout[1]<>'-' then bout:='+'+bout;
	if bout<>'' then bout:=' '+bout;
	equa:=equa+bout;end
else begin equa:=' = '+chaineArrondie(C,nbDec);
	bout:=chaineArrondie(B,NbDec);
	if bout='1' then bout:='' else if bout='-1' then bout:='-'
	else bout:=bout+' ';
	if bout[1]<>'-' then bout:='+'+bout;equa:=bout+'Y'+equa;
	bout:=chaineArrondie(A,nbDec);
	if bout='1' then bout:='' else if bout='-1' then bout:='-'
	else bout:=bout+' ';
	equa:=bout+'X '+equa;
	if equa[1]='+' then delete(equa,1,1);end;
texteEquationDroite:=equa;end;end;
{-----------------------------------------------------------------}
procedure actualiseCouleur(fig:PfigureGeoplan;numObj:byte);
var HSlocal:boolean;xx:real;
begin with fig^,OC[numObj],GD do begin
if (nuModele<>0) and
	PblocModeles(figureMere^.blocModeles)^.modele[numodele]^.prototypeCouleurVariable
  then exit;
setCouleurHS(false);
if (numRouge=0)and(numBleu=0)and(numVert=0) then exit;
if numRouge>0 then begin
  if OC[numRouge].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numRouge);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBrouge:=round(xx);
  end;
if numVert>0 then begin
  if OC[numVert].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numVert);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBVert:=round(xx);
  end;
if numBleu>0 then begin
  if OC[numBleu].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numBleu);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBbleu:=round(xx);
  end;
end;end;
{-----------------------------------------------------------------}

			 {***  PREPARATION DES DESSINS PAR GENRE D'OBJET ***}

function codeDirectionAxe(XV,YV:real):byte;
begin if abs(XV)<1E-10 then codeDirectionAxe:=1 {vertical} else
if abs(YV)<1E-10 then codeDirectionAxe:=2 {horizontal} else
if abs(YV)>abs(XV){forte pente} then begin
if XV*YV>0{montant} then codeDirectionAxe:=3 else codeDirectionAxe:=4;
end else {faible pente}
if XV*YV>0{montant} then codeDirectionAxe:=5 else codeDirectionAxe:=6;end;
{-----------------------------------------------------------------}
procedure choixPlaceNom(fig:PfigureGeoplan;numPoint:byte;P:pointer);
var largeur,hauteur:integer;yHaut:integer;OkSyntax:boolean;
begin with fig^,PblocDessin(blocAdessiner)^,PpointAdessiner(P)^,EGD do begin yHaut:=0;
if not avecAlias then dimNomEcran(nomD,largeur,hauteur)
	else begin encombrementExpG(nomD,Yhaut,hauteur,largeur,OkSyntax);
		if AvoirDeLoin then if Aremplir{taille géante} then begin largeur:=round(largeur*26/8);
			hauteur:=round(hauteur*45/15);Yhaut:=round(Yhaut*45/15);end
			else begin {taille grande} largeur:=round(largeur*14/8);
			hauteur:=round(hauteur*18/15);Yhaut:=round(Yhaut*18/15);end;
		end;
if nomAuDessus then begin
	if nomAgauche then begin Pn.y:=Pt.y-hauteur-2;Pn.x:=Pt.x-largeur-2;
	end else if nomAdroite then begin Pn.y:=Pt.y-hauteur-2;Pn.x:=Pt.x+2;
	end else begin Pn.y:=Pt.y-hauteur-4;Pn.x:=Pt.x-largeur div 2;end;
end else if nomAuDessous then begin
	if nomAgauche then begin Pn.y:=Pt.y-yHaut+2;Pn.x:=Pt.x-largeur-2;
	end else if nomAdroite then begin Pn.y:=Pt.y-yHaut+2;Pn.x:=Pt.x+2
	end else begin Pn.y:=Pt.y-yHaut+4;Pn.x:=Pt.x- largeur div 2;end;
end else if nomAgauche then begin Pn.y:=Pt.y-hauteur div 2;
	Pn.x:=Pt.x-largeur-4;
end else if nomAdroite then begin Pn.y:=Pt.y-hauteur div 2;Pn.x:=Pt.x+4
end else begin
	if Pt.x>largCadre div 2 then Pn.x:=Pt.x+2 else Pn.x:=Pt.x-largeur-2;
	if Pt.y>hautCadre div 2 then Pn.y:=Pt.y+2 else Pn.y:=Pt.y-hauteur-2;
	end;
end;end;
{-----------------------------------------------------------------}
function interligneCadre(fig:PfigureGeoplan;var X1,Y1,X2,Y2:real):boolean;
begin with fig^ do interligneCadre:=interligneRectangleReel
(CR[7],CR[8],CR[9],CR[10],X1,Y1,X2,Y2);end;
{-----------------------------------------------------------------}
procedure prepareDessinPoint(fig:PfigureGeoplan;num:byte;P:pointer;var dessinHS:boolean);
begin with fig^ do with OC[num] do with PpointAdessiner(P)^ do
	with Pt do begin EGD:=GD;EnuCdr:=nuCdr;typ:=typ_point;
x:=Xecra(CR1(num));dessinHS:=(x<0)or(x>largCadre);if DessinHS then exit;
y:=Yecra(CR2(num));dessinHS:=(y<0)or(y>hautCadre);if DessinHS then exit;
nomD:=alias(num);avecAlias:=nomD<>'';
if not avecAlias then nomD:=nomOC(num);
if avecAlias and(pos('val(',nomD)>0) then remplacePartiesVariables(fig,nomD,dessinHS);
if not dessinHS and EGD.Anommer and OKLettres then choixPlaceNom(fig,num,P);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinSegment(fig:PfigureGeoplan;num:byte;P:pointer;
	var dessinHS:boolean);
var X1,X2,Y1,Y2:real;
begin with fig^ do with OC[num] do with PsimpleAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_ligne;
if code=cm_segments then extremitesN(AN1(num),AN2(num),X1,Y1,X2,Y2)
	else extremitesN(num,0,X1,Y1,X2,Y2);
dessinHS:=not interligneCadre(fig,X1,Y1,X2,Y2);
if dessinHS then exit;
P1.x:=Xecra(X1);P1.y:=Yecra(Y1);P2.x:=Xecra(X2);P2.y:=Yecra(Y2);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinDroite(fig:PfigureGeoplan;num:byte;P:pointer;
	var dessinHS:boolean);
var XP,YP,XD,YD,X1,Y1,X2,Y2:real;
begin with fig^ do with OC[num] do with PsimpleAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_ligne;
XP:=CR1(num);YP:=CR2(num);XD:=CR3(num);YD:=CR4(num);
if abs(Xd)/largCadre>abs(YD)/hautCadre then begin {plutot horizontale}
	X1:=CR[7];Y1:=YP+YD/XD*(CR[7]-XP);{CR[7]=Xmin}
	X2:=CR[8];Y2:=YP+YD/XD*(CR[8]-XP);{CR[8]:=Xmax}
	end else begin {plutot verticale}
	Y1:=CR[9];X1:=XP+XD/YD*(CR[9]-YP);{CR[9]=Ymin}
	Y2:=CR[10];X2:=XP+XD/YD*(CR[10]-YP);{CR[10]:=Ymax}
	end;
dessinHS:=not interligneCadre(fig,X1,Y1,X2,Y2);
if dessinHS then exit;
P1.x:=Xecra(X1);P1.y:=Yecra(Y1);P2.x:=Xecra(X2);P2.y:=Yecra(Y2);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinDemiDroite(fig:PfigureGeoplan;num:byte;P:pointer;
	var dessinHS:boolean);
var X1,Y1,XD,YD,X2,Y2:real;
begin with fig^ do with OC[num] do with PsimpleAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_ligne;
X1:=CR1(num);Y1:=CR2(num);XD:=CR3(num);YD:=CR4(num);
if abs(Xd)/largCadre>abs(YD)/hautCadre then begin {plutot horizontale}
	if XD<0 then begin {vers la gauche}
		X2:=CR[7];Y2:=Y1+YD/XD*(CR[7]-X1);end{CR[7]=Xmin}
		else begin {vers la droite}
		X2:=CR[8];Y2:=Y1+YD/XD*(CR[8]-X1);end;{CR[8]:=Xmax}
	end else begin {plutot verticale}
	if YD<0 then begin {vers le bas}
		Y2:=CR[9];X2:=X1+XD/YD*(CR[9]-Y1);end{CR[9]=Ymin}
	else begin {vers le haut}
		Y2:=CR[10];X2:=X1+XD/YD*(CR[10]-Y1);end;{CR[10]:=Ymax}
	end;
dessinHS:=not interligneCadre(fig,X1,Y1,X2,Y2);
if dessinHS then exit;
P1.x:=Xecra(X1);P1.y:=Yecra(Y1);P2.x:=Xecra(X2);P2.y:=Yecra(Y2);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinCercle(fig:PfigureGeoplan;num:byte;
							 P:pointer;var dessinHS:boolean);
var XC,YC,rayon:real;
begin with fig^ do with OC[num] do with PsimpleAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_cercle;
rayon:=CR3(num);dessinHS:=rayon*uXecr>1E4;if dessinHS then exit;
XC:=CR1(num);YC:=CR2(num);
P1.x:=Xecra(XC-rayon);P1.y:=Yecra(YC+rayon);
P2.x:=Xecra(XC+rayon);P2.y:=Yecra(YC-rayon);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinArc(fig:PfigureGeoplan;num:byte;
							 P:pointer;var dessinHS:boolean);
var XC,YC,rayon:real;
begin with fig^ do with OC[num] do with ParcAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_arc;
rayon:=CR3(num);dessinHS:=rayon*uXecr>1E4;if dessinHS then exit;
XC:=CR1(num);YC:=CR2(num);
X1:=Xecra(XC-rayon);Y1:=Yecra(YC+rayon);
X2:=Xecra(XC+rayon);Y2:=Yecra(YC-rayon);
X3:=Xecra(CR6(num));Y3:=Yecra(CR7(num));
X4:=Xecra(CR8(num));Y4:=Yecra(CR[nuCR+8]);
DessinHS:=(X3=X4)and(Y3=Y4);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinRectangle(fig:PfigureGeoplan;num:byte;P:pointer);
begin with fig^ do with OC[num] do with PsimpleAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_rectangle;
P1.x:=Xecra(CR1(num));P1.y:=Yecra(CR2(num));
P2.x:=Xecra(CR3(num));P2.y:=Yecra(CR4(num));end;end;
{-----------------------------------------------------------------}
procedure prepareDessinPolygone(fig:PfigureGeoplan;num:byte;P:pointer);
var i,numSom:byte;XP,YP,XD,YD:real;
begin with fig^,blocPC^,OC[num],PpolygoneAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_polygone;
case code of
	{cm_PolygoneParSommets:begin  NbPt:=noAN;
		for i:=1 to NbPt do with Pt[i] do begin numSom:=AN[nuAN+i-1];
			x:=Xecra(CR1(numSom));y:=Yecra(CR2(numSom));end;end;}
	cm_PolygoneParSommets:begin NbPt:=noPC;
		for i:=1 to NoPC do with Pt[i],PC[nuPC+i-1] do begin x:=Xec;y:=Yec;end;end;
	cm_polygoneRegulier:begin NbPt:=round(CR1(num));
		for i:=1 to NbPt do with Pt[i],PC[nuPC+i-1] do begin x:=Xec;y:=Yec;end;end;
	cm_demiPlanInequation,cm_demiPlanDroitePoint:begin
		XP:=CR1(num);YP:=CR2(num);XD:=CR3(num);YD:=CR4(num);NbPt:=4;
		if abs(Xd)/largCadre>abs(YD)/hautCadre then begin {plutot horizontale}
			Pt[1].x:=Xecra(CR[7]);Pt[1].y:=Yecra(YP+YD/XD*(CR[7]-XP));{CR[7]=Xmin}
			Pt[2].x:=Xecra(CR[8]);Pt[2].y:=Yecra(YP+YD/XD*(CR[8]-XP));{CR[8]:=Xmax}
			Pt[3].x:=Pt[2].x+10;Pt[4].x:=Pt[1].x-10;{on sort du cadre}
			if XD>0{au-dessus}then Pt[3].y:=-10 else Pt[3].y:=hautCadre+10;
			Pt[4].y:=Pt[3].y;
		end else begin {plutot verticale}
			Pt[1].y:=Yecra(CR[9]);Pt[1].x:=Xecra(XP+XD/YD*(CR[9]-YP));{CR[9]=Ymin}
			Pt[2].y:=Yecra(CR[10]);Pt[2].x:=Xecra(XP+XD/YD*(CR[10]-YP));{CR[10]:=Ymax}
			Pt[3].y:=Pt[2].y-10;Pt[4].y:=Pt[1].y+10;{on sort du cadre}
			if YD>0{à gauche}then Pt[3].x:=-10 else Pt[3].x:=largCadre+10;
			Pt[4].x:=Pt[3].x;
		end;
	end;
end;end;end;
{-----------------------------------------------------------------}
procedure prepareDessinCourbe(fig:PfigureGeoplan;num:byte;P:pointer);
var i:word;
begin with fig^,blocPC^,OC[num],PcourbeAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_courbe;
NbPt:=round(CR2(num));for i:=1 to NbPt do pcd[i]:=PC[nuPC+i-1];end;end;
{-----------------------------------------------------------------}
procedure prepareDessinRepere(fig:PfigureGeoplan;num:byte;P:pointer);
var i:integer;
		P0:Tpoint;{origine de num /écran}
		XP0,YP0,XP1,XP2,YP1,YP2,XP3,YP3,XP4,YP4:real;{/oxy}
		Xmin,Xmax,Ymin,Ymax:real;{/repère num}
		XV1,XV2,YV1,YV2:real;{repère num/oxy}
		pasGR1,pasGR2:real;
		NbGr1,NbGr2,NbGr3,NbGr4,decNbGrX,decNbGrY:integer;
    {decNbGRX et decNbGrY indiquent le décalage à apporter dans le cas d'une
    origine hors écran par exemple si Xmin=72.5, on aura decNbGrX=72
    de sorte que la première graduation positive sera à 73 au lieu de 1
    il n'y aura pas dans ce cas de graduation négative.
    S'il n'y a que des graduations négatives, par exemple Xmax=-72.5, on aura
    decNbGRX=72 de sorte que la première graduation négative sera à -73
    au lieu de -1  (il n'y aura pas dans ce cas de graduation positive)}
    decX,decY:integer;{déplacement de l'axe à l'origine de la graduation}
		Xaxe,Yaxe:integer;{coordonnées d'un point de l'axe à graduer}
		nor:real;{longueur d'un axe en coordonnees écran}
    casoxy:boolean;

	procedure IndicationsChiffreesSurAxe(XV,YV,absMin,absMax:real);
	var re:R1tab;i,nb,dirAxe:byte;x:real;
	begin chercheGraduationsPourAxe(absMin,absMax,nb,re);
	if nb<2 then exit;dirAxe:=codeDirectionAxe(XV,YV);
	with fig^ do with PrepereAdessiner(P)^ do begin
  if quadrillageAdapteAuChiffrage then begin
  	if dirAxe=1{vertical} then pasGr2:=(re[2]-re[1])/2
    else{horizontal}pasGr1:=(re[2]-re[1])/2;
    end;
	for i:=1 to nb do begin x:=re[i];if x=0 then continue;{indication inutile}
		inc(NbChif);
		with chif[NbChif] do begin texte:=chaine(x);directionAxe:=dirAxe;
      if (dirAxe=1){vertical}and chiffrageVerticalEnBordure then placeMarque.X:=20
			else placeMarque.X:=Xecra(XP0+x*XV);
      if (dirAxe=2){horizontal}and chiffrageHorizontalEnBordure then
      	placeMarque.Y:=hautCadre-haut else placeMarque.Y:=Yecra(YP0+x*YV);
      end;
	end;end;end;

begin with fig^ do with OC[num] do with PrepereAdessiner(P)^ do with GD do begin
NbChif:=0;decX:=0;decY:=0;casoxy:=num=4;
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_repere;
XP0:=CR[nuCR];YP0:=CR[nuCR+1];
XV1:=CR[nuCR+2];YV1:=CR[nuCR+3];XV2:=CR[nuCR+4];YV2:=CR[nuCR+5];
Xmin:=CR[nuCR+6];Xmax:=CR[nuCR+7];Ymin:=CR[nuCR+8];Ymax:=CR[nuCR+9];
pasGR1:=CR[nuCR+10];pasGR2:=CR[nuCR+11];
quadrillageAdapteAuChiffrage:=
	(num=4){cas Roxy}
	and Aquadriller and Achiffrer{il faut un quadrillage et des graduations}
  and(
    (pasGR1<1E-10){graduations horizontales trop petites}
    or(pasGR2<1E-10){graduations verticales trop petites}
    or((Xmax-Xmin)/pasGR1>40){trop de graduations horizontales}
    or((Xmax-Xmin)/pasGR1<8){pas assez de graduations horizontales}
    or((Ymax-Ymin)/pasGR2>30){trop de graduations verticales}
    or((Ymax-Ymin)/pasGR2<6){pas assez de graduations verticales}
    or(Xmax<=0)or(Xmin>=0){axe vertical hors écran}
    or(Ymax<=0)or(Ymin>=0){axe horizontal hors écran}
    ); {fin des conditions nécessaires au choix}
chiffrageHorizontalEnBordure:=quadrillageAdapteAuChiffrage
  and((Ymax<=0)or(Ymin>=0));{axe horizontal hors écran}
chiffrageVerticalEnBordure:=quadrillageAdapteAuChiffrage
  and((Xmax<=0)or(Xmin>=0));{axe vertical hors écran}
XP1:=XP0+Xmin*XV1;YP1:=YP0+Xmin*YV1; {début axe abscisses}
XP2:=XP0+Xmax*XV1;YP2:=YP0+Xmax*YV1; {fin axe abscisses}
XP3:=XP0+Ymin*XV2;YP3:=YP0+Ymin*YV2; {début axe ordonnées}
XP4:=XP0+Ymax*XV2;YP4:=YP0+Ymax*YV2; {fin axe ordonnées}
P1.x:=Xecra(XP1);P1.y:=Yecra(YP1);P2.x:=Xecra(XP2);P2.y:=Yecra(YP2);
P3.x:=Xecra(XP3);P3.y:=Yecra(YP3);P4.x:=Xecra(XP4);P4.y:=Yecra(YP4);
NbG1:=0;NbG2:=0;
P0.x:=Xecra(XP0);P0.y:=Yecra(YP0);{origine}
if not Agraduer and not Aquadriller then exit;
if Achiffrer then begin
	if ((Ymin<0)and(Ymax>0))or quadrillageAdapteAuChiffrage then
  	indicationsChiffreesSurAxe(XV1,YV1,Xmin,Xmax);
	if ((Xmin<0)and(Xmax>0))or quadrillageAdapteAuChiffrage then
  	indicationsChiffreesSurAxe(XV2,YV2,Ymin,Ymax);
end;
if not quadrillageAdapteAuchiffrage and((abs(pasGR1)<1E-10)or(abs(pasGR2)<1E-10)) then exit;
Xmin:=Xmin/pasGR1;Xmax:=Xmax/pasGR1;Ymin:=Ymin/pasGR2;Ymax:=Ymax/pasGR2;
XV1:=XV1*pasGr1;YV1:=YV1*pasGr1;{écart entre 2 graduations /oxy}
XV2:=XV2*pasGr2;YV2:=YV2*pasGr2;{écart entre 2 graduations /oxy}
if not quadrillageAdapteAuchiffrage and((Xmin<-100)or(Xmax>100)or(Ymin<-100)or(Ymax>100))
	 then exit;
if quadrillageAdapteAuchiffrage and((Xmin<-1E9)or(Xmax>1E9)or(Ymin<-1E9)or(Ymax>1E9))
	 then exit;
decNbGRX:=0;decNbGRY:=0;
if Xmin<0 then NbGr1:=trunc(-Xmin) else NbGr1:=0;
if Xmax>0 then NbGr2:=trunc(Xmax) else NbGr2:=0;
if Xmin>0 then decNbGrX:=trunc(Xmin) else if Xmax<0 then decNbGrX:=trunc(-Xmax);
if Ymin<0 then NbGr3:=trunc(-Ymin) else NbGr3:=0;
if Ymax>0 then NbGr4:=trunc(Ymax) else NbGr4:=0;
if Ymin>0 then decNbGrY:=trunc(Ymin) else if Ymax<0 then decNbGrY:=trunc(-Ymax);
if NbGr1=0 then dec(NbGr2,decNbGrX) else if NbGr2=0 then dec(NbGr1,decNbGrX);
if NbGr3=0 then dec(NbGr4,decNbGrY) else if NbGr4=0 then dec(NbGr3,decNbGrY);
if (NbGr1+NbGr2>50)or(NbGr3+NbGr4>50) then exit;
if NbGr3+NbGr4>0 then begin{graduations direction 1(horizontale souvent)}
	if Aquadriller then begin decX:=P1.x-P0.x;decY:=P1.y-P0.y;end;
	XG1:=P2.x-P1.x;YG1:=P2.y-P1.y;{amplitude graduation 1}
	if Agraduer then begin nor:=hypot(XG1,YG1)/4;
		XG1:=round(XG1/nor);YG1:=round(YG1/nor);end;
	for i:=1 to NbGr3 do begin inc(NbG1);with Pt1[NbG1] do begin
		x:=Xecra(XP0-(i+decNbGrY)*XV2);y:=Yecra(YP0-(i+decNbGrY)*YV2);
		if Aquadriller then begin inc(x,decX);inc(y,decY);end;end;end;
	for i:=1 to NbGr4 do begin inc(NbG1);with Pt1[NbG1] do begin
		x:=Xecra(XP0+(i+decNbGrY)*XV2);y:=Yecra(YP0+(i+decNbGrY)*YV2);
		if Aquadriller then begin inc(x,decX);inc(y,decY);end;end;end;
	end;{fin graduations direction 1}

if NbGr1+NbGr2>0 then begin{graduations direction 2 (verticale souvent)}
	if Aquadriller then begin decX:=P3.x-P0.x;decY:=P3.y-P0.y;end;
	XG2:=P4.x-P3.x;YG2:=P4.y-P3.y;{amplitude graduation 2}
	if Agraduer then begin nor:=hypot(XG2,YG2)/4;
		XG2:=round(XG2/nor);YG2:=round(YG2/nor);end;
	for i:=1 to NbGr1 do begin inc(NbG2);with Pt2[NbG2] do begin
		x:=Xecra(XP0-(i+decNbGrX)*XV1);y:=Yecra(YP0-(i+decNbGrX)*YV1);
		if Aquadriller then begin inc(x,decX);inc(y,decY);end;end;end;
	for i:=1 to NbGr2 do begin inc(NbG2);with Pt2[NbG2] do begin
		x:=Xecra(XP0+(i+decNbGrX)*XV1);y:=Yecra(YP0+(i+decNbGrX)*YV1);
		if Aquadriller then begin inc(x,decX);inc(y,decY);end;end;end;
	end;{fin graduations direction 2}
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinDroiteGraduee(fig:PfigureGeoplan;num:byte;P:pointer);
var i:byte;
P0:Tpoint;{origine de num /écran}
XP0,YP0,XP1,XP2,YP1,YP2:real;{/oxy}
Xmin,Xmax:real;{/repère num}
XV,YV:real;{repère num/oxy}
pasGR1:real;
NbGr1,NbGr2:integer;
re:R1Tab;{pour les indications chiffrées}
xx:real;

begin with fig^ do with OC[num] do with PdroiteGradueeAdessiner(P)^ do with GD do begin
NbChif:=0;
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_droitegraduee;
XP0:=CR[nuCR];YP0:=CR[nuCR+1];
XV:=CR[nuCR+4];YV:=CR[nuCR+5];pasGR1:=CR[nuCR+6];
directionAxe:=codeDirectionAxe(XV,YV);
if abs(XV)/largCadre<abs(YV)/hautCadre then begin{plutôt vertical}
	Xmin:=(CR[9]-YP0)/YV;Xmax:=(CR[10]-YP0)/YV;end
	else begin Xmin:=(CR[7]-XP0)/XV;Xmax:=(CR[8]-XP0)/XV;end;
if Xmin>Xmax then begin xx:=Xmin;Xmin:=Xmax;Xmax:=xx;end;
XP1:=XP0+Xmin*XV;YP1:=YP0+Xmin*YV; {début axe}
XP2:=XP0+Xmax*XV;YP2:=YP0+Xmax*YV; {fin axe}
P1.x:=Xecra(XP1);P1.y:=Yecra(YP1);P2.x:=Xecra(XP2);P2.y:=Yecra(YP2);
NbG1:=0;
P0.x:=Xecra(XP0);P0.y:=Yecra(YP0);{origine}
if not Agraduer then exit;
chercheGraduationsPourAxe(Xmin,Xmax,nbChif,re);
if Achiffrer then for i:=1 to nbChif do with placeMarque[i] do begin xx:=re[i];
	texte[i]:=chaine(xx);X:=Xecra(XP0+xx*XV);Y:=Yecra(YP0+xx*YV);end;
Xmin:=Xmin/pasGR1;Xmax:=Xmax/pasGR1;
if (Xmin<-100)or(Xmax>100) then exit;
if Xmin<0 then NbGr1:=trunc(-Xmin) else NbGr1:=0;
if Xmax>0 then NbGr2:=trunc(Xmax) else NbGr2:=0;
if(Xmax>0)and(Xmin<0) then begin inc(NbG1);Pt1[1]:=P0;end;
if (NbGr1+NbGr2+NbG1>50) then exit;
if NbGr1+NbGr2>0 then begin{graduations ordinaires}
	XV:=XV*pasGr1;YV:=YV*pasGr1;{écart entre 2 graduations}
	for i:=1 to NbGr1 do begin inc(NbG1);with Pt1[NbG1] do begin
		x:=Xecra(XP0-i*XV);y:=Yecra(YP0-i*YV);end;end;
	for i:=1 to NbGr2 do begin inc(NbG1);with Pt1[NbG1] do begin
		x:=Xecra(XP0+i*XV);y:=Yecra(YP0+i*YV);end;end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinAffichage(fig:PfigureGeoplan;num:byte;P:pointer;var dessinHS:boolean);
var NbDec:integer;partieVariable:mot;OkSyntax:boolean;
  function noS(n:byte):mot; {cas d'un identificateur à écrire seul}
	begin with fig^ do if (OC[n].genre=ge_vecteur)or(n in [2,3]) then
  	noS:='\'+nomOCavecVec(n)+'\' else noS:='\'+nomOCavecVec(n)+';s:'+nomOCavecVec(n)+'\';end;
begin with fig^ do with OC[num] do with PaffichageAdessiner(P)^ do begin
EGD:=GD;EnuCdr:=nuCdr;typ:=typ_affichage;xG:=round(CR1(num));NbDec:=0;yH:=round(CR2(num));
if code<>cm_affichageTexte then begin NbDec:=round(CR3(num));if HS then partieVariable:=' *';end;
case code of
	cm_F9scalaireDejaDefini:begin texteAafficher:=noS(AN1(num));
		if not HS then if OC[AN1(num)].genre=ge_scalaire then
       partieVariable:=chaineArrondieS(CR1(AN1(num)),NbDec)
       else partieVariable:=chaineArrondieComplexe(CR1(AN1(num)),CR2(AN1(num)),NbDec);
    end;
	cm_F9CoordonneesPoint:begin texteAafficher:=noS(AN2(num));
		if not repereUnique then texteAafficher:=texteAafficher+'/'+noS(AN1(num));
		if not HS then partieVariable:='('+chaineArrondieS(CR4(num),NbDec)
			+','+chaineArrondieS(CR5(num),NbDec)+')';
		end;
	cm_F9equationdroite,cm_F9equationreduite:begin texteAafficher:=noS(AN2(num));
		if AN3(num)<>0 then texteAafficher:=texteAafficher+noS(AN3(num));
    if not repereUnique then texteAafficher:=texteAafficher+'/'+noS(AN1(num));
		if not HS then partieVariable:=texteEquationDroite(fig,num);end;
	cm_AffichagelongueurSegment:begin texteAafficher:=noS(AN1(num))+noS(AN2(num));
    if not unitelongueurUnique then texteAafficher:=texteAafficher+'/'+noS(nuUL);
		if not HS then partieVariable:=chaineArrondie(CR4(num),NbDec);end;
	cm_AffichageAireTriangle:begin texteAafficher:=noS(AN1(num))+noS(AN2(num))+noS(AN3(num));
		if not unitelongueurUnique then texteAafficher:=texteAafficher+'/'+noS(nuUL);
		if not HS then partieVariable:=chaineArrondie(CR4(num),NbDec);end;
	cm_AffichageAngleGeometrique:begin texteAafficher:=noS(AN1(num))+noS(AN2(num))+noS(AN3(num));
    if not HS then partieVariable:=chaineArrondie(CR4(num),NbDec);
		If EnDegres then partieVariable:=partieVariable+'°';
		end;
	cm_affichageTexte:texteAafficher:=alias(num);
  end;
if (code=cm_affichageTexte) then remplacePartiesVariables(fig,texteAafficher,dessinHS)
	else texteAafficher:=texteAafficher+':'+partieVariable;
encombrementExpG(texteAafficher,YhautAffichage,hauteurAffichage,largeurAffichage,OkSyntax);
if AvoirDeLoin then {taille géante} begin largeurAffichage:=round(largeurAffichage*26/8);
	hauteurAffichage:=round(hauteurAffichage*45/15);
	YhautAffichage:=round(YhautAffichage*45/15);
	end;
hauteurAffichage:=hauteurAffichage-YhautAffichage;
if xG+50>largCadre then xG:=largCadre-50;if xG<0 then xG:=0;
if yH+14>yCloison then yH:=yCloison-14;if yH<2 then yH:=2;
end;end;
{-----------------------------------------------------------------}

{**********  PREPARE DESSIN GENERAL  *************}

procedure prepareDessinOC(fig:PfigureGeoplan;num:byte);
var XP,YP,XD,YD,m:real;numAraf,i:byte;
	entierVise:integer;{pour traces à rafraichir}
	dessinHS:boolean;genreObjLocal:byte;

	procedure effacePrecedent;
	begin with fig^,PblocDessin(blocAdessiner)^ do
	if (EL[num]<>nil) then disposeElementAdessiner(EL[num]);end;

begin with fig^,PblocDessin(blocAdessiner)^,OC[num],GD do begin
if not dessinable then exit;
nouveau:=nil;
if (tracesArafraichir<>nil)and(El[num]<>nil)and Alaisser and not
	PtracesArafraichir(TracesArafraichir)^.correctionEnCours then
{on enregistre l'ancien dans tracesARafraichir si nécessaire}
 with PtracesArafraichir(tracesArafraichir)^ do begin
  DCdeLaFigure:=tracesDC;enregistrementTraceEnCours:=true;
  dessineObjet(fig,num);
  enregistrementTraceEnCours:=false;DCdeLaFigure:=0;
	if nombreDeTraces<60000 then inc(nombreDeTraces);
	if ElAraf[num]=nil then newElementArafraichir(fig,num,ElAraf[num]);
	if ElAraf[num]<>nil then case genre of
		ge_point:with PpointAdessiner(EL[num])^,PpointArafraichir(Elaraf[num])^ do
			begin X1[numProchain]:=Pt.x;Y1[numProchain]:=Pt.y;
			if NbTraces<maxTracesPoint then inc(NbTraces);
			if numProchain<maxTracesPoint then inc(numProchain) else numProchain:=1;
			end;
		ge_droite,ge_demiDroite,ge_segment,ge_cercle,ge_cadre,ge_rectangle,ge_droiteGraduee:
			with PsimpleAdessiner(EL[num])^,PligneArafraichir(Elaraf[num])^ do
			begin X1[numProchain]:=P1.x;Y1[numProchain]:=P1.y;
			X2[numProchain]:=P2.x;Y2[numProchain]:=P2.y;
			if NbTraces<maxTracesLigne then inc(NbTraces);
			if numProchain<maxTracesLigne then inc(numProchain) else numProchain:=1;
			end;
		ge_arc:with ParcAdessiner(EL[num])^,ParcArafraichir(Elaraf[num])^ do
			begin Z1[numProchain]:=X1;T1[numProchain]:=Y1;
			Z2[numProchain]:=X2;T2[numProchain]:=Y2;
			Z3[numProchain]:=X3;T3[numProchain]:=Y3;
			Z4[numProchain]:=X4;T4[numProchain]:=Y4;
			if NbTraces<maxTracesArc then inc(NbTraces);
			if numProchain<maxTracesArc then inc(numProchain) else numProchain:=1;
			end;
		ge_polygone,ge_demiPlan:with PpolygoneAdessiner(EL[num])^,PpolygoneArafraichir(Elaraf[num])^ do
			begin NbPtR[numProchain]:=NbPt;PtR[numProchain]:=Pt;
			if NbTraces<maxTracesPolygone then inc(NbTraces);
			if numProchain<maxTracesPolygone then inc(numProchain) else numProchain:=1;
			end;
		ge_courbe:with PcourbeAdessiner(EL[num])^,PcourbeArafraichir(Elaraf[num])^ do
			begin if courbe[numProchain]<>nil then dispose(courbe[numProchain]);
			courbe[numProchain]:=nil;new(courbe[numProchain]);
			with courbe[numProchain]^ do begin NbPTR:=NbPt;pcdR:=pcd;end;
			if NbTraces<maxTracesCourbe then inc(NbTraces);
			if numProchain<maxTracesCourbe then inc(numProchain) else numProchain:=1;
			end;
	end;
	if modeTraceAlaDemande then
	donneesGroupees:=donneesGroupees and $EFFF;{bit 13 à 0 après enregistrement
	de la trace on remet Alaisser à zéro en attendant la demande de trace suivante}
end;
if HS and (genre<>ge_affichage) then begin effacePrecedent;exit;end;
genreObjLocal:=genre;
if (genreObjLocal=ge_droite)and(code=cm_DroiteAvecRepere) then
	genreObjLocal:=ge_droiteGraduee;
{if ((lieAuLibreActif or ((nuCdr<>0)and OC[nuCdr].lieAuLibreActif))
	Xor casMobile) then exit;}
if not Adessiner or((genreObjLocal=ge_point)and not Amarquer and not OkLettres)
	 then begin effacePrecedent;exit;end;
actualiseCouleur(fig,num);if couleurHS then begin effacePrecedent;exit;end;
newElementAdessiner(genreObjLocal,nouveau);{prévoir le cas droite graduee}dessinHS:=false;
case genreObjLocal of
	ge_point:PrepareDessinPoint(fig,num,nouveau,dessinHS);
	ge_segment:PrepareDessinSegment(fig,num,nouveau,dessinHS);
	ge_droite:prepareDessinDroite(fig,num,nouveau,dessinHS);
	ge_droitegraduee:prepareDessinDroiteGraduee(fig,num,nouveau);
	ge_demiDroite:PrepareDessinDemiDroite(fig,num,nouveau,dessinHS);
	ge_Repere:PrepareDessinRepere(fig,num,nouveau);
	ge_rectangle,ge_cadre:PrepareDessinRectangle(fig,num,nouveau);
	ge_polygone,ge_demiPlan:PrepareDessinPolygone(fig,num,nouveau);
	ge_courbe:PrepareDessinCourbe(fig,num,nouveau);
	ge_cercle:PrepareDessinCercle(fig,num,nouveau,dessinHS);
	ge_arc:PrepareDessinArc(fig,num,nouveau,dessinHS);
	ge_affichage:prepareDessinAffichage(fig,num,nouveau,dessinHS);
	end;
{dessinHS:=dessinHS or ((nuCdr>0) and cadre[nuCdr].cadreHS);}
if dessinHS then begin disposeElementAdessiner(nouveau);effacePrecedent;
	exit;end;
disposeElementAdessiner(EL[num]);EL[num]:=nouveau;nouveau:=nil;
end;end;
{-----------------------------------------------------------------}
function IlyaQuelqueChoseADessiner(fig:PFigureGeoplan):boolean;
var i:byte;
begin
	with fig^,PblocDessin(blocAdessiner)^ do for i:=4 to NbOC do
		if EL[i]<>nil then begin IlyaQuelqueChoseADessiner:=true;exit;end;
	IlyaQuelqueChoseADessiner:=false;
end;
{-----------------------------------------------------------------}
procedure DisposeTracesArafraichir(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if tracesArafraichir<>nil then begin
	with PtracesArafraichir(tracesArafraichir)^ do begin
  	for i:=premOC to NbOC do
			if ElAraf[i]<>nil then	disposeElementArafraichir(fig,i,ElAraf[i]);
    SelectObject(TracesDC,OldTracesBitmap);
		DeleteDC(TracesDC);
		DeleteObject(TracesBitmap);
    end;
	dispose(PtracesArafraichir(tracesArafraichir));
	tracesArafraichir:=nil;end;
end;end;
{-----------------------------------------------------------------}
procedure NewTracesArafraichir(fig:PfigureGeoplan);
var i:byte;oldBkMode:integer;OldBrush:Thandle;
begin with fig^ do begin
if tracesArafraichir<>nil then disposeTracesArafraichir(fig);
tracesArafraichir:=New(PtracesArafraichir);
prepareDessin(fig);
with PtracesArafraichir(tracesArafraichir)^ do begin
	for i:=premOC to 255 do ElAraf[i]:=nil;NombreDeTraces:=0;
  largTraces:=largCadre;hautTraces:=hautCadre;
  TracesDC:=GetDC(0);
	TracesBitMap:=createCompatibleBitMap(TracesDC,largTraces,hautTraces);
  releaseDC(0,TracesDC);
  TracesDC:=createCompatibleDC(0);
  oldTracesBitMap:=SelectObject(TracesDC,TracesBitMap);
	DCdeLaFigure:=tracesDC;dessineFondFigure(fig);DCdeLaFigure:=0;
  correctionEnCours:=false;
end;end;end;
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
function raffineAffichageDesNoms(fig:PfigureGeoplan):boolean;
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
		if intersectRect(intersection,rectangle,rectPris[j]) then exit;       {D2}
	placeLibre:=true;enregistre;end;end;

begin raffineAffichageDesNoms:=false;
if not(cm_separerLettres in fig^.ensembleOptions) then exit;
new(varLoc);with fig^,PblocDessin(blocAdessiner)^,varLoc^ do begin
if not OkLettres or modeTrace or modeTracealaDemande then
	begin dispose(varLoc);exit;end;
NbRectPris:=0;
if EL[4]<>nil then with PrepereAdessiner(EL[4])^,rectangle do begin
	dimNomEcran('o',largeurNom,hauteurNom);
	left:=P3.x-largeurNom-1;right:=left+largeurNom;
	top:=P1.y+1;bottom:=top+hauteurNom;enregistre;end;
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
metAjourFenetre(fig);
end;dispose(varLoc);end;
{-----------------------------------------------------------------}
procedure CalculeEchelleAAppliquerImpression(fig:PFigureGeoplan);
var unite:real;
begin with fig^,tableDesVariablesPartagees^ do begin
	{on recherche la largeur de la feuille}
	if largeurPapierMaxEnMM=0 then begin echelleAAppliquer:=1;exit;end;
	EchelleSpecialeEncours:=true;
	unite:=copieImpressionMMdefaut;
	if not copieImpressionLargeurImageDefaut then
		echelleAAppliquer:=(Unite/UxEcr)*(largPagPix/largeurPapierMaxEnMM)/3
	else echelleAAppliquer:=(Unite/largCadre)*(largPagPix/largeurPapierMaxEnMM)/3;
end;end;
{-----------------------------------------------------------------}
function PbAvecAffichages(fig:PfigureGeoplan):byte;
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
	CalculeEchelleAAppliquerImpression(fig);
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


		{***  CREATIONS DESTRUCTIONS DES ELEMENTS A DESSINER  ***}

procedure DisposeBlocdessin(var P:pointer);
var i:byte;
begin if P=nil then exit;with PblocDessin(P)^ do begin for i:=4 to 255 do
	disposeElementAdessiner(EL[i]);
  if bitmapAdessiner<>nil then bitmapAdessiner.free;end;
dispose(PblocDessin(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewBlocDessin(var P:pointer);
var i:byte;
begin if P<>nil then disposeBlocDessin(P);
P:=New(PblocDessin);with PblocDessin(P)^ do begin
for i:=4 to 255 do EL[i]:=nil;bitmapAdessiner:=nil;
for i:=premOC to 255 do cadre[i].cadreHS:=true;end;end;
{-----------------------------------------------------------------}
procedure prepareDessin(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin calculeCadresEcran(fig);
prepareDessinOC(fig,4);{repère oxy}
for i:=premOC to NbOC do prepareDessinOC(fig,i);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinPartieMobile(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
for i:=4 to NbOC do if OC[i].lieAuLibreActif
	or((OC[i].nuCdr<>0) and OC[OC[i].nuCdr].lieAuLibreActif)
  or(OC[i].GD.numRouge>0)and OC[OC[i].GD.numRouge].lieAuLibreActif
  or(OC[i].GD.numVert>0)and OC[OC[i].GD.numVert].lieAuLibreActif
  or(OC[i].GD.numBleu>0)and OC[OC[i].GD.numBleu].lieAuLibreActif
	or((pos('val(',alias(i))>0)and(OC[i].GD.Adessiner))
	 then
	prepareDessinOC(fig,i);
calculeCadresEcran(fig);
end;end;
{-----------------------------------------------------------------}
procedure dessineFigureDansBitmapAdessiner(fig:PfigureGeoplan);
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if bitmapAdessiner=nil then bitmapAdessiner:=Tbitmap.create;
if (bitmapAdessiner.width<>largCadre)or(bitmapAdessiner.height<>hautCadre) then begin
  bitmapAdessiner.width:=largCadre;bitmapAdessiner.height:=hautCadre;end;
DCdeLaFigure:=bitmapAdessiner.canvas.handle;
setSaveDCAutorise(false);dessineFigure(fig);setSaveDCAutorise(true);
DCdeLafigure:=0;end;end;
{-----------------------------------------------------------------}
procedure metAjourFenetre(fig:PfigureGeoplan);
begin with fig^ do begin dessineFigureDansBitMapAdessiner(fig);
invalidateRect(fenetre,nil,false);updateWindow(fenetre);end;end;
{-----------------------------------------------------------------}
procedure GPmetAjourFenetre(numFig:integer);
begin if existefigureDeNumero(NumFig) then metAjourFenetre(tableDesFigures[numFig]);end;
{-----------------------------------------------------------------}
procedure redessineBrutal(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
with PblocDessin(blocAdessiner)^ do if not (modeTrace or modeTraceAlaDemande) then
	for i:=4 to 255 do if EL[i]<>nil then disposeElementAdessiner(EL[i]);
prepareDessin(fig);metAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}
procedure DeplaceAffichage(fig:PfigureGeoplan;num:byte;nouvX,nouvY:integer);
begin with fig^,PblocDessin(blocAdessiner)^,PaffichageAdessiner(EL[num])^ do begin
if nouvX+largeuraffichage>largCadre then nouvX:=largCadre-largeurAffichage;
if nouvY+hauteurAffichage>yCloison then nouvY:=yCloison-hauteurAffichage;
if nouvX<2 then nouvX:=2;if nouvY<1 then nouvY:=1;
if (nouvX=xG)and(nouvY=yH) then exit;
figureModifiee:=true;xG:=nouvX;yH:=nouvY;metAjourFenetre(fig);end;end;
{-----------------------------------------------------------------}
procedure DeplaceCloison(fig:PfigureGeoplan;nouvY:integer);
begin with fig^ do begin
if nouvY+5>largCadre then nouvY:=largCadre-5;if nouvY<3 then nouvY:=3;
if nouvY=yCloison then exit;
figureModifiee:=true;yCloison:=nouvY;redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
procedure DeplaceCadreImpressionCopie(fig:PfigureGeoplan;nouvX,nouvY:integer;NumCote:byte);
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
	if (X2-X1<10) or (Y2-Y1<10) then exit;
	XG:=round(1000*(X1/largCadre))/1000;YG:=round(1000*(Y1/hautCadre))/1000;
	XD:=round(1000*(X2/largCadre))/1000;YD:=round(1000*(Y2/hautCadre))/1000;
	figureModifiee:=true;redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure redessine(fig:PfigureGeoplan);
begin if fig^.modeTrace or fig^.modeTraceAlaDemande then begin
	prepareDessin(fig);metAjourFenetre(fig);
end else redessineBrutal(fig);end;
{-----------------------------------------------------------------}
procedure redessinePartieMobile(fig:PfigureGeoplan);
begin prepareDessinPartieMobile(fig);metAjourFenetre(fig);end;
{-----------------------------------------------------------------}
procedure CalculeNouveauRepere(fig:PfigureGeoplan);
begin with fig^ do begin
if largCadre>hautCadre then ratX:=hautCadre/200 else ratX:=largCadre/200;
uXEcr:=uX*ratX;
XorigEcr:=largCadre/2+Xorig*ratX;
YorigEcr:=hautCadre/2+Yorig*ratX;
CR[7]:=-XorigEcr/uXecr;{Xmin}
CR[8]:=(largCadre-XorigEcr)/uXecr;{Xmax}
CR[9]:=(YorigEcr-HautCadre)/uXecr;{Ymin}
CR[10]:=YorigEcr/uXecr;{Ymax}
end;end;
{-----------------------------------------------------------------}
procedure AppliqueNouveauRepere(fig:PfigureGeoplan);
begin with fig^ do begin CalculeNouveauRepere(fig);
ConstruitObjetsLiesAfenetre(fig);
redessineBrutal(fig);end;end;
{-----------------------------------------------------------------}
function CalculeAvecNouveauCadre(fig:PfigureGeoplan):boolean;
{c'est le début de ce que faisait appliqueNouveauCadre mais
 sans le redessineBrutal}
var l,h:integer;i:byte;
begin with fig^ do begin result:=false;if fenetre=0 then exit;
if not figureDeGeoplace then getClientRect(fenetreControle,cadrePrincipal)
	else getClientRect(fenetre,CadrePrincipal);
	with cadrePrincipal do begin l:=right-left;h:=bottom-top;end;
  if not figureDeGeoplace then begin dec(l);dec(h);end;
	OldLargCadre:=largCadre;OldHautCadre:=hautCadre;OldRatX:=ratX;
	if (l=0)or(h=0)or((largCadre=l)and(hautCadre=h)) then begin result:=false;exit;end;
	largCadre:=l;hautCadre:=h;
  result:=true;
CalculeNouveauRepere(fig);ConstruitObjetsLiesAfenetre(fig);end;end;
{-----------------------------------------------------------------}
procedure corrigeTracesArafraichir(fig:PfigureGeoplan);
var j,k:byte;i,jj:word;  	echelle,decaX,decaY:real;
	procedure recXY(var X,Y:integer);
	begin X:=round(X*echelle+decaX);Y:=round(Y*echelle+decaY);end;
begin with fig^,PtracesArafraichir(tracesArafraichir)^ do begin echelle:=ratX/oldRatX;
decaX:=largCadre/2-echelle*OldLargCadre/2;decaY:=hautCadre/2-echelle*OldHautCadre/2;
for j:=premOC to NbOC do if ElAraf[j]<>nil then begin
	case OC[j].genre of
		ge_point:with PpointArafraichir(ElAraf[j])^ do for i:=1 to NbTraces do recXY(X1[i],Y1[i]);
		ge_droite,ge_demiDroite,ge_segment,ge_droiteGraduee,ge_cercle,ge_rectangle,ge_cadre:
			with PligneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do begin recXY(X1[i],Y1[i]);recXY(X2[i],Y2[i]);end;
		ge_arc:with ParcArafraichir(ElAraf[j])^ do for i:=1 to NbTraces do begin
			recXY(Z1[i],T1[i]);recXY(Z2[i],T2[i]);recXY(Z3[i],T3[i]);recXY(Z4[i],T4[i]);end;
		ge_polygone,ge_demiPlan:with PpolygoneArafraichir(ElAraf[j])^ do
			for i:=1 to NbTraces do for k:=1 to NbPtR[i] do with PtR[i][k] do recXY(X,Y);
		ge_courbe:with PcourbeArafraichir(ElAraf[j])^ do for i:=1 to NbTraces do with courbe[i]^ do
			for jj:=1 to NbPtR do with pcdR[jj] do recXY(Xec,Yec);
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure corrigeBitMapTraces(fig:PfigureGeoplan);
begin with fig^,PtracesArafraichir(tracesArafraichir)^ do begin
SelectObject(TracesDC,OldTracesBitmap);DeleteDC(TracesDC);DeleteObject(TracesBitmap);
largTraces:=largCadre;hautTraces:=hautCadre;
TracesDC:=GetDC(0);
TracesBitMap:=createCompatibleBitMap(TracesDC,largTraces,hautTraces);
releaseDC(0,TracesDC);
TracesDC:=createCompatibleDC(0);
oldTracesBitMap:=SelectObject(TracesDC,TracesBitMap);
DCdeLaFigure:=tracesDC;calculeCadresEcran(fig);dessineFondFigure(fig);
correctionEnCours:=true;rafraichitTraces(fig);DCdeLaFigure:=0;
end;end;
{-----------------------------------------------------------------}
procedure AppliqueNouveauCadre(fig:PfigureGeoplan);
begin CalculeAvecNouveauCadre(fig);
with fig^ do if ((largCadre<>OldLargCadre)or(hautCadre<>OldHautCadre))
	and(modeTrace or modeTraceAlademande)and(tracesArafraichir<>nil) then
	begin corrigeTracesArafraichir(fig);corrigeBitMapTraces(fig);end;
RedessineBrutal(fig);
if fig^.tracesArafraichir<>nil then
	PTracesArafraichir(fig^.tracesArafraichir)^.correctionEnCours:=false;end;
{-----------------------------------------------------------------}
function DeplaceFigure(fig:PfigureGeoplan;DX,DY:real):boolean;
begin with fig^ do begin deplaceFigure:=false;
if modetrace or modeTraceAlaDemande or changementDeCadrageInterdit then exit;
Xorig:=Xorig+DX;Yorig:=Yorig+DY;deplaceFigure:=true;
appliqueNouveauRepere(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
function AgranditFigure(fig:PfigureGeoplan;rapport:real):boolean;
{var xx,yy:real;}
begin with fig^ do begin AgranditFigure:=false;
if modetrace or modeTraceAlaDemande or changementDeCadrageInterdit then exit;
{xx:=Xreal(largCadre div 2);yy:=Yreal(hautCadre div 2);}
uX:=uX*rapport;Xorig:=Xorig*rapport;Yorig:=Yorig*rapport;
{Xorig:=-uX*xx;Yorig:=-uX*yy;}AgranditFigure:=true;
appliqueNouveauRepere(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure repeintFigureGP(fig:PfigureGeoplan;DCfourni:HDC);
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
procedure repeintFigureGPparNumero(numFig:integer;DCfourni:hDC);
begin if existeFigureDeNumero(numFig) then repeintFigureGP(tableDesFigures[numFig],DCfourni);end;
{-----------------------------------------------------------------}
procedure changeTaille(fig:PfigureGeoplan;cadre:Trect);
begin with cadre do MoveWindow(fig^.fenetre,0,0,right-left,bottom-top,false);
AppliqueNouveauCadre(fig);end;
{-----------------------------------------------------------------}
function optionLettres(fig:PfigureGeoplan):boolean;
begin with fig^ do begin optionLettres:=true;
if not(cm_lettres in ensembleOptions) then begin optionLettres:=false;exit;end;
OkLettres:=not OkLettres;redessine(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
function optionDessinRoxy(fig:PfigureGeoplan):boolean;
begin with fig^ do begin optionDessinRoxy:=true;
if not(cm_oxyDessine in ensembleOptions) or OC[4].protege then
	begin optionDessinRoxy:=false;exit;end;
with OC[4],GD do if ADessiner then
	recoitStyle(Sty_NonDessine)	else recoitStyle(Sty_Dessine);
FigureModifiee:=true;redessine(fig);end;end;
{-----------------------------------------------------------------}
procedure optionCadrageInitial(fig:PfigureGeoplan);
begin with fig^ do begin
if changementDeCadrageInterdit then exit;
Xorig:=XorigInit;Yorig:=YorigInit;uX:=uXinit;
appliqueNouveauRepere(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure SelectionneCoefPourHiMetric;
var ADC:HDC;
begin ADC:=GetDC(0);echelleAappliquer:=2540/GetDeviceCaps(ADC,LogPixelsX);
ReleaseDC(0,ADC);echelleSpecialeEnCours:=true;end;
{-----------------------------------------------------------------}
function HmetaDessin(numFig:smallint):LongInt;stdcall;
var DClocal:HDC;
begin result:=0;if tableDesFigures[numFig]=nil then exit;
with tableDesFigures[numFig]^,PblocDessin(blocAdessiner)^ do begin
if bitmapAdessiner=nil then exit;
DClocal:=createMetafile(nil);
bitblt(DClocal,0,0,bitmapAdessiner.width,bitmapAdessiner.height,
	bitmapAdessiner.canvas.handle,0,0,SRCcopy);
result:=closeMetaFile(DClocal);
end;end;
{-----------------------------------------------------------------}
procedure copieVectoriseeWin32(fig:PfigureGeoplan);
var ADC:HDC;metafileAcopier:Tmetafile;metafileCanvasAcopier:TmetafileCanvas;
	MyFormat:word;Adata:Thandle;Apalette:Hpalette;
  pcharLocal:array[0..201]of char;EMFHeader: TEnhMetaHeader;
begin with fig^,PblocDessin(blocAdessiner)^,tableDesVariablesPartagees^ do begin
if pourFigurePassive then begin
  metaFileAcopier:=Tmetafile.create;
	metafileAcopier.width:=largCadre;metafileAcopier.height:=hautCadre;
  metafileCanvasAcopier:=TmetafileCanvas.create(metafileAcopier,0);
	DCdeLaFigure:=metafileCanvasAcopier.Handle;copieEnCours:=true;
  setSaveDCautorise(false);dessineFigure(fig);setSaveDCautorise(true);
	DCdeLaFigure:=0;copieEnCours:=false;
  metafileCanvasAcopier.free;
  metafileAcopier.SaveToClipboardFormat(MyFormat,Adata,Apalette);
	clipboard.SetAsHandle(MyFormat,Adata);
	metafileAcopier.free;
  exit;end;
{essai à vide pour récupérer des données indispensables au calcul 
de l'échelle et que je ne sais pas récupérer autrement}
	{création et dimensionnement du metafile}
metaFileAcopier:=Tmetafile.create;
metafileAcopier.width:=largeurAimprimerCopier;
metafileAcopier.height:=HauteurAimprimerCopier;
metafileAcopier.MMwidth:=round(largeurImageVoulueEnMM*100);
metafileAcopier.MMheight:=round(HauteurAimprimerCopier
  /LargeurAimprimerCopier*metafileAcopier.MMwidth);
  {création et dessin dans le metafileCanvas}
metafileCanvasAcopier:=TmetafileCanvas.create(metafileAcopier,0);
DCdeLaFigure:=metafileCanvasAcopier.Handle;copieEnCours:=true;
setSaveDCautorise(false);dessineFigure(fig);setSaveDCautorise(true);
DCdeLaFigure:=0;copieEnCours:=false;
	{transfert, calcul de l'échelle et libérations}
metafileCanvasAcopier.free;
GetEnhMetaFileHeader(metaFileAcopier.handle, Sizeof(EMFHeader), @EMFHeader);
EchelleAappliquer:=LargeurImageVoulueEnMM/largeurAimprimerCopier
	*EMFHeader.szlDevice.cx/EMFHeader.szlMillimeters.cx;
metafileAcopier.free;
{maintenant qu'on a l'échelle, on recommence pour de vrai}
{création et dimensionnement du metafile}
metaFileAcopier:=Tmetafile.create;
metafileAcopier.MMwidth:=round(largeurImageVoulueEnMM*100);
metafileAcopier.MMheight:=round(HauteurAimprimerCopier
  /LargeurAimprimerCopier*metafileAcopier.MMwidth);
  {création et dessin dans le metafileCanvas}
metafileCanvasAcopier:=TmetafileCanvas.create(metafileAcopier,0);
DCdeLaFigure:=metafileCanvasAcopier.Handle;
copieEnCours:=true;EchelleSpecialeEnCours:=true;
optionCopieNB:=typeDeCopieParDefaut=typCopie_VectoriseeNoirEtBlanc;
calculeCadresEcran(fig);{pour faire le changement d'échelle sur les cadres de clipping}
SetWindowOrgEx(DCdeLaFigure,cadreTotal.left,cadreTotal.top,nil);{translation de l'origine}
setSaveDCautorise(false);dessineFigure(fig);setSaveDCautorise(true);
DCdeLaFigure:=0;EchelleSpecialeEnCours:=false;copieEnCours:=false;optionCopieNB:=false;
calculeCadresEcran(fig);{remise en état des cadres de clipping}
{transfert, copie et libérations}
metafileCanvasAcopier.free;{cette libération transfère le dessin dans metafileAcopier}
{essai d'abandon du changement d'échelle pour se rapprocher d'un whiswhig}
 
metafileAcopier.SaveToClipboardFormat(MyFormat,Adata,Apalette);
clipboard.SetAsHandle(MyFormat,Adata);
metafileAcopier.free;
end;end;
{-----------------------------------------------------------------}
procedure copieFigure(fig:PfigureGeoplan;typeDeCopie:byte);
begin with fig^,PblocDessin(blocAdessiner)^,tableDesVariablesPartagees^ do begin
if bitmapAdessiner=nil then begin prepareDessin(fig);
	dessineFigureDansBitmapAdessiner(fig);end;
calculeCadreImpressionCopie(fig);
if typeDeCopie<>typCopie_BitmapCouleurNonAjustee then begin
	if copieImpressionLargeurImageDefaut then largeurImageVoulueEnMM:=copieImpressionMMdefaut
  else largeurImageVoulueEnMM:=copieImpressionMMdefaut*LargeurAimprimerCopier/uXecr;
  end;
case typeDeCopie of
	typCopie_BitmapCouleurAjustee:begin remplitBitmapImpressionCopie(bitmapAdessiner);
 		copieAjusteeBitmapFigureGeoplace;end;
  typCopie_BitmapCouleurNonAjustee:begin remplitBitmapImpressionCopie(bitmapAdessiner);
 		copieBitmapFigureGeoplace;end;
  else copieVectoriseeWin32(fig);
  end;
end;end;
{-----------------------------------------------------------------}
function enregistreImageVectorisee(fig:PfigureGeoplan;NomFichImage:Pchar):boolean;
var ADC:HDC;metafileAcopier:Tmetafile;metafileCanvasAcopier:TmetafileCanvas;
begin with fig^,PblocDessin(blocAdessiner)^,tableDesVariablesPartagees^ do begin
{création et dimensionnement du metafile}
metaFileAcopier:=Tmetafile.create;
metafileAcopier.width:=LargeurAimprimerCopier;
metafileAcopier.height:=HauteurAimprimerCopier;
{création du metafileCanvas}
ADC:=GetDC(fenetre);
metafileCanvasAcopier:=TmetafileCanvas.create(metafileAcopier,ADC);
ReleaseDC(0,ADC);
{dessin dans le metafileCanvas}
DCdeLaFigure:=metafileCanvasAcopier.Handle;
copieEnCours:=true;
calculeCadresEcran(fig);{pour faire le changement d'échelle sur les cadres de clipping}
SetWindowOrgEx(DCdeLaFigure,gaucheAimprimerCopier,
	hautAimprimerCopier,nil);{translation de l'origine}
setSaveDCautorise(false);dessineFigure(fig);setSaveDCautorise(true);
DCdeLaFigure:=0;copieEnCours:=false;
calculeCadresEcran(fig);{remise en état des cadres de clipping}
{transfert, copie et libérations}
metafileCanvasAcopier.free;{cette libération transfère le dessin dans metafileAcopier}
result:=true;
try metafileAcopier.SaveToFile(NomFichImage); except result:=false;end;
metafileAcopier.free;
end;end;
{-----------------------------------------------------------------}
function GPenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
var suff:mot;
begin with tableDesFigures[numFig]^,tableDesVariablesPartagees^ do begin
calculeCadreImpressionCopie(tableDesFigures[numFig]);
suff:=majuscule(copy(NomFichImage,length(nomFichImage)-3,4));
if suff='.JPG' then begin remplitBitmapImpressionCopie(PblocDessin(blocAdessiner)^.bitmapAdessiner);
	result:=enregistreImageJpegFigureGeoplace(NomFichImage);end
else if suff='.EMF' then
	result:=enregistreImageVectorisee(tableDesFigures[numFig],NomFichImage)
else result:=false;
end;end;
{-----------------------------------------------------------------}
procedure QuitteModeTrace(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if not (modeTrace or modeTraceAlaDemande)then exit;
modeTrace:=false;modeTraceAlaDemande:=false;
for i:=premOC to NbOC do with OC[i].GD do
	donneesGroupees:=donneesGroupees and $EFFF;{bit 13 à 0}
if tracesArafraichir<>nil then disposeTracesArafraichir(fig);
tracesArafraichir:=nil;redessine(fig);end;end;
{-----------------------------------------------------------------}
procedure PrepareTracesCommande(fig:PfigureGeoplan;numCom:byte);
var i:byte;
begin with fig^,OC[numCom] do begin EnsSelectionTrace:=[];
for i:=1 to NoAn do include(EnsSelectionTrace,AN[NuAN+i-1]);end;end;
{-----------------------------------------------------------------}
procedure prepareObjetsALaisser(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin if EnsSelectionTrace=[] then exit;
for i:=1 to NbOC do if (i in EnsSelectionTrace) then
	with OC[i],GD do donneesGroupees:=donneesGroupees or $1000;{bit 13 à 1}
end;end;
{-----------------------------------------------------------------}
procedure prepareTraces(fig:PfigureGeoplan);
var i,num,typ:byte;taille,entierVise,tailleUneTrace:integer;
begin with fig^ do begin if modeTrace or (EnsSelectionTrace=[]) then exit;
modeTrace:=true;
if not NePasEnregistrerLesTraces then NewTracesArafraichir(fig);
prepareObjetsAlaisser(fig);
end;end;
{-----------------------------------------------------------------}
procedure prepareTracesAlaDemande(fig:PfigureGeoplan);
var i,num,typ:byte;taille,entierVise,tailleUneTrace:integer;
begin with fig^ do begin
if modeTraceAlaDemande or (EnsSelectionTrace=[]) then exit;
modeTraceAlaDemande:=true;NewTracesArafraichir(fig);
end;end;
{-----------------------------------------------------------------}
procedure completeAvecDescendants(fig:PfigureGeoplan;var ens:byteSet);
var i:byte;ante:byteSet;
begin with fig^ do for i:=premOC to NbOC do if not(i in ens) then begin
ensembleAntecedents(fig,i,ante);if ante*ens<>[] then include(ens,i);
end;end;
{-----------------------------------------------------------------}
procedure redessineEnsemble(fig:PfigureGeoplan;ens:byteSet);
var i:byte;ilyaDesCadres:boolean;ToutAredessiner:boolean;
begin with fig^ do begin if ens=[] then exit;
ilyaDesCadres:=false;
for i:=premOC to NbOC do if (i in ens)and(OC[i].genre=ge_cadre) then begin
	ilyaDesCadres:=true;break;end;
if ilyaDesCadres then begin appliqueNouveauRepere(fig);exit;end;
ToutAredessiner:=true;
for i:=premOC to NbOC do if not (i in ens)and(OC[i].dessinable)and(OC[i].GD.Adessiner)
	then begin ToutAredessiner:=false;break;end;
if ToutAredessiner and not(modeTrace or modeTraceAlaDemande) then
	begin appliqueNouveauRepere(fig);exit;end;
calculeCadresEcran(fig);
for i:=premOC to NbOC do if (i in ens)or((OC[i].nuCdr<>0)and(OC[i].nuCdr in ens))
  or((OC[i].GD.numRouge>0)and(OC[i].GD.numRouge in ens))
  or((OC[i].GD.numVert>0)and(OC[i].GD.numVert in ens))
  or((OC[i].GD.numBleu>0)and(OC[i].GD.numBleu in ens))
  or((pos('val(',alias(i))>0)and(OC[i].GD.Adessiner))
	then prepareDessinOC(fig,i);
calculeCadresEcran(fig);metAjourFenetre(fig);
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure reconstruitEtRedessineAvecDescendants(fig:PfigureGeoplan;
	ens:byteSet);
var i:byte;ilyaDesCadres:boolean;ToutAredessiner:boolean;
		j,k:byte;ens2:byteSet;Xprec,Yprec:real;
begin with fig^ do begin if ens=[] then exit;
completeAvecDescendants(fig,ens);
if 4{Roxy} in ens then for i:=premOC to NbOC do if {@@@ A controler}
	OC[i].code in ensCmAreconstruireSiNouveauCadre then exclude(ens,i);
for i:=premOC to NbOC do if i in ens then construitObjet(fig,i);
{s'occuper ici de recoller si possible les points collés}
for j:=premOC to NbOC do with OC[j] do if (code=cm_pointLibre)and(numeroAimant<>0)
	and(numeroAimant in ens)and not OC[numeroAimant].HS
	and not pointsConfondus(fig,j,numeroAimant) then begin
	Xprec:=CR[nuCR];Yprec:=CR[nuCR+1];
	ens2:=[j];completeAvecDescendants(fig,ens2);
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);
	for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
	if not OC[numeroAimant].HS and pointsConfondus(fig,j,numeroAimant) then
		{on accepte}ens:=ens+ens2
	else begin {on renonce et on remet comme avant}
		CR[nuCR]:=Xprec;CR[nuCR+1]:=Yprec;
		for i:=premOC to NbOC do if i in ens2 then construitObjet(fig,i);
		end;
	end;
{fin du traitement des points collés}
if 4 in ens then begin appliqueNouveauRepere(fig);exit;end;
ilyaDesCadres:=false;
for i:=premOC to NbOC do if (i in ens)and(OC[i].genre=ge_cadre) then begin
	ilyaDesCadres:=true;break;end;
if ilyaDesCadres then begin appliqueNouveauRepere(fig);exit;end;
ToutAredessiner:=true;
for i:=4 to NbOC do if not (i in ens)and(OC[i].dessinable)and(OC[i].GD.Adessiner)
	then begin ToutAredessiner:=false;break;end;
if ToutAredessiner and not(modeTrace or modeTraceAlaDemande) then
	begin appliqueNouveauRepere(fig);exit;end;
calculeCadresEcran(fig);
{rajouter dans l'ensemble des objets dont le dessin sera à repréparer les
points avec alias comportant une valeur susceptible de devoir être actualisée}
for i:=premOC to NbOC do if not(i in ens)and(OC[i].genre in[ge_point,ge_affichage])
	and(pos('val(',alias(i))>0)and(OC[i].GD.Adessiner) then include(ens,i);
if fenetre<>fenetreCourrier then begin
  for i:=4 to NbOC do if (i in ens)or((OC[i].nuCdr<>0)and(OC[i].nuCdr in ens))
    or((OC[i].GD.numRouge>0)and(OC[i].GD.numRouge in ens))
  	or((OC[i].GD.numVert>0)and(OC[i].GD.numVert in ens))
  	or((OC[i].GD.numBleu>0)and(OC[i].GD.numBleu in ens))
	then prepareDessinOC(fig,i);
  calculeCadresEcran(fig);
  metAjourFenetre(fig);
	exit;end;
for i:=4 to NbOC do if (i in ens)or((OC[i].nuCdr<>0)and(OC[i].nuCdr in ens))
  or((OC[i].GD.numRouge>0)and(OC[i].GD.numRouge in ens))
  or((OC[i].GD.numVert>0)and(OC[i].GD.numVert in ens))
  or((OC[i].GD.numBleu>0)and(OC[i].GD.numBleu in ens))
	then prepareDessinOC(fig,i);
{for i:=premOC to NbOC do if i in ens then prepareDessinOC(fig,i);}
calculeCadresEcran(fig);metAjourFenetre(fig);
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure agite(fig:PfigureGeoplan;ens:byteSet;var coef:array40real;
	enDessinant:boolean);
var i,numCR:byte;
begin with fig^ do begin if ens=[] then exit;numCR:=1;
for i:=premOC to NbOC do if i in ens then with OC[i] do begin
	case code of
		cm_PointLibre:begin CR[nuCR]:=coef[numCR];inc(numCR);
			CR[nuCR+1]:=coef[numCR];inc(numCR);end;
		cm_PointAcoordonneesEntieres,cm_PointDansCadre:begin CR[nuCR+2]:=coef[numCR];
			inc(numCR);CR[nuCR+3]:=coef[numCR];inc(numCR);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
			begin CR[nuCR+2]:=coef[numCR];inc(numCR);end;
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
procedure litCoef(fig:PfigureGeoplan;ens:byteSet;var coef:array40real;var NbCoef:byte);
var i,num,numCR:byte;
begin with fig^ do begin numCR:=1;
for i:=premOC to NbOC do if i in ens then with OC[i] do begin
	case code of
		cm_PointLibre:begin coef[numCR]:=CR1(i);inc(numCR);
			coef[numCR]:=CR2(i);inc(numCR);end;
		cm_PointAcoordonneesEntieres,cm_PointDansCadre:begin coef[numCR]:=CR3(i);
			inc(numCR);coef[numCR]:=CR4(i);inc(numCR);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
			begin coef[numCR]:=CR3(i);inc(numCR);end;
		cm_VariableEntiere,cm_VariableReelle:
			begin coef[numCR]:=CR4(i);inc(numCR);end;
		cm_VariableEntiereLibre,cm_VariableReelleLibre:
			begin coef[numCR]:=CR1(i);inc(numCR);end;
	end;{of case}

if numCR>39 then begin nbcoef:=39;exit;end;
end;{for}nbcoef:=numcr-1;
end;end;
{-----------------------------------------------------------------}
procedure basculeTaille(fig:PfigureGeoplan);
begin with fig^ do AvoirDeLoin:=not AvoirDeLoin;
redessineBrutal(fig);end;
{-----------------------------------------------------------------}
begin curseurPrecedent:=0;sablierEnCours:=false;pourFigurePassive:=false;end.








