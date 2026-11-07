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
{version delphi du 16-01-2003}
unit GPatome;
interface
uses Windows,messages,SysUtils,Dialogs,Forms,GCconst,GPconst,BaseType,BaseProc,FenExpr,
	GPchainesFrancais,GPChainesAnglais,GPchainesAllemand,GPchainesEspagnol,GPchainesItalien,
  destext,desexp,arbana,graphics,clipbrd;

type
	PphraseEclatee=^TphraseEclatee;
	TphraseEclatee=record NbPartiesVariables,NbPartiesFixes:byte;
		textePartieFixe:shortString;
		numPartieVariable:array[1..9] of byte;
		debutPartieFixe,taillePartieFixe:array[1..10] of byte;
		numeroBlocPrincipal:byte;
    {exemple: #2 milieu de #1 doit donner:
		NbPartiesVariables=2
		NbPartiesFixes=1
		textePartieFixe='\ milieu de \'
		numPartieVariable[1]:=2
		(la 1° partie variable sera la 2° donnée à cause du #2)
		numPartieVariable[2]:=1
		debutPartieFixe[1]:=2
		taillePartieFixe[1]:=11
		numeroBlocPrincipal:=1 (le blocPrincipal est ' milieu de ')}
    pe_numeroPhrase:word;{ce numéro est celui de l'identificateur correspondant à
    la phrase. Il peut différer du numero de la phrase dans la table, ce qui pourra permettre
    de ne plus avoir besoin de numéros contigus pour la reconnaissance des phrases}
    pe_suivant:integer;{il s'agit du suivant dans la table, compte-tenu du classement}
    pe_typeDePhrase:integer;{pour reconnaître différentes catégories de phrases:
    - création - test - autres (pour le moment)}
	end;
	PligneEpluchee=^TligneEpluchee;
	TligneEpluchee=object
		ligneComplete,lignePreparee,donneesRegroupees,
		ligneMajusculisee:shortString;
		donneesEnOrdre,partieFixe:array[1..12] of shortString;
		NbDonnees:byte;
		NumeroPhrase:word;
		codeErreurLigne:word;
		nomObj:string[10];
		ObjHS,ObjRedef:boolean;
		codeDeloption:word;
		niveauControleLigne:byte;
		AredessinerLigne:boolean;
    parenthesageAcontroler:boolean;
    le_phraseDeCreation:boolean;{pour reconnaître les phrases de création des autres}
		function phraseEclateePossible(phraseEclatee:PphraseEclatee):boolean;
		function phrasePossible(numPhrase:word):boolean;
		 {cherche si la phrase de la table de chaine dont le numéro est proposé
		 peut correspondre à la phrase étudiée.
		 Simultanément, on extrait les parties variables et on les distribue dans
		 donneesEnOrdre.
		 cette méthode affecte codeLigneErreur}
		procedure prepareEplucheLigne;
		procedure eplucheLigne;{execute phrasePossible pour la gamme des numéros de
		phrase pouvant être analysées.cette méthode affecte codeLigneErreur}
		procedure regroupeDonnees;{avec ';' dans donneesRegroupees}
    function phraseCompactee:string;{voir ci-dessous}
		end;

const sepMot=',';{pour séparer des mots ou des groupes de mots}
      sepCompact=';\;';{pour séparer les données dans les phrases compactées
      une phrase compactée commence par ce séparateur,
      puis contient son numéro sous forme de chaine,
      puis les données éventuelles séparées par ce séparateur.}

procedure isoleMot(var listeMots:shortString;var motLu:mot;var numero:word);
procedure controleOrdreDesPhrases;
procedure eclatePhrase(phraseEclatee:PphraseEclatee);
{au départ, la phrase est rangée dans textePartieFixe}
procedure desespacise(var ligne:shortString);
procedure GPappliqueLangue(Langue:word);export;{Pour la langue}
procedure installeLangueProvisoire(langue:word);export;
procedure desinstalleLangueProvisoire;export;
Procedure AffectePcharSelonNumero(NumeroPhrase:word;P:Pchar);
function PhraseDeNumero(NumeroPhrase:word):string;
function GPphraseSansEtCommercial(numero:word):string;export;
Procedure InfoNumPhr(numTexte,numTitre:word);
Procedure InfoNumPhrIcon(numTexte,numTitre:word;carac:longInt);
function phraseRemplieSimple(numPhrase:word;donnees:shortString):string;
function phraseRemplie(numPhrase:word;donnees:string;tab:byte):string;
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;export;
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;export;
{la précédente pour GE32 et Geoplace, la suivante pour GP0 et GE0}
function EnregistreTexteSous(texte,extension:pchar):LongInt;stdcall;
{pour les menus}
Procedure Grise(h:hMenu;cm:word);
Procedure DeGrise(h:hMenu;cm:word);
Procedure Coche(h:hMenu;cm:word);
Procedure DeCoche(h:hMenu;cm:word);
Procedure InsereEn(hReceveur,hAInserer:hmenu;pos:byte);
Procedure AjouteFils(var h:hMenu;Cm,CmNouveau,Flag:word);
Procedure AjouteSeparateur(h:hMenu;Cm:word);
procedure AjouteFrere(var h:hMenu;Cm,CmNouveau,Flag:Word);
function hMenuCm(h:hMenu;Cm:word):hMenu;
procedure NettoieMenu(var h:hMenu);
Procedure AppelAideGP32(h:THandle;Commande,NumeroItem:word);export;
function GPlangueTexteFigure(texteFigure:Pchar):integer;
procedure GPGEappliqueLangue(Langue:word);
Procedure GPGEChangeLangue(NomLangue:Pchar);stdcall;
function texteCouleurRVBL(couleur:integer):mot;
{exemple en français: couleur RVB(255,0,0)}
function copieDessinTexte(texte:Pchar):boolean;export;
function NomduFichierAsauver(nomInitial,suffixe,titre:string):string;export;
function NomDuFichierAcharger(Filtre,titre:string):string;export;
Procedure AppelAideEcritMath(h:THandle;NumeroItem:word);

implementation
uses GPmenu,GPfenMer;

type
	PtablePhrasesEclatees=^TtablePhrasesEclatees;
	TtablePhrasesEclatees=record
    tape_premierePhrase:integer;{il s'agit du numéro dans la table de
    la phrase qui doit être recherchée en premier. Ce numéro n'est pas à priori 1.
    Il est utilisé pendant le classement des phrases, puis au moment de la recherche}
    tape_NbPhrases:integer;{il s'agit du nombre de phrases référencées dans la table.
    Il est utilisé à la création de la table et pour le classement}
		phraseEclatee:array[NumPhraseMin..NumMotMin-1] of TphraseEclatee;
		end;
	PBlocDesMots=^TBlocDesMots;
	TblocDesMots=object
		tableDesMots:array[numMotMin..numPhraseMaxTotal] of Tatom;
		function numeroMotNormalise(motNormalise:mot):word;
		end;

var blocDesMots:PblocDesMots;
		tablePhrasesEclatees,
    tablePhrasesEclateesFrancais,
    tablePhrasesEclateesAnglais,
		tablePhrasesEclateesAllemand,
    tablePhrasesEclateesItalien,
		tablePhrasesEclateesEspagnol:PtablePhrasesEclatees;


function PhraseDeNumero(NumeroPhrase:word):string; {Pour la langue}
var P:array[0..256] of char;
begin
 Case tableDesVariablesPartagees.LangueEnCours of
  Anglais:result:=ChaineSelonNumeroAnglais(NumeroPhrase);
  Allemand:result:=ChaineSelonNumeroAllemand(NumeroPhrase);
	Espagnol:result:=ChaineSelonNumeroEspagnol(NumeroPhrase);
  Italien:result:=ChaineSelonNumeroItalien(NumeroPhrase);
	else result:=ChaineSelonNumeroFrancais(NumeroPhrase);

 end;
end;
{-----------------------------------------------------------------}
function GPphraseSansEtCommercial(numero:word):string;
var ch:string;
begin ch:=phraseDeNumero(numero);retireCaracteres(ch,['&']);
result:=ch;end;
{-----------------------------------------------------------------}
function texteCouleurRVBL(couleur:integer):mot;
begin result:=phraseDeNumero(motSuppCouleurRVB)+texteCouleurRVB(couleur)+')';end;
{-----------------------------------------------------------------}
Procedure AffectePcharSelonNumero(NumeroPhrase:word;P:Pchar); {Pour la langue}
 begin StrPCopy(P,PhraseDeNumero(NumeroPhrase));end;
{-----------------------------------------------------------------}
Procedure Grise(h:hMenu;cm:word);
var P:Array[0..256]of char;hM:hMenu;Id:byte;
 begin AffectePcharSelonNumero(Cm,P);hM:=hMenuString(h,P);if hm=0 then EXIT;Id:=ItemPos(hM,P);
 EnableMenuItem(hM,Id,MF_BYPosition or MF_GRAYED);end;
Procedure DeGrise(h:hMenu;cm:word);
var P:Array[0..256]of char;hM:hMenu;Id:byte;
 begin AffectePcharSelonNumero(Cm,P);hM:=hMenuString(h,P);if hm=0 then EXIT;Id:=ItemPos(hM,P);
 EnableMenuItem(hM,Id,MF_BYPosition or MF_ENABLED);end;
Procedure Coche(h:hMenu;cm:word);
var P:Array[0..256]of char;hM:hMenu;Id:byte;
 begin AffectePcharSelonNumero(Cm,P);hM:=hMenuString(h,P);if hm=0 then EXIT;Id:=ItemPos(hM,P);
 CheckMenuItem(hM,Id,MF_BYPosition or MF_CHECKED);end;
Procedure DeCoche(h:hMenu;cm:word);
var P:Array[0..256]of char;hM:hMenu;Id:byte;
 begin AffectePcharSelonNumero(Cm,P);hM:=hMenuString(h,P);if hm=0 then EXIT;Id:=ItemPos(hM,P);
 CheckMenuItem(hM,Id,MF_BYPosition or MF_UNCHECKED);end;
{-----------------------------------------------------------------}
Procedure AjouteFils(var h:hMenu;Cm,CmNouveau,Flag:word);
{ajoute l'item CmNouveau au sous-menu d'identif Cm}
 var k,l:hMenu;pos:integer;P,Q:array[0..256] of char;
 begin
	if h=0 then EXIT;
	AffectePcharSelonNumero(Cm,P);
	if CmNouveau<>0 then AffectePcharSelonNumero(CmNouveau,Q);
	k:=hMenuString(h,P);
  {k est le sous-menu contenant l'item d'identif cm}
  pos:=ItemPos(k,P);{pos la position de cet item dans ce menu k}
  l:=GetSubMenu(k,Pos);{l le sous-menu, s'il existe d'identif cm}
  if l=0 then{si l'item d'identif cm n'est pas un sous-menu}
   begin
    l:=CreatePopupMenu;
    if not ModifyMenu(k,Pos,MF_BYPOSITION or MF_POPUP,l,P) then ;
		{transformer l'item d'identif cm en sous-menu}
	end;
  if CmNouveau<>0 then
	 case Flag of
		MF_STRING:AppendMenu(l,MF_STRING,CmNouveau,Q);
		MF_POPUP:AppendMenu(l,MF_POPUP,CreatePopUpMenu,Q);
	 end
	else AppendMenu(l,MF_SEPARATOR,0,NIL)
	{ajouter l'item d'identif cmNouveau au sous-menu l}
 end;
{-----------------------------------------------------------------}
Procedure AjouteSeparateur(h:hMenu;Cm:word);
 begin AjouteFils(h,Cm,0,0);end;
{-----------------------------------------------------------------}
procedure AjouteFrere(var h:hMenu;Cm,CmNouveau,Flag:Word);
 var P,Q:Array[0..256]of char;k:hMenu;
 begin
	if Cm=0 then k:=h{si Cm=0, alors ajouter l'item au menu h}
	else begin AffectePcharSelonNumero(Cm,P);k:=hMenuString(h,P);end;
	if CmNouveau<>0 then AffectePcharSelonNumero(CmNouveau,Q);
	if k=0 then k:=h;
	 case Flag of
		MF_STRING:AppendMenu(k,MF_STRING,CmNouveau,Q);
		MF_POPUP:AppendMenu(k,MF_POPUP,CreatePopUpMenu,Q);
	 end
 end;
{-----------------------------------------------------------------}
Procedure InsereEn(hReceveur,hAInserer:hmenu;pos:byte);
{pour insérer par exemple le TopMenu de la fenetre Geoplan dans celui de Geoplan}
var i:byte;P:array[0..45] of char;h:hMenu;
begin
 for i:=0 to GetMenuItemCount(hAInserer)-1 do
	begin
	 h:=GetSubMenu(hAInserer,i);
	 GetMenuString(hAInserer,i,P,45,MF_BYPOSITION);
	 if h<>0 then InsertMenu(hReceveur,pos+i,MF_BYPOSITION or MF_POPUP,h,P)
	 else InsertMenu(hReceveur,pos+i,MF_BYPOSITION or MF_STRING,GetMenuItemId(hAInserer,i),P);
	end;
end;
{-----------------------------------------------------------------}
function hMenuCm(h:hMenu;Cm:word):hMenu;
var P:array[0..256] of char;
 begin
	AffectePcharSelonNumero(Cm,P);
	hMenuCm:=hMenuString(h,P);
 end;
{-----------------------------------------------------------------}
procedure NettoieMenu(var h:hMenu);
{vérifier ce qui se passe dans topmenu quand on a tout retiré:geoplan se plante}
 var k:hMenu; {P:array[0..60]of char;}
 begin
  if not IsMenu(h)then EXIT;
  if(GetMenuItemCount(h)=0) then begin DestroyMenu(h);EXIT;end;
	 if GetMenuItemID(h,0)=$FFFFFFFF {popup en position 0}     {D2}
    then begin k:=GetSubMenu(h,0);NettoieMenu(k); {récursion}end;
  DeleteMenu(h,0,MF_BYPOSITION);
  NettoieMenu(h);
 end;
{-----------------------------------------------------------------}
Procedure InfoNumPhr(numTexte,numTitre:word);
begin
	Info(PhraseDeNumero(NumTexte),PhraseDeNumero(NumTitre));
end;
{-----------------------------------------------------------------}
Procedure InfoNumPhrIcon(numTexte,numTitre:word;carac:longInt);
var stockFocus:Hwnd;texte,titre:string;
begin if infosSuspendues then exit;
texte:=PhraseDeNumero(NumTexte)+#0;titre:=PhraseDeNumero(NumTitre)+#0;
 stockFocus:=getFocus;
messageBoxAppele:=true;
messageBox(0,@texte[1],@titre[1],mb_ok or mb_taskModal or carac);
messageBoxAppele:=false;
setFocus(stockFocus);end;
{-----------------------------------------------------------------}
function phraseRemplieSimple(numPhrase:word;donnees:shortString):string;
var nuBout,poBout:byte;phrase,donnee:shortString;
		diezeBout:chaine10;
begin phrase:=phraseDeNumero(numPhrase);nuBout:=0;
while donnees<>'' do begin inc(nuBout);
	diezeBout:='#'+chaine(nuBout);
	if NombreDoccurrences('#',phrase)=1 then begin
		donnee:=donnees;donnees:='';
  end else donnee:=isoleDonnee(donnees);
  metPointVirgulePourDieze255(donnee);
  remplace(donnee,'#',#255#255);{pour ne pas être géné par des #}
	poBout:=pos(diezeBout,phrase);
	while poBout>0 do begin delete(phrase,poBout,length(diezeBout));
		insert(donnee,phrase,poBout);poBout:=pos(diezeBout,phrase);end;
	end;
remplace(phrase,#255#255,'#');
{Serge, tu es prié de ne pas mettre des doubles #255 dans les "A la place de"}
phraseRemplieSimple:=phrase;end;
{-----------------------------------------------------------------}
function phraseRemplie(numPhrase:word;donnees:string;tab:byte):string;
{tab indique le nombre d'espaces à insérer éventuellement en début de ligne}
var i:byte;
begin donnees:=phraseRemplieSimple(numPhrase,donnees);
for i:=1 to tab do insert(' ',donnees,1);phraseRemplie:=#13#10+donnees;end;
{-----------------------------------------------------------------}
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;
var F:TextFile;PFileName:array[0..256]of char;
begin try AssignFile(F, nomComplet);Rewrite(F);Write(F,texte);CloseFile(F);result:=true;
except result:=false;StrPCopy(PFileName,nomComplet);
 If GetFileAttributes(PFileName) and FILE_ATTRIBUTE_READONLY =1
  then info(NomComplet+#13
   +PhraseDeNumero(PhrSuppFichierEnLectureSeule),PhraseDeNumero(MotEditWndsErreur))
 else begin end;{signaler ici l'échec de l'enregistrement}  
 end;
end;
{-----------------------------------------------------------------}
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;
var SaveDialog:TSaveDialog;
begin result:='';
SaveDialog:=TSaveDialog.Create(Application);
SaveDialog.Filter := PhraseDeNumero(PhrSuppFichiers)+' '+Suffixe +' (*.'+Suffixe+')|*.'+Suffixe;
SaveDialog.DefaultExt:=Suffixe;
SaveDialog.fileName:=NomDorigine;
if SaveDialog.Execute then begin
  if FileExists(SaveDialog.FileName) then
	 if MessageDlg('Ce fichier existe déjà; Confirmez vous?',
			mtConfirmation, mbYesNoCancel, 0) <> idYes then
      begin SaveDialog.Free;Exit;end;
  if GPenregistreTexte(texte,SaveDialog.FileName) then result:=SaveDialog.fileName
  	else result:='';
   SaveDialog.Free;
 end;
end;
{-----------------------------------------------------------------}
function EnregistreTexteSous(texte,extension:pchar):LongInt;stdcall;
var NomDorigine,NomEnregistre,Suffixe:string;PFileName:array[0..256]of char;
DebutDuTexte:Pchar;htxt:LongInt;
begin Suffixe:=StrPas(Extension);NomDorigine:='';
DebutDuTexte:=StrPos(texte,'<HTML>');{Page HTML à enregistrer? NIL sinon}
if (DebutDuTexte<>texte)and(DebutDuTexte<>NIL) then {le début peut contenir le nom du fichier}
  begin StrLCopy(PFileName,texte,DebutDuTexte-texte);
  NomDorigine:=StrPas(PFileName);{valeur par défaut proposée}
  texte:=DebutDuTexte;{ne sauver alors que le texte HTML}
  end;
NomEnregistre:=GPenregistreTexteSous(texte,NomDorigine,suffixe);
htxt:=0;
if nomEnregistre<>'' then begin
   StrPCopy(PFileName,NomEnregistre);{la suite pour renvoyer un handle}
	 htxt:=GlobalAlloc(GMEM_DISCARDABLE{GMEM_FIXED?},256);{ce handle permet à l'appelant de connaître FileName}
   StrPCopy(GlobalLock(htxt),PFileName);
 end;
globalUnlock(htxt);result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;
{-----------------------------------------------------------------}
function NomDuFichierAcharger(Filtre,titre:string):string;
var OpenDialog:TOpenDialog;reussi:boolean;
begin result:='';OpenDialog:=TOpenDialog.Create(nil);
OpenDialog.Filter := Filtre;
OpenDialog.title:=titre;
OpenDialog.initialDir:=getCurrentDir;
openDialog.options:=[ofFileMustExist,ofHideReadOnly,ofEnableSizing];
reussi:=false;
repeat reussi:=OpenDialog.Execute;getlastError;
  if not reussi then begin OpenDialog.Free;exit;end;
  reussi:=reussi and not (ofExtensionDifferent in OpenDialog.Options);
  if reussi then result:=OpenDialog.FileName;
  OpenDialog.Options := OpenDialog.Options - [ofExtensionDifferent];
  until reussi;
OpenDialog.Free;end;
{-----------------------------------------------------------------}
function NomduFichierAsauver(nomInitial,suffixe,titre:string):string;
var SaveDialog:TSaveDialog;
begin result:='';
SaveDialog:=TSaveDialog.Create(Application);
SaveDialog.Filter := PhraseDeNumero(PhrSuppFichiers)+' '+Suffixe +' (*.'+Suffixe+')|*.'+Suffixe;
SaveDialog.DefaultExt:=Suffixe;
SaveDialog.title:=titre;
SaveDialog.fileName:=NomInitial;
SaveDialog.Execute;
{ then begin
  if FileExists(SaveDialog.FileName) then
	 if MessageDlg('Ce fichier existe déjà; Confirmez vous?',
			mtConfirmation, mbYesNoCancel, 0) <> idYes then
      begin SaveDialog.Free;Exit;end;
  result:=SaveDialog.fileName
  	else result:='';}
SaveDialog.Free;
end;
{-----------------------------------------------------------------}
function ExEnregistreTexteSous(texte,extension:pchar):LongInt;stdcall;
var SaveDialog:TSaveDialog;F:TextFile;Suffixe:string;PFileName:array[0..256]of char;
DebutDuTexte:Pchar;htxt:LongInt;
begin
 SaveDialog:=TSaveDialog.Create(Application);
 Suffixe:=StrPas(Extension);
 SaveDialog.Filter := PhraseDeNumero(PhrSuppFichiers)+Suffixe +' (*.'+Suffixe+')|*.'+Suffixe;
 SaveDialog.DefaultExt:=Suffixe;
 DebutDuTexte:=StrPos(texte,'<HTML>');{Page HTML à enregistrer? NIL sinon}
 if (DebutDuTexte<>texte)and(DebutDuTexte<>NIL) then {le début peut contenir le nom du fichier}
  begin
   StrLCopy(PFileName,texte,DebutDuTexte-texte);
   SaveDialog.FileName:=StrPas(PFileName);{valeur par défaut proposée}
   texte:=DebutDuTexte;{ne sauver alors que le texte HTML}
  end;
 htxt:=0;
 if SaveDialog.Execute then
  begin
  if FileExists(SaveDialog.FileName) then
	 if MessageDlg('Ce fichier existe déjà; Confirmez vous?',
			mtConfirmation, mbYesNoCancel, 0) <> idYes then begin SaveDialog.Free;result:=0;Exit;end;
   try
   AssignFile(F, SaveDialog.FileName);{ Fichier sélectionné dans la boîte de dialogue }
   Rewrite(F);{crée le fichier}
   Write(F,texte);
   CloseFile(F);
   StrPCopy(PFileName,SaveDialog.FileName);{la suite pour renvoyer un handle}
   htxt:=GlobalAlloc(GMEM_DISCARDABLE{GMEM_FIXED?},256);{ce handle permet à l'appelant de connaître FileName}
   StrPCopy(GlobalLock(htxt),PFileName);
   except
    StrPCopy(PFileName,SaveDialog.FileName);
    If GetFileAttributes(PFileName) and FILE_ATTRIBUTE_READONLY =1
     then info(SaveDialog.FileName+#13+PhraseDeNumero(PhrSuppFichierEnLectureSeule),PhraseDeNumero(MotEditWndsErreur));
   end;
   SaveDialog.Free;
 end;
 globalUnlock(htxt);result:=htxt;{l'utilisateur doit libérer par un globalfree}
end;
{-----------------------------------------------------------------}
function posApartirDe(po:byte;const bout,chaine:string):byte;
var po2:byte;
begin po2:=pos(bout,copy(chaine,po,length(chaine)-po+1));
if po2>0 then inc(po2,po-1);posApartirDe:=po2;end;
{-----------------------------------------------------------------}
procedure remplitTableDesPhrasesEclatees;
var num:integer;
{cette procédure va permettre de remplir la table des phrases dans un ordre non
dépendant de l'ordre des numéros de phrases dans gpConst}
{et non pas comme une suite de numéros contigus}
  procedure aj(numeroPhrase:integer);
  begin with tablePhrasesEclatees^ do begin inc(num);
  end;end;
begin with tablePhrasesEclatees^ do begin num:=0;
{c'est l'ordre d'installation des phrases dans cette procedure qui fixe l'ordre
dans lequel elles seront tentées d'être reconnues et non plus l'ordre des numéros
dans les tables de chaines}
{on installe d'abord les phrases qui ne commencent pas par un #}

{puis on installe les autres}

end;end;
{-----------------------------------------------------------------}
procedure controleOrdreDesPhrases;
var i,j:word;tpf1,tpf2,bp1:string[120];l1,l2:byte;
	procedure testeOrdre;
	var k,po1,po2:byte;
	begin with tablePhrasesEclatees^ do begin
	tpf2:=phraseEclatee[i].textePartieFixe;
	with phraseEclatee[j] do begin
		tpf1:=textePartieFixe;if tpf1=tpf2 then exit;
		if  pos(copy(tpf1,debutPartieFixe[numeroBlocPrincipal],
			taillePartiefixe[numeroBlocPrincipal]),tpf2)=0 then exit;
	l1:=length(tpf1);l2:=length(tpf2);
	po1:=1;
	for k:=1 to NbPartiesFixes do begin
		 po2:=posApartirDe(po1,copy(tpf1,debutPartieFixe[k],
			taillePartiefixe[k]),tpf2);if po2=0 then exit;
		 if (k=1)and(debutPartieFixe[1]=1)and(po2>1) then exit;
		 po1:=po2+taillePartiefixe[k]+1;
		 if (po1<=l2)and(tpf1[length(tpf1)]<>'\') then exit;
		 end;
	info(phraseDeNumero(j)+#13#10+phraseDeNumero(i),
	'Ordre incorrect '+chaine(j)+' '+chaine(i));
	end;end;end;
begin for i:=numPhraseMin+1 to numMotMin-1 do
	for j:=numPhraseMin to i-1 do testeOrdre;end;
{-----------------------------------------------------------------}
procedure TligneEpluchee.regroupeDonnees;
var i:byte;bout:shortString;
begin if NbDonnees>0 then begin bout:=donneesEnOrdre[1];
metDieze255PourPointVirgule(bout);donneesRegroupees:=bout;
for i:=2 to NbDonnees do if donneesEnOrdre[i]<>'' then
	begin bout:=donneesEnOrdre[i];metVirgulePourPointVirgule(bout);
	donneesRegroupees:=donneesRegroupees+';'+bout;end;
end;end;
{-----------------------------------------------------------------}
procedure NormalisePhrase(var phrase:shortString);
{cette procedure retire les voyelles et les caractères de code supérieur à 127
 et les espaces et met les consonnes en majuscule}
var i:byte;
begin for i:=length(phrase) downto 1 do case phrase[i] of
	#128..#255,' ':delete(phrase,i,1);
	#97..#122:dec(phrase[i],32);
end;end;
{-----------------------------------------------------------------}
procedure NormaliseMot(var phrase:mot);
{cette procedure retire les voyelles et les caractères de code supérieur à 127
 et les espaces et met les consonnes en majuscule}
var i:byte;
begin for i:=length(phrase) downto 1 do case phrase[i] of
	#128..#255,' ':delete(phrase,i,1);
	#97..#122:dec(phrase[i],32);
end;end;
{-----------------------------------------------------------------}

function TblocDesMots.numeroMotNormalise(motNormalise:mot):word;
var unAtome:Tatom;numero:word;
begin motNormalise:=motNormalise+#0;unAtome:=findAtom(@motNormalise[1]);
if unAtome=0 then numero:=0
else begin numero:=numMotMin-1;
	repeat inc(numero);
    if numero>numMotMax then begin result:=0;exit;end;
  until unAtome=tabledesMots[numero];end;
numeromotNormalise:=numero;end;
{-----------------------------------------------------------------}
procedure isoleMot(var listeMots:shortString;var motLu:mot;var numero:word);
{renvoie 0 si non reconnu}
var premierMot:mot;po:byte;
begin po:=pos(sepMot,listeMots);
if po>0 then begin premierMot:=copy(listeMots,1,po-1);delete(listeMots,1,po);end
else begin premierMot:=listeMots;listeMots:='';end;
retireBlancsEnBoutsMot(premierMot);motLu:=premierMot;{pour message d'erreur}   {D2}
normaliseMot(premierMot);numero:=blocDesMots^.numeroMotNormalise(premierMot);end;
{-----------------------------------------------------------------}
procedure desespacise(var ligne:shortString);
{enlève les doubles espaces, les espaces en bout, et les espaces entourant les
 caractères	deux points, parenthèses, virgule}
	procedure deborde(c:char);
	var po:byte;
	begin while pos(c+' ',ligne)>0 do delete(ligne,pos(c+' ',ligne)+1,1);
	while pos(' '+c,ligne)>0 do delete(ligne,pos(' '+c,ligne),1);end;
begin retireBlancsEnbouts(ligne);deborde(' ');deborde(':');
deborde(',');deborde('#');deborde('=');end;
{-----------------------------------------------------------------}
procedure eclatePhrase(phraseEclatee:PphraseEclatee);
{au départ, la phrase est rangée dans textePartieFixe}
var i,po,po2:byte;
begin with phraseEclatee^ do begin
	NbPartiesVariables:=0;NbPartiesFixes:=0;numeroBlocPrincipal:=1;
	desespacise(textePartieFixe);
	textePartieFixe:=majuscule(textePartieFixe);
	{remplacement des #1, #2, etc.. par des '\'
	relevé des débuts et tailles des parties fixes
	relevé de l'ordre des données}
	po:=pos('#',textePartieFixe);
	if po=0 {phrase sans partie variable} then begin NbPartiesFixes:=1;
		debutPartieFixe[1]:=1;taillePartieFixe[1]:=length(textePartiefixe);
		exit;end;
	if po>1 {i y a une partie fixe en début de phrase} then begin
		NbPartiesFixes:=1;debutPartieFixe[1]:=1;
		if textePartieFixe[po-1]=' ' then begin dec(po);
			delete(textePartieFixe,po,1);end;
			{on retire l'espace en fin de partie fixe}
		taillePartieFixe[1]:=po-1;end;
	while po>0 {nouvelle partie variable} do begin inc(NbPartiesVariables);
		numPartieVariable[NbPartiesVariables]:=byte(textePartieFixe[po+1])-48;
{		if (po<length(textePartieFixe)-1)and(textePartieFixe[po+2] in ['0'..'9'])
			then begin
		 {c'est #10 qui nous embète}
 {			numPartieVariable[NbPartiesVariables]:=
				10*numPartieVariable[NbPartiesVariables]+byte(textePartieFixe[po+2])-48;
			delete(textePartieFixe,po+2,1);end;}
		delete(textePartieFixe,po+1,1);{retire le chiffre derrière le #}
		if (po>1)and(textePartieFixe[po-1]=' ') then begin dec(po);
			delete(textePartieFixe,po,1);end;
			{on retire l'espace en fin de partie fixe}
		textePartieFixe[po]:='\';
		if po=length(textePartieFixe) then break;{la phrase est finie}
		inc(NbPartiesFixes);
		if textePartieFixe[po+1]=' ' then delete(textePartieFixe,po+1,1);
			{on retire l'espace en début de partie fixe}
		debutPartieFixe[NbPartiesFixes]:=po+1;
		po2:=pos('#',textePartieFixe);{pointe sur une nouvelle partie variable}
		if po2=0 then begin {il n'y a plus qu'une partie fixe}
			taillePartieFixe[NbPartiesFixes]:=length(textePartieFixe)-po;
			break;{la phrase est finie}end;
		taillePartieFixe[NbPartiesFixes]:=po2-po-1;
		po:=po2;{pointe sur une nouvelle partie variable}
		end;{boucle while}
	{recherche du bloc principal (le dernier plus long)}
	for i:=2 to NbPartiesFixes do
		if taillePartieFixe[i]>=taillePartieFixe[numeroBlocPrincipal] then
			numeroBlocPrincipal:=i;
end;end;
{-----------------------------------------------------------------}

function parenthesageCorrect(var ch:shortString):boolean;
var i,prof:byte;
begin prof:=0;
for i:=1 to length(ch) do case ch[i] of
	'[','(':inc(prof);
	']',')':if prof=0 then begin parenthesageCorrect:=false;exit;end else dec(prof);
	end;
parenthesageCorrect:=prof=0;
end;
{-----------------------------------------------------------------}
function TligneEpluchee.phraseEclateePossible(phraseEclatee:PphraseEclatee):boolean;
var debfix{pointeurs sur la phrase étudiée}:byte;
	i,npf:byte;{numero de la partie fixe en cours de recherche}
	blocCherche,partieVariable:string;
	possible,partieVariableAvant,partieVariableApres:boolean;

  procedure recherchePartieFixe(numero,debVar,aPartirDe:byte;
  var trouvee:boolean);
  var debut,debVarSuivant,numVar:byte;Partievar:shortString;
  begin with phraseEclatee^ do begin
  repeat {on cherche la partie fixe à partir de ApartirDe}
    if aPartirDe>debvar then begin {il faut laisser plus de marge à la partie variable}
      {if (aPartirDe=debVar+1)and(ligneMajusculisee[debvar]=' ') then
        begin inc(debVar);inc(aPartirDe);end;
      while (ligneMajusculisee[aPartirDe-1] in EnsLettresPrimeChiffres)
        and(ligneMajusculisee[aPartirDe] in EnsLettresPrimeChiffres) do inc(aPartirDe);}
      end;
    if aPartirDe>length(lignePreparee) then begin trouvee:=false;exit;end;
    debut:=posApartirDe(aPartirDe,partieFixe[numero],ligneMajusculisee);
    if debut=0 then begin trouvee:=false;exit;end;
    if (numero=1)and not partieVariableAvant and(debut>1) then
      begin trouvee:=false;exit;end;
    if (numero=1)and partieVariableAvant and(debut>11) then
      {Une partie variable en tête ne doit pas dépasser 10 caractères avec l'espace}
      begin trouvee:=false;exit;end;
    {on contrôle et enregistre la partie variable précédente si nécessaire}
    if partieVariableAvant or(numero>1) then begin
      if partieVariableAvant then numVar:=numero else numVar:=numero-1;
      partieVar:=copy(lignePreparee,debVar,debut-debVar);
      trouvee:=not parenthesageAcontroler or parenthesageCorrect(partieVar);
      if not trouvee then begin aPartirDe:=debut+1;continue;
	end;{on cherche plus loin}
      retireBlancsEnBouts(partieVar);
      if (partieFixe[numero]='=')and(length(partieVar)>9) then begin
      	trouvee:=false;exit;end;
      donneesEnOrdre[numPartieVariable[numVar]]:=partieVar;
      end else trouvee:=true;
    {on commence à s'intéresser à la suite}
    debVarSuivant:=debut+length(partieFixe[numero]);
    if debVarSuivant>length(lignePreparee) then begin
      {la phrase étudiée se termine sur cette partie fixe}
      if (numero<NbPartiesFixes)or partieVariableApres then trouvee:=false;
      {la phrase est incomplète}exit;end;
    if trouvee and(numero=NbPartiesFixes)and partieVariableApres then begin
      {on contrôle, enregistre la partie variable finale et on quitte si ça va}
      partieVar:=copy(lignePreparee,debVarSuivant,length(lignePreparee)-debVarSuivant+1);
      trouvee:=not parenthesageAcontroler or parenthesageCorrect(partieVar);
      if trouvee then begin retireBlancsEnBouts(partieVar);trouvee:=partieVar<>'';end;
      if trouvee then begin retireBlancsEnBouts(partieVar);
      	donneesEnOrdre[numPartieVariable[NbPartiesVariables]]:=partieVar;
	exit;end;
      end;
    if trouvee and (numero=NbPartiesFixes)and not partieVariableApres then
      begin {il reste un bout de phrase inutilisé}trouvee:=false;
      aPartirDe:=debut+1;continue;end;{on cherche plus loin}
    if trouvee then begin {on recherche la partie fixe suivante}
      recherchePartieFixe(numero+1,debVarSuivant,debVarSuivant+1,trouvee);end;
    if not trouvee then begin aPartirDe:=debut+1;continue;end;{on cherche plus loin}
    until trouvee;
    end;end;

begin with phraseEclatee^ do begin
{on cherche si le bloc principal se trouve dans la phrase}
blocCherche:=copy(textePartiefixe,debutPartieFixe[numeroBlocPrincipal],
	taillePartiefixe[numeroBlocPrincipal]);
if pos(blocCherche,ligneMajusculisee)=0 then begin phraseEclateePossible:=false;exit;end;
{cas d'une phrase sans partie variable}
if NbPartiesVariables=0 then begin NbDonnees:=0;
	phraseEclateePossible:=(blocCherche=ligneMajusculisee);exit;end;
{on note les parties fixes}
for i:=1 to NbPartiesFixes do partieFixe[i]:=copy
	(textePartiefixe,debutPartieFixe[i],taillePartiefixe[i]);
{on cherche toutes les parties fixes par récurrence, en contrôlant l'existence, le contenu et le
parenthésage des parties variables, et en dispatchant les parties variables}
partieVariableAvant:=textePartieFixe[1]='\';
partieVariableApres:=textePartieFixe[length(textePartieFixe)]='\';
if partieVariableAvant then debFix:=2 else debFix:=1;
	{elle doit faire au moins 1 caractère}
recherchePartieFixe(1,1,debFix,possible);
phraseEclateePossible:=possible;
NbDonnees:=NbPartiesVariables;end;end;
{-----------------------------------------------------------------}
function TligneEpluchee.phrasePossible(numPhrase:word):boolean;
begin case numPhrase of
	phrTestEgaliteDesValeursPrecision,phrTestEgaliteDesValeurs,
  phrTestEgaliteDesObjetsPrecision,phrTestEgaliteDesObjets,
  phrGrosAlias,phrAlias,phrRapAffichageTexte,
  phrLigneConditionAppartenance,phrTestExpressionAlgebrique,phrTestExpressionVectorielle,
  phrEnsembleReduit,phrTestPartieR,phrTestEgaliteDesEnsembles,phrTestEgaliteDesEnsemblesPrecision:parenthesageAcontroler:=false;
  else parenthesageAcontroler:=true;end;
result:=phraseEclateePossible(@tablePhrasesEclatees^.phraseEclatee[numPhrase]);end;
{-----------------------------------------------------------------}
procedure TligneEpluchee.prepareEplucheLigne;
var i,po1,po2:byte;c:char;numPhr:word;trouve:boolean;
begin codeErreurLigne:=0;
{séparation des parties variables et fixes de la phrase}
NbDonnees:=0;lignePreparee:=ligneComplete;
desespacise(lignePreparee);
ligneMajusculisee:=majuscule(lignePreparee);
for i:=1 to 12 do donneesEnOrdre[i]:='';
end;
{-----------------------------------------------------------------}
function TligneEpluchee.phraseCompactee:string;{indépendante de la langue}
var i:byte;
begin ligneMajusculisee:=sepCompact+chaine(numeroPhrase);
for i:=1 to NbDonnees do
	ligneMajusculisee:=ligneMajusculisee+sepCompact+donneesEnOrdre[i];
result:=ligneMajusculisee;
end;
{-----------------------------------------------------------------}
procedure TligneEpluchee.eplucheLigne;
var i,po1,po2:byte;c:char;numPhr:word;trouve:boolean;
begin
if pos(sepCompact,ligneComplete)=1 then begin {phrase compactée}
  lignePreparee:=ligneComplete;
  delete(lignePreparee,1,length(sepCompact));
  po1:=pos(sepCompact,lignePreparee);
  if po1=0 then ligneMajusculisee:=lignePreparee else
    ligneMajusculisee:=copy(lignePreparee,1,po1-1);
  numeroPhrase:=round(valeur(ligneMajusculisee));{on récupère le numéro de la phrase}
  delete(lignePreparee,1,length(ligneMajusculisee));
  {on récupère les données} i:=1;
  while(lignePreparee<>'') do begin delete(lignePreparee,1,length(sepCompact));
    po1:=pos(sepCompact,lignePreparee);
    if po1=0 then ligneMajusculisee:=lignePreparee else
    	ligneMajusculisee:=copy(lignePreparee,1,po1-1);
    donneesEnOrdre[i]:=ligneMajusculisee;inc(i);
    delete(lignePreparee,1,length(ligneMajusculisee));
  	end;
  regroupeDonnees;exit;
end else
if (pos('TESTE',ligneMajusculisee)<>0)or(pos('TEST:',ligneMajusculisee)<>0) then {mettre "TESTE" en table de chaines}
 for numPhr:=PhraseDeTestMin to PhraseDeTestMax do begin
	trouve:=phrasePossible(numPhr);
	if trouve then begin numeroPhrase:=numPhr;regroupeDonnees;exit;end;end
else
for numPhr:=numPhraseMin to numMotMin-1 do begin
	trouve:=phrasePossible(numPhr);
	if trouve then begin numeroPhrase:=numPhr;regroupeDonnees;exit;end;end;
codeErreurLigne:=er_phraseIncorrecte;end;
{-----------------------------------------------------------------}
procedure remplitTableDesMots;
var i:word;phrase:shortString;j:byte;
begin {initAtomTable(0);}new(blocDesMots);
with blocDesMots^ do for i:=numMotMin to numPhraseMaxTotal do
	begin phrase:=phraseDeNumero(i);
	for j:=length(phrase) downto 1 do if phrase[j]='#' then delete(phrase,j+1,1);
	normalisePhrase(phrase);phrase:=phrase+#0;tableDesMots[i]:=addAtom(@phrase[1]);
end;end;
{-----------------------------------------------------------------}
procedure installeTablePhrasesEclatees(langue:word);
var numPhr:word;i,po,po2:byte;
begin case langue of
	Allemand:if tablePhrasesEclateesAllemand<>nil then begin
			tablePhrasesEclatees:=tablePhrasesEclateesAllemand;exit;end;
  Italien:if tablePhrasesEclateesItalien<>nil then begin
			tablePhrasesEclatees:=tablePhrasesEclateesItalien;exit;end;
  Anglais:if tablePhrasesEclateesAnglais<>nil then begin
    	tablePhrasesEclatees:=tablePhrasesEclateesAnglais;exit;end;
	Espagnol:if tablePhrasesEclateesEspagnol<>nil then begin
			tablePhrasesEclatees:=tablePhrasesEclateesEspagnol;exit;end;
	else {francais}if tablePhrasesEclateesFrancais<>nil then begin
    	tablePhrasesEclatees:=tablePhrasesEclateesFrancais;exit;end;
  end;
new(tablePhrasesEclatees);
with tablePhrasesEclatees^ do for numPhr:=numPhraseMin to numMotMin-1 do begin
	phraseEclatee[numPhr].textePartieFixe:=phraseDeNumero(numPhr);
	eclatePhrase(@phraseEclatee[numPhr]);end;
case langue of
	Allemand:tablePhrasesEclateesAllemand:=tablePhrasesEclatees;
	Anglais:tablePhrasesEclateesAnglais:=tablePhrasesEclatees;
	Espagnol:tablePhrasesEclateesEspagnol:=tablePhrasesEclatees;
  Italien:tablePhrasesEclateesItalien:=tablePhrasesEclatees;
	else {francais}tablePhrasesEclateesFrancais:=tablePhrasesEclatees;
	end;
end;
{-----------------------------------------------------------------}
procedure installeLangueProvisoire(langue:word);
begin  with tableDesVariablesPartagees^ do begin
if (langue=0)or(langueEnCours=langue) then exit;
langueEnCours:=langue;
if blocDesMots<>nil then dispose(blocDesMots);blocDesMots:=nil;
remplitTabledesMots;installeTablePhrasesEclatees(langue);end;end;
{-----------------------------------------------------------------}
procedure desinstalleLangueProvisoire;
begin installeLangueProvisoire(tableDesVariablesPartagees^.languePermanente);end;
{-----------------------------------------------------------------}
procedure GPappliqueLangue(Langue:word); {Pour la langue}
begin if langue=0 then exit;
GPdetruitMenuFigures;fermeFenetreAnnexe;
tableDesVariablesPartagees^.langueEnCours:=langue;
tableDesVariablesPartagees^.languePermanente:=langue;
 if blocDesMots<>nil then dispose(blocDesMots);
 blocDesMots:=nil;remplitTabledesMots;
 installeTablePhrasesEclatees(langue);
 controleOrdreDesPhrases;
end;
{-----------------------------------------------------------------}
procedure GPGEappliqueLangue(Langue:word); {Vérifie si il ne faut pas corriger aussi GE32}
begin with tableDesVariablesPartagees^ do begin
if (langue=0) then exit;if langueEnCours=langue then exit;
if fenetreMereDeGE32<>0 then sendMessage(fenetreMereDeGE32,wm_user+wm_appliqueLangue,0,langue)
else GPappliqueLangue(langue);end;end;
{-----------------------------------------------------------------}
Function NumeroLangue(NomLangue:Pchar):word;
begin
 if Majuscule(StrPas(NomLangue))='FR' then begin result:=Francais;exit;end;
 if Majuscule(StrPas(NomLangue))='EN' then begin result:=Anglais;exit;end;
 if Majuscule(StrPas(NomLangue))='DE' then begin result:=Allemand;exit;end;
 if Majuscule(StrPas(NomLangue))='IT' then begin result:=Italien;exit;end;
 if Majuscule(StrPas(NomLangue))='ES' then begin result:=Espagnol;exit;end;
 Result:=0;
end;
{-----------------------------------------------------------------}
Procedure GPGEChangeLangue(NomLangue:Pchar);stdcall;
begin GPGEappliqueLangue(NumeroLangue(NomLangue));end;
{-----------------------------------------------------------------}
Procedure AppelAideGP32(h:THandle;Commande,NumeroItem:word);export;
var nomFichierAide,nomCompletAide:string;nomLangue:chaine10;
begin with tableDesVariablesPartagees^ do begin
case langueEnCours of
	Anglais:nomLangue:='EN';
	Allemand:nomLangue:='DE';
  Italien:nomLangue:='IT';
	{Espagnol:nomLangue:='ES';}
  else nomLangue:='';end;
nomLangue:=nomLangue+'.HLP';
if dossierAideGeoplace<>'' then begin
  nomCompletAide:=dossierAideGeoplace+'Geoplan'+nomLangue;
  if not fileExists(nomCompletAide) then begin
  	nomCompletAide:=dossierAideGeoplace+'GP32'+nomLangue;
  	if not fileExists(nomCompletAide) then nomCompletAide:='GP32'+nomLangue;
    end;
	end else nomCompletAide:='GP32'+nomLangue;
nomCompletAide:=nomCompletAide+#0;
WinHelp(h,@nomCompletAide[1],Commande,NumeroItem);
end;end;
{-----------------------------------------------------------------}
Procedure AppelAideEcritMath(h:THandle;NumeroItem:word);
var nomCompletAide:string;nomLangue:chaine10;
begin with tableDesVariablesPartagees^ do begin
case langueEnCours of
	Anglais:nomLangue:='EN';
	Allemand:nomLangue:='DE';
  Italien:nomLangue:='IT';
	{Espagnol:nomLangue:='ES';}
  else nomLangue:='';end;
nomCompletAide:='EcritMath'+nomLangue+'.HLP'+#0;
WinHelp(h,@nomCompletAide[1],HELP_CONTEXT,NumeroItem);
end;end;
{-----------------------------------------------------------------}
function GPlangueTexteFigure(texteFigure:Pchar):integer;
begin result:=0;
if commencePar(phraseDeNumero(phrFigureGeoplanAnglais),texteFigure) then
		result:=anglais
  else if commencePar(phraseDeNumero(phrFigureGeoplanAllemand),texteFigure) then
  	result:=allemand
  else if commencePar(phraseDeNumero(phrFigureGeoplanItalien),texteFigure) then
  	result:=italien
  else if commencePar(phraseDeNumero(phrFigureGeoplanFrancais),texteFigure) then
		result:=francais
	else if commencePar(phraseDeNumero(phrFigureGeoplanEspagnol),texteFigure) then
		result:=espagnol;
end;
{-----------------------------------------------------------------}
function copieDessinTexte(texte:Pchar):boolean;
var DC:HDC;meta:PmetafilePict;memo:THandle;yH,yB,xL:integer;
begin result:=false;if texte='' then exit;
encombrementTexteG(texte,yH,yB,xL);
if yB-yH>900 then begin
  infoNumPhrIcon(phrHauteurDessinTropGrande,phrCopieNonEffectuee,mb_IconExclamation);
  exit;end;
result:=true;
DC:=createMetafile(nil);SetMapMode(DC,MM_ANISOTROPIC);
SetWindowOrg(DC,0,0);SetWindowExt(DC,xL,yB-yH);
setSaveDCautorise(false);
expformTexte(DC,texte,0,-yH/haut);
setSaveDCautorise(true);
memo:=globalAlloc(Gmem_discardable or Gmem_Moveable,16);meta:=globalLock(memo);
with meta^ do begin mm:=mm_AnIsotropic;xExt:=27*xL;yExt:=27*(yB-yH);
	hMF:=closeMetaFile(DC);end;
openClipBoard(0);emptyClipBoard;
setClipBoardData(cf_metafilePict,memo);globalUnLock(memo);closeClipBoard;end;
{-----------------------------------------------------------------}
function copieDessinTexteV2(texte:Pchar):boolean;
var yH,yB,xL:integer;
  bitmapAcopier:Tbitmap;MyFormat:word;Adata:Thandle;Apalette:Hpalette;
begin result:=false;if texte='' then exit;
encombrementTexteG(texte,yH,yB,xL);
if yB-yH>900 then begin
  infoNumPhrIcon(phrHauteurDessinTropGrande,phrCopieNonEffectuee,mb_IconExclamation);
  exit;end;
result:=true;
bitmapAcopier:=Tbitmap.create;
bitmapAcopier.width:=xL;bitmapAcopier.Height:=yB-yH;
expformTexte(bitmapAcopier.canvas.handle,texte,0,-yH/haut);
bitmapAcopier.saveToClipBoardFormat(MyFormat,Adata,Apalette);
clipboard.SetAsHandle(MyFormat,Adata);
bitmapAcopier.free;
end;
{-----------------------------------------------------------------}
initialization
blocDesMots:=nil;remplitTabledesMots;
tablePhrasesEclatees:=nil;
tablePhrasesEclateesFrancais:=nil;
tablePhrasesEclateesAnglais:=nil;
tablePhrasesEclateesAllemand:=nil;
tablePhrasesEclateesItalien:=nil;
tablePhrasesEclateesEspagnol:=nil;
installeTablePhrasesEclatees(Francais);
controleOrdreDesPhrases;
finalization
if tablePhrasesEclateesFrancais<>nil then dispose(tablePhrasesEclateesFrancais);
if tablePhrasesEclateesAnglais<>nil then dispose(tablePhrasesEclateesAnglais);
if tablePhrasesEclateesAllemand<>nil then dispose(tablePhrasesEclateesAllemand);
if tablePhrasesEclateesItalien<>nil then dispose(tablePhrasesEclateesItalien);
if tablePhrasesEclateesEspagnol<>nil then dispose(tablePhrasesEclateesEspagnol);
if blocDesMots<>nil then dispose(blocDesMots);
end.
