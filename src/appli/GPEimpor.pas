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

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

{unite d'importation pour Geoplan-Geospace}
interface
uses LCLIntf, LCLType, LMessages,sysutils,forms,baseType,BaseProc,GCconst,dialogs, Types, IniFiles, WinCompat, SurfaceDessin, TikzCommun;

const {dllPlan='GP32.DLL';dllEspace='GE32.DLL';{}
      dllPlan='Geoplan.dll';dllEspace='Geospace.dll';{}
function creeFigureGPPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;
function creeFigureGEPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;
procedure GEdetruitFigureMeme(numFig:integer);
procedure GPdetruitFigureMeme(numFig:integer);
procedure repeintFigureGEparNumero
	(numFig:integer;DCfourni:hDC);
procedure repeintFigureGPparNumero
	(numFig:integer;DCfourni:hDC);
function traiteMessageGEParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;
function traiteMessageGPParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;
function elementDeplacableSurvoleGP(numFig,X,Y:integer):integer;
function elementDeplacableSurvoleGE(numFig,X,Y:integer):integer;
procedure GPimporteMouvement(numFig:integer);
procedure GEimporteMouvement(numFig:integer);
function GPfigureModifiee(numero:integer):integer;
function GEfigureModifiee(numero:integer):integer;
function GPsauveFigure(numero:integer;nomDuFichier:Pchar):integer;
function GEsauveFigure(numero:integer;nomDuFichier:Pchar):integer;
procedure GEAfficheMenu(numero:integer);
procedure GPAfficheMenu(numero:integer);
{portage : double-clic sur un objet -> boîte de modification (vrai si un objet est sous le pointeur)}
function GEModifieObjetSouris(numero:integer;X,Y:integer):boolean;
function GPModifieObjetSouris(numero:integer;X,Y:integer):boolean;
function GPphraseDeNumero(numero:word):string;
function GEPhraseDeNumero(numero:word):string;
procedure GPmiseAjourMenus(numero:integer;blocMenus:PblocMenus);
procedure GPmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);
procedure GEmiseAjourMenus(numero:integer;blocMenus:PblocMenus);
procedure GEmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);
function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;
procedure GEappliqueLangue(langue:word);
procedure AppelAideGP32(h:THandle;Commande,NumeroItem:word);
procedure AppelAideGE32(h:THandle;Commande,NumeroItem:word);
procedure installeLangueProvisoire(langue:word);
procedure desinstalleLangueProvisoire;
function GPphraseSansEtCommercial(numero:word):string;
function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;
function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;
function GPInstalleTexteFigureNouvelle(nomComplet:string):boolean;
function GEInstalleTexteFigureNouvelle(nomComplet:string):boolean;
procedure expformTexte(DC:HDC;texte:Pchar;ht,vt:real);
procedure imprimeFigureGeoplace;
procedure GPconfigureImprimante;
procedure GPmetAjourPrinter;
function GPenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
{portage : dessin TikZ d'une figure du plan ou de l'espace}
procedure GPtailleTikz(numFig:integer;var largeur,hauteur:double);
function GPcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
procedure GEtailleTikz(numFig:integer;var largeur,hauteur:double);
function GEcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
function GEenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
procedure GPmetAjourFenetre(numFig:integer);
procedure GEmetAjourFenetre(numFig:integer);
function GPsauveFigureSous(numero:integer;nomInitial:string):pchar;
function GEsauveFigureSous(numero:integer;nomInitial:string):pchar;
function NomDuFichierAcharger(Filtre,titre:string):string;

