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
{version delphi du 02-01-2003}
unit GPsouris;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,SysUtils,gcconst,gpconst,BaseProc,GPbasCal,GPnumero,GPType,basetype,
	GPatome,GPconstr,GPpredes,GPDesFig,GPpremob,GPobjcli,
  GpCreobj,GPAnobj,fenExpr,infobj, Types, WinCompat;

procedure boutonDroitAppuye(fig:PfigureGeoplan;var msg:Tmessage);
procedure boutonDroitLache(fig:PfigureGeoplan;var msg:Tmessage);
procedure boutonGaucheAppuye(fig:Pfiguregeoplan;var msg:Tmessage);
procedure boutonGaucheLache(fig:Pfiguregeoplan;var msg:Tmessage);
function objetClique(fig:Pfiguregeoplan;var msg:Tmessage;
	var numOb:byte):boolean;export;
{procedure changeStyleClique(fig:Pfiguregeoplan;var msg:Tmessage);export;}
procedure SourisDeplacee(fig:Pfiguregeoplan;var msg:Tmessage);
function elementDeplacableSurvole(fig:Pfiguregeoplan;X,Y:integer):integer;
procedure detruitCurseurs;

var AltAppuye,MAJappuye,CTRLappuye:boolean;
	stockNLibreActif:byte;{pour le remettre après la souris à celui
									du clavier}

implementation

uses GPstyle,GPdialog,gprapour,gpfenCom,GPcurseur;

{*************  partie concernant le mode MOUVOIR  ************}

