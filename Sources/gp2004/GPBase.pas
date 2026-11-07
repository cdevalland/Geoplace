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
}
{version du 19-01-2003}
unit GPBase;
interface
Uses Windows,SysUtils,Messages,Forms,Controls,StdCtrls,GcConst,GPconst,
	BaseProc,Basetype,FenExpr,GPatome,GPType,GPNumero,GPDesFig,GPClose,GPstyle,GPsouris,
	GPCharge,GPPoste,GPExeTex,GPTexFig,GPExeCom,GPMenu,DesText,Arbana,
	DesExp,GPdialog,GPctExpr,Graphics,GPEdit,GPFenFig,GPPreDes,
  GPraPour,GPExecLig,GPFenCom,GPFenRap,GPvalFon,GPAnobj;

	type PtrDouble = ^double;

  {dans les deux fonctions suivantes, on commence par exécuter le texte du fichier NomDuFichier (s'il est non vide)
puis celui du Pchar TexteDeLaFigure (s'il est non vide)}
{1° cas on crée une fenêtre et sa figure:}
Function GPCreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,Initialisation:PChar):smallint;stdcall;
{2° cas pour changer la figure d'une fenêtre déja créee par la fonction précédente:}
procedure GPCreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,Initialisation:PChar);stdcall;
Procedure GPDetruitFigure(NumeroFig:smallint);stdcall;
procedure GPSize(NumeroFig:smallint;FenetreControle:hwnd);stdcall;
Procedure GPRedessineBrutal(NumeroFig:smallint);stdcall;
procedure GPExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);stdcall;
function GPValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;stdcall;
procedure GPCopierDessin(NumeroFig:smallint);stdcall;
procedure GPCopierDessinAjuste(NumeroFig,LargeurImage:smallint);stdcall;
function GPTexteFigure(NumeroFig:smallint):LongInt;stdcall;
procedure EcritExpr(DC:HDC;P:Pchar;x,y:word);stdcall;
function ParamEncombr(Expr:Pchar):LongInt;stdcall;
function GPAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;stdcall;
Procedure GPChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);stdcall;
function GPNomLibreActif(NumeroFig:smallint):LongInt;stdcall;
function GPDernierLibreBouge(NumeroFig:smallint):LongInt;stdcall;
function GPObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;stdcall;
procedure GPRepeintFigure(numFig:smallint;DCfourni:hDC);stdcall;
procedure GPMouseDown(numFig,button,Shift:smallint;X,Y:single);stdcall;
Procedure GPDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);stdcall;
Procedure CurseurGP(NomCurseur:Pchar);stdcall;
function GPphraseDeNumero(numero:word):string; export;
function GPHandleSurPhraseDeNumero(NumeroPhrase:word):LongInt;stdcall;
function GPHandleSurligneCreation(NumeroFigure:SmallInt;NomObjet:Pchar):LongInt;stdcall;
function GPfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;stdcall;
function EnregistreTexteEtRenvoieLongueur(htxt:longint;NomFichierTemp:Pchar):longint;stdcall;
{function GPenvoieUnCaractere:longint;stdcall;
procedure GPdetruitHandleTexte(htxt:longint);stdcall;}
{------------------------------------------------------------------}
implementation
var CurseurGeoplan,CurseurEcritMath,CurseurEcritMath0:hCursor;
{var pcharPourControle:Pchar;}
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
begin po:=1;longueur:=0;poEspace:=0;profPar:=0;longueurAvantEspace:=0;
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
Procedure GPChangeCouleurFondFigure(NumeroFig:smallint;Couleur:LongInt);stdcall;
 begin
   if NumeroFig>NumerofigMax then EXIT;
   Couleur:=GetNearestColor(TabGPFenFig[NumeroFig].Canvas.Handle,Couleur);
   TabGPFenFig[NumeroFig].Color:=Couleur;
	 TableDesFigures[NumeroFig]^.CouleurFond:=Couleur;
   CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);prepareDessin(TableDesFigures[NumeroFig]);
   metAjourFenetre(TableDesFigures[NumeroFig]);