Procedure AppelAideGeoplanGeospace(h:THandle;Commande,NumeroItem:word);
procedure enregistreProprieteGeoplace(propriete,valeur:string);
function LitProprieteGeoplace(propriete:string):string;
function litLangueInstallationOuPrecedente:integer;
function droitDassociation:boolean;
implementation
{portage : appels directs aux unités du projet, à la place des DLL d'origine}
uses Desexp, GEBase, GEDesFig, GEatome, GEcharge, GEclose, GEexeTex, GEmenu, GEposte, GEpremob, GEtexFig, GPBase, GPDesFig, GPatome, GPcharge, GPclose, GPctExpr, GPexeTex, GPfenMer, GPposte, GPpremob, GPtexFig, GpMenu, fenExpr, GEdialog, GPdialog;

function creeFigureGPPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;
begin result:=GPcharge.creeFigureGPPourFenetreExterne(fenetreExterne,nomComplet,couleurDuFond);end;

function creeFigureGEPourFenetreExterne(fenetreExterne:Hwnd;
	nomComplet:Pchar;couleurDuFond:TcolorRef):integer;
begin result:=GEcharge.creeFigureGEPourFenetreExterne(fenetreExterne,nomComplet,couleurDuFond);end;

procedure GEdetruitFigureMeme(numFig:integer);
begin GEclose.GEdetruitFigureMeme(numFig);end;

procedure GPdetruitFigureMeme(numFig:integer);
begin GPclose.GPdetruitFigureMeme(numFig);end;

procedure repeintFigureGEparNumero
	(numFig:integer;DCfourni:hDC);
begin GEDesFig.repeintFigureGEparNumero(numFig,DCfourni);end;

procedure repeintFigureGPparNumero
	(numFig:integer;DCfourni:hDC);
begin GPDesFig.repeintFigureGPparNumero(numFig,DCfourni);end;

function traiteMessageGEParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;
begin result:=GEposte.traiteMessageGEParNumero(numFig,tmsg);end;

function traiteMessageGPParNumero
	(numFig:integer;var tmsg:Tmessage):boolean;
begin result:=GPposte.traiteMessageGPParNumero(numFig,tmsg);end;

function elementDeplacableSurvoleGP(numFig,X,Y:integer):integer;
begin result:=GPposte.elementDeplacableSurvoleGP(numFig,X,Y);end;

function elementDeplacableSurvoleGE(numFig,X,Y:integer):integer;
begin result:=GEposte.elementDeplacableSurvoleGE(numFig,X,Y);end;

procedure GPimporteMouvement(numFig:integer);
begin GPpremob.GPimporteMouvement(numFig);end;

procedure GEimporteMouvement(numFig:integer);
begin GEpremob.GEimporteMouvement(numFig);end;

function GPfigureModifiee(numero:integer):integer;
begin result:=GPtexFig.GPfigureModifiee(numero);end;

function GEfigureModifiee(numero:integer):integer;
begin result:=GEtexFig.GEfigureModifiee(numero);end;

function GPsauveFigure(numero:integer;nomDuFichier:Pchar):integer;
begin result:=GPtexFig.GPsauveFigure(numero,nomDuFichier);end;

function GEsauveFigure(numero:integer;nomDuFichier:Pchar):integer;
begin result:=GEtexFig.GEsauveFigure(numero,nomDuFichier);end;

procedure GEAfficheMenu(numero:integer);
begin GEmenu.GEAfficheMenu(numero);end;

procedure GPAfficheMenu(numero:integer);
begin GpMenu.GPAfficheMenu(numero);end;

function GEModifieObjetSouris(numero:integer;X,Y:integer):boolean;
begin result:=GEdialog.GEModifieObjetSouris(numero,X,Y);end;

function GPModifieObjetSouris(numero:integer;X,Y:integer):boolean;
begin result:=GPdialog.GPModifieObjetSouris(numero,X,Y);end;

function GPphraseDeNumero(numero:word):string;
begin result:=GPBase.GPphraseDeNumero(numero);end;

function GEPhraseDeNumero(numero:word):string;
begin result:=GEBase.GEPhraseDeNumero(numero);end;

procedure GPmiseAjourMenus(numero:integer;blocMenus:PblocMenus);
begin GpMenu.GPmiseAjourMenus(numero,blocMenus);end;

procedure GPmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);
begin GpMenu.GPmiseAjourBoutons(numero,blocBoutons);end;

procedure GEmiseAjourMenus(numero:integer;blocMenus:PblocMenus);
begin GEmenu.GEmiseAjourMenus(numero,blocMenus);end;

procedure GEmiseAjourBoutons(numero:integer;blocBoutons:PblocBoutons);
begin GEmenu.GEmiseAjourBoutons(numero,blocBoutons);end;

function GPTableDesVariablesPartagees:PtableDesVariablesPartagees;
begin result:=GPctExpr.GPTableDesVariablesPartagees;end;

procedure GEappliqueLangue(langue:word);
begin GEatome.GEappliqueLangue(langue);end;

procedure AppelAideGP32(h:THandle;Commande,NumeroItem:word);
begin GPatome.AppelAideGP32(h,Commande,NumeroItem);end;

procedure AppelAideGE32(h:THandle;Commande,NumeroItem:word);
begin GEatome.AppelAideGE32(h,Commande,NumeroItem);end;

procedure installeLangueProvisoire(langue:word);
begin GPatome.installeLangueProvisoire(langue);end;

procedure desinstalleLangueProvisoire;
begin GPatome.desinstalleLangueProvisoire;end;

function GPphraseSansEtCommercial(numero:word):string;
begin result:=GPatome.GPphraseSansEtCommercial(numero);end;

function GPEnregistreTexteSous(texte:pchar;NomDorigine,suffixe:string):string;
begin result:=GPatome.GPEnregistreTexteSous(texte,NomDorigine,suffixe);end;

