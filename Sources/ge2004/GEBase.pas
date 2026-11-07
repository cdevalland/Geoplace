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
{version du 11-10-2002}
unit GEBase;
interface
Uses Windows,SysUtils,Messages,Forms,Controls,StdCtrls,
	GCconst,GEConst,BaseProc,Basetype,GEatome,GEType,GENumero,GEDesFig,GEClose,
	GEstyle,GEsouris,GECharge,GEPoste,GEExeTex,GETexFig,GEExeCom,GEMenu,GPGEImpor,
	GEdialog,GEctExpr,Graphics,GEEdit,GEFenFig,GEPreDes,
  GEraPour,GEExecLig,GEFenCom,GEFenRap,GEvalFon;

	type PtrDouble = ^double;
  const NomrotVerticale='rotVerticale';NomrotHorizontale='rotHorizontale';NomrotFrontale='rotFrontale';

  {dans les deux fonctions suivantes, on commence par exécuter le texte du fichier NomDuFichier (s'il est non vide)
puis celui du Pchar TexteDeLaFigure (s'il est non vide)}
{1° cas on crée une fenêtre et sa figure:}
Function GECreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,Initialisation:PChar):smallint;stdcall;
{2° cas pour changer la figure d'une fenêtre déja créee par la fonction précédente:}
procedure GECreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,Initialisation:PChar);stdcall;
Procedure GEDetruitFigure(NumeroFig:smallint);stdcall;
procedure GESize(NumeroFig:smallint;FenetreControle:hwnd);stdcall;
Procedure GERedessineBrutal(NumeroFig:smallint);stdcall;
procedure GEExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);stdcall;
function GEValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;stdcall;
procedure GECopierDessin(NumeroFig:smallint);stdcall;
procedure GECopierDessinAjuste(NumeroFig,LargeurImage:smallint);stdcall;
function GETexteFigure(NumeroFig:smallint):LongInt;stdcall;
function GEAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;stdcall;
Procedure GEChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);stdcall;
function GENomLibreActif(NumeroFig:smallint):LongInt;stdcall;
function GEDernierLibreBouge(NumeroFig:smallint):LongInt;stdcall;
function GEObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;stdcall;
procedure GERepeintFigure(numFig:smallint;DCfourni:hDC);stdcall;
procedure GEKeyDown(numFig,KeyCode:smallint);stdcall;
procedure GEKeyPress(numFig,KeyAscii:smallint);stdcall;
procedure GEMouseDown(numFig,button,Shift:smallint;X,Y:single);stdcall;
procedure GEMouseUp(numFig,button,Shift:smallint;X,Y:single);stdcall;
procedure GEMouseMove(numFig,button,Shift:smallint;X,Y:single);stdcall;
Procedure GEDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);stdcall;
Procedure CurseurGE;stdcall;
function GEPhraseDeNumero(numero:word):string; export;
function GEfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;stdcall;
{------------------------------------------------------------------}
implementation
var CurseurPourMouseMove:hCursor;
{-----------------------------------------------------------------------------}
function chainearrondiepp(x:real;nbdecimales:byte):string;
var eps:real;
    i:byte;
begin
 eps:=1;
 for i:=1 to (nbdecimales+1) do eps:=eps/10;
 if abs(x-valeur(chainearrondie(x,nbdecimales)))>eps then chainearrondiepp:=chainearrondie(x,nbdecimales)+'..'
 else chainearrondiepp:=chainearrondie(x,nbdecimales);
end;
{-----------------------------------------------------------------}
procedure decoupeChaineDessinable(var phrase:string;largeur:byte);
var po,poEspace,longueur,longueurAvantEspace:byte;
		profPar:integer;c:char;
begin po:=1;longueur:=0;poEspace:=0;profPar:=0;
while po<length(phrase) do begin c:=phrase[po];case c of
	';':begin repeat inc(po) until (phrase[po]='\')or(po=length(phrase));
		inc(po);end;
	'\':inc(po);
	' ':begin if profPar=0 then begin
			poEspace:=po;longueurAvantEspace:=longueur;end;
		inc(po);inc(longueur);end;
	else begin inc(po);inc(longueur);
		if c='(' then inc(profPar) else if c=')' then dec(profPar);
		if (longueur>largeur)and(poEspace>0) then begin{on coupe}
			insert(#13+' ',phrase,poEspace);inc(po,2);
			poEspace:=0;dec(longueur,longueurAvantEspace-2);
		end;end;
end{of case};end;end;
{-----------------------------------------------------------------}
Procedure GEChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);stdcall;
 begin
   if NumeroFig>NumerofigMax then EXIT;
   Couleur:=GetNearestColor(TabGEFenFig[NumeroFig].Canvas.Handle,Couleur);
   TabGEFenFig[NumeroFig].Color:=Couleur;
	 TableDesFigures[NumeroFig]^.CouleurFond:=Couleur;
   CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);prepareDessin(TableDesFigures[NumeroFig]);
   miseAjourFenetre(TableDesFigures[NumeroFig]);
