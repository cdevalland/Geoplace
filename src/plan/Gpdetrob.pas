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
{version delphi du 11-10-2001}
unit Gpdetrob;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages, Types, WinCompat,BaseType,GCconst,GPconst,GPType,GPctExpr,GPconstr,GPctrl,GPDesFig;

procedure detruitSelectionParProgramme(fig:PfigureGeoplan;sel:byteSet);
function detruitSelection(fig:PfigureGeoplan;sel:byteSet):boolean;
function changeProtection(fig:PfigureGeoplan;sel:byteSet;proteger:boolean):boolean;
{-----------------------------------------------------------------}
implementation

uses GPfrigo;

procedure retireObjet(fig:PfigureGeoplan;num:byte);
var i,nu1,nu2:byte;j,k:word;newEnsSelectiontrace:byteSet;
	procedure dim(var n:byte);  begin if n>num then dec(n);end;
  procedure dimS(var n:byte);  begin if n=num then n:=0 else if n>num then dec(n);end;
begin with fig^ do begin
retireElementsObjet(fig,num);
for j:=1 to NbAN do dim(AN[j]);
for i:=premOC to NbOC do with OC[i] do begin dim(nuUL);dimS(numeroAimant);
  dimS(GD.numRouge);dimS(GD.numVert);dimS(GD.numBleu);
	if dessinable then dimS(nuCdr);end;
for j:=1 to NbEx do with EX[j] do if EXnoBC>0 then
	for k:=EXnuBC+3 to EXnuBC+2+BC[EXnuBC+1] do dim(BC[k]);
dimS(NlibreActif);dimS(numObjetAmodifier);
dimS(uniteDeLongueurEnCours);dimS(repereEnCours);
dimS(copieImpressionCadreDefaut);
if num in ensSelectionTrace then exclude(ensSelectionTrace,num);
if ensSelectionTrace<>[] then begin newEnsSelectionTrace:=[];
	for nu1:=4 to NbOC do if nu1 in ensSelectionTrace then
	begin nu2:=nu1;dim(nu2);include(newEnsSelectionTrace,nu2);end;
	ensSelectionTrace:=newEnsSelectionTrace;end;
dec(NbOC);for i:=num to NbOC do OC[i]:=OC[i+1];end;end;
{-----------------------------------------------------------------}
procedure detruitSelectionParProgramme(fig:PfigureGeoplan;sel:byteSet);
var i:byte;oui:boolean;
begin with fig^ do begin if sel=[] then exit;
completeAvecDescendants(fig,sel);
for i:=4 to NbOC do with OC[i] do
	if dessinable and(nuCdr in sel) then nuCdr:=0;
for i:=NbOC downTo premOC do if i in sel then retireObjet(fig,i);
if not ilyaDesAffichages(fig) then Ycloison:=0;
end;end;
{-----------------------------------------------------------------}
function detruitSelection(fig:PfigureGeoplan;sel:byteSet):boolean;
var i:byte;oui:boolean;codeErreur:word;
	procedure completeAvecDescendants(fig:PfigureGeoplan;var ens:byteSet);
	var i,j:byte;ante:byteSet;
	begin with fig^ do for i:=premOC to NbOC do if not(i in ens) then begin
	ensembleAntecedents(fig,i,ante);
	if (ante*ens<>[])and((OC[i].protege)or(OC[i].protegeSaufRedefinition)) then
		begin	j:=7; repeat inc(j) until j in ante*ens;
		nomConteste:=nomOCavecVec(j);
		codeErreur:=er_retraitAffectantProtege;
		afficheMessageErreurN(fenetre,codeErreur);
		detruitSelection:=false;exit;end;
	if ante*ens<>[] then include(ens,i);
	end;end;

begin with fig^ do begin detruitSelection:=true;
if sel=[] then begin detruitSelection:=false;exit;end;
codeErreur:=0;
completeAvecDescendants(fig,sel);
if codeErreur<>0 then exit;
if import then disposeBlocImport(fig);
if not metAuFrigo(fig,fig) then begin detruitSelection:=false;exit;end;
sauvegardeInutile:=false;
for i:=4 to NbOC do with OC[i] do
	if dessinable and(nuCdr in sel) then nuCdr:=0;
{if cadreParDefaut in sel then cadreParDefaut:=0;}
for i:=NbOC downTo premOC do if i in sel then retireObjet(fig,i);
if not ilyaDesAffichages(fig) then Ycloison:=0;
if import then newBlocImport(fig);
redessineBrutal(fig);figureModifiee:=true;end;end;
{-----------------------------------------------------------------}
function changeProtection(fig:PfigureGeoplan;sel:byteSet;proteger:boolean):boolean;
var i,j:byte;ensAnte:byteSet;
begin with fig^ do begin
if sel=[] then begin changeProtection:=false;exit;end;
changeProtection:=true;metAuFrigo(fig,fig);figureModifiee:=true;
for i:=1 to NbOC do if (i in sel) then
	OC[i].recoitBooleen(rb_protege,proteger);end;end;
{-----------------------------------------------------------------}
begin end.







