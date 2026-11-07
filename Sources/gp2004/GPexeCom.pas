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
pris connaissance de la licence CeCILL, et que vous en avez accepté les termes
termes.}
{version delphi du 21-06-2002}
unit GPExeCom;
interface
uses windows,gcconst,gpconst,baseType,BaseProc,GPatome,GPbasCal,GPnumero,GPtype,
	GPconstr,GPpreDes,GPdesFig,GPctrl,GPpreMob,GPmenu,messages,GPTabVal;

procedure executeCommande(fig:PfigureGeoplan;numero:byte);
function executeCommandesFigure(fig:PfigureGeoplan;c:char):boolean; export;
function exeComRepetitionSelonTimer(fig:PfigureGeoplan;numeroTimer:word):boolean;
procedure arreteTousLesTimers(fig:PfigureGeoplan);
function repetitionEnCours(fig:PfigureGeoplan):boolean;

implementation
uses GPposte;

procedure arreteTousLesTimers(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
if tempsActif and (fenetre<>0)then begin KillTimer(fenetreCourrier,Timer_Id);tempsActif:=false;
	if menuFigure<>0 then Decoche(menuFigure,cm_tempsActif);end;
if modeRepetition then for i:=premOC to NbOC do with OC[i] do if (code=cm_comRepetition)and(nuPC<>0)
	then begin killTimer(fenetreCourrier,nuPC);nuPC:=0;end;
modeRepetition:=false;
videMessages(fig,Wm_First+Wm_Timer);
ActualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
function repetitionEnCours(fig:PfigureGeoplan):boolean;
{si on en arrête une, d'autres peuvent subsister}
var i:byte;
begin with fig^ do begin
if not modeRepetition then begin repetitionEncours:=false;exit;end;
for i:=premOC to NbOC do with OC[i] do if (code=cm_comRepetition)and(nuPC<>0)
	then begin repetitionEnCours:=true;exit;end;
repetitionEnCours:=false;
end;end;
{-----------------------------------------------------------------}
procedure exeComDessinEnBascule(fig:PfigureGeoplan;numero:byte);
var num,i:byte;
begin with fig^ do with OC[numero] do begin
if modeTrace or modeTraceAlaDemande then exit;
if fenetre<>fenetreCourrier then begin
   for i:=1 to NoAn do begin num:=AN[NuAN+i-1];
	with OC[num] do with GD do begin
		if Adessiner then recoitStyle(sty_nonDessine)
			else recoitStyle(sty_dessine);
		if Adessiner and(genre=ge_courbe) then construitObjet(fig,num);
	  end;end;
   appliqueNouveauRepere(fig);exit;end;
for i:=1 to NoAn do begin num:=AN[NuAN+i-1];
	with OC[num] do with GD do begin
		if Adessiner then recoitStyle(sty_nonDessine)
			else recoitStyle(sty_dessine);
		if Adessiner and(genre=ge_courbe) then construitObjet(fig,num);
	prepareDessinOC(fig,num);end;end;
metAjourFenetre(fig)end;end;
{-----------------------------------------------------------------}
procedure exeComDessinEnCascade(fig:PfigureGeoplan;numero:byte);
var num,i:byte;
begin with fig^ do begin
if modeTrace or modeTraceAlaDemande then exit;
for i:=1 to OC[numero].NoAn do begin
	with OC[numero] do num:=AN[NuAN+i-1];
	with OC[num],GD do if not Adessiner then begin recoitStyle(sty_Dessine);
		if genre=ge_courbe then construitObjet(fig,num);
    if fenetre<>fenetreCourrier then begin appliqueNouveauRepere(fig);exit;end;
		prepareDessinOC(fig,num);metAjourFenetre(fig);exit;end;
	end;
with OC[numero] do for i:=1 to NoAn do begin num:=AN[NuAN+i-1];
	OC[num].GD.recoitStyle(sty_nonDessine);prepareDessinOC(fig,num);end;
metAjourFenetre(fig);end;end;
{-----------------------------------------------------------------}
procedure incrementeNom(fig:PfigureGeoplan;vecteur:boolean;var nom:chaine10);
var po:byte;{séparation entre la partie fixe et la partie numérique}
		indice:word;codErr:integer;
	function nomUtilise:boolean;
	begin with fig^ do if vecteur then
		nomUtilise:=numOCselonNomAvecVec('vec('+nom+')')>0
		else nomUtilise:=numOCselonNomAvecVec(nom)>0;end;
begin po:=length(nom);while (nom[po] in ensChiffres)and(po>0) do dec(po);
if po=length(nom) then nom:=nom+'1';
while nomUtilise do begin val(copy(nom,po+1,length(nom)-po),indice,codErr);
	nom:=copy(nom,1,po)+chaine(indice+1);end;end;
{-----------------------------------------------------------------}
procedure exeComCreationIterative(fig:PfigureGeoplan;numero:byte);
var num,i,j:byte;ancN,ancN2,k:word;codeErreur:word;
		NbCRnec,NbANnec,NbEXnec,NbTXnec,NbPCnec,NbCHEXnec,NbCTEXnec,NbBCnec:word;
		ensNumAchanger:byteSet;nouveauNum:array250byte;
		nom:chaine10;
{pour ce type de commande, coB désigne le nombre d'objets à reproduire}
begin with fig^ do with OC[numero] do begin
if modeTrace or modeTraceAlaDemande then exit;
{controle place disponible}
NbCRnec:=0;NbANnec:=0;NbEXnec:=0;NbTXnec:=0;NbPCnec:=0;NbCHEXnec:=0;
NbCTEXnec:=0;NbBCnec:=0;
for i:=1 to nuPC do with OC[AN[NuAN+i-1]] do begin
	inc(NbCRnec,noCR);inc(NbANnec,noAN);inc(NbEXnec,noEX);inc(NbPCnec,noPC);
	if noTX>0 then inc(NbTXnec,noTX+1);
	for j:=1 to noEX do with EX[nuEX+j-1] do begin inc(NbCHEXnec,EXnoCH);
		inc(NbCTEXnec,EXnoCT);inc(NbBCnec,EXnoBC);end;end;
if (NbCR+NbCRnec>NbCRMax){or(NbTX+NbTXnec>NbTXMax)}or
	(NbEX+NbEXnec>NbEXMax)or(NbAN+NbANnec>NbCRMax)or
	(NbPC+NbPCnec>NbPCmax)or
	(NbOC+nuPC>NbOCmax)or{(NbCHEX+NbCHEXnec>NbCHMax)or}
	(NbCTEX+NbCTEXnec>NbCTMax)or(NbBC+NbBCnec>NbBCMax) then exit;
{relevé des antécédents à changer}
ensNumAchanger:=[];
j:=(NoAN-nuPC) div 2;{j est le nombre d'antécédents à changer}
for i:=1 to j do begin num:=AN[NuAN+nuPC+i-1];include(ensNumAchanger,num);
	nouveauNum[num]:=AN[NuAN+nuPC+j+i-1];
	end;
{création des nouveaux objets}
for i:=1 to nuPC do begin num:=AN[NuAN+i-1];include(ensNumAchanger,num);
	inc(NbOC);nouveauNum[num]:=NbOC;OC[NbOC]:=OC[num];
	with OC[NbOC] do begin
		if nuUL in ensNumAchanger then nuUL:=nouveauNum[nuUL];
    if noTX>0 then begin nom:=nomOC(num);
			incrementeNom(fig,genre=ge_vecteur,nom);
			noTX:=length(nom);nuTX:=NbTX+1;TX:=TX+nom;
      {inc(NbTX,noTX);for j:=1 to noTX do TX[nuTX+j-1]:=nom[j];}end;
    if noAN>0 then begin ancN:=nuAN;nuAN:=NbAN+1;inc(NbAN,noAN);
			for j:=1 to noAN do if AN[ancN+j-1] in ensNumAchanger then
	AN[nuAN+j-1]:=nouveauNum[AN[ancN+j-1]] else AN[nuAN+j-1]:=AN[ancN+j-1];
	end;
		if noCR>0 then begin ancN:=nuCR;nuCR:=NbCR+1;inc(NbCR,noCR);
			for j:=1 to noCR do CR[nuCR+j-1]:=CR[ancN+j-1];end;
		if noPC>0 then begin nuPC:=NbPC+1;inc(NbPC,noPC);end;
		if noEX>0 then begin ancN:=nuEX;nuEX:=NbEX+1;inc(NbEX,noEX);
      for j:=1 to noEX do begin EX[nuEX+j-1]:=EX[ancN+j-1];
	with EX[nuEX+j-1] do begin
	  if EXnoCT>0 then begin ancN2:=EXnuCT;EXnuCT:=NbCTEX+1;
			inc(NbCTEX,EXnoCT);
			for k:=1 to EXnoCT do CTEX[EXnuCT+k-1]:=CTEX[ancN2+k-1];end;
		if EXnoCH>0 then begin ancN2:=EXnuCH;EXnuCH:=NbCHEX+1;
      CHEX:=CHEX+copy(CHEX,ancN2,EXnoCH);
	    {inc(NbCHEX,EXnoCH);for k:=1 to EXnoCH do CHEX[EXnuCH+k-1]:=CHEX[ancN2+k-1];}end;
		if EXnoBC>0 then begin ancN2:=EXnuBC;EXnuBC:=NbBC+1;
			inc(NbBC,EXnoBC);
	    for k:=1 to EXnoBC do BC[EXnuBC+k-1]:=BC[ancN2+k-1];
			for k:=1 to BC[EXnuBC+1] do if BC[EXnuBC+2+k] in ensNumAchanger
		then BC[EXnuBC+2+k]:=nouveauNum[BC[EXnuBC+2+k]];
	    end;
	end;end;
			end;
		end;
	construitObjet(fig,NbOC);end;
{correction des numeros dans la commande}
for i:=1 to NoAN do begin num:=AN[NuAN+i-1];
	if num in ensNumAchanger then AN[NuAN+i-1]:=nouveauNum[num];end;
classementIrreparable(fig,codeErreur);{cette fonction execute le reclassement
et renvoie le resultat, ici false car le reclassement est possible
le résultat de la fonction et codeErreur sont inutilisés}
if NlibreActif>0 then prepareMobilite(fig,NlibreActif);
{dessin}
{le dessin est repris à partir du numéro de la commande, car les objets créés
pourraient,après reclassement, avoir ce numéro-là ou les suivants}
for i:=numero to NbOC do prepareDessinOC(fig,i);
metAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}
procedure exeComAffectation(fig:PfigureGeoplan;numero:byte);
var i,n1,n2,NbObj:byte;coef:array40real;
	numCR,numRelEx,numObj:byte;numAN:word;
		numValeur:array250byte;
		numPointCible:array[1..40] of word;
		X1,Y1,X2,Y2:real;coe:real;valable:boolean;
		ens:byteSet;codeErreur:word;
		chinfo:string;
begin with fig^ do begin codeErreur:=0;numRelEx:=0;ens:=[];numCR:=0;
{repérage des cibles: si l'objet libre est un point, numValeur est le
numéro du point-cible, si c'est une variable, numValeur est le
numéro relatif de l'expression-cible appartenant à la commande
et aussi le numéro du réel associé appartenant à la commande}
with OC[numero] do begin numObj:=0;NbObj:=(NoAN+noEX) div 2;numAN:=NuAN+NbObj-1;
	for i:=1 to NbObj do begin numObj:=AN[NuAN+i-1];
		include(ens,numObj);
		if OC[numObj].genre=ge_point then begin inc(numAN);
			numValeur[numObj]:=AN[numAN];end
		else begin inc(numRelEX);numValeur[numObj]:=numRelEX;end;end;end;
DernierLibreBouge:=Numobj;{à la sortie de la boucle for, numobj est le dernier antécédent de la commande}
{calcul des réels destinés à réaliser l'affectation}
for i:=premOC to NbOC do if i in ens then with OC[i] do begin
	if genre=ge_point then begin X1:=CR1(numValeur[i]);
		Y1:=CR2(numValeur[i]);end
	else begin Y1:=0;
		X1:=valeurExpression(fig,numero,numValeur[i],numValeur[i]);
		if HS then begin HS:=false;exit;end;end;
	controleAffectation(fig,i,X1,Y1,X2,Y2,codeErreur);
	if codeErreur>0 then exit;
	inc(numCR);coef[numCR]:=X2;
	if code in [cm_PointLibre,cm_PointAcoordonneesEntieres,cm_PointDansCadre] then
		begin inc(numCR);coef[numCR]:=Y2;end;
end;
agite(fig,ens,coef,true);ExporteMouvement(fig,2);end;end;
{-----------------------------------------------------------------}
procedure exeComPosition(fig:PfigureGeoplan;numero:byte);
var i,num:byte;ens:byteSet;numCR:word;
begin with fig^ do with OC[numero] do begin num:=0;
if modeTrace or modeTraceAlaDemande then exit;
ens:=[];numCR:=NuCR;
for i:=1 to NoAN do begin num:=AN[NuAN+i-1];include(ens,num);
	if num=4{Roxy} then begin uX:=CR[numCR];inc(numCR);
		Xorig:=CR[numCR];inc(numCR);Yorig:=CR[numCR];inc(numCR);end
	else with OC[num] do case code of
		cm_PointLibre:begin CR[nuCR]:=CR[numCR];inc(numCR);
			CR[nuCR+1]:=CR[numCR];inc(numCR);end;
		cm_PointAcoordonneesEntieres,cm_PointDansCadre:begin CR[nuCR+2]:=CR[numCR];
			inc(numCR);CR[nuCR+3]:=CR[numCR];inc(numCR);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
			begin CR[nuCR+2]:=CR[numCR];inc(numCR);end;
		cm_VariableEntiere,cm_VariableReelle:
			begin CR[nuCR+3]:=CR[numCR];inc(numCR);end;
		cm_VariableEntiereLibre,cm_VariableReelleLibre:
			begin CR[nuCR]:=CR[numCR];inc(numCR);end;
	end;{of case}
end;{for}
DernierLibreBouge:=Num;{à la sortie de la boucle for, num est le dernier antécédent de la commande}
reconstruitEtRedessineAvecDescendants(fig,ens);ExporteMouvement(fig,3);end;end;
{-----------------------------------------------------------------}
procedure exeComAffectationAleatoire(fig:PfigureGeoplan;numero:byte);
var i,num,n1:byte;X1,Y1,X2,Y2:real;valable:boolean;ens:byteSet;NbVal:longint;
begin with fig^ do with OC[numero] do begin ens:=[];num:=0;
for i:=1 to NoAN do begin num:=AN[NuAN+i-1];include(ens,num);
	with OC[num] do case code of
		cm_PointLibre:begin CR[nuCR]:=Xreal(round(largCadre*(0.1+0.8*random)));
			CR[nuCR+1]:=Yreal(Ycloison+round((hautCadre-Ycloison)*(0.1+0.8*random)));
			end;
		cm_PointACoordonneesEntieres:begin
			X1:=Xreal(round(largCadre*(0.1+0.8*random)));
			Y1:=Yreal(Ycloison+round((hautCadre-Ycloison)*(0.1+0.8*random)));
			n1:=AN1(num);
			if n1<>4 then coordonneesVDansRep(fig,n1,X1-CR1(n1),Y1-CR2(n1),X1,Y1);
			CR[nuCR+2]:=round(X1);CR[nuCR+3]:=round(Y1);end;
		cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
		cm_PointMobileSurArc:CR[nuCR+2]:=random;
		cm_PointMobileSurCercle:CR[nuCR+2]:=random*2*pi;
		cm_PointDansCadre:begin CR[nuCR+2]:={0.01+0.98*}random;
			CR[nuCR+3]:={0.01+0.98*}random;end;
    cm_VariableEntiere:begin Y1:=CR[nuCR+1];Y2:=CR[nuCR+2];
			if Y1>Y2 then begin X1:=Y1;Y1:=Y2;Y2:=X1;end;
			if (abs(Y1)>30000)or(abs(Y2)>30000) then exit;
			NbVal:=round(Y2-Y1)+1;
			X1:=random(nbVal);
			if Y2=Y1 then CR[nuCR+3]:=0 else CR[nuCR+3]:=X1/(Y2-Y1);
			end;
		cm_VariableReelle:CR[nuCR+3]:=random;
		cm_pointAabscisseEntiere:CR[nuCR+2]:=round(-3+3*random);
		end;
	end;
DernierLibreBouge:=Num;{à la sortie de la boucle for, num est le dernier antécédent de la commande}
reconstruitEtRedessineAvecDescendants(fig,ens);ExporteMouvement(fig,4);end;end;
{-----------------------------------------------------------------}
procedure exeComTrace(fig:PfigureGeoplan;numero:byte);
begin  with fig^ do begin if modeTraceALaDemande or modeTrace then exit;
prepareTracesCommande(fig,numero);prepareTraces(fig);ActualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure exeComTraceAlaDemande(fig:PfigureGeoplan;numero:byte);
begin with fig^ do begin if modeTrace or modeTraceAlaDemande then exit;
prepareTracesCommande(fig,numero);prepareTracesAlaDemande(fig);
ActualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure exeComNettoyageTraces(fig:PfigureGeoplan);
var cm:word;
begin  with fig^ do begin if modeTrace then cm:=cm_modeTrace
else if modeTraceALaDemande then cm:=cm_modeTraceALaDemande else exit;
quitteModeTrace(fig);ActualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure exeComZoomSurPoint(fig:PfigureGeoplan;numero:byte);
var numCentre:byte;coefZoom:real;
begin with fig^ do with OC[numero] do begin
if modeTrace or modeTraceAlaDemande then exit;
numCentre:=AN[nuAN];coefZoom:=CR[NuCR];
if (uX*coefZoom<echelleMin)or(uX*coefZoom>echelleMax) then exit;
uX:=uX*coefZoom;Xorig:=-uX*CR1(numCentre);
Yorig:=uX*CR2(numCentre);
appliqueNouveauRepere(fig);end;end;
{-----------------------------------------------------------------}
procedure exeComSelection(fig:PfigureGeoplan;numero:byte);
begin with fig^ do begin NlibreActif:=AN1(numero);
prepareMobilite(fig,NlibreActif);end;end;
{-----------------------------------------------------------------}
procedure basculeTimer(fig:PfigureGeoplan;numero:byte);
{parRepetition à true signifie qu'une commande de répétition est activée par une autre
Dans ce cas, il ne doit pas y avoir de bascule : si la commande est inactive, on l'active
sinon on la laisse tourner}
var numtimer:word;
begin with fig^,OC[numero] do begin if fenetre=0 then exit;
if nuPC=0 then begin {commande inactive}
	nuPC:=numero;
	setTimer(fenetreCourrier,nuPC,round(CR[nuCR+1]){période},nil);
	if not modeRepetition then begin modeRepetition:=true;ActualiseMenuFigure(fig);end;
	CR[nuCR+2]:=0;{compteur de fois}end
else begin {commande active} killTimer(fenetreCourrier,nuPC);nuPC:=0;
	modeRepetition:=repetitionEnCours(fig);
		if not modeRepetition then 	begin videMessages(fig,Wm_First+Wm_Timer);
			ActualiseMenuFigure(fig);end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure commandesSelonTouche(fig:PfigureGeoplan;c:char;
	var nbCom:byte;var listeCom:array40byte);
var i:byte;
begin with fig^ do begin nbCom:=0;
for i:=premOC to NbOC do with OC[i] do if (genre=ge_commande)and(touche=c){and not HS} then
	begin inc(NbCom);listeCom[nbCom]:=i;end;end;end;
{-----------------------------------------------------------------}
procedure executeCommande(fig:PfigureGeoplan;numero:byte);
var j,Nrepet:word;i:byte;
begin with fig^,OC[numero] do case code of
	cm_ComDessin:exeComDessinEnBascule(fig,numero);
	cm_ComDessinParEtapes:exeComDessinEnCascade(fig,numero);
	cm_ComAffectation:exeComAffectation(fig,numero);
	cm_ComCreationIterative:exeComCreationIterative(fig,numero);
	cm_ComAleatoire:exeComAffectationAleatoire(fig,numero);
	cm_ComPosition:exeComPosition(fig,numero);
	cm_ComTrace:exeComTrace(fig,numero);
	cm_ComTraceAlaDemande:exeComTraceAlaDemande(fig,numero);
	cm_comZoomSurPoint:exeComZoomSurPoint(fig,numero);
	cm_comSelection:exeComSelection(fig,numero);
	cm_comNettoyageTraces:exeComNettoyageTraces(fig);
  cm_comRepetition:basculeTimer(fig,numero);
  cm_comTableauDeValeurs:GPafficheTableauDeValeurs(numeroFigure,numero);
	end;
end;
{-----------------------------------------------------------------}
function executeCommandesFigure(fig:PfigureGeoplan;c:char):boolean;
var i,nbCom:byte;listeCom:array40byte;
begin with fig^ do begin result:=false;
commandesSelonTouche(fig,c,NbCom,listeCom);
if not figureDeGeoplace then
	for i:=1 to NbCom do if (OC[listeCom[i]].code=cm_comTableauDeValeurs)
	and cacherGPfenAvant(fig) then exit;
result:=NbCom>0;
if NbCom=0 then exit;figureModifiee:=true;
for i:=1 to nbCom do executeCommande(fig,listeCom[i]);end;end;
{-----------------------------------------------------------------}
function exeComRepetitionSelonTimer(fig:PfigureGeoplan;numeroTimer:word):boolean;
var i:byte;commandeAexecuter:boolean;
    function commandeExecutable(numero:word):boolean;
    {une commande est exécutable si ce n'est pas une commande de répétition de commande,
    ou si c'est une commande de répétition de commande inactive}
    begin with fig^,OC[numero] do begin result:=(code<>cm_comRepetition)or(nuPC=0);end;end;
begin result:=false;with fig^ do if numeroTimer<=NbOC then with OC[numeroTimer] do
if code=cm_comRepetition then begin exeComRepetitionSelonTimer:=true;
commandeAexecuter:=true;
for i:=1 to NoAN do commandeAexecuter:=
    commandeAexecuter and commandeExecutable(AN[nuAN+i-1]);
if not commandeAexecuter then exit;
for i:=1 to NoAN do executeCommande(fig,AN[nuAN+i-1]);
CR[nuCR+2]:=CR[nuCR+2]+1;
if CR[nuCR+2]>=CR[nuCR] then basculetimer(fig,numeroTimer);
end else  exeComRepetitionSelonTimer:=false;end;
{-----------------------------------------------------------------}

begin end.









