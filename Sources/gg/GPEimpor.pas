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
{version du 06-11-2002}
unit GPEimpor;
{unite d'importation pour Geoplan-Geospace}
interface
uses Windows,messages,sysutils,forms,baseType,baseProc,GCconst,dialogs;

const {dllPlan='GP32.DLL';dllEspace='GE32.DLL';{}
      dllPlan='Geoplan.dll';dllEspace='Geospace.dll';{}
function creeFigureGPPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;external dllPlan;
function creeFigureGEPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;external dllEspace;
procedure GEdetruitFigureMeme(numFig:integer);external dllEspace;
procedure GPdetruitFigureMeme(numFig:integer);external dllPlan;
procedure repeintFigureGEparNumero
	(numFig:integer;DCfourni:hDC);external dllEspace;
procedure repeintFigureGPparNumero
	(numFig:integer;DCfourni:hDC);external dllPlan;
function traiteMessageGEParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;external dllEspace;
function traiteMessageGPParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;external dllPlan;
procedure GPimporteMouvement(numFig:integer);external dllPlan;
procedure GEimporteMouvement(numFig:integer);external dllEspace;
function GPfigureModifiee(numero:integer):integer;external dllPlan;
function GEfigureModifiee(numero:integer):integer;external dllEspace;
function GPsauveFigure(numero:integer;nomDuFichier:Pchar):integer;external dllPlan;
function GEsauveFigure(numero:integer;nomDuFichier:Pchar):integer;external dllEspace;
procedure GEAfficheMenu(numero:integer);external dllEspace;
procedure GPAfficheMenu(numero:integer);external dllPlan;
function GPphraseDeNumero(numero:word):string; external dllPlan;
function GEPhraseDeNumero(numero:word):string; external dllEspace;
procedure GPmiseAjourMenus(numero:integer;blocMenus:PblocMenus); external dllPlan;
procedure GPmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons); external dllPlan;
procedure GEmiseAjourMenus(numero:integer;blocMenus:PblocMenus); external dllEspace;
procedure GEmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons); external dllEspace;
function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;external dllPlan;
procedure GEappliqueLangue(langue:word);external dllEspace;
procedure AppelAideGP32(h:THandle;Commande,NumeroItem:word);external dllPlan;
procedure AppelAideGE32(h:THandle;Commande,NumeroItem:word);external dllEspace;
procedure installeLangueProvisoire(langue:word);external dllPlan;
procedure desinstalleLangueProvisoire;external dllPlan;
function GPphraseSansEtCommercial(numero:word):string;external dllPlan;
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;external dllPlan;
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;external dllPlan;
function GPInstalleTexteFigureNouvelle(nomComplet:string):boolean;external dllPlan;
function GEInstalleTexteFigureNouvelle(nomComplet:string):boolean;external dllEspace;
procedure expformTexte(DC:HDC;texte:Pchar;ht,vt:real);external dllPlan;
procedure imprimeFigureGeoplace;external dllPlan;
procedure GPconfigureImprimante;external dllPlan;
procedure GPmetAjourPrinter;external dllPlan;
function GPenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;external dllPlan;
function GEenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;external dllEspace;
procedure GPmetAjourFenetre(numFig:integer);external dllPlan;
procedure GEmetAjourFenetre(numFig:integer);external dllEspace;
function GPsauveFigureSous(numero:integer;nomInitial:string):pchar;external dllPlan;
function GEsauveFigureSous(numero:integer;nomInitial:string):pchar;external dllEspace;
function NomDuFichierAcharger(Filtre,titre:string):string;external dllPlan;

Procedure AppelAideGeoplanGeospace(h:THandle;Commande,NumeroItem:word);
procedure enregistreProprieteGeoplace(propriete,valeur:string);
function LitProprieteGeoplace(propriete:string):string;
function litLangueInstallationOuPrecedente:integer;
function droitDassociation:boolean;
implementation

