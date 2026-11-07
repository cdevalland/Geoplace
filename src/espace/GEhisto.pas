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
{version du 04-10-2002}
unit GEhisto;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages, Types, WinCompat,BaseProc,basetype,gcconst,GEnumero,GEtype,GEpreDes,GEDesFig,GEanobj,GEmenu,
	GEatome,GEcovex2;

procedure basculeHistorique(fig:PfigureGeospace);
procedure avanceHistorique(fig:PfigureGeospace);
procedure reculeHistorique(fig:PfigureGeospace);

implementation


procedure basculeHistorique(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
if historiqueEnCours then begin historiqueEnCours:=false;miseAjourFenetre(fig);
	actualiseMenuFigure(fig);exit;end;
{préparation de la liste des objets devant figurer dans l'historique}
NbListeHistorique:=0;
for i:=premOC to NbOC do if (OC[i].genre<>ge_commande)
	and not OC[i].accesInterdit then begin
	inc(NbListeHistorique);listeHistorique[NbListeHistorique]:=i;end;
if NbListeHistorique<1 then begin
  info(PhraseDeNumero(PhrSuppAucunObjet),PhraseDeNumero(MotEditWndsErreur));
	exit;end;
posDansListeHistorique:=1;historiqueEnCours:=true;
prepareObjetsCachants(fig);prepareDessinEcran(fig);miseAjourFenetre(fig);
actualiseMenuFigure(fig);end;end;
{-----------------------------------------------------------------}
procedure avanceHistorique(fig:PfigureGeospace);
begin with fig^ do begin if not historiqueEnCours then exit;
if posDansListeHistorique=NbListeHistorique then exit;
inc(posDansListeHistorique);
prepareObjetsCachants(fig);prepareDessinEcran(fig);miseAjourFenetre(fig);
end;end;
{-----------------------------------------------------------------}
procedure reculeHistorique(fig:PfigureGeospace);
begin with fig^ do begin if not historiqueEnCours then exit;
if posDansListeHistorique=1 then exit;
dec(posDansListeHistorique);
prepareObjetsCachants(fig);prepareDessinEcran(fig);miseAjourFenetre(fig);end;end;
{-----------------------------------------------------------------}
begin end.
