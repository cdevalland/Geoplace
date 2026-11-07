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
{version du 13-11-2002}
unit Preferences;
interface
uses
  Windows, FileCtrl,Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls,baseproc,gpeImpor,gcconst, Menus, CheckLst,baseType;

const
  suffPref='.cfg';
  {numéros des options dans le premier TcheckListBox}
  op_nouvelleFigureDuPlan=0;
  op_nouvelleFigureDeLespace=1;
  op_ouvrirFigureDuPlan=2;
  op_ouvrirFigureDeLespace=3;
  op_enregistrer=4;
  op_enregistrerSous=5;
  op_fermerLaFigureActive=6;
  op_imprimer=7;
  op_configurerLimprimante=8;
  op_enregistrerImage=9;
  op_cascade=10;
  op_mosaiqueHorizontale=11;
  op_mosaiqueVerticale=12;
  op_aidePlan=13;
  op_aideEspace=14;
  op_aPropos=15;
  op_aideGeoplanGeospace=16;
  op_Langues=17;
  op_figuresSurFondNoir=18;
  op_associer=19;
  op_preferences=20;
  op_barreDoutils=21;
  op_numeroOptionMaxAvecCompatibilite=21;
  op_numeroOptionMaxSansCompatibilite=21;
  {numéros des choix dans le second checkListBox}
  ch_interdireCreationDesHS=0;
  ch_ouvrirSurFondNoir=1;
  ch_monoFigure=2;
  ch_ouvrirSansBarreDoutils=3;
  ch_sansSauvegarde=4;
  ch_sansFichierRecent=5;
  ch_monoLogiciel=6;
  ch_autresChoixMax=6;

  NbFichiersRecentMax=4;

type
  TFenetrePreferences = class(TForm)
    BoiteFenetrePreferences: TPanel;
    CheckListOptionsMenu: TCheckListBox;
    LabelOptionsDeMenu: TLabel;
    LabelAutresChoix: TLabel;
    CheckListAutresChoix: TCheckListBox;
    CheckBoxDossierDeTravail: TCheckBox;
    EditDossierInitial: TEdit;
    boutonParcourir: TButton;
    LabelInfoNouvelle: TLabel;
    MainMenu1: TMainMenu;
    Fichier: TMenuItem;
    MenuItemOuvrir: TMenuItem;
    ItemEnregistrer: TMenuItem;
    ItemEnregistrerSous: TMenuItem;
    itemQuitter: TMenuItem;
    itemAide: TMenuItem;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure boutonParcourirClick(Sender: TObject);
    procedure CheckBoxDossierDeTravailClick(Sender: TObject);
    procedure itemAideClick(Sender: TObject);
    procedure ItemEnregistrerSousClick(Sender: TObject);
    procedure CheckListOptionsMenuClickCheck(Sender: TObject);
    procedure MenuItemOuvrirClick(Sender: TObject);
    procedure ItemEnregistrerClick(Sender: TObject);
    procedure itemQuitterClick(Sender: TObject);
  private
    { Déclarations privées}
    op_numeroOptionMaxEffectif:integer;
    texteFichierPreferences,texteInitial:ansiString;
    nomFichierPreferences:string;
    procedure adapteSelonLangue;
    procedure ecritFichierPreferences;
  public
    { Déclarations publiques}
  end;

procedure montreFenetrePreferences;
procedure fermeFenetrePreferences;
procedure appliqueFichierPreferences(nomComplet:string);
function fenetrePreferencesOuverte:boolean;

implementation
{$R *.DFM}
type
	PblocPreferences=^TblocPreferences;
  TblocPreferences=record
    langueLue:integer;
  	ensOptionsAretirer:byteSet;
  	ensAutresChoixAappliquer:byteSet;
    dossierDeTravail:string;
    fichierG2Wtrouve,fichierG3Wtrouve:boolean;
  	end;
var
  FenetrePreferences: TFenetrePreferences;
  fermetureParLexterieur:boolean;

function fenetrePreferencesOuverte:boolean;
begin result:=fenetrePreferences<>nil;end;