end;
{-----------------------------------------------------------------}
procedure GPSize(NumeroFig:smallint;FenetreControle:hwnd);stdcall;
{fenêtre de la fig dans cette DLL: TabGEFenFig[NumeroFig]}
begin if (numeroFig=0)or(tableDesFigures[numeroFig]=nil) then exit;
if (TabGPFenFig[NumeroFig]=nil)or not TabGPFenFig[NumeroFig].visible then
 with TabGPFenFig[NumeroFig] do begin GetWindowRect(FenetreParentAussi,RParentUtilise);
 appliqueNouveauCadre(tableDesFigures[numeroFig]);
 end else begin cacheFenetreDelphi(numeroFig);GPmontreFenetreDelphi(numeroFig);
 end;
end;
{-----------------------------------------------------------------}
{******       CREATIONS   **********}
{-----------------------------------------------------------------}
Procedure Initialiser(NumeroFig:integer);
var i:word;imageDeFond:Tpicture;
begin With TabGPFenFig[NumeroFig], tableDesFigures[numeroFig]^ do begin
nomFigure:='';{Recherche du nom éventuel après Nom=}
i:=Pos('Nom=',InitialisationString);
if i>0 then begin
	i:=i+4;
  While (not(InitialisationString[i]in[';',',','/'])) and (i<length(InitialisationString)) do
		 begin NomFigure:=NomFigure+InitialisationString[i];inc(i);end;
  if InitialisationString[i]<>';'then NomFigure:=NomFigure+InitialisationString[i];
  end else NomFigure:='Figure-Géoplan n°'+Chaine(NumeroFig);
  NomFigure:=NomFigure+' : ';{Ex: si Initialisation contient «Nom=Courbe 1», alors l'éditeur aura pour
  caption «Courbe 1 : éditeur de texte». si Initialisation ne contient pas «Nom=» alors l'éditeur aura pour
  caption, si NumeroFigure=3, «Figure-Géoplan n°3 : éditeur de texte» }

NomFichierImage:='';{Recherche du nom éventuel après Image=}
i:=Pos('Image=',InitialisationString);
if i>0 then
 begin
	i:=i+6;
	While (not(InitialisationString[i]=';')) and (i<length(InitialisationString)) do
		begin NomFichierImage:=NomFichierImage+InitialisationString[i];inc(i);end;
  if InitialisationString[i]<>';'then NomFichierImage:=NomFichierImage+InitialisationString[i];
 end
else
 begin
  i:=Pos('BitMap=',InitialisationString);{Recherche du nom éventuel après BitMap=; périmé mais pour compatibilité}
    if i>0 then
     begin
      i:=i+7;
      While (not(InitialisationString[i]=';')) and (i<length(InitialisationString)) do
        begin NomFichierImage:=NomFichierImage+InitialisationString[i];inc(i);end;
      if InitialisationString[i]<>';'then NomFichierImage:=NomFichierImage+InitialisationString[i];
     end;
  end;
{NomFichierImage:='E:\Poub\Nautile.jpg';{provisoire}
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
Procedure GPCreeFig(NumeroFig:smallint;NomDuFichier,TexteDeLaFigure,Initialisation:PChar);stdcall;
{création de la figure dans la fenêtre externe}
var NomStr:string; RParent:TRect;
begin with TabGPFenFig[NumeroFig] do begin  creationFigureActiveXEnCours:=true;
if tableDesFigures[numeroFig]<>nil then GPDetruitFigureMeme(NumeroFig);
if NomDuFichier<>NIL then begin NomStr:=StrPas(NomDuFichier);end else nomStr:='';
   if visible then CreeFigureGP(handle,NomStr,NumeroFig)
   else CreeFigureGP(fenetreParentAussi,NomStr,NumeroFig);
   TableDesFigures[numeroFig]^.FenetreControle:=FenetreParentAussi;
   TableDesFigures[numeroFig]^.FenetreInterne:=handle;
   if not visible then TableDesFigures[numeroFig]^.fenetreControlePasseeParPaint:=false;
	 InitialisationString:=StrPas(Initialisation);
	 TableDesFigures[NumeroFig]^.CouleurFond:=Color;
	 if TexteDeLaFigure=NIL then TexteDeLaFigure:='';if Initialisation=NIL then Initialisation:='';{pb avec VB: entre Null, Nil, empty et autres vides}
	 if texteDeLaFigure<>'' then GPappliqueLangue(GPlangueTexteFigure(texteDeLaFigure));
   if TexteDeLaFigure<>'' then  GPExecuterTexte(NumeroFig,TexteDeLaFigure)
	 Else if NomDuFichier='' then TableDesFigures[NumeroFig]^.OC[4].GD.recoitStyle(Sty_Dessine);
	 Initialiser(NumeroFig);
	 GetWindowRect(FenetreParentAussi,RParent);
	 CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);
   prepareDessin(TableDesFigures[NumeroFig]);
   with TableDesFigures[NumeroFig]^do
   if fenetrePageHTML=0 then fenetrePageHTML:=fenetreParent(fenetreControle);
	end;