function GPEnregistreTexte(texte:pchar;NomComplet:string):boolean;
begin result:=GPatome.GPEnregistreTexte(texte,NomComplet);end;

function GPInstalleTexteFigureNouvelle(nomComplet:string):boolean;
begin result:=GPexeTex.GPInstalleTexteFigureNouvelle(nomComplet);end;

function GEInstalleTexteFigureNouvelle(nomComplet:string):boolean;
begin result:=GEexeTex.GEInstalleTexteFigureNouvelle(nomComplet);end;

procedure expformTexte(DC:HDC;texte:Pchar;ht,vt:real);
begin Desexp.expformTexte(SurfaceDe(DC),texte,ht,vt);end;

procedure imprimeFigureGeoplace;
begin fenExpr.imprimeFigureGeoplace;end;

procedure GPconfigureImprimante;
begin GPfenMer.GPconfigureImprimante;end;

procedure GPmetAjourPrinter;
begin fenExpr.GPmetAjourPrinter;end;

function GPenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
begin result:=GPDesFig.GPenregistreImageFigure(numFig,NomFichImage);end;

procedure GPtailleTikz(numFig:integer;var largeur,hauteur:double);
begin GPDesFig.GPtailleTikz(numFig,largeur,hauteur);end;

function GPcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
begin result:=GPDesFig.GPcodeTikz(numFig,options);end;

procedure GEtailleTikz(numFig:integer;var largeur,hauteur:double);
begin GEDesFig.GEtailleTikz(numFig,largeur,hauteur);end;

function GEcodeTikz(numFig:integer;const options:TOptionsTikz):ansistring;
begin result:=GEDesFig.GEcodeTikz(numFig,options);end;

function GEenregistreImageFigure(numFig:integer;NomFichImage:Pchar):boolean;
begin result:=GEDesFig.GEenregistreImageFigure(numFig,NomFichImage);end;

procedure GPmetAjourFenetre(numFig:integer);
begin GPDesFig.GPmetAjourFenetre(numFig);end;

procedure GEmetAjourFenetre(numFig:integer);
begin GEDesFig.GEmetAjourFenetre(numFig);end;

function GPsauveFigureSous(numero:integer;nomInitial:string):pchar;
begin result:=GPtexFig.GPsauveFigureSous(numero,nomInitial);end;

function GEsauveFigureSous(numero:integer;nomInitial:string):pchar;
begin result:=GEtexFig.GEsauveFigureSous(numero,nomInitial);end;

function NomDuFichierAcharger(Filtre,titre:string):string;
begin result:=GPatome.NomDuFichierAcharger(Filtre,titre);end;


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
{portage : les propriétés de Geoplace (clé de registre HKCU\Software\Geoplace sous
 Windows) sont rangées dans un fichier texte, section [Geoplace], dans le dossier de
 configuration de l'utilisateur :
   Linux   : ~/.config/Geoplace/Geoplace.ini
   Windows : %LOCALAPPDATA%\Geoplace\Geoplace.ini
   (dossier parent donné par GetAppConfigDir de FPC ; le nom est fixé ici, car
   GetAppConfigDir le tire du titre de l'application, qui porte un accent)}
function FichierProprietes:ansistring;
begin result:=ExtractFilePath(ExcludeTrailingPathDelimiter(GetAppConfigDir(false)))+'Geoplace';
ForceDirectories(result);
result:=IncludeTrailingPathDelimiter(result)+'Geoplace.ini';end;

procedure enregistreProprieteGeoplace(propriete,valeur:string);
var ini:TIniFile;
begin try ini:=TIniFile.Create(FichierProprietes);
  try ini.WriteString('Geoplace',propriete,valeur);finally ini.Free;end;
except end;{une préférence non enregistrée ne doit pas bloquer le logiciel}
end;
{-----------------------------------------------------------------}
function LitProprieteGeoplace(propriete:string):string;
var ini:TIniFile;
begin result:='';
try ini:=TIniFile.Create(FichierProprietes);
  try result:=ini.ReadString('Geoplace',propriete,'');finally ini.Free;end;
except end;
end;
{-----------------------------------------------------------------}
function litLangueInstallation:integer;
var texte:Pchar;nomComplet:string;
begin result:=Francais;
nomComplet:=GPtableDesVariablesPartagees^.dossierAideGeoplace+'Geoplace.ini';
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
begin result:=false;{portage : l'association des fichiers .g2w et .g3w est confiée à
 l'installeur de chaque système (phase 10)}end;
{-----------------------------------------------------------------}
{function NomDuFichierAcharger(Filtre,titre:string):string;
var OpenDialog:TOpenDialog;reussi:boolean;
begin result:='';OpenDialog:=TOpenDialog.Create(nil);
OpenDialog.Filter := FiltreToutesCasses(Filtre);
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
