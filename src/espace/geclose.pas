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
{version delphi du 27-10-2002}
unit GEclose;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,gcconst,Geconst,basetype,GPGEimpor,GEtype,
	GEcovex0,GEcovex2,GEconstr,GEpreDes,GEDesFig,GEmaillage,
	GEctexpr,GElibre,GEfrigo,GEmenu,GEsouris,GEfenCom,GEfenRap, Types, WinCompat;

procedure detruitFigure(var fig:PfigureGeospace);
{suffit pour une figure sans fenêtre}
{cette procédure convient pour une disparition définitive
et non pour une destruction d'une copie de sécurité}
procedure GEdetruitFigureMeme(numFig:integer); export;

implementation
uses GEfenMer;

procedure detruitFigure(var fig:PfigureGeospace);
var i:byte;
begin if fig<>nil then with fig^ do begin TX:='';CHEX:='';
if bitmapDeFond<>nil then begin bitmapDeFond.free;bitmapDeFond:=nil;end;
if blocImportFig<>nil then disposeBlocImport(fig);
if (fenetre<>0) and tempsActif then  KillTimer(fenetre,Timer_Id);
if fenetre<>0 then for i:=1 to NbOC do with OC[i] do
	if (code=cm_comRepetition)and(nuPC>0) then killTimer(fenetre,nuPC);
if dessinTournable<>nil then disposeDessinTournable(dessinTournable);
if tracesTournables<>nil then disposeTracesTournables(tracesTournables);
if blocAdessiner<>nil then disposeBlocDessin(blocAdessiner);
if blocConvexe<>nil then disposeBlocConvexe(blocConvexe);
if blocMaillages<>nil then disposeBlocMaillages(blocMaillages);
if blocLibre<>nil then disposeBlocLibre(blocLibre);
if blocSouris<>nil then disposeBlocSouris(fig);
abandonneSelection;
if blocPC<>nil then dispose(blocPC);
if commentaire<>nil then strDispose(Commentaire);
if paragrapheAexecutionDifferee<>nil then strdispose(paragrapheAexecutionDifferee);
if texteFaux<>nil then freemem(texteFaux,tailleMaxTexteFigure+1);texteFaux:=nil;
if tableDesVues<>nil then dispose(tableDesVues);
if leDialogue<>nil then dispose(LeDialogue);
videFrigosdeFigure(fig);dispose(fig);fig:=nil;
end;end;
{-----------------------------------------------------------------}
procedure GEdetruitFigureMeme(numFig:integer);{à utiliser pour une figure dans une fenêtre
	et non pour une figure sans fenêtre}
var i:byte;
begin if existeFigureDeNumero(numFig) then with tableDesFigures[numFig]^ do begin
if menuFigure<>0 then GEdetruitMenuFigure(numeroFigure);
with GPtableDesVariablesPartagees^ do if (fenetreCourrier=handleFenetreFigure)
  and(codeFenetreAnnexe<>0) then fermeFenetreAnnexe;
for i:=0 to 255 do KillTimer(fenetreCourrier,i);KillTimer(fenetreCourrier,Timer_id);
detruitFigure(tableDesfigures[numfig]);
end;end;
{-----------------------------------------------------------------}
begin end.