function litFichierPreferences(nomComplet:string;blocPreferences:PblocPreferences):boolean;
var texte,po,po2:Pchar;bout:string;res:integer;
  procedure ajOpSi(numeroOp,numeroPhr:integer);
  begin with blocPreferences^ do begin
  bout:=#13#10+GPphraseSansEtCommercial(numeroPhr)+#13#10+#0;
  if strpos(texte,@bout[1])<>nil then include(ensOptionsAretirer,numeroOp);
  end;end;
  procedure ajChSi(numeroOp,numeroPhr:integer);
  begin with blocPreferences^ do begin
  bout:=#13#10+GPphraseSansEtCommercial(numeroPhr)+#13#10+#0;
  if strpos(texte,@bout[1])<>nil then include(ensAutresChoixAappliquer,numeroOp);
  end;end;
begin with blocPreferences^ do begin result:=true;
ensOptionsAretirer:=[];ensAutresChoixAappliquer:=[];
dossierDeTravail:='';LangueLue:=0;
getmem(texte,50000);
if chargeTexte(nomComplet,texte,50000)<>0 then begin result:=false;exit;end;
{recherche de la langue}
if strpos(texte,'Geoplan-Geospace (FR)')<>nil then langueLue:=Francais
else if strpos(texte,'Geoplan-Geospace (DE)')<>nil then langueLue:=Allemand
else if strpos(texte,'Geoplan-Geospace (IT)')<>nil then langueLue:=Italien
else if strpos(texte,'Geoplan-Geospace (EN)')<>nil then langueLue:=Anglais
else begin result:=false;exit;end;
installeLangueProvisoire(langueLue);
{recherche des options à retirer}
ajOpSi(op_nouvelleFigureDuPlan,itemNouvelleFigureDuPlan);
ajOpSi(op_nouvelleFigureDeLespace,itemNouvelleFigureDeLespace);
ajOpSi(op_ouvrirFigureDuPlan,phrOuvrirUneFigureDuPlan);
ajOpSi(op_ouvrirFigureDeLespace,phrOuvrirUneFigureDeLespace);
ajOpSi(op_enregistrer,cm_FileSave);
ajOpSi(op_enregistrerSous,cm_FileSaveAs);
ajOpSi(op_fermerLaFigureActive,itemFermerFigureActiveGeoplace);
ajOpSi(op_imprimer,cm_PrintTexteEditeur);
ajOpSi(op_enregistrerImage,phrEnregistrerUneImage);
ajOpSi(op_configurerLimprimante,phrConfiguereImprimante);
ajOpSi(op_cascade,itemCascadeGeoplace);
ajOpSi(op_mosaiqueHorizontale,itemMosaiqueHGeoplace);
ajOpSi(op_mosaiqueVerticale,itemMosaiqueVGeoplace);
ajOpSi(op_aidePlan,itemAideGP32PourGeoplace);
ajOpSi(op_aideEspace,itemAideGE32PourGeoplace);
ajOpSi(op_aPropos,itemAproposGeoplace);
ajOpSi(op_aideGeoplanGeospace,itemAideGeoplace);
ajOpSi(op_Langues,itemLangueGeoplace);
ajOpSi(op_figuresSurFondNoir,phrFiguresSurFondNoir);
ajOpSi(op_associer,itemAssocierGeoplace);
ajOpSi(op_preferences,phrPreferences);
ajOpSi(op_barreDoutils,itemBarreDoutilsGeoplace);
if GPtableDesVariablesPartagees^.langueEnCours=francais then;
{if op_ouvrirFigureDeLespace in ensOptionsAretirer then
	exclude(ensOptionsAretirer,op_ouvrirFigureDuPlan);}
{recherche des autres choix}
ajChSi(ch_interdireCreationDesHS,phrPrefInterdireCreationDesHS);
ajChSi(ch_ouvrirSurFondNoir,phrPrefOuvrirFiguresSurFondNoir);
ajChSi(ch_monoFigure,phrPrefOuvrirUneSeuleFigureAlaFois);
ajChSi(ch_ouvrirSansBarreDoutils,phrPrefOuvrirSansBarreDoutils);
ajChSi(ch_sansSauvegarde,phrPrefSansMessageSauvegarde);
ajChSi(ch_sansFichierRecent,phrPrefSansFichierRecent);
ajChSi(ch_monoLogiciel,phrPrefInterdireMultiLancement);
{recherche du dossier de travail}
bout:=#13#10+GPphraseSansEtCommercial(phrDossierTravailInitial)+#13#10#0;
po:=strpos(texte,@bout[1]);
if po<>nil then begin
  inc(po,length(bout)-1);
  po2:=po;repeat inc(po2) until po2^ in [#13,#10,#0];
  po2^:=#0;
  dossierDeTravail:=strpas(po);
	end;
{recherche des figures nouvelles}
fichierG2Wtrouve:=FileExists(copy(nomComplet,1,length(nomComplet)-3)+'g2w');
fichierG3Wtrouve:=FileExists(copy(nomComplet,1,length(nomComplet)-3)+'g3w');
{remise en état}
desinstalleLangueProvisoire;
freemem(texte,50000);
end;end;
{-----------------------------------------------------------------}
procedure appliqueFichierPreferences(nomComplet:string);
var blocPreferences:PblocPreferences;
begin if not fileExists(nomComplet) then exit;
blocPreferences:=new(PblocPreferences);
if litFichierPreferences(nomComplet,blocPreferences) then
with GPtableDesVariablesPartagees^,blocPreferences^ do begin
  pref_ensembleOptionsAretirer:=ensOptionsAretirer;
  pref_autresChoix:=ensAutresChoixAappliquer;
  pref_dossierDeTravail:=dossierDeTravail;
  pref_langueLue:=langueLue;
  if fichierG2Wtrouve then begin
    nomComplet:=copy(nomComplet,1,length(nomComplet)-3)+'g2w';
		if not GPInstalleTexteFigureNouvelle(nomComplet)then
    	infoIcon(GPphraseDeNumero(phrFichierNonValide)+#13#10+nomComplet,
			GPphraseSansEtCommercial(itemNouvelleFigureDuPlan),mb_iconExclamation);
    end;
  if fichierG3Wtrouve then begin
		nomComplet:=copy(nomComplet,1,length(nomComplet)-3)+'g3w';
    if not GEInstalleTexteFigureNouvelle(nomComplet)then
    	infoIcon(GPphraseDeNumero(phrFichierNonValide)+#13#10+nomComplet,
			GPphraseSansEtCommercial(itemNouvelleFigureDeLespace),mb_iconExclamation);
    end;
	end;
dispose(blocPreferences);
end;
{-----------------------------------------------------------------}
procedure fermeFenetrePreferences;
begin fermetureParLexterieur:=true;
if fenetrePreferences<>nil then begin fenetrePreferences.Free;
  fenetrePreferences:=nil;fermetureParLexterieur:=false;end;
end;
{-----------------------------------------------------------------}
procedure montreFenetrePreferences;
begin
if fenetrePreferences<>nil then begin
	FenetrePreferences.Show;exit;end;
Application.CreateForm(TFenetrePreferences, FenetrePreferences);
with fenetrePreferences do begin
left:=0;top:=35;
color:=boiteFenetrePreferences.color;
nomFichierPreferences:='';
windows.setParent(handle,GPtableDesVariablesPartagees^.fenetreAccueilGeoplace);
show;
end;end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.adapteSelonLangue;
  procedure aj(numMenu,numSousMenu:integer);
  begin with checkListOptionsMenu do
  items.add(GPphraseSansEtCommercial(numMenu)+' / '
  	+GPphraseSansEtCommercial(numSousMenu));end;
begin
Fichier.caption:=GPphraseDeNumero(cm_fichier);
itemEnregistrer.caption:=GPphraseDeNumero(cm_fileSave);
itemEnregistrerSous.caption:=GPphraseDeNumero(cm_fileSaveAs);
MenuItemOuvrir.caption:=GPphraseDeNumero(itemOuvrir);
itemQuitter.caption:=GPphraseDeNumero(itemQuitterGeoplace);
itemAide.caption:='&'+GPphraseSansEtCommercial(cm_aideEditeur);
labelOptionsDeMenu.caption:=GPphraseDeNumero(phrOptionsDesMenus);
labelAutresChoix.caption:=GPphraseDeNumero(phrAutresChoix);
with checkListOptionsMenu do begin
  clear;
  aj(cm_fichier,itemNouvelleFigureDuPlan);
  aj(cm_fichier,itemNouvelleFigureDeLespace);
  aj(cm_fichier,phrOuvrirUneFigureDuPlan);
  aj(cm_fichier,phrOuvrirUneFigureDeLespace);
  aj(cm_fichier,cm_FileSave);
  aj(cm_fichier,cm_FileSaveAs);
  aj(cm_fichier,itemFermerFigureActiveGeoplace);
  aj(cm_fichier,cm_PrintTexteEditeur);
  aj(cm_fichier,phrConfiguereImprimante);
  aj(cm_fichier,phrEnregistrerUneImage);
  aj(itemFenetreGeoplace,itemCascadeGeoplace);
  aj(itemFenetreGeoplace,itemMosaiqueHGeoplace);
  aj(itemFenetreGeoplace,itemMosaiqueVGeoplace);
  aj(cm_AideEditeur,itemAideGP32PourGeoplace);
  aj(cm_AideEditeur,itemAideGE32PourGeoplace);
  aj(cm_AideEditeur,itemAproposGeoplace);
  aj(cm_AideEditeur,itemAideGeoplace);
  aj(itemOptionsGeoplace,itemLangueGeoplace);
  aj(itemOptionsGeoplace,phrFiguresSurFondNoir);
  aj(itemOptionsGeoplace,itemAssocierGeoplace);
  aj(itemOptionsGeoplace,phrPreferences);
  aj(itemOptionsGeoplace,itemBarreDoutilsGeoplace);
  if GPtableDesVariablesPartagees^.langueEnCours=francais then;
	end;
with checkListAutresChoix do begin
  items[ch_interdireCreationDesHS]:=GPphraseDeNumero(phrPrefInterdireCreationDesHS);
  items[ch_ouvrirSurFondNoir]:=GPphraseDeNumero(phrPrefOuvrirFiguresSurFondNoir);
  items[ch_monoFigure]:=GPphraseDeNumero(phrPrefOuvrirUneSeuleFigureAlaFois);
  items[ch_ouvrirSansBarreDoutils]:=GPphraseDeNumero(phrPrefOuvrirSansBarreDoutils);
  items[ch_sansSauvegarde]:=GPphraseDeNumero(phrPrefSansMessageSauvegarde);
  items[ch_sansFichierRecent]:=GPphraseDeNumero(phrPrefSansFichierRecent);
  items[ch_monoLogiciel]:=GPphraseDeNumero(phrPrefInterdireMultiLancement);
	end;
LabelInfoNouvelle.caption:=GPphraseDeNumero(phrVoirAideNouvelleFigure);
boutonParcourir.caption:=GPphraseDeNumero(motBoutonParcourir);
CheckBoxDossierDeTravail.caption:=GPphraseDeNumero(phrDossierTravailInitial);
caption:=GPphraseSansEtCommercial(phrPreferences);
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin canClose:=fermetureParLexterieur;if canClose then exit;
postMessage(GPtableDesVariablesPartagees^.fenetreAccueilGeoplace,
	wm_user+wm_fermeFenetrePreference,0,0);
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.FormShow(Sender: TObject);
var i:integer;
begin
if GPtableDesVariablesPartagees^.langueEnCours=francais then
	op_numeroOptionMaxEffectif:=op_numeroOptionMaxAvecCompatibilite else
	op_numeroOptionMaxEffectif:=op_numeroOptionMaxSansCompatibilite;
adapteSelonLangue;editDossierInitial.color:=grisCR;
editDossierInitial.font.color:=grisFR;
for i:=0 to op_numeroOptionMaxEffectif do checkListOptionsMenu.checked[i]:=true;
ecritFichierPreferences;texteInitial:=texteFichierPreferences;
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.boutonParcourirClick(Sender: TObject);
var repertoireChoisi:AnsiString;
begin
if editDossierInitial.text<>'' then repertoireChoisi:=editDossierInitial.text
  else repertoireChoisi:=repertoireEnCours;
if selectDirectory(GPphraseDeNumero(phrDossierTravailInitial),'',repertoireChoisi)
{(repertoireChoisi,[],0)}
then editDossierInitial.text:=repertoireChoisi;
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.CheckBoxDossierDeTravailClick(
  Sender: TObject);
begin
with editDossierInitial do begin
	enabled:=checkBoxDossierDeTravail.Checked;
	if enabled then color:=blancCR else color:=grisCR;
  if enabled then font.color:=noirFR else font.color:=grisFR;
  boutonParcourir.enabled:=enabled;
end;end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.itemAideClick(Sender: TObject);
begin AppelAideGeoplanGeospace(handle,HELP_INDEX,0);end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.ecritFichierPreferences;
var i:integer;trouve:boolean;
  procedure aj(ch:string);
  begin texteFichierPreferences:=texteFichierPreferences+ch;end;
  procedure ajN(numeroPhrase:integer);
  begin aj(#13#10+GPphraseSansEtCommercial(numeroPhrase));end;
  procedure ajOpSi(numeroOp,numeroPhr:integer);
  begin if not checkListOptionsMenu.checked[numeroOp] then ajN(numeroPhr);end;
  procedure ajChSi(numeroOp,numeroPhr:integer);
  begin if checkListAutresChoix.checked[numeroOp] then ajN(numeroPhr);end;
begin texteFichierPreferences:='Geoplan-Geospace (';
case GPtableDesVariablesPartagees^.langueEnCours of
	Anglais:aj('EN)'); Allemand:aj('DE)'); Italien:aj('IT)');
  else aj('FR)');end;
trouve:=false;
for i:=0 to op_numeroOptionMaxEffectif do if not checkListOptionsMenu.checked[i] then trouve:=true;
if trouve then begin aj(#13#10);
	ajN(phrOptionsDesMenusAretirer);
  ajOpSi(op_nouvelleFigureDuPlan,itemNouvelleFigureDuPlan);
  ajOpSi(op_nouvelleFigureDeLespace,itemNouvelleFigureDeLespace);
  ajOpSi(op_ouvrirFigureDuPlan,phrOuvrirUneFigureDuPlan);
  ajOpSi(op_ouvrirFigureDeLespace,phrOuvrirUneFigureDeLespace);
  ajOpSi(op_enregistrer,cm_FileSave);
  ajOpSi(op_enregistrerSous,cm_FileSaveAs);
  ajOpSi(op_fermerLaFigureActive,itemFermerFigureActiveGeoplace);
  ajOpSi(op_imprimer,cm_PrintTexteEditeur);
  ajOpSi(op_configurerLimprimante,phrConfiguereImprimante);
  ajOpSi(op_enregistrerImage,phrEnregistrerUneImage);
  ajOpSi(op_cascade,itemCascadeGeoplace);
  ajOpSi(op_mosaiqueHorizontale,itemMosaiqueHGeoplace);
  ajOpSi(op_mosaiqueVerticale,itemMosaiqueVGeoplace);
  ajOpSi(op_aidePlan,itemAideGP32PourGeoplace);
  ajOpSi(op_aideEspace,itemAideGE32PourGeoplace);
  ajOpSi(op_aPropos,itemAproposGeoplace);
  ajOpSi(op_aideGeoplanGeospace,itemAideGeoplace);
  ajOpSi(op_Langues,itemLangueGeoplace);
  ajOpSi(op_figuresSurFondNoir,phrFiguresSurFondNoir);
  ajOpSi(op_associer,itemAssocierGeoplace);
  ajOpSi(op_preferences,phrPreferences);
  ajOpSi(op_barreDoutils,itemBarreDoutilsGeoplace);
  if GPtableDesVariablesPartagees^.langueEnCours=francais then;
  end;
trouve:=false;
for i:=0 to ch_autresChoixMax do if checkListAutresChoix.checked[i] then trouve:=true;
if trouve then begin aj(#13#10);ajN(phrAutresChoix);
  ajChSi(ch_interdireCreationDesHS,phrPrefInterdireCreationDesHS);
  ajChSi(ch_ouvrirSurFondNoir,phrPrefOuvrirFiguresSurFondNoir);
  ajChSi(ch_monoFigure,phrPrefOuvrirUneSeuleFigureAlaFois);
  ajChSi(ch_ouvrirSansBarreDoutils,phrPrefOuvrirSansBarreDoutils);
  ajChSi(ch_sansSauvegarde,phrPrefSansMessageSauvegarde);
  ajChSi(ch_sansFichierRecent,phrPrefSansFichierRecent);
  ajChSi(ch_monoLogiciel,phrPrefInterdireMultiLancement);
	end;
if CheckBoxDossierDeTravail.checked and(editDossierInitial.text<>'') then begin
  aj(#13#10);ajN(phrDossierTravailInitial);
  aj(#13#10+editDossierInitial.text);
	end;
aj(#13#10#0);
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.ItemEnregistrerSousClick(Sender: TObject);
begin ecritFichierPreferences;
GPenregistreTexteSous(@texteFichierPreferences[1],nomFichierPreferences,'cfg');
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.CheckListOptionsMenuClickCheck(
  Sender: TObject);
begin with checkListOptionsMenu do begin
{interdire de retirer les deux "Ouvrir"}
{if selected[op_ouvrirFigureDuPlan] and not checked[op_OuvrirFigureDuPlan] then
	checked[op_OuvrirFigureDeLespace]:=true;
if selected[op_ouvrirFigureDeLespace] and not checked[op_OuvrirFigureDeLespace] then
	checked[op_OuvrirFigureDuPlan]:=true;}
end;end;
{------------------------------------------------------------------}
procedure TFenetrePreferences.MenuItemOuvrirClick(Sender: TObject);
var nomDuFichier:string;blocPreferences:PblocPreferences;i:integer;
begin nomDuFichier:=nomDuFichierAcharger(GPphraseDeNumero(phrFichierDInitialisations)
	+' ('+suffPref+')|*'+suffPref,GPphraseSansEtCommercial(itemOuvrir));
if nomDuFichier='' then exit;
blocPreferences:=new(PblocPreferences);
if litFichierPreferences(nomDuFichier,blocPreferences) then with blocPreferences^do begin
	nomFichierPreferences:=nomDuFichier;
  for i:=0 to op_numeroOptionMaxEffectif do
  	checkListOptionsMenu.checked[i]:=not (i in ensOptionsAretirer);
  for i:=0 to ch_autresChoixMax do
  	CheckListAutresChoix.checked[i]:=(i in ensAutresChoixAappliquer);
  if dossierDeTravail<>'' then begin
  	editDossierInitial.text:=dossierDeTravail;
    checkBoxDossierDeTravail.Checked:=true;
    CheckBoxDossierDeTravailClick(nil);
  	end;
	end;
if length(nomDuFichier)>63 then nomDuFichier:='...'+copy(nomDuFichier,length(nomDuFichier)-59,60);
caption:=GPphraseSansEtCommercial(phrPreferences)+' : '+nomDuFichier;
end;
{-----------------------------------------------------------------}
procedure TFenetrePreferences.ItemEnregistrerClick(Sender: TObject);
begin if nomFichierPreferences='' then begin ItemEnregistrerSousClick(Sender);exit;end;
ecritFichierPreferences;
if not GPenregistreTexte(@texteFichierPreferences[1],nomFichierPreferences) then
	ItemEnregistrerSousClick(Sender);
end;
{-----------------------------------------------------------------}



procedure TFenetrePreferences.itemQuitterClick(Sender: TObject);
begin
close;
end;

initialization
FenetrePreferences:=nil;
fermetureParLexterieur:=false;
finalization
end.
 