end;
{-----------------------------------------------------------------}
procedure GESize(NumeroFig:smallint;FenetreControle:hwnd);stdcall;
{fenêtre de la fig dans cette DLL: TabGEFenFig[NumeroFig]}
begin if (numeroFig=0)or(tableDesFigures[numeroFig]=nil) then exit;
if (TabGEFenFig[NumeroFig]=nil)or not TabGEFenFig[NumeroFig].visible then
 with TabGEFenFig[NumeroFig] do begin GetWindowRect(FenetreParentAussi,RParentUtilise);
 appliqueNouveauCadre(tableDesFigures[numeroFig]);
 end else begin cacheFenetreDelphi(numeroFig);GEmontreFenetreDelphi(numeroFig);
 end;
end;
{-----------------------------------------------------------------}
{******       CREATIONS   **********}
{-----------------------------------------------------------------}
Procedure Initialiser(NumeroFig:integer);
var i:word;imageDeFond:Tpicture;
begin With TabGEFenFig[NumeroFig], tableDesFigures[numeroFig]^ do begin
nomFigure:='';{Recherche du nom éventuel après Nom=}
i:=Pos('Nom=',InitialisationString);
if i>0 then begin
	i:=i+4;
  While (not(InitialisationString[i]in[';',',','/'])) and (i<length(InitialisationString)) do
		 begin NomFigure:=NomFigure+InitialisationString[i];inc(i);end;
  if InitialisationString[i]<>';'then NomFigure:=NomFigure+InitialisationString[i];
  end else NomFigure:='Figure-Géospace n°'+Chaine(NumeroFig);
  NomFigure:=NomFigure+' : ';{Ex: si Initialisation contient «Nom=Courbe 1», alors l'éditeur aura pour
  caption «Courbe 1 : éditeur de texte». si Initialisation ne contient pas «Nom=» alors l'éditeur aura pour
  caption, si NumeroFigure=3, «Figure-Géospace n°3 : éditeur de texte» }
NomFichierImage:='';{Recherche du nom éventuel après BitMap=}
i:=Pos('BitMap=',InitialisationString);
if i>0 then begin
	i:=i+7;
	While (not(InitialisationString[i]=';')) and (i<length(InitialisationString)) do
		begin NomFichierImage:=NomFichierImage+InitialisationString[i];inc(i);end;
  if InitialisationString[i]<>';'then NomFichierImage:=NomFichierImage+InitialisationString[i];
  end;
{NomFichierImage:='C:\Poub\Nautile.jpg';{provisoire}
if NomFichierImage<>'' then begin
	imageDeFond:= TPicture.Create;
  try imageDeFond.LoadFromFile(NomFichierImage)
  	except begin NomFichierImage:='';imageDeFond.free;imageDeFond:=nil;
  		info(PhraseDeNumero(MotEditWndsChargementImpossible)+#13#10+NomFichierImage,PhraseDeNumero(MotEditWndsErreur));end;
  	end;
  if (nomFichierImage<>'') then begin bitmapDeFond:=Tbitmap.create;
  	bitmapDeFond.Height:=imageDeFond.height;bitmapDeFond.Width:=imageDeFond.Width;
    bitmapDeFond.Canvas.draw(0,0,imageDeFond.graphic);end;
  imageDeFond.free;
  end;
setVersionCompriseGP0GE0Defaut;  
end;end;
{-----------------------------------------------------------------}
Procedure GECreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,Initialisation:PChar);stdcall;
{création de la figure dans la fenêtre externe}
var NomStr:string;
begin with TabGEFenFig[NumeroFig] do begin creationFigureActiveXEnCours:=true;
if tableDesFigures[numeroFig]<>nil then GEDetruitFigureMeme(NumeroFig);
if NomDuFichier<>NIL then begin NomStr:=StrPas(NomDuFichier);end else nomStr:='';
   if visible then CreeFigureGE(handle,NomStr,NumeroFig)
   else CreeFigureGE(fenetreParentAussi,NomStr,NumeroFig);
   TableDesFigures[numeroFig]^.FenetreControle:=FenetreParentAussi;
   TableDesFigures[numeroFig]^.FenetreInterne:=handle;
	 InitialisationString:=StrPas(Initialisation);
	 TableDesFigures[NumeroFig]^.CouleurFond:=Color;
	 if TexteDeLaFigure=NIL then TexteDeLaFigure:='';if Initialisation=NIL then Initialisation:='';{pb avec VB: entre Null, Nil, empty et autres vides}
	 if TexteDeLaFigure<>'' then GEappliqueLangue(GElangueTexteFigure(TexteDeLaFigure));
	 if TexteDeLaFigure<>'' then  GEExecuterTexte(NumeroFig,TexteDeLaFigure)
	 Else if NomDuFichier='' then TableDesFigures[NumeroFig]^.OC[numRxyz].GD.recoitStyle(Sty_Dessine);
	 Initialiser(NumeroFig);
	 CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);
	 prepareDessin(TableDesFigures[NumeroFig]);
   with TableDesFigures[NumeroFig]^ do
   if fenetrePageHTML=0 then fenetrePageHTML:=fenetreParent(fenetreControle);