creationFigureActiveXEnCours:=false;end;
{-----------------------------------------------------------------}
Function GPCreeFigEtRenvoieNumero(FenetreHote:Hwnd;NomDuFichier,TexteDeLaFigure,Initialisation:PChar):smallint;stdcall;
var NumeroFig:integer;NomStr:string;conteneur:Hwnd;
begin NumeroFig:=0;creationFigureActiveXEnCours:=true;
repeat inc(NumeroFig) until (NumeroFig>NumeroFigMax) or (TableDesFigures[NumeroFig]=NIL);
if NumeroFig>NumeroFigMax   then  begin Result:=0;EXIT;end;
TabGPFenFig[NumeroFig]:=TGPFen.Create(Application);
Result:=NumeroFig;
with TabGPFenFig[NumeroFig] do begin FenetreParentAussi:=fenetreHote;
  NePasReagirAdeactivate:=true;
	Numero:=NumeroFig;
  if NomDuFichier<>NIL then begin NomStr:=StrPas(NomDuFichier);end else nomStr:='';
  if visible then CreeFigureGP(handle,NomStr,NumeroFig)
  else CreeFigureGP(fenetreParentAussi,NomStr,NumeroFig);
  TableDesFigures[numeroFig]^.FenetreControle:=FenetreParentAussi;
  TableDesFigures[numeroFig]^.FenetreInterne:=handle;
  if not visible then TableDesFigures[numeroFig]^.fenetreControlePasseeParPaint:=false;
	InitialisationString:=StrPas(Initialisation);
	TableDesFigures[NumeroFig]^.CouleurFond:=Color;
  TableDesFigures[NumeroFig]^.fenetrePageHTML:=0;
	if TexteDeLaFigure=NIL then TexteDeLaFigure:='';if Initialisation=NIL then Initialisation:='';{pb avec VB: entre Null, Nil, empty et autres vides}
  if texteDeLaFigure<>'' then GPappliqueLangue(GPlangueTexteFigure(texteDeLaFigure));
  if TexteDeLaFigure<>'' then  GPExecuterTexte(NumeroFig,TexteDeLaFigure)
	Else if NomDuFichier='' then TableDesFigures[NumeroFig]^.OC[4].GD.recoitStyle(Sty_Dessine);
  Initialiser(NumeroFig);
	CalculeAvecNouveauCadre(TableDesFigures[NumeroFig]);
  prepareDessin(TableDesFigures[NumeroFig]);
  setTimer(handle,timer_wmSize,400,nil);
  end;