Procedure AppelAideGeoplanGeospace(h:THandle;Commande,NumeroItem:word);
var nomFichierAide,nomCompletAide:string;nomLangue:chaine10;
begin with GPtableDesVariablesPartagees^ do begin
case langueEnCours of
	Anglais:nomLangue:='EN';
	Allemand:nomLangue:='DE';
  Italien:nomLangue:='IT';
	{Espagnol:nomLangue:='ES';}
  else nomLangue:='';end;
nomLangue:=nomLangue+'.hlp';
nomCompletAide:=dossierAideGeoplace+'GeoplanGeospace'+nomLangue;
{if not fileExists(nomCompletAide) then nomCompletAide:=dossierAideGeoplace+'Geoplace'+nomLangue;
if not fileExists(nomCompletAide) then nomCompletAide:=dossierAideGeoplace+'Geoplace.HLP';
if not fileExists(nomCompletAide) then nomCompletAide:='Geoplace.HLP';
if not fileExists(nomCompletAide) then
	nomCompletAide:=dossierAideGeoplace+'Geoplan-Geospace'+nomLangue;}
nomCompletAide:=nomCompletAide+#0;
WinHelp(h,@nomCompletAide[1],Commande,NumeroItem);
end;end;
{-----------------------------------------------------------------}
procedure enregistreProprieteGeoplace(propriete,valeur:string);
var cle:Hkey;resu:Dword;
begin propriete:=propriete+#0;valeur:=valeur+#0;
if regCreateKeyEx(HKEY_CURRENT_USER,'Software\Geoplace',0,@propriete[1],
	REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu)<>error_success then exit;
regSetValueEx(cle,@propriete[1],0,reg_sz,@valeur[1],length(valeur));
regCloseKey(cle);end;
{-----------------------------------------------------------------}
function LitProprieteGeoplace(propriete:string):string;
	var cle:Hkey;resu,resu2:Dword;lu:Pchar;
begin result:='';
if regOpenKeyEx(HKEY_CURRENT_USER,'Software\Geoplace',0,Key_Read,cle)<>error_success then
	exit;
propriete:=propriete+#0;
resu2:=255;getmem(lu,255);
if regQueryValueEx(cle,@propriete[1],nil,@resu,Pbyte(lu),@resu2)=error_success then
  result:=strpas(lu);
regCloseKey(cle);
freemem(lu,255);end;
{-----------------------------------------------------------------}
function litLangueInstallation:integer;
var texte:Pchar;nomComplet:string;
begin result:=Francais;
nomComplet:=GPtableDesVariablesPartagees^.dossierAideGeoplace+'GeoplanGeospace.ini';
if not fileExists(nomComplet) then exit;
getmem(texte,100);
if chargeTexte(nomComplet,texte,100)<>0 then begin freemem(texte,100);exit;end;
if strpos(texte,'=EN')<>nil then result:=Anglais
else if strpos(texte,'=DE')<>nil then result:=Allemand
else if strpos(texte,'=IT')<>nil then result:=Italien
else result:=Francais;
freemem(texte,100);
end;
{-----------------------------------------------------------------}
function litLangueInstallationOuPrecedente:integer;
var valProp:string;
begin result:=litLangueInstallation;
valProp:=LitProprieteGeoplace('Langue');if valProp='' then exit;
if valProp='EN' then result:=Anglais
else if valProp='DE' then result:=Allemand
else if valProp='IT' then result:=Italien
else result:=Francais;
end;
{-----------------------------------------------------------------}
function droitDassociation:boolean;
var cle:Hkey;resu:Dword;reussi:boolean;
begin reussi:=regCreateKeyEx(HKEY_CLASSES_ROOT,'Geoplan',0,
  	'',REG_OPTION_NON_VOLATILE,KEY_ALL_ACCESS,nil,cle,@resu)=error_success;
if reussi then regCloseKey(cle);result:=reussi;end;
{-----------------------------------------------------------------}
{function NomDuFichierAcharger(Filtre,titre:string):string;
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

begin end.
