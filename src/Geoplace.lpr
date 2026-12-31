{ Projet unique de Géoplace (portage de Geoplan-Geospace) : coquille (appli), Geoplan (plan), Geospace (espace)
  et unités communes, réunis pour la conversion Lazarus (phase 4 du portage).
  Liste des unités = union de celles des trois projets Delphi d'origine :
  appli/GeoplanGeospace.dpr, plan/geoplan.dpr, espace/Geospace.dpr. }
program Geoplace;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

uses
  Forms, Graphics,
  LCLIntf, LCLType, LMessages, Types, WinCompat, Interfaces,
  {$IFDEF LCLQt6}qt6, qtobjects,{$ENDIF}{IconeToutesTailles}
  SysUtils, LazUTF8,
  InstanceUnique in 'appli/InstanceUnique.pas',
  Releve in 'appli/Releve.pas',
  Verification in 'commun/Verification.pas',
  SurfaceDessin in 'commun/SurfaceDessin.pas',
  SurfaceBGRA in 'commun/SurfaceBGRA.pas',
  EcritureEMF in 'commun/EcritureEMF.pas',
  SurfaceSVG in 'commun/SurfaceSVG.pas',
  GfenPrin in 'appli/GfenPrin.pas',
  Gfenetre in 'appli/Gfenetre.pas',
  GPEimpor in 'appli/GPEimpor.pas',
  Preferences in 'appli/Preferences.pas',
  baseProc in 'commun/BaseProc.pas',
  BaseType in 'commun/basetype.pas',
  gcconst in 'commun/gcconst.pas',
  infobj in 'plan/infobj.pas',
  GPBase in 'plan/GPBase.pas',
  DesExp in 'plan/Desexp.pas',
  desText in 'plan/Destext.pas',
  EcritMath in 'plan/EcritMath.pas',
  fenExpr in 'plan/fenExpr.pas',
  GPanobj in 'plan/GPAnobj.pas',
  GPatome in 'plan/gpatome.pas',
  GPBasCal in 'commun/GPbasCal.pas',
  Arbana in 'plan/Arbana.pas',
  gpexetes in 'plan/gpexetes.pas',
  GPclose in 'plan/gpclose.pas',
  GPconstr in 'plan/GPconstr.pas',
  GPcreObj in 'plan/gpcreobj.pas',
  GPctExpr in 'plan/gpctexpr.pas',
  GPctrl in 'plan/gpctrl.pas',
  GPDesFig in 'plan/GPDesFig.pas',
  GPcurseur in 'plan/GPcurseur.pas',
  TexteLatex in 'plan/TexteLatex.pas',
  TikzCommun in 'commun/TikzCommun.pas',
  ExportTikz in 'plan/ExportTikz.pas',
  ExportTikzEspace in 'espace/ExportTikzEspace.pas',
  GPDeTest in 'plan/GPDeTest.pas',
  gpdetrob in 'plan/Gpdetrob.pas',
  GPdialog in 'plan/GPdialog.pas',
  GPEdit in 'plan/GPEdit.pas',
  GPensCm in 'plan/Gpenscm.pas',
  GPExeCom in 'plan/GPexeCom.pas',
  GPcharge in 'plan/gpcharge.pas',
  GPRaPour in 'plan/gprapour.pas',
  GPExist in 'plan/GPExist.pas',
  GPFenCom in 'plan/gpfencom.pas',
  GPFenFig in 'plan/GPFenFig.pas',
  GPfenRap in 'plan/GPfenRap.pas',
  GPfrigo in 'plan/gpfrigo.pas',
  GPinterf in 'plan/gpinterf.pas',
  GpMenu in 'plan/gpmenu.pas',
  GPmodele in 'plan/gpmodele.pas',
  GpNumero in 'plan/GPnumero.pas',
  GPobjCli in 'plan/GPobjcli.pas',
  GPposte in 'plan/gpposte.pas',
  GPpreDes in 'plan/gppredes.pas',
  GPpreMob in 'plan/GPpremob.pas',
  GPexeTex in 'plan/gpexetex.pas',
  GPtype in 'plan/GPType.pas',
  GPSelect in 'plan/gpselect.pas',
  GPsouris in 'plan/gpsouris.pas',
  GPstyle in 'plan/GPstyle.pas',
  GPTest in 'plan/Gptest.pas',
  GPtexFig in 'plan/GPtexFig.pas',
  GPtriMen in 'plan/gptrimen.pas',
  MsgBx in 'plan/MsgBx.pas',
  GPfenMer in 'plan/GPfenMer.pas',
  fenEditExpr in 'plan/fenEditExpr.pas',
  fenEditTM in 'plan/fenEditTM.pas',
  GPfonction in 'plan/GPfonction.pas',
  GPtabVal in 'plan/gptabval.pas',
  GPValFon in 'plan/GPValFon.pas',
  Partiesr in 'plan/Partiesr.pas',
  GPchainesAnglais in 'plan/GPChainesAnglais.pas',
  GPchainesFrancais in 'plan/GPchainesFrancais.pas',
  GPconst in 'plan/gpconst.pas',
  GPchainesAllemand in 'plan/GPchainesAllemand.pas',
  GPexeclig in 'plan/GPexeclig.pas',
  GPEditCom in 'plan/gpeditcom.pas',
  GPHisto in 'plan/Gphisto.pas',
  GPchainesItalien in 'plan/GPchainesItalien.pas',
  GEAnim in 'espace/GEAnim.pas',
  GEanobj in 'espace/GEanobj.pas',
  GEatome in 'espace/geatome.pas',
  GEBasCal in 'espace/Gebascal.pas',
  GEBase in 'espace/GEBase.pas',
  GEcharge in 'espace/GEcharge.pas',
  GEclose in 'espace/geclose.pas',
  GEconst in 'espace/Geconst.pas',
  Geconstr in 'espace/GEconstr.pas',
  GEcovex0 in 'espace/GEcovex0.pas',
  GEcovex2 in 'espace/GEcovex2.pas',
  GEcreObj in 'espace/GEcreobj.pas',
  GEctExpr in 'espace/gectexpr.pas',
  GEctrl in 'espace/gectrl.pas',
  GEDesFig in 'espace/GEDesFig.pas',
  GEcurseur in 'espace/GEcurseur.pas',
  GEDeTest in 'espace/gedetest.pas',
  gedetrob in 'espace/gedetrob.pas',
  GEdialog in 'espace/gedialog.pas',
  GEEdit in 'espace/geedit.pas',
  GEensCm in 'espace/geenscm.pas',
  GEExecLig in 'espace/GEExecLig.pas',
  GEExeCom in 'espace/GEexeCom.pas',
  geexetes in 'espace/GEexetes.pas',
  GEexeTex in 'espace/geexetex.pas',
  GEFenCom in 'espace/gefencom.pas',
  GEFenFig in 'espace/gefenfig.pas',
  GEfenMer in 'espace/gefenmer.pas',
  GEfenRap in 'espace/GEfenRap.pas',
  GEfrigo in 'espace/gefrigo.pas',
  GEinterf in 'espace/GEinterF.pas',
  GElibre in 'espace/gelibre.pas',
  GEMenu in 'espace/GEmenu.pas',
  GeNumero in 'espace/genumero.pas',
  GEobjCli in 'espace/GEobjCli.pas',
  GEposte in 'espace/GEposte.pas',
  Geprecon in 'espace/GEprecon.pas',
  GEPreDes in 'espace/GEpreDes.pas',
  GEpreMob in 'espace/GEpremob.pas',
  GERaPour in 'espace/GERaPour.pas',
  GESelect in 'espace/GESelect.pas',
  GEsouris in 'espace/gesouris.pas',
  GEstyle in 'espace/GEstyle.pas',
  GETest in 'espace/geTest.pas',
  GEreponse in 'espace/GEreponse.pas',
  GEtexFig in 'espace/getexfig.pas',
  GEtriMen in 'espace/getrimen.pas',
  GEtronc in 'espace/getronc.pas',
  GEtype in 'espace/getype.pas',
  GPGEimpor in 'espace/GPGEimpor.pas',
  gefonction in 'espace/gefonction.pas',
  gemodele in 'espace/gemodele.pas',
  GEtabVal in 'espace/getabval.pas',
  GEValFon in 'espace/gevalfon.pas',
  GEChainesAnglais in 'espace/GEChainesAnglais.pas',
  GEchainesFrancais in 'espace/GEchainesFrancais.pas',
  GEEditCom in 'espace/GEEditCom.pas',
  GEchainesAllemand in 'espace/GEChainesAllemand.pas',
  GEmaillage in 'espace/GEmaillage.pas',
  GEhisto in 'espace/GEhisto.pas',
  GEchainesItalien in 'espace/GEchainesItalien.pas';
{$R *.res}
{$IFDEF LCLQt6}
{portage : Lazarus ne donne à Qt que l'image de 32 points de l'icône, floue dans une grande barre
 des tâches ; on y ajoute les autres tailles. À appeler avant la création des fenêtres.}