creationFigureActiveXEnCours:=false;end;
{-----------------------------------------------------------------}
Procedure GPDetruitFigure(NumeroFig:smallint);stdcall;
begin
{infoNubox(NumeroFig,'Entrée GPDetruitFigure');}
if numeroFig=0 then exit;
if TabGPFenFig[NumeroFig]=NIL then begin infoNubox(NumeroFig,'Erreur: figure déjà détruite');EXIT;end;
if TabGPFenFig[numeroFig]<>nil then killTimer(TabGPFenFig[numeroFig].handle,timer_wmSize);
GPDetruitFigureMeme(NumeroFig);
TabGPFenFig[NumeroFig].free;
TabGPFenFig[NumeroFig]:=NIL;
{infoNubox(NumeroFig,'OK: figure détruite');}
end;
{-----------------------------------------------------------------}
Procedure GPRedessineBrutal(NumeroFig:smallint);stdcall;
var numFig:integer;
begin numFig:=numeroFig;
if existefigureDeNumero(NumFig) then
RedessineBrutal(TableDesFigures[NumFig]);end;
{-----------------------------------------------------------------}
function GPValeurScalaireDouble(NumeroFig:smallint;Scal:Pchar):Double;stdcall;
var x:double;numObjet:word;
begin with TableDesFigures[NumeroFig]^do begin
numObjet:=numOCselonGenre(StrPas(Scal),Ge_Scalaire);
if numObjet=0 then begin result:=2.430733063294;exit;end;
if not OC[numObjet].HS then x:=CR1(numObjet)
		else x:=1.430175116073;
	 end;
	 GPValeurScalaireDouble:=x
end;
{-----------------------------------------------------------------}
procedure GPExecuteCommande(NumeroFig:smallint;NomCommande:Pchar);stdcall;
var nom:chaine10;
begin nom:=StrPas(NomCommande);
executeCommande(TableDesFigures[NumeroFig]
	 ,TableDesFigures[NumeroFig]^.numOCselonGenre(nom,ge_commande));
