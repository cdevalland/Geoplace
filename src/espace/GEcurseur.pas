{Curseurs des variables libres dans un intervalle, dans l'espace : même chose que GPcurseur pour le
plan (portage ; absents de Geoplan-Geospace).

Ce logiciel, appelé Géoplace, est un portage de Geoplan/Geospace, régi comme lui par la licence
CeCILL (http://www.cecill.info).

Un curseur n'est pas un objet de la figure : c'est un attribut (avecCurseur, xCurseur, yCurseur,
pasCurseur, longueurCurseur de TobjetConstruit) d'une variable réelle ou entière libre dans un intervalle. Il est
dessiné dans la zone des affichages, avec une taille fixe à l'écran, et se déplace comme eux.
Tirer son bouton modifie l'abscisse CR4 de la variable dans son intervalle, comme le pilotage au
clavier. Si l'intervalle n'est plus valable, la variable est HS : le curseur reste affiché, sans
bouton, et la valeur revient avec l'intervalle.}
unit GEcurseur;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses GEtype;

const longueurCurseurParDefaut=150;longueurCurseurMin=30;{longueur de la barre, en pixels}

procedure prepareDessinCurseur(fig:PfigureGeospace;num:byte;P:pointer);
function curseurSousSouris(fig:PfigureGeospace;X,Y:integer):byte;
function curseurEntierSousSouris(fig:PfigureGeospace;X,Y:integer):byte;
{la même chose, mais texte compris et même si la variable est bloquée (double-clic)}
{variable dont la souris touche le bouton ou la barre, si elle peut bouger ; 0 sinon}
function curseurSuitSouris(fig:PfigureGeospace;num:byte;X:integer):boolean;
{donne à la variable la valeur placée en X ; vrai si elle a changé}
procedure ajouteCurseur(fig:PfigureGeospace;num:byte;pas:real;longueur:integer);
{ou change le pas et la longueur du curseur ; pas 0 : continu ; longueur 0 : par défaut}
function longueurCurseurMax(fig:PfigureGeospace):integer;{selon la largeur de la fenêtre}
function longueurCurseurRetenue(longueur:integer):integer;{0 si c'est celle par défaut}
procedure retireCurseur(fig:PfigureGeospace;num:byte);

implementation
uses SysUtils,GCconst,Geconst,BaseType,BaseProc,GPGEimpor,Math,GEDesFig,GEanobj,GEctrl;

const placeTexte=50;{place laissée au texte à droite de la barre, au minimum}

function longueurCurseurRetenue(longueur:integer):integer;
begin if longueur=longueurCurseurParDefaut then result:=0 else result:=longueur;end;
{-----------------------------------------------------------------}
function longueurBarre(fig:PfigureGeospace;num:byte):integer;{voulue ; voir prepareDessinCurseur}
begin with fig^.OC[num] do if longueurCurseur>0 then result:=longueurCurseur
else result:=longueurCurseurParDefaut;end;
{-----------------------------------------------------------------}
function barreMax(fig:PfigureGeospace;rayon:integer):integer;
{la plus longue barre qui tienne dans la fenêtre, avec le bouton et le texte (de taille proportionnelle au bouton)}
begin with fig^ do result:=largCadre-2-(2*rayon+7)-14*rayon;
if result<longueurCurseurMin then result:=longueurCurseurMin;end;
{-----------------------------------------------------------------}
function longueurCurseurMax(fig:PfigureGeospace):integer;
begin result:=barreMax(fig,6);end;
{-----------------------------------------------------------------}

function decimalesUtiles(x:real):integer;
{nombre de décimales nécessaires pour écrire x, 3 s'il en faut plus de 6 (pi/12)}
var d:integer;y:real;
begin y:=abs(x);result:=0;if y>1E9 then exit;
for d:=0 to 6 do begin if abs(y-round(y))<1E-7*(1+y) then exit(d);y:=y*10;end;
result:=3;end;
{-----------------------------------------------------------------}
function pasContinu(largeur:real;longueur:integer):real;
{pas « rond » (1, 2 ou 5 fois une puissance de 10) d'un curseur continu : environ un pixel}
var p:real;
begin largeur:=abs(largeur)/longueur;result:=0;if largeur<1E-12 then exit;
p:=IntPower(10,floor(log10(largeur)+1E-9));
if largeur<=p*(1+1E-9) then result:=p else if largeur<=2*p*(1+1E-9) then result:=2*p
else if largeur<=5*p*(1+1E-9) then result:=5*p else result:=10*p;end;
{-----------------------------------------------------------------}
function valeurAffichee(fig:PfigureGeospace;num:byte):mot;
var nbDec:integer;
begin with fig^,OC[num] do begin
if code=cm_VariableEntiere then nbDec:=0
else begin
	if pasCurseur>0 then nbDec:=max(decimalesUtiles(pasCurseur),decimalesUtiles(CR2(num)))
	else nbDec:=decimalesUtiles(pasContinu(CR3(num)-CR2(num),
		max(longueurBarre(fig,num),longueurCurseurParDefaut)));
	nbDec:=max(nbDec,decimalesUtiles(CR5(num)));{pas du pilotage au clavier}
	end;
valeurAffichee:=chaineArrondieS(CR1(num),nbDec);end;end;
{-----------------------------------------------------------------}
procedure prepareDessinCurseur(fig:PfigureGeospace;num:byte;P:pointer);
var OkSyntax:boolean;bas,echelle,hauteurTexte:integer;p1:real;
begin with fig^,OC[num],PaffichageAdessiner(P)^ do begin
EGD:=OC[num].GD;EGD.donneesGroupees:=0;EGD.recoitCouleurStandard(exNoir);typ:=typ_curseur;
xG:=xCurseur;yH:=yCurseur;
texteAafficher:='\'+nomOCavecVec(num)+';s:'+nomOCavecVec(num)+'\ = ';
if HS then texteAafficher:=texteAafficher+'*'
else texteAafficher:=texteAafficher+valeurAffichee(fig,num);
encombrementExpG(texteAafficher,yHautAffichage,bas,largeurAffichage,OkSyntax);
if AvoirDeLoin then {taille géante, comme les affichages} begin echelle:=2;
	largeurAffichage:=round(largeurAffichage*16/8);bas:=round(bas*30/15);
	yHautAffichage:=round(yHautAffichage*30/15);end else echelle:=1;
hauteurTexte:=bas-yHautAffichage;
rayonBouton:=6*echelle;
xBarre1:=rayonBouton+1;{la barre raccourcit si la fenêtre est trop étroite, sans changer la longueur enregistrée}
xBarre2:=xBarre1+min(longueurBarre(fig,num)*echelle,barreMax(fig,rayonBouton));
hauteurAffichage:=max(hauteurTexte,2*rayonBouton+2);
yBarre:=hauteurAffichage div 2;
xTexte:=xBarre2+rayonBouton+6;
yTexte:=(hauteurAffichage-hauteurTexte)div 2-yHautAffichage;
largeurAffichage:=xTexte+largeurAffichage;
{CR4 : abscisse de la variable dans l'intervalle, de sa première à sa deuxième borne}
avecBouton:=not HS;boutonLibre:=not bloque;xBouton:=xBarre1;
if avecBouton then begin p1:=CR4(num);if p1<0 then p1:=0;if p1>1 then p1:=1;
	xBouton:=xBarre1+round(p1*(xBarre2-xBarre1));end;
{le curseur reste visible quand la fenêtre ou la zone rétrécit ; le texte, de largeur variable,
 n'intervient pas : le bouton ne doit pas bouger sous la souris}
if xG+xTexte+placeTexte>largCadre then xG:=largCadre-xTexte-placeTexte;if xG<2 then xG:=2;
if yH+hauteurAffichage+2>yCloison then yH:=yCloison-hauteurAffichage-2;if yH<1 then yH:=1;
end;end;
{-----------------------------------------------------------------}
function curseurSousSouris(fig:PfigureGeospace;X,Y:integer):byte;
var i:byte;
begin result:=0;with fig^,PblocDessin(blocAdessiner)^ do begin
if (yCloison=0)or(Y>=yCloison-2) then exit;
for i:=NbOC downto premOC do if OC[i].avecCurseur and(EL[i]<>nil) then
	with PaffichageAdessiner(EL[i])^ do if avecBouton and boutonLibre
	and(X>=xG)and(X<=xG+xBarre2+rayonBouton)and(Y>=yH)and(Y<=yH+hauteurAffichage)
	then exit(i);
end;end;
{-----------------------------------------------------------------}
function curseurEntierSousSouris(fig:PfigureGeospace;X,Y:integer):byte;
var i:byte;
begin result:=0;with fig^,PblocDessin(blocAdessiner)^ do begin
if (yCloison=0)or(Y>=yCloison-2) then exit;
for i:=NbOC downto premOC do if OC[i].avecCurseur and(EL[i]<>nil) then
	with PaffichageAdessiner(EL[i])^ do if (X>=xG)and(X<=xG+largeurAffichage)
	and(Y>=yH)and(Y<=yH+hauteurAffichage) then exit(i);
end;end;
{-----------------------------------------------------------------}
function valeurEnAbscisse(fig:PfigureGeospace;num:byte;p1:real):real;
{valeur permise la plus proche de l'abscisse p1 (de 0 à 1) dans l'intervalle}
var X1,X2,u,v,pas,origine,fin:real;
begin with fig^,OC[num] do begin X1:=CR2(num);X2:=CR3(num);u:=X2-X1;v:=X1+p1*u;
origine:=X1;fin:=X2;pas:=pasCurseur;
if code=cm_VariableEntiere then begin
	{première et dernière valeurs entières de l'intervalle}
	if u>=0 then begin origine:=ceil(X1-1E-9);fin:=floor(X2+1E-9);end
	else begin origine:=floor(X1+1E-9);fin:=ceil(X2-1E-9);end;
	pas:=round(pas);if pas<1 then pas:=1;end;
if (pas>0)and(abs(u)/pas>1E9) then pas:=0;
if pas>0 then begin if u<0 then pas:=-pas;
	result:=(v-origine)/pas;if result<0 then result:=0;
	result:=origine+round(result)*pas;end
else begin pas:=pasContinu(u,longueurBarre(fig,num));
	if (pas=0)or(abs(v)/pas>1E15) then result:=v else result:=round(v/pas)*pas;
	if (result-origine)*u<0 then result:=origine;end;
{la dernière borne reste accessible même si elle n'est pas un multiple du pas}
if ((result-fin)*u>0)or(abs(v-fin)<abs(v-result)) then result:=fin;
end;end;
{-----------------------------------------------------------------}
function curseurSuitSouris(fig:PfigureGeospace;num:byte;X:integer):boolean;
var p1,v,u:real;
begin result:=false;with fig^,PblocDessin(blocAdessiner)^,OC[num] do begin
if HS or(EL[num]=nil) then exit;
u:=CR3(num)-CR2(num);if u=0 then exit;
with PaffichageAdessiner(EL[num])^ do p1:=(X-xG-xBarre1)/(xBarre2-xBarre1);
if p1<0 then p1:=0;if p1>1 then p1:=1;
v:=valeurEnAbscisse(fig,num,p1);
if abs(v-CR1(num))<1E-9*abs(u) then exit;
CR[nuCR+3]:=(v-CR2(num))/u;
sauvegardeInutile:=false;figureModifiee:=true;result:=true;
reconstruitEtRedessineAvecDescendants(fig,[num]);
end;end;
{-----------------------------------------------------------------}
procedure ajouteCurseur(fig:PfigureGeospace;num:byte;pas:real;longueur:integer);
{une variable qui a déjà un curseur ne change que de pas et de longueur ; un nouveau curseur prend la première
place libre à gauche de la zone des affichages, agrandie s'il le faut}
var i:byte;Y,h:integer;libre:boolean;aff:TaffichageAdessiner;
begin with fig^,PblocDessin(blocAdessiner)^ do begin
if (num<premOC)or(num>NbOC)or not OC[num].curseurPossible then exit;
if pas<0 then pas:=0;
figureModifiee:=true;OC[num].pasCurseur:=pas;
OC[num].longueurCurseur:=longueurCurseurRetenue(longueur);
if OC[num].avecCurseur then exit;
if yCloison=0 then begin yCloison:=30;yCloisonRef:=yCloison;end;
OC[num].xCurseur:=10;OC[num].yCurseur:=4;
prepareDessinCurseur(fig,num,@aff);h:=aff.hauteurAffichage;
if affichagesTasses then begin {figure d'Interesp : sous les textes (tasseAffichages), et dans la figure
	enregistrée, sous sa zone des affichages}
	if ilyaDesAffichages(fig) then Y:=yCloisonRef else Y:=4;
	yCloisonRef:=Y+h+6;OC[num].yCurseur:=Y;OC[num].avecCurseur:=true;exit;end;
Y:=2;
repeat inc(Y,2);libre:=true;
	for i:=premOC to NbOC do if (i<>num)and(EL[i]<>nil)and dansZoneDesAffichages(OC[i]) then
		with PaffichageAdessiner(EL[i])^ do
		if (xG<10+aff.largeurAffichage+20)and(xG+largeurAffichage>10)
			and(yH<Y+h+2)and(yH+hauteurAffichage+2>Y) then begin libre:=false;break;end;
until libre or(Y>hautCadre div 2);
if Y+h+6>yCloison then
	if Y+h+6<=hautCadre div 2 then yCloison:=Y+h+6 else Y:=max(4,yCloison-h-4);
OC[num].yCurseur:=Y;OC[num].avecCurseur:=true;
end;end;
{-----------------------------------------------------------------}
procedure retireCurseur(fig:PfigureGeospace;num:byte);
begin with fig^ do begin
if (num<premOC)or(num>NbOC)or not OC[num].avecCurseur then exit;
figureModifiee:=true;OC[num].avecCurseur:=false;
if not ilyaDesAffichages(fig) then begin yCloison:=0;yCloisonRef:=0;end;
end;end;
{-----------------------------------------------------------------}
end.