procedure IconeToutesTailles;
var i:integer;grande:QIconH;une:HICON;image:QPixmapH;t:TSize;
begin
if Application.BigIconHandle=0 then exit;
grande:=TQtIcon(Application.BigIconHandle).Handle;
with TIcon.Create do try
  Assign(Application.Icon);
  for i:=0 to Count-1 do begin
    Current:=i;t.cx:=Width;t.cy:=Height;
    if t.cx<>32 then begin
      une:=ReleaseHandle;{l'image de cette taille}
      image:=QPixmap_create();
      QIcon_pixmap(TQtIcon(une).Handle,image,@t);
      QIcon_addPixmap(grande,image);
      QPixmap_destroy(image);DestroyIcon(une);end;
    end;
  finally free;end;
QApplication_setWindowIcon(grande);
end;
{$ENDIF}
var nomFic:string;i:integer;suff:string;
begin
{portage : le mutex Windows et le message à la fenêtre déjà ouverte sont remplacés
 par l'unité InstanceUnique (AdvancedIPC de FPC). Comportement d'origine : un fichier
 de figure est toujours ouvert par l'instance déjà lancée ; sans fichier, une seconde
 instance n'est lancée que si la préférence MultiLancement ne vaut pas « Non ».}
if AutreInstanceActive then begin
  nomFic:=ParamStrUTF8(1);{voir GfenPrin}
  if nomFic<>'' then for i:=2 to paramCount do nomFic:=nomFic+' '+ParamStrUTF8(i);
  if nomFic<>'' then suff:=majuscule(copy(nomFic,length(nomFic)-3,4)) else suff:='';
  if (suff='.G2W')or(suff='.G3W') then begin
    if EnvoieAAutreInstance(ExpandFileName(nomFic)) then exit;end
  else if litProprieteGeoplace('MultiLancement')='Non' then begin
    if EnvoieAAutreInstance('') then exit;end;
	end;
if not (AppInitialized in Application.Flags) then Application.Initialize;{déjà fait sous Windows (GPfenMer)}
DetourneErreurs;{voir Verification}
Application.Title:='Géoplace';{portage : nom du programme porté (barre des tâches)}
{$IFDEF LCLQt6}IconeToutesTailles;{$ENDIF}
Application.CreateForm(TFenetrePrincipale, FenetrePrincipale);
  Application.Run;end.