end;
{-----------------------------------------------------------------}
procedure GPCopierDessin(NumeroFig:smallint);stdcall;
begin CopieFigure(TableDesFigures[NumeroFig],typCopie_BitmapCouleurNonAjustee);end;
{-----------------------------------------------------------------}
procedure GPCopierDessinAjuste(NumeroFig,LargeurImage:smallint);stdcall;
begin with TableDesFigures[NumeroFig]^ do begin copieImpressionMMdefaut:=LargeurImage;
copieImpressionLargeurImageDefaut:=true;
CopieFigure(TableDesFigures[NumeroFig],typCopie_BitmapCouleurAjustee); end;end;
{-----------------------------------------------------------------}
function GPTexteFigure(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le texte de la figure}
var htxt:LongInt;
begin htxt:=GlobalAlloc(GMEM_FIXED,TailleMaxTexteFigure);
if htxt<>0 then remplitTexteFigure(TableDesFigures[NumeroFig],GlobalLock(htxt));
globalUnlock(htxt);{l'utilisateur doit libérer hval par un globalfree}
result:=htxt;end;
{-----------------------------------------------------------------}
procedure EcritExpr(DC:HDC;P:Pchar;x,y:word);stdcall;
begin GEExpFormTailleTypCol(DC,StrPas(P),x/larg,y/haut,tailleNormale,normal,noirFR);end;
{-----------------------------------------------------------------}
function ParamEncombr(Expr:Pchar):LongInt;stdcall;
{renvoie un handle sur un Pchar décrivant audessus,audessous,longueur,OkSyntax}
var audessus,audessous,longueur:integer; OkSyntax:boolean; hval:LongInt;
begin EncombrementExpG(StrPas(Expr),audessus,audessous,longueur,OkSyntax);
 hval:=GlobalAlloc(GMEM_FIXED,22);
 {6 pour audessus, 6 pour audessous, 6 pour longueur,1 pou OkSyntax + 3 point-virgules}
 strPcopy(GlobalLock(hval),chaine(audessus)+';'+chaine(audessous)+';'+chaine(longueur)+';'+chaine(ord(OkSyntax)));
 globalUnlock(hval);ParamEncombr:=hval;
{l'utilisateur doit libérer hval par un globalfree}
end;
{-----------------------------------------------------------------}
function GPAffecteScalaire(NumeroFig:smallint;NomScalaire:Pchar;Valeur:Double):word;stdcall;
var numObjet:word;
begin with TableDesFigures[NumeroFig]^do begin  result:=0;
numObjet:=numOCselonGenre(StrPas(NomScalaire),Ge_Scalaire);
If OC[NumObjet].Code=cm_VariableReelleLibre then begin
	CR[OC[NumObjet].nuCR]:=Valeur;
	reconstruitEtRedessineAvecDescendants(TableDesFigures[NumeroFig],[NumObjet]);
	figureModifiee:=true;
	end;
end;end;
{-----------------------------------------------------------------}
function GPNomLibreActif(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le nom du libre actif}
var htxt:LongInt;
 begin with TableDesFigures[NumeroFig]^ do begin
if NLibreActif>0 then
 begin
  htxt:=GlobalAlloc(GMEM_FIXED,10);
  StrPCopy(GlobalLock(htxt),NomOc(NLibreActif));globalUnlock(htxt);
 end
else htxt:=0;
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
function GPDernierLibreBouge(NumeroFig:smallint):LongInt;stdcall;
{renvoie un handle sur le nom du dernier libre bougé}
var htxt:LongInt;
begin with TableDesFigures[NumeroFig]^ do begin
htxt:=GlobalAlloc(GMEM_FIXED,10);
StrPCopy(GlobalLock(htxt),NomOc(DernierLibreBouge));globalUnlock(htxt);
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
function GPObjetValide(NumeroFig:smallint;NomObjet:Pchar):byte;stdcall;
{renvoie 1 si l'objet de nom NomObjet est valide et 0 sinon}
var numObjet:word;
begin with TableDesFigures[NumeroFig]^ do
result:=Ord(not OC[numOCselonNomAvecVec(StrPas(NomObjet))].HS);end;
{-----------------------------------------------------------------}
procedure GPRepeintFigure(numFig:smallint;DCfourni:hDC);stdcall;
begin if (numFig<>0)and(TableDesFigures[numFig]<>nil) then with TableDesFigures[numFig]^ do begin
  if fenetrePageHTML=0 then fenetrePageHTML:=fenetreParent(fenetreControle);
	TableDesFigures[numFig]^.fenetreControlePasseeParPaint:=true;
	repeintFigureGPparNumero(numFig,DCfourni);
  end;end;
{-----------------------------------------------------------------}
procedure GPMouseDown(numFig,button,Shift:smallint;X,Y:single);stdcall;
var Rparent:Trect;messageEnCours:Tmessage;numObj:byte;
begin with TabGPFenFig[numFig],messageEnCours do begin
with GPtableDesVariablesPartagees^ do if fenetreAnnexeOuverte
  and (handleFenetreFigure=TabGPFenFig[numFig].handle)
  and(codeFenetreAnnexe in [cf_gpdialog,cf_gpStyle]) then begin
  case button of 1:msg:=WM_LBUTTONDOWN;   2:msg:=WM_RBUTTONDOWN;  end;
  LParamLo:=round(X);LParamHi:=round(Y);
	TraiteMessageGPParNumero(NumFig,messageEnCours);
  	montreFenetreAnnexe(TableDesFigures[numFig].fenetreCourrier);
	exit;end;
GPmontreFenetreDelphi(numfig);{assure éventuellement l'affichage de la fenetreAnnexe}
with tableDesVariablesPartagees^ do if fenetreAnnexeOuverte
  	and (handleFenetreFigure=TabGPFenFig[numFig].handle) then Exit;
case Shift of
   1:GPafficheMenu(numFig);{double-Click: voir GP0}
   3:GPInputBoxExecuteLigne(numFig);{Shift et CTRL}
   //5:SendMessage(TabGPFenFig[numFig].FenetreParentAussi,WM_KEYUP,2*BasePourKeyUp,0);{SHIFT et CTRL}
  end;
end;end;
{-----------------------------------------------------------------}
Procedure GPDessineFigureEnTexte(DC:hDC;Largeur,hauteur:Longint;texte:Pchar);stdcall;
 begin {provisoire: il pourrait y avoir une image de fond}
dessineFigureEnTexte(DC,0,0,largeur,hauteur,texte);
 end;
{-----------------------------------------------------------------}
Procedure CurseurGP(NomCurseur:Pchar);stdcall;
var P:Pchar;
 begin
  if FenetreStyleOuverte or fenetreDialogueOuverte or fenetreValFonOuverte then EXIT;{garder la flèche pour cliquer}
  {cf Windows pour les curseurs}
  if NomCurseur='CurseurGeoplan' then begin SetCursor(CurseurGeoplan);exit;end;{curseur pour la figure non active}
  if NomCurseur='ECRITMATH' then begin SetCursor(CurseurEcritMath);exit;end;{curseur pour la figure non active}
  if NomCurseur='ECRITMATH0' then begin SetCursor(CurseurEcritMath0);exit;end;{curseur pour la figure non active}
 if NomCurseur='WAIT' then SetCursor(LoadCursor(0,IDC_WAIT));
  if NomCurseur='ARROW' then SetCursor(LoadCursor(0,IDC_ARROW));
  if NomCurseur='APPSTARTING' then SetCursor(LoadCursor(0,IDC_APPSTARTING));
  if NomCurseur='NO' then SetCursor(LoadCursor(0,IDC_NO));
 end;
{-----------------------------------------------------------------} 
function GPphraseDeNumero(numero:word):string;
begin result:=phraseDeNumero(numero);end;
{-----------------------------------------------------------------}
function GPHandleSurPhraseDeNumero(NumeroPhrase:word):LongInt;stdcall;
 var PPhrase:array[0..256]of char;htxt:LongInt;
begin
StrPCopy(PPhrase,phraseDeNumero(NumeroPhrase));
htxt:=GlobalAlloc(GMEM_FIXED,StrLen(PPhrase)+1);{+1 car StrLen ne compte pas le 0 terminal}
StrPCopy(GlobalLock(htxt),PPhrase);globalUnlock(htxt);
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;
{-----------------------------------------------------------------}
function GPHandleSurligneCreation(NumeroFigure:SmallInt;NomObjet:Pchar):LongInt;stdcall;
{renvoie un handle sur la ligne de création de l'objet de nom}
var htxt:LongInt;numeroObjet:byte;PLigneObjet:array[0..256]of char;
begin
with TableDesFigures[NumeroFigure]^ do begin
numeroObjet:=numOCselonNomAvecVec(StrPas(NomObjet));
StrPCopy(PLigneObjet,ligneCreation(TableDesFigures[NumeroFigure],numeroObjet));
htxt:=GlobalAlloc(GMEM_FIXED,StrLen(PLigneObjet)+1);{+1 car StrLen ne compte pas le 0 terminal}
StrPCopy(GlobalLock(htxt),PLigneObjet);globalUnlock(htxt);
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
function GPfournitHandleSurTexte(numeroFigure:smallInt;texte:Pchar):Longint;stdcall;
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
globalUnlock(htxt);
result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;end;
{-----------------------------------------------------------------}
{-----------------------------------------------------------------}
function EnregistreTexteEtRenvoieLongueur(htxt:longint;NomFichierTemp:Pchar):longint;stdcall;
{Enregistre le texte donné par le handle htxt et renvoie sa longueur}
var lr:integer;PcharLocal:Pchar;
 begin
  PcharLocal:=GlobalLock(htxt);lr:=strlen(PcharLocal);
  GPenregistreTexte(PcharLocal,StrPas(nomFichierTemp));
  globalUnLock(htxt);globalFree(htxt);
  result:=lr;
 end;
(*
{-----------------------------------------------------------------}
function GPenvoieUnCaractere:longInt;stdcall;
begin result:=byte(PcharPourControle^);inc(PcharPourControle);end;
{-----------------------------------------------------------------}
procedure GPdetruitHandleTexte(htxt:longint);stdcall;
begin globalUnLock(htxt);globalFree(htxt);end;
*)
{-----------------------------------------------------------------}
initialization
   CurseurGeoplan:=LoadCursor(HInstance,'GP');
   CurseurEcritMath:=LoadCursor(HInstance,'ECRITMATH');
   CurseurEcritMath0:=LoadCursor(HInstance,'ECRITMATH0');
   {PcharPourControle:=nil;}
end.