creationFigureActiveXEnCours:=false;end;end;
{-----------------------------------------------------------------}
Function GECreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,Initialisation:PChar):smallint;stdcall;
{Cherche le premier n°-de-figure libre, crée la fenêtre interne puis la figure dans la fenetre
	externe et renvoie le n°}
var NumeroFig:integer;NomStr:string;conteneur:Hwnd;
begin  NumeroFig:=0;creationFigureActiveXEnCours:=true;
repeat inc(NumeroFig) until (NumeroFig>NumeroFigMax) or (TabGEFenFig[NumeroFig]=NIL);
if NumeroFig>NumeroFigMax   then  begin Result:=0;EXIT;end;
TabGEFenFig[NumeroFig]:=TGEFen.Create(Application);{création de la fenêtre pour la fig}
Result:=NumeroFig;
with TabGEFenFig[NumeroFig] do begin FenetreParentAussi:=fenetreHote;
   NePasReagirAdeactivate:=true;
	Numero:=NumeroFig;{stocker le numéro de la fig dans l'objet}
  if NomDuFichier<>NIL then begin NomStr:=StrPas(NomDuFichier);end else nomStr:='';
   if visible then CreeFigureGE(handle,NomStr,NumeroFig)
   else CreeFigureGE(fenetreParentAussi,NomStr,NumeroFig);
   TableDesFigures[numeroFig]^.FenetreControle:=FenetreParentAussi;
   TableDesFigures[numeroFig]^.FenetreInterne:=handle;
   TableDesFigures[NumeroFig]^.fenetrePageHTML:=0;
	 InitialisationString:=StrPas(Initialisation);
	 TableDesFigures[NumeroFig]^.CouleurFond:=Color;
	 if TexteDeLaFigure=NIL then TexteDeLaFigure:='';if Initialisation=NIL then Initialisation:='';{pb avec VB: entre Null, Nil, empty et autres vides}
   if texteDeLaFigure<>'' then GEappliqueLangue(GElangueTexteFigure(texteDeLaFigure));
	 if TexteDeLaFigure<>'' then  GEExecuterTexte(NumeroFig,TexteDeLaFigure)
	 Else if NomDuFichier='' then TableDesFigures[NumeroFig]^.OC[numRxyz].GD.recoitStyle(Sty_Dessine);
	 Initialiser(NumeroFig);
	 CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);
   prepareDessin(TableDesFigures[NumeroFig]);
  setTimer(handle,timer_wmSize,400,nil);
  end;
creationFigureActiveXEnCours:=false;end;
{-----------------------------------------------------------------}
Procedure GEDetruitFigure(NumeroFig:smallint);stdcall;
begin
if numeroFig=0 then exit;
if TabGEFenFig[NumeroFig]=NIL then begin infoNubox(NumeroFig,'Erreur: figure déjà détruite');EXIT;end;
if TabGEFenFig[numeroFig]<>nil then killTimer(TabGEFenFig[numeroFig].handle,timer_wmSize);
GEDetruitFigureMeme(NumeroFig);
if TabGEFenFig[numeroFig]<>nil then TabGEFenFig[NumeroFig].Release;
TabGEFenFig[NumeroFig]:=NIL;
end;
{-----------------------------------------------------------------}
Procedure GERedessineBrutal(NumeroFig:smallint);stdcall;
var numFig:integer;
begin numFig:=numeroFig;
if existefigureDeNumero(NumFig) then
RedessineBrutal(TableDesFigures[NumFig]);end;
{-----------------------------------------------------------------}
function GEValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;stdcall;
var x:double;numObjet:word;
begin
	with TableDesFigures[NumeroFig]^do
	 begin
    if Scal=NomrotVerticale then x:= rotVerticale
    else if Scal=NomrotHorizontale then x:=rotHorizontale
         else if Scal=NomrotFrontale then x:=rotFrontale
              else begin
		          numObjet:=numOCselonGenre(StrPas(Scal),Ge_Scalaire);
		          if not OC[numObjet].HS then x:=CR1(numObjet)
		          else x:=1.430175116073;end;
	 end;
	 GEValeurScalaireDouble:=x
