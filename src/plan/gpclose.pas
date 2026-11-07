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
{version delphi du 09-10-2002}
unit GPclose;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages, Types, WinCompat,SysUtils,GCconst,GPconst,baseType,BaseProc,fenExpr,GPatome,GPType,
	GPconstr,GPDesFig,GPctexpr,GPfrigo,GPmodele,GPfenCom,GPfenRap,GPfonction;

procedure detruitFigure(var fig:PfigureGeoplan);
procedure GPdetruitFigureMeme(numFig:integer); export;

implementation

uses GPdialog,GPrapour,GPfenMer;
{-----------------------------------------------------------------}
procedure detruitFigure(var fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin disposeBlocDessin(blocAdessiner);abandonneSelection;
if bitmapDeFond<>nil then begin bitmapDeFond.free;bitmapDeFond:=nil;end;
if blocImportFig<>nil then disposeBlocImport(fig);
if blocPC<>nil then dispose(blocPC);
if texteFaux<>nil then freemem(texteFaux,tailleMaxTexteFigure+1);
if commentaire<>nil then strdispose(Commentaire);
if paragrapheAexecutionDifferee<>nil then strdispose(paragrapheAexecutionDifferee);
if tracesArafraichir<>nil then disposeTracesArafraichir(fig);
if blocFonctions<>nil then disposeBlocFonction(blocFonctions);
if (fenetre<>0) and tempsActif then  KillTimer(fenetreCourrier,Timer_Id);
if fenetre<>0 then for i:=1 to NbOC do with OC[i] do
	if (code=cm_comRepetition)and(nuPC>0) then killTimer(fenetreCourrier,nuPC);
if blocModeles<>nil then disposeBlocModeles(fig);
TX:='';CHEX:='';
end;
videFrigosdeFigure(fig);
dispose(fig);fig:=nil;end;
{-----------------------------------------------------------------}
procedure GPdetruitFigureMeme(numFig:integer);
var i:byte;
begin if existeFigureDeNumero(numFig) then with tableDesFigures[numFig]^ do
begin if menuFigure<>0 then nettoieMenu(menuFigure);
with tableDesVariablesPartagees^ do if (fenetreCourrier=handleFenetreFigure)
  and(codeFenetreAnnexe<>0)
	then fermeFenetreAnnexe;
for i:=0 to 255 do KillTimer(fenetreCourrier,i);KillTimer(fenetreCourrier,Timer_id);
detruitFigure(tableDesfigures[numfig]);
end;end;
{-----------------------------------------------------------------}
begin end.