var X0,unite:real;plutotH:boolean;{utilises pour les deplacements a la
souris des mobiles sur lignes droites: si la ligne est plutot horizontale,
la position du mobile sera calculee avec l'abscisse de la souris,sinon elle
sera calculee avec l'ordonnee}
		Y0,unite2,{pour reperes crees}
		XV1,YV1,XV2,YV2,{pour reperes 3pt}
		XXprecedent,YYprecedent:real;{pour ne pas redessiner si non bouge}
		deplacementCloisonEnCours,deplacementCadreImpressionCopieEnCours:boolean;
		NumCote:byte;{le numero du coté du cadreImpressioCopie à déplacer}
		dxAff,dyAff:integer;{décalage entre la position de la souris
			et l'angle supérieur gauche de l'affichage}
		numeroCurseurAdeplacer:byte;{portage : variable dont on tire le bouton du curseur, ou 0}
		mainEnCours,MainPinceeEnCours:boolean;
		HcurseurMain,HcurseurMainPincee:Hcursor;

procedure rechercheMobile(fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte);
{numero=0 si aucun point mobile trouve}
var i:byte;Xpt,Ypt:integer;

	function presqueConfondus(n1,n2:byte):boolean;
	begin with fig^ do presqueConfondus:=normeN(n1,n2)*uXecr<4;end;

	function TropPres(n1,n2:byte):boolean;
	begin with fig^ do TropPres:=normeN(n1,n2)*uXecr<10;end;

	function distanceSouris(num:byte):real;
	begin with fig^ do distanceSouris:=distanceEcran
    (Xsouris,Ysouris,Xecra(CR1(num)),Yecra(CR2(num)));end;

  function procheSouris(num:byte):boolean;
	begin procheSouris:=distanceSouris(num)<5;end;

begin with fig^ do begin numero:=0;
for i:=premOC to NbOC do with OC[i] do with GD do if
	not HS and(genre=ge_point){point valide}
	and libre {ce point doit etre mobile}
	and not(bloque)and(Adessiner)
	and procheSouris(i){il ne doit pas etre trop loin de la souris}
	and((numero=0){aucun mobile n'a ete trouve avant lui}
		or presqueConfondus(numero,i){ambiguite: on prend le dernier cree}
		or(distanceSouris(numero)>distanceSouris(i))){plus pres de la souris}
	and not((code=cm_PointMobileSurSegment)and tropPres(AN1(i),AN2(i))){coince}
	and not((code=cm_PointMobileSurArc)and tropPres(AN1(AN1(i)),AN2(AN1(i))))
		{coince}
		then numero:=i;
end;end;
{-----------------------------------------------------------------}
procedure rechercheAffichage(fig:Pfiguregeoplan;Xsouris,Ysouris:integer;
	var numero:byte);{numero=0 si aucun affichage trouve}
var i:byte;
begin with fig^ do begin numero:=0;
with PblocDessin(blocAdessiner)^ do for i:=NbOC downto premOC
	do if ((OC[i].genre=ge_affichage)or OC[i].avecCurseur)and(EL[i]<>nil) then
	with PaffichageAdessiner(EL[i])^ do
	if (Xsouris>xG)and(Xsouris<xG+largeurAffichage)
		and(Ysouris>yH)and(Ysouris<yH+hauteurAffichage)
		then begin numero:=i;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure NoteParametresPrecedents(fig:Pfiguregeoplan);
begin with fig^ do with OC[NlibreActif] do case code of
	cm_PointLibre:begin XXprecedent:=CR[nuCR];YYprecedent:=CR[nuCR+1];end;
	cm_PointDansCadre,cm_PointaCoordonneesEntieres:
		begin XXprecedent:=CR[nuCR+2];YYprecedent:=CR[nuCR+3];end;
	else begin XXprecedent:=CR[nuCR+2];YYprecedent:=0;end;
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurLigneDroite(fig:Pfiguregeoplan);
var Xvect,Yvect:real;n1,n2:byte;
begin with fig^ do with OC[NLibreActif] do begin
n1:=AN1(NlibreActif);n2:=AN2(NlibreActif);vecteurN(n1,n2,Xvect,Yvect);
plutotH:=abs(Xvect)>abs(Yvect);
if plutotH then unite:=Xvect else unite:=Yvect;
if plutotH then X0:=CR1(n1) else X0:=CR2(n1);
end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsDansRepere(fig:Pfiguregeoplan);
var nRep:byte;
begin with fig^ do begin nRep:=AN1(NlibreActif);
X0:=CR1(nRep);Y0:=CR2(nRep);XV1:=CR3(nRep);YV1:=CR4(nRep);
XV2:=CR5(nRep);YV2:=CR6(nRep);end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsDansCadre(fig:Pfiguregeoplan);
var nCad:byte;
begin with fig^ do begin nCad:=AN1(NlibreActif);
X0:=CR1(nCad);Y0:=CR2(nCad);unite:=CR3(nCad)-X0;unite2:=CR4(nCad)-Y0;end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsDansCercle(fig:Pfiguregeoplan);
var nC:byte;
begin with fig^ do begin nC:=AN1(NlibreActif);X0:=CR1(nC);Y0:=CR2(nC);end;end;
{-----------------------------------------------------------------}
procedure prepareCalculsSurArc(fig:Pfiguregeoplan);
var nArc:byte;
begin with fig^ do begin nArc:=AN1(NlibreActif);
X0:=CR1(nArc);Y0:=CR2(nArc);XV1:=CR4(nArc)*pi/180;unite:=CR5(nArc)*pi/180-XV1;
while unite<0 do unite:=unite+2*pi;unite2:=pi+unite/2;{milieu complementaire}
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourMobile(fig:Pfiguregeoplan;var msg:Tmessage);
var numob:byte;P:Tpoint;
begin with fig^ do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
with msg do rechercheMobile(fig,LparamLo,LparamHi,numob);
if numob=0 then exit;
setCursor(HCurseurMainPincee);MainPinceeEnCours:=true;
boutonGaucheEnService:=true;setCapture(fenetre);
dernierLibreBouge:=numOb;
ExporteMouvement(fig,16);
{le contrôle doit réagir en simulant l'événement mobileSaisi}
with PsourisInitial do begin X:=Xecra(CR1(numob));Y:=Yecra(CR2(numob));end;
PsourisApplique:=PsourisInitial;
stockNlibreActif:=NlibreActif;
prepareMobilite(fig,numob);{redessine(fig);}
P.X:=Xecra(CR1(numob));P.Y:=Yecra(CR2(numob));PsourisApplique:=P;
clientToScreen(fenetre,P);setCursorPos(P.X,P.Y);
noteParametresPrecedents(fig);
case  OC[numob].code of
	cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_pointAabscisseEntiere:prepareCalculsSurLigneDroite(fig);
	cm_PointACoordonneesEntieres:prepareCalculsDansRepere(fig);
	cm_PointDansCadre:prepareCalculsDansCadre(fig);
	cm_PointMobileSurCercle:prepareCalculsDanscercle(fig);
	cm_PointMobileSurArc:prepareCalculsSurArc(fig);
	end;
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCurseur(fig:Pfiguregeoplan;var msg:Tmessage);
{portage : la variable du curseur est traitée comme un point mobile ; un clic sur la barre y amène
le bouton}
var numob:byte;xs:integer;
begin with fig^ do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
xs:=smallint(msg.LparamLo);
numob:=curseurSousSouris(fig,xs,smallint(msg.LparamHi));
if numob=0 then exit;
setCursor(HCurseurMainPincee);MainPinceeEnCours:=true;
boutonGaucheEnService:=true;setCapture(fenetre);
dernierLibreBouge:=numob;
ExporteMouvement(fig,16);
stockNlibreActif:=NlibreActif;
prepareMobilite(fig,numob);
numeroCurseurAdeplacer:=numob;dyAff:=0;
with PblocDessin(blocAdessiner)^,PaffichageAdessiner(EL[numob])^ do
	if abs(xs-xG-xBouton)<=rayonBouton+1 then dxAff:=xs-xG-xBouton else dxAff:=0;
if curseurSuitSouris(fig,numob,xs-dxAff) then ExporteMouvement(fig,0);
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourAffichage(fig:Pfiguregeoplan;var tmsg:Tmessage);  {D2}
begin with fig^ do with tmsg do begin   {D2}
if boutonDroitEnService or boutonGaucheEnService then exit;
rechercheAffichage(fig,LparamLo,LparamHi,numeroAffichageAdeplacer);
if numeroAffichageAdeplacer=0 then exit;
boutonGaucheEnService:=true;setCapture(fenetre);
deplacementAffichageEnCours:=true;
with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(EL[numeroAffichageAdeplacer])^ do
	begin dxAff:=LparamLo-xG;dyAff:=tmsg.LparamHi-yH;end;    {D2}
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCloison(fig:Pfiguregeoplan;var msg:Tmessage);
begin with fig^ do with msg do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
if (Ycloison=0)or(LparamHi<Ycloison-2)or(LparamHi>Ycloison+2) then exit;
boutonGaucheEnService:=true;setCapture(fenetre);
setCursor(LoadCursor(0,idc_sizeNS));
deplacementCloisonEnCours:=true;end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheAppuyePourCadreImpressionCopie(fig:PfigureGeoplan;var msg:Tmessage);
var X1,Y1,X2,Y2:integer;
procedure Termine;
begin with fig^ do begin
	boutonGaucheEnService:=true;setCapture(fenetre);
	deplacementCadreImpressionCopieEnCours:=true;
	case numCote of
		1,3:setCursor(LoadCursor(0,idc_sizeNS));
		2,4:setCursor(LoadCursor(0,idc_sizeWE));
	end;
end;end;
{..........}
begin with fig^,msg,CadreImpressionCopie do begin
if not CadreImpressionCopieAffiche then exit;
X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
if (LparamHi>=Y1-2)and(LparamHi<=Y1+4) and (LParamLo>X1-2) and (LParamLo<X2+2) then begin
	NumCote:=1;Termine;exit;end;
if (LparamHi>=Y2-4)and(LparamHi<=Y2+2) and (LParamLo>X1-2) and (LParamLo<X2+2) then begin
	NumCote:=3;Termine;exit;end;
if (LparamLo>=X1-2)and(LparamLo<=X1+4) and (LParamHi>Y1-2) and (LParamHi<Y2+2) then begin
	NumCote:=2;Termine;exit;end;
if (LparamLo>=X2-4)and(LparamLo<=X2+2) and (LParamHi>Y1-2) and (LParamHi<Y2+2) then begin
	NumCote:=4;Termine;exit;end;
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheDroitLache(fig:PfigureGeoplan;var msg:Tmessage);
begin with fig^ do with msg do with PsourisInitial do begin
if not boutonDroitEnService then exit;ReleaseCapture;
BoutonDroitEnService:=false;setCursor(LoadCursor(0,idc_arrow));
end;end;
{-----------------------------------------------------------------}
procedure calculePositionEffective(fig:Pfiguregeoplan;XsourisR,YsourisR:real;
	var XX,YY:real);
{XX, YY sont les parametres permettant de placer le point mobile}
var valable:boolean;

	procedure XXSurDroite;
	begin if plutotH then XX:=XsourisR else XX:=YsourisR;
	XX:=(XX-X0)/unite;end;

begin with fig^ do with OC[NlibreActif] do begin YY:=0;
case code of
	cm_PointLibre:begin XX:=XsourisR;YY:=YsourisR;end;
	cm_PointMobileSurSegment:begin XXsurDroite;if XX<0 then XX:=0;
		if XX>1 then XX:=1;end;
	cm_PointMobileSurDroite:XXsurDroite;
	cm_PointAabscisseEntiere:begin XXsurDroite;XX:=round(XX);end;
	cm_PointMobileSurCercle:begin XV1:=XsourisR-X0;YV1:=YsourisR-Y0;
		XV2:=hypot(XV1,YV1);if XV2<1E-10 then begin XX:=XXprecedent;exit;end;
		XX:=arcTan2(YV1,XV1);end;
	cm_PointDansCadre:begin XX:=(XsourisR-X0)/unite;if XX<0 then XX:=0;
		if XX>1 then XX:=1;YY:=(YsourisR-Y0)/unite2;if YY<0 then YY:=0;
		if YY>1 then YY:=1;end;
	cm_PointACoordonneesEntieres:begin
		coordonneesV(XV1,YV1,XV2,YV2,XsourisR-X0,YsourisR-Y0,XX,YY,valable);
		XX:=round(XX);YY:=round(YY);end;
	cm_PointMobileSurDemiDroite:begin XXsurDroite;if XX<0 then XX:=0;end;
	cm_PointMobileSurArc:begin XV2:=XsourisR-X0;YV2:=YsourisR-Y0;
		YV1:=hypot(XV2,YV2);if YV1<1E-10 then begin XX:=XXprecedent;exit;end;
		YV1:=arcTan2(YV2,XV2);YV1:=YV1-XV1;
		while YV1<0 do YV1:=YV1+2*pi;
		if YV1>unite then begin if YV1>unite2 then XX:=0 else XX:=1;end
		else XX:=YV1/unite;end;
end;end;end;
{-----------------------------------------------------------------}
procedure executeMouvement(fig:Pfiguregeoplan;XX,YY:real);
var X0,Y0:real;colleAvant:boolean;P:Tpoint;ens:byteSet;
begin with fig^ do with OC[NlibreActif] do begin X0:=0;Y0:=0;colleAvant:=true;
if NLibreActif=0 then exit;
case code of
	cm_PointLibre:begin
    if numeroAimant<>0 then begin X0:=CR[nuCR];Y0:=CR[nuCR+1];
       colleAvant:=not OC[numeroAimant].HS and pointsConfondus(fig,NlibreActif,numeroAimant);
       end;
    CR[nuCR]:=XX;CR[nuCR+1]:=YY;end;
	cm_PointACoordonneesEntieres,cm_PointDansCadre:begin CR[nuCR+2]:=XX;CR[nuCR+3]:=YY;end;
	else CR[nuCR+2]:=XX;
	end;
if numeroAimant<>0 then begin reconstruitPartieMobile(fig);
  if (OC[numeroAimant].HS)or(Xecra(CR1(numeroAimant))<2)or(Xecra(CR1(numeroAimant))>largCadre-2)
  	or(Yecra(CR2(numeroAimant))>hautCadre-2)or(Yecra(CR2(numeroAimant))<Ycloison+2)
  then if not colleAvant then begin {on renonce à coller}
      reDessinePartieMobile(fig);noteParametresPrecedents(fig);
      ExporteMouvement(fig,0);exit;end
    else begin {on renonce à bouger}
      CR[nuCR]:=X0;CR[nuCR+1]:=Y0;reconstruitPartieMobile(fig);
      {setCursorPos(Xecra(X0),Yecra(Y0));}
      exit;end;
	{à partir d'ici, l'aimant n'est pas HS}
  X0:=CR[nuCR];Y0:=CR[nuCR+1];{coordonnées de la souris}
	CR[nuCR]:=CR1(numeroAimant);CR[nuCR+1]:=CR2(numeroAimant);
	reconstruitPartieMobile(fig);
  if OC[numeroAimant].HS or not pointsConfondus(fig,NlibreActif,numeroAimant) then begin
     {on renonce à coller}
     CR[nuCR]:=X0;CR[nuCR]:=Y0;reconstruitPartieMobile(fig);
     reDessinePartieMobile(fig);noteParametresPrecedents(fig);ExporteMouvement(fig,0);
     exit;end
  else begin if (CR[nuCR]>CR[7])and(CR[nuCR]<CR[8])and(CR[nuCR+1]>CR[9])and(CR[nuCR+1]<CR[10])
		then begin P.X:=Xecra(CR[nuCR]);P.Y:=Yecra(CR[nuCR+1]);
		PsourisApplique:=P;
			LCLIntf.clientToScreen(fenetre,Types.Tpoint(P));setCursorPos(P.X,P.Y);end;
		recolleCollesSaufLibreActif(fig,ens);
		redessineEnsemble(fig,ens);
		{reDessinePartieMobile(fig);}
		noteParametresPrecedents(fig);
    ExporteMouvement(fig,0);
		exit;end;
	exit;end;
reconstruitEtRedessineAvecDescendants(fig,[NlibreActif]);
{pour recoller si possible d'autre points}
{reconstruitPartieMobile(fig);reDessinePartieMobile(fig);}
noteParametresPrecedents(fig);
ExporteMouvement(fig,0);
end;end;
{-----------------------------------------------------------------}
procedure deplaceMobile(fig:Pfiguregeoplan;Xsouris,Ysouris:integer);
var P:Tpoint;XX,YY:real;
begin
if fig^.NLibreActif=0 then EXIT;
with fig^ do with OC[NlibreActif] do begin
if (XSouris<2)or(YSouris<Ycloison+2)or(XSouris>largCadre-2)or(YSouris>hautCadre-2) then exit;
if boutonGaucheEnService and(Xsouris=PsourisApplique.X)and(Ysouris=Psourisapplique.Y) then exit;
calculePositionEffective(fig,Xreal(Xsouris),Yreal(Ysouris),XX,YY);
if (XX=XXprecedent)and(YY=YYprecedent) then exit;
executeMouvement(fig,XX,YY);end;end;
{-----------------------------------------------------------------}
procedure deplaceFigureSouris(fig:Pfiguregeoplan;Xsouris,Ysouris:integer);
var P:Tpoint;dX,dY:integer;stoXorig,stoYorig:real;i:byte;
begin with fig^ do begin
with PsourisApplique do begin dX:=Xsouris-x;dY:=Ysouris-y;end;
stoXorig:=Xorig;stoYorig:=Yorig;
Xorig:=Xorig+DX/ratX;Yorig:=Yorig+DY/ratX;
calculeNouveauRepere(fig);construitObjetsLiesAfenetre(fig);
getCursorPos(P);screenToClient(fenetre,P);
if boutonDroitEnservice and(distanceEcran(Xsouris,Ysouris,P.X,P.Y)>20)
	then begin Xorig:=stoXorig;Yorig:=stoYorig;exit;end;
	{le dessin est remis a plus tard}
with PsourisApplique do begin x:=Xsouris;y:=Ysouris;end;
with PblocDessin(blocAdessiner)^ do begin
for i:=4 to 255 do if EL[i]<>nil then disposeElementAdessiner(EL[i]);
prepareDessin(fig);metAjourFenetre(fig);
end;end;end;
{-----------------------------------------------------------------}
procedure SourisDeplacee(fig:Pfiguregeoplan;var msg:Tmessage);
var XS,YS:integer;
begin  with fig^,msg do begin
XS:=SmallInt(LparamLo);YS:=SmallInt(LparamHi);
if mainEnCours then deplaceFigureSouris(fig,XS,YS)
else if boutonGaucheEnService and(numeroCurseurAdeplacer<>0) then begin
	if curseurSuitSouris(fig,numeroCurseurAdeplacer,XS-dxAff) then ExporteMouvement(fig,0);end
else if boutonGaucheEnService {and not tableDesVariablesPartagees^.boitePrincipaleOuverte} then
if deplacementAffichageEnCours then deplaceAffichage(fig,numeroAffichageAdeplacer,XS-dxAff,YS-dyAff)
else if deplacementCloisonEnCours then deplaceCloison(fig,YS)
else if deplacementCadreImpressionCopieEnCours then deplaceCadreImpressionCopie(fig,XS,YS,NumCote)
else deplaceMobile(fig,XS,YS);
end;end;
{-----------------------------------------------------------------}

function elementDeplacableSurvole(fig:Pfiguregeoplan;X,Y:integer):integer;
{portage : ce qu'un clic gauche en (X,Y) commencerait à déplacer, pour adapter le curseur au
survol : 0 rien, 1 point mobile, 2 cloison ou bord horizontal du cadre d'impression ou de copie,
3 bord vertical de ce cadre, 4 curseur d'une variable, à déplacer par son texte (1 pour son bouton).
Mêmes conditions et même ordre que boutonGaucheAppuye, sans rien
modifier.}
var numob:byte;X1,Y1,X2,Y2:integer;
begin result:=0;with fig^ do begin
if boutonDroitEnService or boutonGaucheEnService then exit;
if word(getAsyncKeyState(Vk_Control))>255 then exit;{Ctrl+clic : informations}
if fenetreStyleOuverte and(fenetreCourrier=tableDesVariablesPartagees^.handleFenetreFigure)
	then exit;{un clic y changerait le style d'un objet}
with tableDesVariablesPartagees^ do
	if (codeFenetreAnnexe=cf_gpdialog)and(fenetreCourrier=handleFenetreFigure) then exit;
	{un clic y désignerait un objet}
if curseurSousSouris(fig,X,Y)<>0 then exit(1);
rechercheMobile(fig,X,Y,numob);if numob<>0 then exit(1);
if CadreImpressionCopieAffiche then with CadreImpressionCopie do begin
	X1:=round(XG*largCadre);Y1:=round(YG*hautCadre);
	X2:=round(XD*largCadre);Y2:=round(YD*hautCadre);
	if (Y>=Y1-2)and(Y<=Y1+4)and(X>X1-2)and(X<X2+2) then exit(2);
	if (Y>=Y2-4)and(Y<=Y2+2)and(X>X1-2)and(X<X2+2) then exit(2);
	if (X>=X1-2)and(X<=X1+4)and(Y>Y1-2)and(Y<Y2+2) then exit(3);
	if (X>=X2-4)and(X<=X2+2)and(Y>Y1-2)and(Y<Y2+2) then exit(3);
	end;
if (Ycloison<>0)and(Y>=Ycloison-2)and(Y<=Ycloison+2) then exit(2);
if (Ycloison<>0)and(Y<Ycloison) then begin rechercheAffichage(fig,X,Y,numob);
	if (numob<>0)and OC[numob].avecCurseur then exit(4);end;
end;end;
{-----------------------------------------------------------------}

{**********  partie concernant les dialogues  ***********}

function objetClique(fig:Pfiguregeoplan;var msg:Tmessage;var numOb:byte):boolean;
begin with fig^ do begin
with msg do rechercheObjet(fig,Smallint(LparamLo),Smallint(LparamHi),numOb);
if numOb<>0 then objetclique:=true else objetClique:=false;
end;end;
{-----------------------------------------------------------------}
procedure changeStyleClique(fig:Pfiguregeoplan;var msg:Tmessage);
var i,numOb:byte;Donnees:word;exCoul:integer;{pour comparer l'ancien et le nouveau}
P,Q:array[0..255]of char;
begin fig^.TypeSelection:=TypSel_FenStyle;
 if objetClique(fig,msg,numOb) then with fig^,OC[numOb] do begin 
   styleSelectionne:=FenetreStyleSelectionne;
   if (genre=ge_courbe)
   	and(((not GD.Adessiner)and(styleSelectionne=sty_dessine))
    	or((code=cm_courbeLieu)and(styleSelectionne in [sty_continuFin,sty_continuEpais])))
		 then begin GD.recoitStyle(styleSelectionne);construitObjet(fig,numOb);
		 figureModifiee:=true;redessineBrutal(fig);focusFenetreStyle;exit;end;
	 Donnees:=GD.DonneesGroupees;exCoul:=GD.couleurRVB;
   if (styleSelectionne in [0..15,sty_RVBmin..sty_RVBmax])
   	and not GD.couleurStandard then begin
     tableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
     messageBoxAppele:=true;
     AffectePcharSelonNumero(PhrSuppUneCouleurStandard,P);
     AffectePcharSelonNumero(MessGoSaisieAttention,Q);
     if messageBox(0,P,Q,mb_taskModal or mb_yesNo)<>id_yes then begin
        tableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
        messageBoxAppele:=false;exit;end;
      messageBoxAppele:=false;
   	end;
	 GD.recoitStyle(styleSelectionne);
	 if (numOb=4){Roxy}and(styleSelectionne in [sty_dessine,sty_nondessine])
		then for i:=1 to 3 do OC[i].GD.recoitStyle(styleSelectionne);
	 if (GD.DonneesGroupees<>Donnees)or(GD.couleurRVB<>exCoul) then begin
   	figureModifiee:=true;redessineBrutal(fig);end;
   actualiserTexteSelonFig(numeroFigure,false);
	 end;
tableDesVariablesPartagees^.montreFenetreAnnexe(fig^.fenetreCourrier);
end;
{-----------------------------------------------------------------}

{**********  partie commune  ************}

procedure boutonGaucheAppuye(fig:Pfiguregeoplan;var msg:Tmessage);
var numobj:byte;P:Tpoint;
begin with fig^ do begin
CTRLAppuye:=word(getAsyncKeyState(Vk_Control))>255;
MajAppuye:=word(getAsyncKeyState(Vk_Shift))>255;
AltAppuye:=word(getAsyncKeyState(Vk_Menu))>255;
if CTRLappuye then begin
	if objetClique(fig,msg,numObj) then with OC[numObj] do begin
    P.X:=Smallint(msg.LparamLo);P.Y:=Smallint(msg.LparamHi);clientToScreen(fenetre,P);
    afficheInfoObj(P.X,P.Y,phraseInfoObjet(fig,numObj));end;
	exit;end;
if fenetreStyleOuverte and(fenetreCourrier=tableDesVariablesPartagees^.handleFenetreFigure)
	 then begin changeStyleClique(fig,msg);exit;end;
with tableDesVariablesPartagees^ do
	if (codeFenetreAnnexe=cf_gpdialog)and(fenetreCourrier=handleFenetreFigure)
 then begin ensembleSelectionne:=[];
  if objetClique(fig,msg,numObj) then include(ensembleSelectionne,numObj);
  montreFenetreAnnexe(fenetreCourrier);
  if ensembleSelectionne<>[] then postMessage(handleFenetreAnnexe,wm_user+wm_Saisie,0,id_SaisieOk);
	exit;end;
deplacementAffichageEnCours:=false;
if boutonDroitEnService or boutongaucheEnService then exit;
numeroCurseurAdeplacer:=0;
boutonGaucheAppuyePourCurseur(fig,msg);
if not boutonGaucheEnService then boutonGaucheAppuyePourMobile(fig,msg);
if not boutonGaucheEnService then	boutonGaucheAppuyePourCadreImpressionCopie(fig,msg);
if not boutonGaucheEnService then	boutonGaucheAppuyePourCloison(fig,msg);
if not boutonGaucheEnService then boutonGaucheAppuyePourAffichage(fig,msg);
end;end;
{-----------------------------------------------------------------}
procedure boutonGaucheLache(fig:Pfiguregeoplan;var msg:Tmessage);
var X,Y:real;
begin with fig^ do begin fermeInfoObj;
if not boutonGaucheEnService then exit;
numeroCurseurAdeplacer:=0;
if deplacementAffichageEnCours then	with PblocDessin(blocAdessiner)^ do
	with PaffichageAdessiner(EL[numeroAffichageAdeplacer])^ do
	with OC[numeroAffichageAdeplacer] do begin
	if avecCurseur then begin xCurseur:=xG;yCurseur:=yH;end
	else begin CR[nuCR]:=xG;CR[nuCR+1]:=yH;end;
	deplacementAffichageEnCours:=false;boutonGaucheEnService:=false;
	releaseCapture;exit;end;
if deplacementCloisonEnCours then	begin
	deplacementCloisonEnCours:=false;boutonGaucheEnService:=false;
	setCursor(LoadCursor(0,idc_arrow));releaseCapture;exit;end;
if DeplacementCadreImpressionCopieEnCours then	begin
	DeplacementCadreImpressionCopieEnCours:=false;boutonGaucheEnService:=false;
	setCursor(LoadCursor(0,idc_arrow));releaseCapture;exit;end;
if mainEnCours then begin
	mainEnCours:=false;boutonGaucheEnService:=false;
	setCursor(LoadCursor(0,idc_arrow));releaseCapture;exit;end;
boutonGaucheEnService:=false;
releaseCapture;
{with msg do deplaceMobile(fig,smallint(LparamLo),smallint(LparamHi));}
if MainPinceeEnCours then begin
	setCursor(LoadCursor(0,idc_arrow));mainPinceeEnCours:=false;
	end;
NlibreActif:=stockNlibreActif;
if NlibreActif>0 then recalculeMobilite(fig);
figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure boutonDroitAppuye(fig:PfigureGeoplan;var msg:Tmessage);
begin with fig^ do with msg do with PsourisApplique do begin
if boutonDroitEnService or boutonGaucheEnService
	or modeTrace or modeTraceAlaDemande or (to_Main in EnsTouchesInterdites)
	or changementDeCadrageInterdit then exit;
mainEnCours:=true;
{GPmontreCommentaire(numeroFigure);}
SetCapture(fenetre);BoutonDroitEnService:=true;X:=smallint(LparamLo);Y:=smallint(LparamHi);
setCursor(HCurseurMain);end;end;
{-----------------------------------------------------------------}

procedure boutonDroitLache(fig:PfigureGeoplan;var msg:Tmessage);
begin with fig^ do with msg do with PsourisInitial do begin fermeInfoObj;
if not boutonDroitEnService then exit;ReleaseCapture;
BoutonDroitEnService:=false;setCursor(LoadCursor(0,idc_arrow));
mainEnCours:=false;figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
procedure detruitCurseurs;
begin destroyCursor(HcurseurMain);destroyCursor(HcurseurMainPincee)end;
{-----------------------------------------------------------------}
begin DeplacementAffichageEnCours:=false;mainEnCours:=false;numeroCurseurAdeplacer:=0;
 MAJappuye:=false;CTRLappuye:=false;AltAppuye:=false;
deplacementCloisonEnCours:=false;
deplacementCadreImpressionCopieEnCours:=false;
HcurseurMain:=LoadCursor(HInstance,'main');
HcurseurMainPincee:=LoadCursor(HInstance,'mainPincee');
end.