end;
{-----------------------------------------------------------------}
procedure GEExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);stdcall;
var nom:chaine10;
begin nom:=StrPas(NomCommande);
executeCommande(TableDesFigures[NumeroFig]
	 ,TableDesFigures[NumeroFig]^.numOCselonGenre(nom,ge_commande));
end;
{-----------------------------------------------------------------}
procedure GECopierDessin(NumeroFig:smallint);stdcall;
begin CopieFigure(TableDesFigures[NumeroFig],typCopie_BitmapCouleurNonAjustee); end;
{-----------------------------------------------------------------}
procedure GECopierDessinAjuste(NumeroFig,LargeurImage:smallint);stdcall;
begin with TableDesFigures[NumeroFig]^ do begin copieImpressionMMdefaut:=LargeurImage;
copieImpressionLargeurImageDefaut:=true;
CopieFigure(TableDesFigures[NumeroFig],typCopie_BitmapCouleurAjustee); end;end;
{-----------------------------------------------------------------}
function GETexteFigure(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le texte de la figure}
var htxt:LongInt;
begin htxt:=GlobalAlloc(GMEM_FIXED,TailleMaxTexteFigure);
if htxt<>0 then remplitTexteFigure(TableDesFigures[NumeroFig],GlobalLock(htxt));
{l'utilisateur doit libérer hval par un globalfree}
GlobalUnLock(htxt);result:=htxt;end;
{-----------------------------------------------------------------}
function GEAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;stdcall;
var numObjet:word;
begin with TableDesFigures[NumeroFig]^do begin
numObjet:=numOCselonGenre(StrPas(NomScalaire),Ge_Scalaire);
If OC[NumObjet].Code=cm_VariableReelleLibre then begin
	CR[OC[NumObjet].nuCR]:=Valeur;
	reconstruitEtRedessineAvecDescendants(TableDesFigures[NumeroFig],[NumObjet]);
	figureModifiee:=true;
	end;
end;end;
{-----------------------------------------------------------------}
function GENomLibreActif(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le nom du libre actif}
var htxt:LongInt;
 begin with TableDesFigures[NumeroFig]^ do begin
if NLibreActif>0 then
 begin
  htxt:=GlobalAlloc(GMEM_FIXED,10);
  StrPCopy(GlobalLock(htxt),NomOc(NLibreActif));GlobalUnLock(htxt);
 end
else htxt:=0;
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
function GEDernierLibreBouge(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le nom du dernier libre bougé}
var htxt:LongInt;
begin with TableDesFigures[NumeroFig]^ do begin
htxt:=GlobalAlloc(GMEM_FIXED,10);
StrPCopy(GlobalLock(htxt),NomOc(DernierLibreBouge));GlobalUnLock(htxt);
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
function GEObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;stdcall;
{renvoie 1 si l'objet de nom NomObjet est valide et 0 sinon}
var numObjet:word;
begin with TableDesFigures[NumeroFig]^ do
result:=Ord(not OC[numOCselonNomAvecVec(StrPas(NomObjet))].HS);end;
{-----------------------------------------------------------------}
procedure GERepeintFigure(numFig:smallint;DCfourni:hDC);stdcall;
begin if (numFig<>0)and(TableDesFigures[numFig]<>nil) then with tableDesFigures[numFig]^ do begin
  if fenetrePageHTML=0 then fenetrePageHTML:=fenetreParent(fenetreControle);
	repeintFigureGEparNumero(numFig,DCfourni);
  end;end;
{-----------------------------------------------------------------}
procedure GEMouseDown(numFig,button,Shift:smallint;X,Y:single);stdcall;
var Rparent:Trect;messageEnCours:Tmessage;numObj:byte;
begin with TabGEFenFig[numFig],messageEnCours do begin
with GPtableDesVariablesPartagees^ do if fenetreAnnexeOuverte
  and (handleFenetreFigure=TabGEFenFig[numFig].handle)
  and(codeFenetreAnnexe in [cf_gedialog,cf_geStyle]) then begin
  case button of 1:msg:=WM_LBUTTONDOWN;   2:msg:=WM_RBUTTONDOWN;  end;
  LParamLo:=round(X);LParamHi:=round(Y);
	TraiteMessageGEParNumero(NumFig,messageEnCours);
  montreFenetreAnnexe(TableDesFigures[numFig].fenetreCourrier);
	exit;end;
GEmontreFenetreDelphi(numfig);{assure éventuellement l'affichage de la fenetreAnnexe}
with GPtableDesVariablesPartagees^ do if fenetreAnnexeOuverte
  	and (handleFenetreFigure=TabGEFenFig[numFig].handle) then Exit;
case Shift of
   1:GEafficheMenu(numFig);{double-Click: voir GP0}
   3:GEInputBoxExecuteLigne(numFig);{Shift et CTRL}
   5:SendMessage(TabGEFenFig[numFig].FenetreParentAussi,WM_KEYUP,2*BasePourKeyUp,0);{SHIFT et CTRL}
  end;
end;end;
{-----------------------------------------------------------------}
procedure GEMouseUp(numFig,button,Shift:smallint;X,Y:single);stdcall;
var messageEnCours:tmessage;
begin with messageEnCours do begin
	case button of 1:msg:=WM_LBUTTONUP;   2:msg:=WM_RBUTTONUP;  end;
  if X<0 then X:=0;if Y<0 then Y:=0;
	LParamLo:=round(X);LParamHi:=round(Y);end;
TraiteMessageGEParNumero(NumFig,messageEnCours);end;
{-----------------------------------------------------------------}
procedure GEMouseMove(numFig,button,Shift:smallint;X,Y:single);stdcall;
var messageEnCours:tmessage;
begin with messageEnCours do begin msg:=WM_MOUSEMOVE;
  if X<0 then X:=0;if Y<0 then Y:=0;
	LParamLo:=round(X);LParamHi:=round(Y);end;
TraiteMessageGEParNumero(NumFig,messageEnCours);end;
{-----------------------------------------------------------------}
procedure GEKeyDown(numFig,KeyCode:smallint);stdcall;
var messageEnCours:tmessage;
begin with messageEnCours do begin msg:=WM_KEYDOWN;WParam:=KeyCode;end;
{info(chaine(keyCode),'reçu');}
TraiteMessageGEParNumero(NumFig,messageEnCours);end;
{-----------------------------------------------------------------}
procedure GEKeyPress(numFig,KeyAscii:smallint);stdcall;
var messageEnCours:tmessage;
begin with messageEnCours do begin msg:=WM_CHAR;WParam:=Ord(KeyAscii);end;
{info(chaine(keyAscii),'keyPress');}
TraiteMessageGEParNumero(NumFig,messageEnCours);end;
{-----------------------------------------------------------------}
Procedure GEDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);stdcall;
 Var R:Trect;
 begin
    GetClientRect(WindowFromDC(DC),R);
    FillRect(DC,R,GetStockObject(WHITE_BRUSH));{provisoire: le fond n'est pas forcément blanc}
    dessineFigureEnTexte(DC,0,0,largeur,hauteur,texte,true);
 end;
{-----------------------------------------------------------------}
Procedure CurseurGE;stdcall;
 begin
  if FenetreStyleOuverte or fenetreDialogueOuverte or fenetreValFonOuverte then EXIT;{garder la flèche pour cliquer}
  SetCursor(CurseurPourMouseMove);{curseur pour la figure non active}
 end;
{-----------------------------------------------------------------}
function GEPhraseDeNumero(numero:word):string;
begin result:=phraseDeNumero(numero);end;
{-----------------------------------------------------------------}
function GEfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;stdcall;
var htxt:LongInt;
begin with TableDesFigures[NumeroFigure]^ do begin result:=0;
{créer une réservation de mémoire et la stocker dans un champ de la figure}
htxt:=GlobalAlloc(GMEM_FIXED,TailleMaxTexteFigure);
if htxt=0 then exit;
PcharPourFournitureDeTexte:=GlobalLock(htxt);
StrCopy(PcharPourFournitureDeTexte,'');
fournitureDeTexteEnCours:=true;
{exécuter la phrase, en cas d'erreur, on rend le blocMemoire et on quitte}
if executeLigneFigure(TableDesFigures[NumeroFigure],strPas(texte),1)<>0 then begin
  globalUnLock(htxt);globalFree(htxt);fournitureDeTexteEnCours:=false;exit;end;
fournitureDeTexteEnCours:=false;
{sinon on renvoie un handle sur le Pchar}
GlobalUnLock(htxt);result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
initialization
CurseurPourMouseMove:=LoadCursor(HInstance,'GE');
end.

