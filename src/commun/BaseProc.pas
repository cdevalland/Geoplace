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
unit BaseProc;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,Classes,dialogs,Forms,GCconst,baseType, Types, WinCompat,
  LazUTF8, LConvEncoding;

var InfosSuspendues:boolean;

function FirstOf(E:byteSet):byte;
procedure PurgeClavierSouris;
function CoulRVBdeNonRVB(col:byte):longInt;{renvoie le longInt associé}
				 {	à la constante de couleur : voir constantes dans BaseType}
function TexteCouleurRVB(couleur:integer):mot;{exemple: 255,0,0 pour le rouge}

{pour messages}
procedure beep;
procedure bep(i:byte);
procedure info(texte,titre:string);
procedure infoIcon(texte,titre:string;carac:longInt);
procedure infoBox(mess,from:Pchar);
procedure infoNuBox(x:real;from:Pchar);
function YesNoCancel(texte,titre:string;Defaut:byte):integer;
function Min(a,b:real):real;
function Max(a,b:real):real;
function MinE(a,b:integer):integer;
function MaxE(a,b:integer):integer;
{sur les chaines et les Pchar}
function NombreDoccurrences(SousChaine,Chaine:string):byte;
function NombreDoccurrencesPchar(SousP,P:Pchar):word;
function NombreDoccurrencesEntrePchar(SousP,PDebut,PFin:Pchar):word;
procedure metDieze255PourPointVirgule(var ch:shortString);
procedure metVirgulePourPointVirgule(var ch:shortString);
procedure metPointVirgulePourDieze255(var ch:shortString);
procedure retireCaracteres(var ch:shortString;enscar:charSet);
procedure retireCaracteresMot(var ch:mot;enscar:charSet);
function majuscule(m:string):string;
function retireblanc(m:string):string;
procedure retireBlancsEnBouts(var texte:shortString);
procedure retireBlancsEnBoutsMot(var texte:mot);
procedure retireBlancsEnBoutsChaine10(var texte:Chaine10);
function PStr(m:string):PChar;{transforme une string en array}
function BinChaine(n:longInt):string;{renvoie la chaine des bits 0 ou 1}
function Valeur(m:string):real;
function ValeurControlee(m:string;var correct:boolean):real;
Procedure Remplace(var ch:shortString;aRemplacer:chaine10;const aInserer:mot);
Procedure RemplaceANSI(var ch:ANSIString;aRemplacer:chaine10;const aInserer:mot);
Procedure RemplaceMot(var ch:mot;aRemplacer:chaine10;const aInserer:mot);
function isoleDonnee(var donnees:shortString):shortString;{renvoie jusqu'au premier
point-virgule non-compris ou jusqu'à la fin et supprime dans donnees
la partie sélectionnée, point-virgule compris}
function isolPt(var nomPts:shortString):chaine10;{renvoie vide si incorrect}
function isolPtMot(var nomPts:mot):chaine10;
function isoleLigne(var posDansTexte:Pchar):string;
function commencePar(bout:string;texte:Pchar):boolean;

{transformation des réels}
function Chaine(x:real):string;
function Pchaine(x:real):PChar;
function chaineArrondie(x:real;nb:integer):string;
function chainearrondieComplexe(x,y:real;nb:integer):string;
function chaineArrondieS(x:real;nb:integer):string;{variante avec passage codifié automatique
en notation scientifique:
1/ Pour les petits nombres
Si le nombre de décimale demandé est au moins égal à 6 et que le nombre est tellement petit
qu'il y a moins de 3 chiffres significatifs, on passe en notation scientifique
avec le format #.##E-##
Sinon on reste en notation décimale quitte à afficher 0.
2/ Pour les grands nombres:
Si le nombre de décimales demandé est 0, on considère que l'on s'intéresse aux entiers
et on passe en notation scientifique au delà de 9 chiffres (#.##E+##).
Sinon, on passe en notation scientifique au-delà de 6 chiffres avant la virgule}
procedure chercheFractionSimple(x:real;var oui:boolean;var num,den:integer);
function Decimaux(x:real):chaine10;
function arrondiFrac(x:real):chaine10;
function arrondiRadian(x:real):chaine10;
function arrondiFracRac(x:real):chaine10;
{fichiers}
procedure CreeCheminFicCible(FicSource,FicCible,Path,NomCompletCible:PChar);
procedure CreeCheminFicIni(FicIni,WinPath,NomCompletIni:Pchar);
function ExisteFichier(Nom:string):boolean;
function ControleAcces(Nom:string):boolean;
function NomFig(Nom:string):string;
function chargeTexte(nomComplet:string;texteFigure:Pchar;tailleMax:integer):integer;{idem}
function LitFichierTexteEtRenvoieHandle(Filtre:Pchar):LongInt;stdcall;
function RenvoieHandleNomFichier(RepertoireInitial,Filtre:pchar):LongInt;stdcall;
function repertoireEnCours:string;
{renvoie le nom complet d'un fichier choisi par boite de dialogue
renvoie vide si annnulé}


function hMenuString(h:hMenu;P:Pchar):hMenu;
function ItemPos(h:hMenu;P:Pchar):integer;
Procedure GriseMenu(h:hmenu);
Procedure DeGriseMenu(h:hmenu);

Procedure MoveTo(DC:hDC;X,Y:integer);  {D2}
Function GetWindowExt(DC:hDC):LongInt; {D2}
Procedure SetWindowExt(DC:hDC;X,Y:integer); {D2}
Procedure SetViewportExt(DC:hDC;W,H:integer); {D2}
Procedure SetWindowOrg(DC:hDC;X,Y:integer); {D2}
Procedure OffSetWindowOrg(DC:hDC;X,Y:integer); {D2}
Procedure offSetViewPortOrg(DC:hDC;X,Y:integer); {D2}
 Function TempsEnSecondes:real; {D2}

function PtInRect(var Rect: TRect; Point: TPoint): Boolean;
function ClientToScreen(h:hwnd;var Point: TPoint): TPoint;
function ScreenToClient(h:hwnd;var Point: TPoint): TPoint;
function GetCursorPos(var Point: TPoint): Boolean;
procedure cacheFiche(fiche:Tform);
function fenetreParent(fenetre:Hwnd):Hwnd;

procedure remplaceBis(ancien,nouveau:chaine10;var texte:shortString);
procedure minusculise(var texte:mot);

var messageBoxAppele:boolean;{ce booléen indique à la fenêtre en train de se désactiver
que sa désactivation est le fruit de l'info et que donc il n'est pas nécessaire qu'elle se cache}


implementation

{divers}
function FirstOf(E:byteSet):byte;
var i:byte;
begin i:=0;while (i<255) and not (i in E) do inc(i);FirstOf:=i;end;
{-----------------------------------------------------------------}
function CoulRVBdeNonRVB(col:byte):longInt;{renvoie le longInt associé
à la constante de couleur}
begin case col of
		exBlanc:result:=BlancCR;		exNoir:result:=NoirFR;
		exGris:result:=GrisCR;	       	exGrisFonce:result:=GrisFR;
		exJaune:result:=JauneCR;		exJauneFonce:result:=JauneFR;
		exVert:result:=VertCR;	      exVertFonce:result:=VertFR;
		exRouge:result:=RougeCR;		exRougeFonce:result:=RougeFR;
		exRose:result:=RoseCR;  	  exRoseFonce:result:=RoseFR;
		exBleu:result:=BleuCR; 		exBleuFonce:result:=BleuFR;
		exCiel:result:=CielCR;  	exCielFonce:result:=CielFR;
    sty_RVBmin:result:=autre_RVB_1;sty_RVBmin+1:result:=autre_RVB_2;
    sty_RVBmin+2:result:=autre_RVB_3;sty_RVBmin+3:result:=autre_RVB_4;
    sty_RVBmin+4:result:=autre_RVB_5;sty_RVBmin+5:result:=autre_RVB_6;
    sty_RVBmin+6:result:=autre_RVB_7;sty_RVBmin+7:result:=autre_RVB_8;
    sty_RVBmin+8:result:=autre_RVB_9;sty_RVBmin+9:result:=autre_RVB_10;
    sty_RVBmin+10:result:=autre_RVB_11;sty_RVBmin+11:result:=autre_RVB_12;
    sty_RVBmin+12:result:=autre_RVB_13;sty_RVBmin+13:result:=autre_RVB_14;
    sty_RVBmin+14:result:=autre_RVB_15;sty_RVBmin+15:result:=autre_RVB_16;
    sty_RVBmin+16:result:=autre_RVB_17;sty_RVBmin+17:result:=autre_RVB_18;
    sty_RVBmin+18:result:=autre_RVB_19;sty_RVBmin+19:result:=autre_RVB_20;
else result:=NoirFR;end;
end;
{-----------------------------------------------------------------}
function TexteCouleurRVB(couleur:integer):mot;{exemple: 255,0,0 pour le rouge}
var R,V,B:byte;
begin R:= couleur mod 256;couleur:=(couleur-R)div 256;
V:= couleur mod 256;couleur:=(couleur-V)div 256;B:= couleur mod 256;
result:=chaine(R)+','+chaine(V)+','+chaine(B);
end;
{-----------------------------------------------------------------}
procedure PurgeClavierSouris;
var msg:TMsg;
begin
	repeat
		GetMessage(Msg,0,0,0);
		TranslateMessage(Msg);DispatchMessage(Msg);
	until not getInputState;
end;
{-----------------------------------------------------------------}
{messages}
{-----------------------------------------------------------------}
procedure beep;
begin Messagebeep(mb_iconHand);end;
{-----------------------------------------------------------------}
procedure bep(i:byte);begin MessageBeep(16*i);end;
{-----------------------------------------------------------------}
function YesNoCancel(texte,titre:string;Defaut:byte):integer;
var stockFocus:Hwnd;
begin stockFocus:=getFocus;
texte:=texte+#0;titre:=titre+#0;messageBoxAppele:=true;
if Defaut=2 then  result:=
MessageBox(0,@texte[1],@titre[1],mb_YesNoCancel or MB_ICONEXCLAMATION or MB_DEFBUTTON2 or MB_taskModal)
else result:=
MessageBox(0,@texte[1],@titre[1],mb_YesNoCancel or MB_ICONEXCLAMATION or MB_DEFBUTTON1 or MB_taskModal);
setFocus(stockFocus);
messageBoxAppele:=false;
end;
{-----------------------------------------------------------------}

procedure infoAvecParent(fenetre:HWnd;texte,titre:string);
var stockFocus:Hwnd;
begin if infosSuspendues then exit;
texte:=texte+#0;titre:=titre+#0;stockFocus:=getFocus;
messageBoxAppele:=true;
messageBox(fenetre,@texte[1],@titre[1],mb_ok or mb_taskModal);
messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
procedure info(texte,titre:string);
var stockFocus:Hwnd;
begin if infosSuspendues then exit;texte:=texte+#0;titre:=titre+#0;stockFocus:=getFocus;
messageBoxAppele:=true;
messageBox(0,@texte[1],@titre[1],mb_ok or mb_taskModal);
messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
procedure infoIcon(texte,titre:string;carac:longInt);
var stockFocus:Hwnd;
begin if infosSuspendues then exit;texte:=texte+#0;titre:=titre+#0;stockFocus:=getFocus;
messageBoxAppele:=true;
messageBox(0,@texte[1],@titre[1],mb_ok or mb_taskModal or carac);
messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
procedure infoBox(mess,from:Pchar);
begin if infosSuspendues then exit;
messageBoxAppele:=true;
Messagebox(0,mess,from,mb_OK or mb_taskModal);messageBoxAppele:=false;end;
{-----------------------------------------------------------------}
procedure infoNuBox(x:real;from:Pchar);
var pSt:Array[0..50] of Char;
begin strPCopy(pSt,chaine(x));infoBox(pSt,from);end;
{-----------------------------------------------------------------}
function Max(a,b:real):real;
begin if a<b then Max:=b else Max:=a;end;
{---------------------------------------------------------}
function Min(a,b:real):real;
begin if a<b then Min:=a else Min:=b;end;
{-----------------------------------------------------------------}
function MaxE(a,b:integer):integer;
begin if a<b then MaxE:=b else MaxE:=a;end;
{---------------------------------------------------------}
function MinE(a,b:integer):integer;
begin if a<b then MinE:=a else MinE:=b;end;
{-----------------------------------------------------------------}
{chaines}
{-----------------------------------------------------------------}
function NombreDoccurrences(SousChaine,Chaine:string):byte;
var i:byte;
begin
	i:=0;
	while pos(SousChaine,Chaine)>0 do begin
	 inc(i);delete(Chaine,1,Pos(SousChaine,Chaine)+length(SousChaine)-1);
	end;
	NombreDoccurrences:=i;
end;
{-----------------------------------------------------------------}
function NombreDoccurrencesPchar(SousP,P:Pchar):word;
var i:word;
		Pt:Pchar;
begin
	i:=0;Pt:=P;
	repeat
	 Pt:=StrPos(Pt,SousP);
	 if Pt<>nil then begin inc(i);inc(Pt,strlen(SousP));end;
	until Pt=nil;
	NombreDoccurrencesPchar:=i;
end;
{-----------------------------------------------------------------}
function NombreDoccurrencesEntrePchar(SousP,PDebut,Pfin:Pchar):word;
var i:word;
		Pt:Pchar;
		Ch:char;
begin
	i:=0;Pt:=PDebut;ch:=PFin^;PFin^:=#0;
	repeat
	 Pt:=StrPos(Pt,SousP);
	 if Pt<>nil then begin inc(i);inc(Pt,strlen(SousP));end;
	until Pt=nil;
	NombreDoccurrencesEntrePchar:=i;
	PFin^:=ch;
end;
{-----------------------------------------------------------------}
function majuscule(m:string):string;
var i:byte;
begin for i:=1 to length(m) do m[i]:=UpCase(m[i]);majuscule:=m;end;
{---------------------------------------------------------}
function retireblanc(m:string):string;
var a:string;i:integer;
begin
	a:='';
	for i:=1 to length(m) do if m[i]<>' ' then a:=a+m[i];
	retireblanc:=a;
end;
{---------------------------------------------------------}
procedure retireBlancsEnBouts(var texte:shortString);
begin while (texte<>'')and(texte[1]=' ') do delete(texte,1,1);
if texte<>'' then while texte[length(texte)]=' ' do delete(texte,length(texte),1);end;
{-----------------------------------------------------------------}
procedure retireBlancsEnBoutsMot(var texte:mot);
begin while (texte<>'')and(texte[1]=' ') do delete(texte,1,1);
if texte<>'' then while texte[length(texte)]=' ' do delete(texte,length(texte),1);end;
{-----------------------------------------------------------------}
procedure retireBlancsEnBoutsChaine10(var texte:Chaine10);
begin while (texte<>'')and(texte[1]=' ') do delete(texte,1,1);
if texte<>'' then while texte[length(texte)]=' ' do delete(texte,length(texte),1);end;
{-----------------------------------------------------------------}
function PStr(m:string):PChar;
var P:array[0..80] of char;
begin StrPcopy(P,m);PStr:=P;end;
{---------------------------------------------------------}
function BinChaine(n:longInt):string;
{............}
function  B(p:word):string;
var st:string;i:byte;
begin
	st:='0000000000000000';i:=16;
	repeat
	 if p mod 2 = 0 then st[i]:='0' else st[i]:='1';p:=p div 2;dec(i);
	until p=0;
	B:=st;
end;
{............}
begin BinChaine:=B(Hiword(n))+B(Loword(n));end;
{---------------------------------------------------------}
Procedure Remplace(var ch:shortString;aRemplacer:chaine10;const aInserer:mot);
var n:byte;
begin while pos(aRemplacer,ch)<>0 do begin n:=Pos(aRemplacer,ch);
Delete(ch,n,length(aRemplacer));Insert(aInserer,ch,n);end;end;
{-----------------------------------------------------------------}
Procedure RemplaceANSI(var ch:ANSIString;aRemplacer:chaine10;const aInserer:mot);
var n:integer;
begin while pos(aRemplacer,ch)<>0 do begin n:=Pos(aRemplacer,ch);
Delete(ch,n,length(aRemplacer));Insert(aInserer,ch,n);end;end;
{-----------------------------------------------------------------}
Procedure RemplaceMot(var ch:mot;aRemplacer:chaine10;const aInserer:mot);
var n:byte;
begin while pos(aRemplacer,ch)<>0 do begin n:=Pos(aRemplacer,ch);
Delete(ch,n,length(aRemplacer));Insert(aInserer,ch,n);end;end;
{-----------------------------------------------------------------}
function isolPt(var nomPts:shortString):chaine10;
var i:byte;
begin isolPt:='';retireCaracteres(nomPts,[' ',',']);
if nomPts=''then exit;
if not (nomPts[1] in ensLettres) then exit;
i:=2;
while (i<=4)and(i<=length(nomPts))and(nomPts[i] in ensPrimeChiffres) do inc(i);
dec(i);isolPt:=copy(nomPts,1,i);delete(nomPts,1,i);end;
{-----------------------------------------------------------------}
function isolPtMot(var nomPts:mot):chaine10;
var i:byte;
begin result:='';retireCaracteresMot(nomPts,[' ',',']);
if nomPts=''then exit;
if not (nomPts[1] in ensLettres) then exit;
i:=2;
while (i<=4)and(i<=length(nomPts))and(nomPts[i] in ensPrimeChiffres) do inc(i);
dec(i);result:=copy(nomPts,1,i);delete(nomPts,1,i);end;
{-----------------------------------------------------------------}
function isoleDonnee(var donnees:shortString):shortString;{renvoie jusqu'au premier
point-virgule non-compris ou jusqu'à la fin et supprime dans donnees
la partie sélectionnée, point-virgule compris}
var pv:byte;
begin pv:=pos(';',donnees);
if pv=0 then begin isoleDonnee:=donnees;donnees:='';end
else begin isoleDonnee:=copy(donnees,1,pv-1);
	delete(donnees,1,pv);end;end;
{-----------------------------------------------------------------}
procedure retireCaracteres(var ch:shortString;enscar:charSet);
var i:byte;
begin for i:=length(ch) downTo 1 do if ch[i] in enscar then delete(ch,i,1);end;
{-----------------------------------------------------------------}
procedure retireCaracteresMot(var ch:mot;enscar:charSet);
var i:byte;
begin for i:=length(ch) downTo 1 do if ch[i] in enscar then delete(ch,i,1);end;
{-----------------------------------------------------------------}
procedure metVirgulePourPointVirgule(var ch:shortString);
var i:byte;
begin for i:=1 to length(ch) do if ch[i]=';' then ch[i]:=',';end;
{-----------------------------------------------------------------}
procedure metDieze255PourPointVirgule(var ch:shortString);
var i:byte;
begin for i:=1 to length(ch) do if ch[i]=';' then ch[i]:=#255;end;
{-----------------------------------------------------------------}
procedure metPointVirgulePourDieze255(var ch:shortString);
var i:byte;
begin for i:=1 to length(ch) do if ch[i]=#255 then ch[i]:=';';end;
{-----------------------------------------------------------------}
{nombres et chaines}
{-----------------------------------------------------------------}
function Valeur(m:string):real;
var i:integer;r:real;
begin  val(m,r,i);valeur:=r;end;
{---------------------------------------------------------}
function ValeurControlee(m:string;var correct:boolean):real;
var i:integer;r:real;
begin  val(m,r,i);correct:=i=0;valeurControlee:=r;end;
{---------------------------------------------------------}
function chainearrondieS(x:real;nb:integer):string;
var negatif:boolean;y,dec:real;exposant:integer;m:string;bout:mot;i:word;
begin if x=0 then begin result:='0';exit;end;
negatif:=x<0;x:=abs(x);y:=Ln(x)/Ln(10);{pour x = 10^y}
if nb<0 then nb:=0;if nb>11 then nb:=11;
if (y>=9)or((nb>0)and(y>=6)) then begin {nombre trop grand, notation scientifique}
	exposant:=trunc(y+0.0001);
  for i:=1 to exposant do x:=x/10;
  bout:=chaine(exposant);if length(bout)=1 then bout:='0'+bout;
  str(x:4:2,m);m:=m+'E+'+bout;
end else if (nb>=6)and(y+nb<3) then begin{nombre trop petit, notation scientifique}
  exposant:=1+trunc(-y-0.0001);
  for i:=1 to exposant do x:=x*10;
  bout:=chaine(exposant);if length(bout)=1 then bout:='0'+bout;
  str(x:4:2,m);m:=m+'E-'+bout;
end else begin {écriture décimale}
	dec:=1;if nb>0 then for i:=1 to nb do dec:=dec*10;
	if x*dec-int(x*dec)>=0.5 then x:=(int(x*dec)+1)/dec
		 else x:=int(x*dec)/dec;
	if nb=0 then str(x:20:1,m) else str(x:20:nb,m);
	while m[1]=' ' do delete(m,1,1);
  if pos('.',m)>0 then while m[length(m)]='0' do delete(m,length(m),1);
  if m[length(m)]='.' then delete(m,length(m),1);
	end;
if negatif then m:='-'+m;result:=m;end;
{-----------------------------------------------------------------}
function chainearrondieComplexe(x,y:real;nb:integer):string;
var re,im:mot;
begin re:=chaineArrondieS(x,nb);im:=chaineArrondieS(y,nb);
if im='0' then begin result:=re;exit;end;
if re='0' then begin
  if im='1' then result:='i' else if im='-1' then result:='-i' else result:=im+'i';
  exit;end;
if im='1' then result:=re+'+i'
else if im='-1' then result:=re+'-i'
else begin if im[1]<>'-' then im:='+'+im;result:=re+im+'i';end;
end;
{-----------------------------------------------------------------}
procedure chercheFractionSimple(x:real;var oui:boolean;var num,den:integer);
var i,simpleMax:integer;eps:real;
begin
	eps:=1E-5;simpleMax:=20;i:=1;oui:=false;if abs(x)>simpleMax then exit;
	while not oui and (i<=simpleMax) do begin
		oui:=abs(x*i-round(x*i))<eps;
		if oui then begin den:=i;num:=round(x*i);exit;end;
		inc(i);
	end;
end;
{-----------------------------------------------------------------}
function Chaine(x:real):string;
var m:string;
begin
	if int(x)=x then str(x:15:0,m) else str(x:30:11,m);
	while m[1]=' ' do delete(m,1,1);
	if pos('.',m)>0 then while m[length(m)]='0' do delete(m,length(m),1);
	if m[length(m)]='.' then delete(m,length(m),1);
	if x=0 then m:='0';
	chaine:=m;
end;
{----------------}
function chainearrondie(x:real;nb:integer):string;
var xx,dec:real;m,mm:string;i:word;
begin
	xx:=abs(x);
	if nb<0 then nb:=0;
	if nb>11 then nb:=11;
	if (xx>=1E11) or ((xx<=1E-11) and (nb=11)) then begin
	 {passage en notation scientifique donne _.___ x 10^- … écrire avec expform}
		str(xx:30,m);while m[1]=' ' do delete(m,1,1);
		i:=pos('E',m);
		if i>0 then begin
			mm:=copy(m,i+1,3);delete(m,i,4);
			if pos('.',m)>0 then while m[length(m)]='0' do delete(m,length(m),1);
			if m[length(m)]='.' then delete(m,length(m),1);
			if copy(mm,2,2)<>'00' then begin
				m:=m+' x 10^(';
				if mm[1]='-' then m:=m+'-';
				m:=m+chaine(valeur(copy(mm,2,2)))+')';
			end;
		end;
	end;
	if ((xx<1E11) and (xx>1E-11)) or ((xx<=1E-11) and (nb<11)) then begin
		 dec:=1;if nb>0 then for i:=1 to nb do dec:=dec*10;
		 if xx*dec-int(xx*dec)>=0.5 then xx:=(int(xx*dec)+1)/dec
		 else xx:=int(xx*dec)/dec;
		 if nb=0 then str(xx:20:1,m) else str(xx:20:nb,m);
		 while m[1]=' ' do delete(m,1,1);
     if pos('.',m)>0 then while m[length(m)]='0' do delete(m,length(m),1);
     if m[length(m)]='.' then delete(m,length(m),1);
	end;
  if (x<0) and (m<>'0') then m:='-'+m;
  chainearrondie:=m;
end;
{-----------------------------------------------------------------}
function Decimaux(x:real):chaine10;
var xx:real;nbDec:integer;
begin xx:=abs(x);
	if xx>=1000000 then begin Decimaux:=#236;exit;end;
	nbDec:=4;while (xx>=10)and(nbdec>0) do begin xx:=xx/10;dec(nbDec);end;
	Decimaux:=chaineArrondie(x,nbDec);
end;
{-----------------------------------------------------------------}
function arrondiFrac(x:real):chaine10;
var oui:boolean;num,den:integer;
begin chercheFractionSimple(x,oui,num,den);
if oui and(den>1) then arrondiFrac:=chaine(num)+'/'+chaine(den)
else arrondiFrac:=Decimaux(x);
end;
{-----------------------------------------------------------------}
function arrondiRadian(x:real):chaine10;
var oui:boolean;num,den:integer;ch:chaine10;
begin chercheFractionSimple(x/pi,oui,num,den);
if oui then begin
	if num=0 then begin arrondiRadian:='0';exit;end;
  if num=1 then ch:='' else if num=-1 then ch:='-' else ch:=chaine(num);
  ch:=ch+#227;if den>1 then ch:=ch+'/'+chaine(den);
  arrondiRadian:=ch;end
else arrondiRadian:=arrondiFrac(x);
end;
{-----------------------------------------------------------------}
function arrondiFracRac(x:real):chaine10;
var oui:boolean;num,den:integer;
	function chAvecRac(rac,num,den:integer):chaine10;
    var ch:chaine10;
		begin if num=0 then begin chAvecRac:='0';exit;end;
		if num=1 then ch:='' else if num=-1 then ch:='-' else ch:=chaine(num);
    ch:=ch+#251+chaine(rac);if den>1 then ch:=ch+'/'+chaine(den);
		if length(ch)>8 then ch:=Decimaux(x);chAvecRac:=ch;end;
begin chercheFractionSimple(x,oui,num,den);
if oui then begin
	if (den>1) then arrondiFracRac:=chaine(num)+'/'+chaine(den)
  else arrondiFracRac:=Decimaux(x);exit;end;
chercheFractionSimple(x/sqrt(2),oui,num,den);if oui then begin
  arrondiFracRac:=chAvecRac(2,num,den);exit;end;
chercheFractionSimple(x/sqrt(3),oui,num,den);if oui then begin
	arrondiFracRac:=chAvecRac(3,num,den);exit;end;
chercheFractionSimple(x/sqrt(5),oui,num,den);if oui then begin
	arrondiFracRac:=chAvecRac(5,num,den);exit;end;
chercheFractionSimple(x/sqrt(6),oui,num,den);if oui then begin
	arrondiFracRac:=chAvecRac(6,num,den);exit;end;
arrondiFracRac:=Decimaux(x);end;
{-----------------------------------------------------------------}
function Pchaine(x:real):PChar;
var P:array[0..80] of char;
begin	StrPcopy(P,chaine(x));Pchaine:=P;end;
{---------------------------------------------------------}
function commencePar(bout:string;texte:Pchar):boolean;
var p13,p10,pbout:pchar;
begin bout:=bout+#0;
p13:=strpos(texte,#13);p10:=strpos(texte,#10);
pbout:=strpos(texte,@bout[1]);
result:=(pbout<>nil)and((p13=nil)or(pbout<p13))and((p10=nil)or(pbout<p10));end;
{-----------------------------------------------------------------}
function isoleLigne(var posDansTexte:Pchar):string;
{à la sortie, posDansTexte pointe sur la fin de la ligne
	et non le début de la ligne suivante}
var finLigne:pchar;c:char;ligne:string;postab:byte;
begin finLigne:=posDansTexte;
{portage UTF-8 : le marqueur de retour à la ligne '¶' fait 2 octets ($C2 $B6) ;
 il est remplacé sur place par #13#10 (même longueur), que les appelants traitent déjà}
while not ((finLigne^ in [#13,#10,#0])
	or ((finLigne^=#$C2) and ((finLigne+1)^=#$B6))) do inc(finligne); //SH
if finLigne^=#$C2 then begin finLigne^:=#13;(finLigne+1)^:=#10;end;
//repeat inc(finLigne) until finLigne^ in [#13,#10,#0,'¶'];
c:=finLigne^;finLigne^:=#0;
if finLigne=posDansTexte then Ligne:='' else Ligne:=strpas(posdansTexte);
while pos(#9,ligne)>0 do begin postab:=pos(#9,ligne);
	delete(ligne,postab,1);
	repeat insert(' ',ligne,postab);inc(postab); until postab mod 8=1;
	end;
isoleLigne:=ligne;
finLigne^:=c;posDansTexte:=finLigne;end;
{les fichiers}
{-----------------------------------------------------------------}
procedure CreeCheminFicCible(FicSource,FicCible,Path,NomCompletCible:PChar);
{détermine le chemin Path de FicSource et l'affecte à FicCible et crée ainsi NomCompletCible}
{si FicCible est un fichier dans le même répertoire que FicSource sinon FicCible=NomCompletCible}
begin
	if GetModuleFileName(GetModuleHandle(FicSource),Path,153)=0 then exit;
 {détermine le chemin de FicSource s'il existe sinon on sort}
	StrLCopy(Path,Path,StrLen(Path)-StrLen(FicSource)); {pour isoler le chemin}
	If (Pos(PathDelim,StrPas(FicCible))=0) and (Pos(DriveDelim,StrPas(FicCible))=0) and (StrPas(FicCible)<>'')
	then StrCopy(NomCompletCible,Path) else NomCompletCible^:=#0;{StrCopy(NomCompletCible,'');
	le remplacement ci-dessus diminue de 2 bytes les datas}
	StrCat(NomCompletCible,FicCible);
end;
{-----------------------------------------------------------------}
procedure CreeCheminFicIni(FicIni,WinPath,NomCompletIni:Pchar);
begin
	GetWindowsDirectory(WinPath,153);
	If Length(StrPas(WinPath))>3 then
	begin StrCat(WinPath,PathDelim);StrCopy(NomCompletIni,WinPath);StrCat(NomCompletIni,FicIni) end
	else begin StrCopy(NomCompletIni,WinPath);StrCat(NomCompletIni,FicIni) end;
end;
{-----------------------------------------------------------------}
function ExisteFichier(Nom:string):boolean;
begin result:=FileExists(nom);end;
{-----------------------------------------------------------------}
function ControleAcces(Nom:string):boolean;
begin   ControleAcces:=FileGetAttr(Nom)<>0; end;
{-----------------------------------------------------------------}
function NomFig(Nom:string):string;
{à partir d'un nom complet de fichier renvoie le nom sans le chemin
 et sans l'extension (mot=sting[80]) }
begin
 while pos(PathDelim,Nom)>0 do delete(Nom,1,1);{portage : séparateur de chemin \ -> PathDelim}
 while pos(':',Nom)>0 do delete(Nom,1,1);
 while pos('.',Nom)>0 do delete(Nom,length(Nom),1);
 NomFig:=Nom
end;
{-----------------------------------------------------------------}
function repertoireEnCours:string;
var rep:pchar;
begin getmem(rep,255);getCurrentDirectory(255,rep);
result:=strpas(rep);freemem(rep,255);end;
{-----------------------------------------------------------------}
{portage : lecture des deux codages. Les fichiers enregistrés par l'original sont en
 Windows-1252 et contiennent souvent des octets #0 (chaînes à zéro terminal écrites telles
 quelles) ; le portage enregistre en UTF-8. On lit tout le fichier, on retire les #0 (ils
 couperaient le texte, rangé dans un Pchar) et un éventuel BOM UTF-8, puis on convertit
 depuis Windows-1252 si le texte n'est pas de l'UTF-8 valide. Un texte en ASCII pur est
 identique dans les deux codages.}
function chargeTexte(nomComplet:string;texteFigure:Pchar;tailleMax:integer):integer;
var Flux:TFileStream;Brut:RawByteString;i,j:Longint;
begin result:=1;
if not FileExists(nomComplet) then exit;
try Flux:=TFileStream.Create(nomComplet,fmOpenRead or fmShareDenyNone);
	try SetLength(Brut,Flux.Size);
		if Flux.Size>0 then Flux.ReadBuffer(Brut[1],Flux.Size);
	finally Flux.Free;end;
except exit;end;
j:=0;for i:=1 to length(Brut) do if Brut[i]<>#0 then begin inc(j);Brut[j]:=Brut[i];end;
SetLength(Brut,j);
if copy(Brut,1,3)=#$EF#$BB#$BF then delete(Brut,1,3)
else if FindInvalidUTF8Codepoint(PChar(Brut),length(Brut))>=0 then Brut:=CP1252ToUTF8(Brut);
if length(Brut)>=tailleMax then exit;
if Brut<>'' then move(Brut[1],texteFigure^,length(Brut));
texteFigure[length(Brut)]:=#0;result:=0;end;
{-----------------------------------------------------------------}
function LitFichierTexte(Texte,Filtre:Pchar;tailleMax:integer):integer;
var OpenDialog:TOpenDialog;
begin result:=1;OpenDialog:=TOpenDialog.Create(Application);
OpenDialog.Filter := FiltreToutesCasses(Filtre);
if OpenDialog.Execute then result:=chargeTexte(OpenDialog.FileName,texte,tailleMax);
OpenDialog.Free;end;
{-----------------------------------------------------------------}
function LitFichierTexteEtRenvoieHandle(Filtre:Pchar):LongInt;stdcall;
var htxt:LongInt;Texte:array[0..65535]of char;
begin if LitFichierTexte(Texte,Filtre,65534)=0 then begin
  htxt:=GlobalAlloc(GMEM_FIXED,StrLen(Texte)+1);{+1 car StrLen ne compte pas le 0 terminal}
  if htxt<>0 then strCopy(globalLock(htxt),Texte);
  {l'utilisateur doit libérer htxt par un globalfree}
  globalUnlock(htxt);result:=htxt;
  end
  else result:=0;{annulation par l'utilisateur ou échec}
end;
{-----------------------------------------------------------------} 
function RenvoieHandleNomFichier(RepertoireInitial,Filtre:pchar):LongInt;stdcall;
var OpenDialog:TOpenDialog;PFileName:array[0..256]of char;htxt:LongInt;
begin
 htxt:=0;OpenDialog:=TOpenDialog.Create(Application);
 OpenDialog.InitialDir:=RepertoireInitial;
 OpenDialog.Filter := FiltreToutesCasses(Filtre); {ex 'fichiers bmp (*.bmp)|*.bmp';}
 if OpenDialog.Execute then
  begin
  if FileExists(OpenDialog.FileName) then
  StrPCopy(PFileName,OpenDialog.FileName);
  htxt:=GlobalAlloc(GMEM_FIXED,256);{ce handle permet à l'appelant de connaître FileName}
  StrPCopy(GlobalLock(htxt),PFileName);globalUnlock(htxt);
  end;
 result:=htxt;{l'utilisateur doit libérer par un globalfree}
 OpenDialog.Free;
end;
{-----------------------------------------------------------------}
{les menus}
{-----------------------------------------------------------------}
procedure SetStateByString(h:hmenu;P:Pchar;State:word);
{Dans le menu h, met l'item de chaîne P dans l'état State}
var i:byte;k:hMenu;
		Q:Array[0..45]of char;
 begin
	if h=0 then EXIT;
	for i:=0 to GetMenuItemCount(h)-1 do
	 begin
		GetMenuString(h,i,Q,45,MF_BYPOSITION);
		if StrPas(Q)=StrPas(P) then		begin
			case State of
			 MF_GRAYED,MF_ENABLED,MF_DISABLED:
			 begin EnableMenuItem(h,i,State or MF_BYPOSITION);EXIT;end;
			 MF_CHECKED:
			 begin CheckMenuItem(h,i,MF_BYPOSITION or STATE);EXIT;end;
			end;
		end else
		 {sinon recommencer avec le sous-menu i s'il existe}
		 begin k:=GetSubMenu(h,i);if k<>0 then SetStateByString(k,P,State);end;
	 end;
 end;
{-----------------------------------------------------------------}
procedure chercheMenuEtIdItem(var h:hMenu;var Id:Cardinal;P:Pchar);
var i:byte;k:hMenu;
		Q:Array[0..45]of char;
 begin
  if h=0 then EXIT;
	for i:=0 to GetMenuItemCount(h)-1 do
	 begin
		GetMenuString(h,i,Q,45,MF_BYPOSITION);
		if StrPas(Q)=StrPas(P) then	Id:=i
		else
		 {sinon recommencer avec le sous-menu i s'il existe}
		 begin k:=GetSubMenu(h,i);if k<>0 then chercheMenuEtidItem(k,Id,P);end;
	 end;
 end;
{-----------------------------------------------------------------}
{-----------------------------------------------------------------}
Procedure DeGriseMenu(h:hmenu);
var i:byte;
begin
   if h=0 then EXIT;
	 for i:=0 to GetMenuItemCount(h)-1 do
	 EnableMenuItem(h,i,MF_ENABLED or MF_BYPOSITION);
end;
{-----------------------------------------------------------------}
Procedure GriseMenu(h:hmenu);
var i:byte;
begin
   if h=0 then EXIT;
	 for i:=0 to GetMenuItemCount(h)-1 do
	 EnableMenuItem(h,i,MF_GRAYED or MF_BYPOSITION);
end;
{-----------------------------------------------------------------}
function ItemPos(h:hMenu;P:Pchar):integer;
 var i:byte;Q:Array[0..45]of char;
 begin ItemPos:=-1;
  if h=0 then EXIT;
  for i:=0 to GetMenuItemCount(h)-1 do
 	begin
 	 GetMenuString(h,i,Q,45,MF_BYPOSITION);
 	 if StrPas(P)=StrPas(Q) then begin ItemPos:=i;EXIT;end;
 	 end;
 end;
{-----------------------------------------------------------------}
function hMenuString(h:hMenu;P:Pchar):hMenu;
{renvoie le handle du (sous-)menu contenant l'item ou le sous-menu de chaîne P}
 var k1:hMenu;
 procedure MenuSt(h:hMenu;var k:hMenu);
 {récursion affectant la variable k, de chaîne P, par exploration des sous-menus}
 var l:hMenu;pos,posmax:byte;Q:Array[0..45]of char;
	begin
	 posmax:=GetMenuItemCount(h)-1;pos:=0;
	 while (pos<=posMax) and (k=0) do
		begin
		 GetMenuString(h,pos,Q,45,MF_BYPOSITION);
		 if StrPas(P)=StrPas(Q) then k:=h
		 {si le texte de l'item n°pos est P, alors sortir avec k=h}
		 else
			begin
			 l:=GetSubMenu(h,pos);if (l<>0)and(GetMenuItemCount(l)>0) then MenuSt(l,k);
			 {sinon explorer le sous-menu s'il y a lieu}
			end;
		 inc(pos)
		end;
	end;
 begin k1:=0;MenuSt(h,k1);hMenuString:=k1;end;{NB vérifier renvoi 0 si pas trouvé P}
{-----------------------------------------------------------------}
Procedure MoveTo(DC:hDC;X,Y:integer); {D2}
 begin MoveToEx(DC,X,Y,Nil);end;

 Function GetWindowExt(DC:hDC):LongInt;       {D2}
 var Taille:Tsize;
 begin
  GetWindowExtEx(DC,@Taille);
  GetWindowExt:=Taille.cx+65536*Taille.cy;
 end;

Procedure SetWindowExt(DC:hDC;X,Y:integer); {D2}
 var Taille:Psize;
 begin
  New(Taille);
  SetWindowExtEx(DC,X,Y,Taille);
  Dispose(Taille);
 end;

 Procedure SetWindowOrg(DC:hDC;X,Y:integer); {D2}
 var Pt:PPoint;
 begin
  New(Pt);
  SetWindowOrgEx(DC,X,Y,Pt);
  Dispose(Pt);
 end;

 Procedure OffSetWindowOrg(DC:hDC;X,Y:integer); {D2}
 var Pt:TPoint;
 begin
  OffSetWindowOrgEx(DC,X,Y,Pt);
 end;

 Function TempsEnSecondes:real; {D2}
 Var T:TTimeStamp;
 begin
    T:=DateTimeToTimeStamp(Time);
    TempsEnSecondes :=T.Time/1000;
 end;

 function PtInRect(var Rect: TRect; Point: TPoint): Boolean;
 var WPoint:Tpoint;
 begin
 WPoint.X:=Point.X;WPoint.Y:=Point.Y;
 PtInRect:=Types.PtInRect(Rect,WPoint);
 Point.X:=WPoint.X;Point.Y:=WPoint.Y;
 end;

function ClientToScreen(h:hwnd;var Point: TPoint): TPoint;
 var WPoint:Tpoint;
 begin
 WPoint.X:=Point.X;WPoint.Y:=Point.Y;
 LCLIntf.ClientToScreen(h,WPoint);
 Point.X:=WPoint.X;Point.Y:=WPoint.Y;
 end;

function ScreenToClient(h:hwnd;var Point: TPoint): TPoint;
 var WPoint:Tpoint;
 begin
 WPoint.X:=Point.X;WPoint.Y:=Point.Y;
 LCLIntf.ScreenToClient(h,WPoint);
 Point.X:=WPoint.X;Point.Y:=WPoint.Y;
 end;

function GetCursorPos(var Point: TPoint): Boolean;
 var WPoint:Tpoint;
 begin
 WPoint.X:=Point.X;WPoint.Y:=Point.Y;
 Result:=LCLIntf.GetCursorPos(WPoint);
 Point.X:=WPoint.X;Point.Y:=WPoint.Y;
 end;

Procedure SetViewportExt(DC:hDC;W,H:integer); {D2}
 begin
  SetViewportExtEx(DC,W,H,NIL);
 end;
  Procedure offSetViewPortOrg(DC:hDC;X,Y:integer); {D2}
 var Pt:TPoint;
 begin
  offSetViewPortOrgEx(DC,X,Y,Pt);
 end; 
 {-----------------------------------------------------------------}
procedure cacheFiche(fiche:Tform);
begin fiche.hide;
if LCLIntf.getParent(fiche.handle)<>0 then LCLIntf.setParent(fiche.handle,0);end;
{-----------------------------------------------------------------}
function fenetreParent(fenetre:Hwnd):Hwnd;
var conteneur:Hwnd;
begin conteneur:=LCLIntf.getParent(fenetre);
if conteneur<>0 then begin
  	while (LCLIntf.getParent(conteneur)<>0) do conteneur:=LCLIntf.getParent(conteneur);
    end;
result:=conteneur;
end;
{-----------------------------------------------------------------}
procedure remplaceBis(ancien,nouveau:chaine10;var texte:shortString);
var i:byte;
begin repeat i:=pos(ancien,majuscule(texte));
	if i<>0 then begin delete(texte,i,length(ancien));insert(nouveau,texte,i);end;
until i=0;end;
{-----------------------------------------------------------------}
procedure minusculise(var texte:mot);
var i:byte;
begin for i:=1 to length(texte) do if texte[i] in ['A'..'Z'] then
inc(texte[i],32);end;
{-----------------------------------------------------------------}
initialization
messageBoxAppele:=false;randomize;infosSuspendues:=false;end.
