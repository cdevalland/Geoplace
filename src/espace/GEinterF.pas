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
{version Delphi du 02-01-2003}
unit GEinterf;
interface

uses Windows,SysUtils,GCconst,GEconst,baseType,baseProc,GEensCm,GENumero,GEtype,GPbasCal,
	GEatome,GEconstr,GEcovex0,GEpreDes,GEdesFig,GECtExpr,GEctrl,GEcreObj,GEanObj,GEmodele;

{concerne le style}
procedure ModifieStyleObjet(fig:PfigureGeospace;i:byte);export;
procedure ModifieStyleSelection(fig:PfigureGeospace);
{concerne les les saisies}
procedure initDialogueBoiteSaisie(Figure:PfigureGeospace);export;
procedure LibereDialogueFigure(figure:PfigureGeospace);export;
procedure AjouteLigneDialogueFigure(figure:PfigureGeospace;ST:string);export;
procedure PrepareExpressionDialogueFigure(figure:PfigureGeospace;
		var correct:boolean);export;
procedure prepareDonneesObjetAModifier(fig:PfigureGeospace);
{-----------------------------------------------------------------}
implementation

procedure ModifieStyleSelection(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
for i:=1 to NbOC do if (i in ensembleSelectionne) then with OC[i] do begin
	GD.recoitStyle(styleSelectionne);
	if (genre=ge_courbe)and(styleSelectionne in [sty_dessine,Sty_ContinuFin,Sty_ContinuEpais])
   then construitObjet(fig,i);end;
figureModifiee:=true;redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
procedure ModifieStyleObjet(fig:PfigureGeospace;i:byte);
begin with fig^,OC[i] do begin
figureModifiee:=true;
GD.recoitStyle(styleSelectionne);
if (styleSelectionne=sty_dessine)and(genre=ge_courbe) then construitObjet(fig,i);
redessineBrutal(fig);
end;end;
{-----------------------------------------------------------------}
function ListeDesReperesDeLaFigure(fig:PfigureGeospace):mot;
var i:word;m:mot;
begin with fig^ do begin
if (repereEnCours=0)or OC[repereEnCours].accesInterdit then repereEnCours:=4;
m:=nomOC(RepereEnCours);
if repereEnCours<>numRxyz then m:=m+';'+nomOC(numRxyz);
for i:=premOC to NbOC do if i<>RepereEnCours then with OC[i] do
	if not accesInterdit and(code=cm_Repere) then m:=m+';'+nomOC(i);
listeDesReperesDeLaFigure:=m;end;end;
{-----------------------------------------------------------------}
function listeUnitesDeLongueurDeLaFigure(fig:PfigureGeospace):mot;
var i:word;m:mot;
begin with fig^ do begin
if (commandePrecedente=cm_modifierDupliquer) then with OC[numObjetAmodifier] do
	if (code in ensCmAvecUniteDeLongueurPossible)and(nuUL<>0) then begin
  m:=nomOC(nuUL);
  for i:=1 to NbOC do if i<>nuUL then with OC[i] do
			if not accesInterdit and(code=cm_UniteDeLongueur) then m:=m+';'+nomOC(i);
  result:=m;exit;end;
if (UniteDeLongueurEnCours=0)or OC[UniteDeLongueurEnCours].accesInterdit
	then UniteDeLongueurEnCours:=numUxyz;
m:=nomOC(UniteDeLongueurEnCours);
if uniteDeLongueurEnCours<>numUxyz then m:=m+';'+nomOC(numUxyz);
for i:=premOC to NbOC do if i<>UniteDeLongueurEnCours then with OC[i] do
			if not accesInterdit and(code=cm_UniteDeLongueur) then m:=m+';'+nomOC(i);
listeUnitesDeLongueurDeLaFigure:=m;end;end;
{-----------------------------------------------------------------}
{***** concerne les boites de saisie *************}
{-----------------------------------------------------------------}
procedure PrepareDonneesComboBox2Copier(figure:PfigureGeospace);
var Texte:string;
begin	with figure^,LeDialogue^,lDlg[nbLignes+1] do begin
invite:=phrInvUniteDeReference;
texte:=phraseDeNumero(phrLargeurFenetre);
Reponse:=phraseDeNumero(phrUniteUxyz);
if copieImpressionLargeurImageDefaut then Reponse:=texte+';'+Reponse
	else Reponse:=Reponse+';'+texte;
end;end;
{-----------------------------------------------------------------}
procedure PrepareDonneesParametresPilotage(figure:PfigureGeospace);
var Texte:string;
{...............}
function TextRep:mot;
{on regarde si on affiche l'ancienne expression du pas : c-a-d dans le cas où
la valeur actuelle du pas est encore la valeur de l'expression, sinon on prend
 comme nouvelle expression la chaine de la valeur du pas}
var text:mot;coderr:word;valText,pasActuel:real;
begin with figure^, OC[nLibreActif] do begin
	if code in [cm_variableReelle,cm_variableEntiere] then
		text:=TexteExpression(figure,EX3(NlibreActif),false)
	else text:=TexteExpression(figure,EX1(NlibreActif),false);
	calculValeurDonnee(figure,text,2,valText,coderr);
	PasActuel:=CR[nuCR+noCr-1];
	if abs(valText-PasActuel)>0.1*valText then TextRep:=chaine(PasActuel)
	else TextRep:=text;
end;end;
{...............}
function RepSelonCode:mot;
var txt:mot;i,Ant1:byte;
begin
	with figure^, OC[nLibreActif] do begin
	case code of
		cm_PointLibre,cm_PointMobileDansPlan:txt:=phraseDeNumero(phrUniteUxyz);
		cm_PointMobileSurSegment:begin
			txt:=phraseDeNumero(phrLongueurSegment);
			i:=pos('#',txt);delete(txt,i,2);
			txt:=copy(txt,1,i-1)+'['+nomOC(AN1(nLibreActif))
					 +nomOC(AN2(nLibreActif))+']'+copy(txt,i,length(txt)-i);
		end;
		cm_PointMobileSurCercle:begin
			txt:=phraseDeNumero(phrLongueurCercle);
			i:=pos('#',txt);delete(txt,i,2);
			txt:=copy(txt,1,i-1)+nomOC(AN1(nLibreActif))+copy(txt,i,length(txt)-i);
		end;
		cm_PointMobileSurArc:begin
			txt:=phraseDeNumero(phrLongueurArc);
			i:=pos('#',txt);delete(txt,i,2);
			txt:=copy(txt,1,i-1)+nomOC(AN1(nLibreActif))+copy(txt,i,length(txt)-i);
		end;
		cm_PointMobileSurDemiDroite:begin
			Ant1:=AN1(nLibreActif);
			if (Ant1 in [numox,numoy,numoz]) then txt:=phraseDeNumero(phrUniteUxyz)
			else begin
				txt:=phraseDeNumero(phrLongueurSegment);
				i:=pos('#',txt);delete(txt,i,2);
				txt:=copy(txt,1,i-1)+'['+nomOC(AN1(nLibreActif))
						 +nomOC(AN2(nLibreActif))+']'+copy(txt,i,length(txt)-i);
			end;
		end;{demiDroite}
		cm_PointMobileSurDroite:begin
			if An2(nLibreActif)<>0 then begin {droite définie par deux points}
				txt:=phraseDeNumero(phrLongueurSegment);
				i:=pos('#',txt);delete(txt,i,2);
				txt:=copy(txt,1,i-1)+'['+nomOC(AN1(nLibreActif))
						 +nomOC(AN2(nLibreActif))+']'+copy(txt,i,length(txt)-i);
			end else if (OC[An1(nlibreActif)].code=cm_DroiteAvecRepere)
			and (AN1(NlibreActif)>NbOCpreDef) then begin
				{droite repérée}
				txt:=phraseDeNumero(phrUniteRepereDroite);
				i:=pos('#',txt);delete(txt,i,2);
				txt:=copy(txt,1,i-1)+nomOC(AN1(nLibreActif))+copy(txt,i,length(txt)-i);
			end else txt:=phraseDeNumero(phrUniteUxyz);
		end;
	end;
	RepSelonCode:=txt;
end;end;
{...............}
begin	with figure^ do with LeDialogue^ do begin
	DlgAvec:=Dlg_AvecVariable;
	PartieDuCommentaire:=NomOC(NLibreActif);
	lDlg[1].reponse:=textRep;
	case OC[NlibreActif].code of
		cm_VariableReelleLibre,cm_VariableEntierelibre,
		cm_PointLibre,cm_PointACoordonneesEntieres,
			cm_PointaAbscisseEntiere,cm_pointMobileDansPlan:exit;
		cm_VariableReelle,cm_VariableEntiere:begin {bouclé ou non}
			DlgUL:=true;ULaDemander:=true;
			with lDlg[nbLignes+1] do begin
				invite:=phrInvChoixParametrePilotage;longRep:=10;
				if commandePrecedente<>cm_ModifierDupliquer then begin
					Reponse:=phraseDeNumero(phrPilotageNonBoucle);
					texte:=phraseDeNumero(phrPilotageBoucle);
					longRep:=round(max(length(Reponse),length(texte)));
					if texte<>reponse then
					if OC[NLibreActif].EnBoucle then Reponse:=Texte+';'+Reponse else Reponse:=Reponse+';'+texte;
				end;
			end;
		end;
		cm_PointMobileSurSegment,{D2}
		cm_PointMobileSurdemiDroite,cm_PointMobileSurDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc:begin
			DlgUL:=true;ULaDemander:=true;
			with lDlg[nbLignes+1] do begin
				Reponse:=RepSelonCode;
				invite:=phrInvDimensionReference;
				texte:=phraseDeNumero(phrUniteUxyz);
				longRep:=round(max(length(Reponse),length(texte)));
				if texte<>reponse then
				with OC[nlibreActif] do if not PilotageNonParDefaut
				xor (code in [cm_PointMobileSurSegment,cm_PointMobileSurArc,
											cm_PointMobileSurCercle])
				then  Reponse:=texte+';'+Reponse
				else Reponse:=Reponse+';'+texte;
			end;
		end;
	end;{case}
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsPoints(fig:PfigureGeospace);
begin with fig^,LeDialogue^ do case commandeEnCours of
	{points libres}
cm_PointLibre:ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
cm_PointACoordonneesEntieres:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);end;
cm_PointMobileSurSegment:begin
	ajLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurdemiDroite:begin
	ajLdlg(phrInvNomDeLaDemiDroite,8,Sel_PointDemidroite);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurDroite:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileDansPlan:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurCercle:begin
	ajLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurArc:begin
	ajLdlg(phrInvNomDeLArc,4,Sel_Arc);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointLibreDansPolygone:begin
	ajLdlg(phrInvNomDuPolygone,4,Sel_polygonePourLibre);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointaAbscisseEntiere:begin
	ajLdlg(phrInvNomDeLaDroiteAvecRepere,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointLibreSurSphere:begin
	ajLdlg(phrInvNomDeLaSphere,4,Sel_Sphere);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
	{points repérés}
cm_PointRepereEspace:begin
	ajLdlg(phrInvAbscisse,80,Sel_Expression);
	ajLdlg(phrInvOrdonnee,80,Sel_Expression);
	ajLdlg(phrInvCote,80,Sel_Expression);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointReperedansPlan:begin
	ajLdlg(phrInvNomDuPlanAvecRepere,12,Sel_PointOuPlanAvecRepere);
	ajLdlg(phrInvAbscisse,80,Sel_Expression);
	ajLdlg(phrInvOrdonnee,80,Sel_Expression);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointRepereSurDroite:begin
	ajLdlg(phrInvNomDeLaDroiteAvecRepere,8,Sel_PointouDroiteAvecRepere);
	ajLdlg(phrInvAbscisse,80,Sel_Expression);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointRepereSurDemiDroite:begin
	ajLdlg(phrInvDemiDroite,8,Sel_PointDemidroite);
	ajLdlg(phrInvDistanceOrigine,80,Sel_Expression);
	ajLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
	{points d'intersection}
cm_InterDroites:begin
	ajLdlg(phrInvPremiereDroite,8,Sel_PointDroite);
	ajLdlg(phrInvDeuxiemeDroite,8,Sel_PointDroite);
	ajLdlg(phrInvPointDintersection,4,Sel_Tout);
	end;
cm_InterDroitePlan:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvPointDintersection,4,Sel_Tout);
	end;
cm_InterDC2pts:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	ajLdlg(phrInvPointsDintersection,8,Sel_Tout);
	end;
cm_InterDC1pt:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	ajLdlg(phrInvPointDejaConnu,4,Sel_Point);
	ajLdlg(phrInvPointDintersection2,4,Sel_Tout);
	end;
cm_InterDroiteSphere2pts:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaSphere,4,Sel_Sphere);
	ajLdlg(phrInvPointsDintersection,8,Sel_Tout);
	end;
cm_InterDroiteSphere1pt:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaSphere,4,Sel_Sphere);
	ajLdlg(phrInvPointDejaConnu,4,Sel_Point);
	ajLdlg(phrInvPointDintersection2,4,Sel_Tout);
	end;
cm_InterCC2pts:begin
	ajLdlg(phrInvPremierCercle,4,Sel_Cercle);
	ajLdlg(phrInvDeuxiemeCercle,4,Sel_Cercle);
	ajLdlg(phrInvPointsDintersection,8,Sel_Tout);
	end;
cm_InterCC1pt:begin
	ajLdlg(phrInvPremierCercle,4,Sel_Cercle);
	ajLdlg(phrInvDeuxiemeCercle,4,Sel_Cercle);
	ajLdlg(phrInvPointDejaConnu,4,Sel_Point);
	ajLdlg(phrInvPointDintersection2,4,Sel_Tout);
	end;
	{points divers}
cm_Milieu:begin
	ajLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	ajLdlg(phrInvNomDuMilieu,4,Sel_Tout);
	end;
cm_CentreDeGravite:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvCentreDeGravite,4,Sel_Tout);
	end;
cm_CentreCercleInscrit:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvCentreDuCercleInscrit,4,Sel_Tout);
	end;
cm_CentreCercleCirconscrit:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvCentreDuCercleCirconscrit,4,Sel_Tout);
	end;
cm_Orthocentre:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvOrthocentre,4,Sel_Tout);
	end;
cm_CentreCerclePredefini:begin
	ajLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	ajLdlg(phrInvNomDuCentre,4,Sel_Tout);
	end;
cm_Barycentre:begin
	commentaire:=phrComBarycentre;
	ajLdlg(phrInvPointsPonderes,80,Sel_Expression);dessous;
	ajLdlg(phrInvBarycentre,4,Sel_Tout);
	end;
	{point image}
cm_ParTranslation:begin
	ajLdlg(phrInvTranslationDeVecteur,80,Sel_Expression);dessous;
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParTranslationPointimage:begin
	ajLdlg(phrInvQuiTransformeLePoint,4,Sel_Point);
	ajLdlg(phrInvEnLePoint,4,Sel_Point);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSymetrieAxiale:begin
	ajLdlg(phrInvSymetrieDaxe,8,Sel_PointDroite);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSymetrieCentrale:begin
	ajLdlg(phrInvSymetrieDeCentre,4,Sel_Point);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParHomImage:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvAntecedent,4,Sel_Point);
	ajLdlg(phrInvImage,4,Sel_Point);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParHomRapport:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvRapport,80,Sel_Expression);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParProjectionOrthogonaleSurDroite:begin
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParRotationAxeAngle:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvAngle,80,Sel_Expression);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSymetriePlane:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_pointPlanNomme);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParProjectionOrthogonaleSurPlan:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_pointPlanNomme);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParProjectionSurPlanParallelementADroite:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_pointPlanNomme);
	ajLdlg(phrInvNomDeLaDroite,8,Sel_pointDroite);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParPredefinie:begin
	ajLdlg(phrInvTransformation,4,Sel_Transformation);
	ajLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	ajLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsLignes(fig:PfigureGeospace);
begin with fig^,LeDialogue^ do case commandeEnCours of
cm_Segments:begin ajLdlg(phrInvNomsDesSegments,80,Sel_Point);dessous;end;
cm_DemiDroites:begin ajLdlg(phrInvNomsDesDemiDroites,80,Sel_Point);dessous;end;
cm_DemiDroiteNommee:begin
	AjLdlg(phrInvOrigine,4,Sel_Point);
  AjLdlg(phrInvPointDeLaDemiDroite,4,Sel_Point);
	AjLdlg(phrInvNomDeLaDemiDroite,4,Sel_Tout);
	end;
cm_segmentNomme:begin
	AjLdlg(phrInvNomDesExtremites,8,Sel_Point);
	AjLdlg(phrInvNomDuSegment,4,Sel_Tout);
	end;
	{droites}
cm_Droites2pts:begin ajLdlg(phrInvNomDesDroites,80,Sel_Point);dessous;end;
cm_Parallele:begin
	ajLdlg(phrInvDroitePassantPar,4,Sel_Point);
	ajLdlg(phrInvEtParalleleALaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_droitePerpendiculaireAdroite:begin
	ajLdlg(phrInvDroitePassantPar,4,Sel_Point);
	ajLdlg(phrInvEtPerpendiculaireALaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_droitePerpendiculaireAplan:begin
	ajLdlg(phrInvDroitePassantPar,4,Sel_Point);
	ajLdlg(phrInvEtPerpendiculaireAuPlan,8,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_droiteInterPlans:begin
	ajLdlg(phrInvPremierPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvDeuxiemePlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_Bissectrice:begin
	ajLdlg(phrInvAngle3pt,12,Sel_Point);
	ajLdlg(phrInvNomDeLaBissectrice,4,Sel_Tout);
	end;
cm_DroiteImage:begin
	ajLdlg(phrInvDroiteAntecedent,8,Sel_PointDroite);
	ajLdlg(phrInvNomTransformation,4,Sel_Transformation);
	ajLdlg(phrInvDroiteImage,4,Sel_Tout);
	end;
cm_DroiteVecteurDirecteur:begin
	ajLdlg(phrInvDroitePassantPar,4,Sel_Point);
	ajLdlg(phrInvVecteurDirecteur,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_DroiteAvecRepere:begin
	ajLdlg(phrInvDroitePassantPar,4,Sel_Point);
	ajLdlg(phrInvVecteurUnitaire,80,Sel_Expression);
	ajLdlg(phrInvPasDeGraduation,80,Sel_Expression);
	ajLdlg(phrInvBornesPourLeDessin,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaDroite,8,Sel_Tout);
	end;
cm_DroiteNommeeDeuxPoints:begin
	ajLdlg(phrInvDroiteDeuxPoints,8,Sel_Point);
	ajLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
	{cercles}
cm_CerPlanCentreRayon:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvRayon,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerPlanCentrePoint:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvPointDuCercle,4,Sel_Point);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerAxePoint:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointDroite);
	ajLdlg(phrInvPointDuCercle,4,Sel_Point);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerCirconscrit:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerInscrit:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_interPlanSphere:begin
	ajLdlg(phrInvNomDeLaSphere,4,Sel_Sphere);
	ajLdlg(phrInvNomDuplan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_cercleInterSpheres:begin
	ajLdlg(phrInvPremiereSphere,4,Sel_Sphere);
	ajLdlg(phrInvDeuxiemeSphere,4,Sel_Sphere);
	ajLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
	{polygones}
cm_PolygoneConvexeParSommets:begin
	ajLdlg(phrInvListeDesSommets,80,Sel_Point);dessous;
	ajLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
cm_sectionPlanPolyedre:begin
	ajLdlg(phrInvNomDuPolyedre,4,Sel_Polyedre);
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
cm_polygoneImage:begin
	ajLdlg(phrInvPolygoneAntecedent,4,Sel_polygonePourLibre);
	ajLdlg(phrInvNomTransformation,4,Sel_Transformation);
	ajLdlg(phrInvPolygoneImage,4,Sel_Tout);
	end;
cm_polygoneEnveloppe:begin
	ajLdlg(phrInvListePourPolygoneEnveloppe,80,Sel_PourPolygoneEnveloppe);dessous;
	ajLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
cm_polygoneRegulier:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointDroite);
	ajLdlg(phrInvNomDunSommet,4,Sel_Point);
	AjLdlg(phrInvNombreDeCotes,80,Sel_Expression);
	AjLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
	{autres lignes}
cm_ArcAxeOrigineExtremite:begin
	ajLdlg(phrInvNomDeLaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvOrigine,4,Sel_Point);
	ajLdlg(phrInvExtremite,4,Sel_Point);
	ajLdlg(phrInvNomDeLarc,4,Sel_Tout);
	end;
cm_CourbeParametree:begin
	numLigne:=2;
	if commandePrecedente<>cm_modifierDupliquer then lDlg[1].reponse:='t';
	ajLdlg(phrInvNomDuParametre,1,Sel_Rien);
	ajLdlg(phrInvExpressionDeLabscisseX,80,Sel_Expression);dessous;
	ajLdlg(phrInvExpressionDeLordonneeY,80,Sel_Expression);dessous;
	ajLdlg(phrInvExpressionDeLaCoteZ,80,Sel_Expression);dessous;
	ajLdlg(phrInvBornes,80,Sel_Expression);
	ajLdlg(phrInvDecoupage,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
	end;
cm_CourbeLieu:begin
	ajLdlg(phrInvPilote,4,Sel_PilotePourLieu);
	ajLdlg(phrInvNomDuPointQuiDecritLeLieu,4,Sel_Point);
	ajLdlg(phrInvDecoupage,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
	end;
cm_grapheFonction:begin
	ajLdlg(phrInvNomDuPlanAvecRepere,12,Sel_PointOuPlanAvecRepere);
	ajLdlg(phrInvExpressionDeLafonctionVariableX,80,Sel_Expression);dessous;
	ajLdlg(phrInvBornes,80,Sel_Expression);
	ajLdlg(phrInvDecoupage,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
	end;
cm_grapheFonctionA2variables:begin commentaire:=phrComPointsMaillage;
  ajLdlg(phrInvNomDeLaFonction,4,sel_fonctionA2variables);
  ajLdlg(phrInvBornesPourLaVariable1,80,Sel_Expression);
  ajLdlg(phrInvNombreDeValeurs,80,Sel_Expression);
  ajLdlg(phrInvBornesPourLaVariable2,80,Sel_Expression);
  ajLdlg(phrInvNombreDeValeurs,80,Sel_Expression);
  ajLdlg(phrInvNomDuMaillage,4,Sel_Tout);
	end;
cm_lieuA2pilotes:begin commentaire:=phrComPointsMaillage;
  ajLdlg(phrInvNomDuPremierPilote,4,Sel_PilotePourLieu);
  ajLdlg(phrInvNombreDeValeurs,80,Sel_Expression);
  ajLdlg(phrInvNomDuSecondPilote,4,Sel_PilotePourLieu);
  ajLdlg(phrInvNombreDeValeurs,80,Sel_Expression);
	ajLdlg(phrInvNomDuPointQuiDecritLeLieu,4,Sel_Point);
  ajLdlg(phrInvNomDuMaillage,4,Sel_Tout);
	end;  
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsPlans(fig:PfigureGeospace);
begin with fig^,LeDialogue^ do begin case commandeEnCours of
	cm_planParallele:begin
	ajLdlg(phrInvplanPassantPar,4,Sel_Point);
	ajLdlg(phrInvEtParalleleAuPlan,12,Sel_pointPlanNomme);
	end;
	cm_planParalleleA2droites:begin
		ajLdlg(phrInvplanPassantPar,4,Sel_Point);
		ajLdlg(phrInvPremiereDroite,8,Sel_pointDroite);
		ajLdlg(phrInvDeuxiemeDroite,8,Sel_pointDroite);end;
	cm_planNommeTroisPoints:ajLdlg(phrInvplanTroisPoints,12,Sel_Point);
	cm_planPerpendiculaire:begin
		ajLdlg(phrInvplanPassantPar,4,Sel_Point);
		ajLdlg(phrInvEtPerpendiculaireALaDroite,8,Sel_pointDroite);end;
	cm_planMediateur:ajLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	cm_planEquation:begin commentaire:=phrComPlanEquation;
		ajLdlg(phrInvEquation,80,Sel_Expression);dessous;end;
	cm_planRepere:begin
		ajLdlg(phrInvOrigine,4,Sel_Point);
		ajLdlg(phrInvPremierVecteur,80,Sel_Expression);
		ajLdlg(phrInvDeuxiemeVecteur,80,Sel_Expression);end;
	cm_planDeuxDroites:begin
		ajLdlg(phrInvPremiereDroite,8,Sel_pointDroite);
		ajLdlg(phrInvDeuxiemeDroite,8,Sel_pointDroite);end;
	cm_planPointDroite:begin
		ajLdlg(phrInvNomDuPoint,4,Sel_point);
		ajLdlg(phrInvNomDeLaDroite,8,Sel_pointDroite);end;
	end;
ajLdlg(phrInvNomDuPlan,4,Sel_Tout);End;end;
{-----------------------------------------------------------------}
procedure InitialisationsAffichages(fig:PfigureGeospace);
var num:byte;
begin with fig^,LeDialogue^ do begin
case commandeEnCours of
	cm_F9ScalaireDejaDefini:ajLdlg(phrInvNomDuScalaire,4,Sel_Scalaire);
	cm_affichageLongueurSegment:ajLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	cm_F9CoordonneesPoint:ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	cm_AffichageEquationPlan:	ajLdlg(phrInvNomDuPlan,8,Sel_PointDroite);
  cm_affichageTexte: begin
			AjLdlg(phrInvTexteAafficher,80,Sel_tout);dessous;
			lDlg[1].ExprPermise:=true;
			end;
	end;
if commandeEnCours<>cm_affichageTexte then ajLdlg(phrInvNombreDeDecimales,10,Sel_Rien);
ajLdlg(phrInvNomDeLAffichage,4,Sel_Tout);
with lDlg[NbLignes] do if reponse='' then begin num:=0;
	while numOCSelonNomAvecVec('Af'+chaine(num))>0 do inc(num);
	reponse:='Af'+chaine(num);end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsCommandes(fig:PfigureGeospace);
var num:byte;
begin with fig^,LeDialogue^ do begin case commandeEnCours of
	cm_ComCreationIterative:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvObjetsAReproduire,40,Sel_Tout);
		ajLdlg(phrInvAntecedentsARemplacer,40,Sel_Tout);
		ajLdlg(phrInvRespectivementPar,40,Sel_Tout);
		ajLdlg(phrInvParLaTouche,7,Sel_Commande);end;
	cm_ComDessin:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvObjetsAChangerDEtat,100,Sel_DessinableNP);dessous;
		ajLdlg(phrInvParLaTouche,7,Sel_Commande);end;
	cm_ComDessinParEtapes:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvObjetsAChangerDEtat,80,Sel_dessinableNP);dessous;
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComAleatoire:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvObjetsAAffecterAleatoirement,80,Sel_Affectablesalea);dessous;
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComPosition:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvListeDesObjetsAPositionner,80,Sel_Memorisables);dessous;
		ajLdlg(phrInvTouchePourRestituerPosition,7,Sel_commande);end;
	cm_ComVueMemorisee:begin commentaire:=phrComComVueMemorisee;
		ajLdlg(phrInvTouchePourRestituerPosition,7,Sel_commande);end;
	cm_ComTrace:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvListeDesObjetsGarderTrace,80,Sel_Tracable);dessous;
		ajLdlg(phrInvTouchePourEntrerSortir,7,Sel_commande);end;
	cm_ComTraceALaDemande:begin commentaire:=phrComComTracesAlaDemande;
		ajLdlg(phrInvListeDesObjetsGarderTrace,80,Sel_Tracable);dessous;
		ajLdlg(phrInvTouchePourEntrerSortir,7,Sel_commande);end;
	cm_ComAffectation:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvListeDesObjetsAAffecter,80,Sel_Pilotable);dessous;
		ajLdlg(phrInvValeursAPrendre,80,Sel_expression);dessous;
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComPlanDeFace:begin
		ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
		ajLdlg(phrInvNombreDetapes,2,Sel_rien);
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComRotationRelative:begin
		ajLdlg(phrInvVecteurAxial,80,Sel_expression);
		ajLdlg(phrInvAngle,80,Sel_Expression);
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComRotationAbsolue:begin commentaire:=phrComComRotationAbsolue;
		ajLdlg(phrInvAbscisseVersLavant,80,Sel_expression);
		ajLdlg(phrInvOrdonneeVersLaDroite,80,Sel_expression);
		ajLdlg(phrInvCoteVersLeHaut,80,Sel_expression);
		ajLdlg(phrInvAngle,80,Sel_Expression);
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_comProjectionOblique:begin commentaire:=phrComParametresProjection;
		ajLdlg(phrInvAbscisseDuProjete,80,Sel_expression);
		ajLdlg(phrInvOrdonneeDuProjete,80,Sel_expression);
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComSelection:begin
		ajLdlg(phrInvNomDeLObjetLibre,4,Sel_Pilotable);dessous;
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComRepetition:begin
		ajLdlg(phrInvcommandesArepeter,80,Sel_commande);dessous;
		ajLdlg(phrInvNombreDeFois,80,Sel_Expression);
		ajLdlg(phrInvPeriodeMinimum,80,Sel_Expression);
		ajLdlg(phrInvParLaTouche,7,Sel_commande);end;
	cm_ComNettoyageTraces:ajLdlg(phrInvParLaTouche,7,Sel_commande);
  cm_comTableauDeValeurs:begin commentaire:=phrComComTableauDeValeurs;
    AjLdlg(phrInvVariablesEtDecimales,80,Sel_expression);dessous;
    AjLdlg(phrInvValeurInitiale,80,sel_expression);
    AjLdlg(phrInvPasDeCalcul,80,sel_expression);
    AjLdlg(phrInvNombreDeLignes,80,sel_expression);
    AjLdlg(phrInvParLaTouche,7,Sel_commande);
  	end;
	end;{of case}
ajLdlg(phrInvNomDeLaCommande,4,Sel_Tout);
with lDlg[NbLignes] do if reponse='' then begin num:=0;
	while numOCSelonNomAvecVec('Cm'+chaine(num))>0 do inc(num);
	reponse:='Cm'+chaine(num);end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsAutresCreations(fig:PfigureGeospace);
begin with fig^,LeDialogue^ do case commandeEnCours of
	{*** TRANSFORMATIONS ***}
cm_Translation:begin
	ajLdlg(phrInvVecteur,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaTranslation,4,Sel_Tout);
	end;
cm_TranslationPointImage:begin
	ajLdlg(phrInvQuiTransformeLePoint,4,Sel_Point);
	ajLdlg(phrInvEnLePoint,4,Sel_Point);
	ajLdlg(phrInvNomDeLaTranslation,4,Sel_Tout);
	end;
cm_SymetrieAxiale:begin
	ajLdlg(phrInvNomDeLaxe,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaSymetrie,4,Sel_Tout);
	end;
cm_SymetriePlane:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDeLaSymetrie,4,Sel_Tout);
	end;
cm_SymetrieCentrale:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvNomDeLaSymetrie,4,Sel_Tout);
	end;
cm_RotAngleNum:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvAngle,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaRotation,4,Sel_Tout);
	end;
cm_RotAxePointImage:begin
	commentaire:=phrComRotationPointImage;
	ajLdlg(phrInvNomDelaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvPointDuPremierDemiPlan,4,Sel_Point);
	ajLdlg(phrInvPointDuDeuxiemeDemiPlan,4,Sel_Point);
	ajLdlg(phrInvNomDeLaRotation,4,Sel_Tout);
	end;
cm_HomothetieDefinieParRapport:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvRapport,80,Sel_Expression);
	ajLdlg(phrInvNomDeLhomothetie,4,Sel_Tout);
	end;
cm_HomothetieDefinieParImage:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvAntecedent,4,Sel_Point);
	ajLdlg(phrInvImage,4,Sel_Point);
	ajLdlg(phrInvNomDeLhomothetie,4,Sel_Tout);
	end;
cm_Composee:begin
	ajLdlg(phrInvPremiereTransformation,4,Sel_Transformation);
	ajLdlg(phrInvSuivieDe,4,Sel_Transformation);
	ajLdlg(phrInvNomDeLaComposee,4,Sel_Tout);
	end;
	{*** NUMERIQUE ***}
cm_VariableEntiere:begin
	ajLdlg(phrInvBornes,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
	end;
cm_VariableReelle:begin
	ajLdlg(phrInvBornes,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
	end;
cm_VariableEntiereLibre:begin
	ajLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
	end;
cm_VariableReelleLibre:begin
	ajLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
	end;
cm_CalculAlgebrique:begin
	ajLdlg(phrInvExpressionDuCalcul,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDuCalcul,4,Sel_Tout);
	end;
cm_FonctionNumerique:begin
	ajLdlg(phrInvNomDeLaVariableMuette,1,Sel_Rien);
	ajLdlg(phrInvExpressionDeLaFonction,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaFonction,4,Sel_Tout);
	end;
cm_FonctionExpression2var:begin
	AjLdlg(phrInvVariableMuette1,1,Sel_Rien);
  AjLdlg(phrInvVariableMuette2,1,Sel_Rien);
	AjLdlg(phrInvExpressionDeLaFonction,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaFonction,4,Sel_Tout);
	end;
cm_FonctionExpression3var:begin
	AjLdlg(phrInvVariableMuette1,1,Sel_Rien);
  AjLdlg(phrInvVariableMuette2,1,Sel_Rien);
  AjLdlg(phrInvVariableMuette3,1,Sel_Rien);
	AjLdlg(phrInvExpressionDeLaFonction,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaFonction,4,Sel_Tout);
	end;
cm_suiteNonRecurrente:begin
	ajLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	ajLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
cm_suiteRecurrenteDordre1:begin
	ajLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	ajLdlg(phrInvValeurDuPremierTerme,80,Sel_Expression);
	ajLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
cm_suiteRecurrenteDordre2:begin
	ajLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	ajLdlg(phrInvValeurDuPremierTerme,80,Sel_Expression);
	ajLdlg(phrInvValeurDuDeuxiemeTerme,80,Sel_Expression);
	ajLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	ajLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
cm_indicePremierNul:begin
	AjLdlg(phrInvNomDeLaSuite,4,Sel_Suite);
	AjLdlg(phrInvNomDeLindice,4,Sel_Tout);
	end;
	{calculs géométriques}
cm_CalRayonCercle:begin
	ajLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	ajLdlg(phrInvNomDuRayon,4,Sel_Tout);
	end;
cm_CalAireTriangle:begin
	ajLdlg(phrInvNomDuTriangle,12,Sel_Point);
	ajLdlg(phrInvNomDeLaire,4,Sel_Tout);
	end;
cm_CalDistancePointPlan:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	ajLdlg(phrInvNomDeLaDistance,4,Sel_Tout);
	end;
cm_CalDistancePointDroite:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	ajLdlg(phrInvNomDeLaDistance,4,Sel_Tout);
	end;
cm_CalAireConvexe:begin
	ajLdlg(phrInvNomDuConvexe,4,Sel_convexe);
	ajLdlg(phrInvNomDeLaire,4,Sel_Tout);
	end;
cm_CalAbscissePointSurDroite:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvRepereDeLaDroite,8,Sel_PointouDroiteAvecRepere);dessous;{???}
	ajLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalAngleGeometrique:begin
	ajLdlg(phrInvAngle3pt,12,Sel_Point);
	ajLdlg(phrInvNomDeLaMesure,4,Sel_Tout);
	end;
cm_CalVolumeSolide:begin
	ajLdlg(phrInvNomDuSolide,4,Sel_Solide);
	ajLdlg(phrInvNomDuVolume,4,Sel_Tout);
	end;
cm_CalAbscissePointEspace:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalOrdonneePointEspace:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvNomDeLordonnee,4,Sel_Tout);
	end;
cm_CalCotePointEspace:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_Point);
	ajLdlg(phrInvNomDeLaCote,4,Sel_Tout);
	end;
cm_CalAbscisseVecteur:begin
	ajLdlg(phrInvVecteur,80,Sel_Expression);
	ajLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalOrdonneeVecteur:begin
	ajLdlg(phrInvVecteur,80,Sel_Expression);
	ajLdlg(phrInvNomDeLordonnee,4,Sel_Tout);
	end;
cm_CalCoteVecteur:begin
	ajLdlg(phrInvVecteur,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaCote,4,Sel_Tout);
	end;
cm_perimetrePolygone:begin
	ajLdlg(phrInvNomDuPolygone,4,Sel_polygonePourLibre);{pourLibre sans importance}
	ajLdlg(phrInvNomDuPerimetre,4,Sel_Tout);
	end;
	{*** REPËRE, UNITE DE LONGUEUR ***}
cm_Repere:begin
	ajLdlg(phrInvOrigine,4,Sel_Point);
	ajLdlg(phrInvPremierVecteur,80,Sel_Expression);
	ajLdlg(phrInvDeuxiemeVecteur,80,Sel_Expression);
	ajLdlg(phrInvTroisiemeVecteur,80,Sel_Expression);
	ajLdlg(phrInvNomDuRepere,4,Sel_Tout);
	end;
cm_UniteDeLongueur:begin
	ajLdlg(phrInvVecteurUnitaire,80,Sel_Expression);
	ajLdlg(phrInvNomDeLunite,4,Sel_Tout);
	end;
	{*** VECTEUR ***}
cm_CalculVectoriel:begin
	 ajLdlg(phrInvExpressionvectorielle,80,Sel_Expression);
	 ajLdlg(phrInvNomDuVecteur,9,Sel_Tout);
	 lDlg[2].ExprPermise:=true;
	 end;
cm_VecteurRepere:begin
	ajLdlg(phrInvAbscisse,80,Sel_Expression);
	ajLdlg(phrInvOrdonnee,80,Sel_Expression);
	ajLdlg(phrInvCote,80,Sel_Expression);
	ajLdlg(phrInvNomDuVecteur,9,Sel_Tout);
	lDlg[4].ExprPermise:=true;
	end;
	{*** SOLIDE ***}
cm_PolyedreConvexe:begin
	ajLdlg(phrInvListeDesSommets,80,Sel_Point);dessous;
	ajLdlg(phrInvNomDuPolyedre,4,Sel_Tout);
	end;
cm_interPolyedreDemiEspace:begin
	ajLdlg(phrInvPlanFrontiere,12,Sel_PointPlanNomme);
	ajLdlg(phrInvPointDuDemiEspace,4,Sel_Point);
	ajLdlg(phrInvNomDuPolyedre,4,Sel_Polyedre);
	ajLdlg(phrInvNomIntersection,4,Sel_Tout);
	end;
cm_interPolyedres:begin
	ajLdlg(phrInvPremierPolyedre,4,Sel_Polyedre);
	ajLdlg(phrInvDeuxiemePolyedre,4,Sel_Polyedre);
	ajLdlg(phrInvNomIntersection,4,Sel_Tout);
	end;
cm_polyedreImage:begin
	ajLdlg(phrInvPolyedreAntecedent,4,Sel_polyedre);
	ajLdlg(phrInvNomTransformation,4,Sel_Transformation);
	ajLdlg(phrInvPolyedreImage,4,Sel_Tout);
	end;
cm_prismeRegulier:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvHauteur,80,Sel_Expression);
	ajLdlg(phrInvUnSommetDeLaBase,4,Sel_Point);
	AjLdlg(phrInvNombreDeCotes,80,Sel_Expression);
	AjLdlg(phrInvNomDuPrisme,4,Sel_Tout);
	end;
cm_pyramideReguliere:begin
	ajLdlg(phrInvNomDelaxe,8,Sel_PointOuDroiteAvecRepere);
	ajLdlg(phrInvHauteur,80,Sel_Expression);
	ajLdlg(phrInvUnSommetDeLaBase,4,Sel_Point);
	AjLdlg(phrInvNombreDeCotes,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaPyramide,4,Sel_Tout);
	end;
cm_polyedreEnveloppe:begin
	ajLdlg(phrInvListePourPolyedreEnveloppe,80,Sel_PourPolyedreEnveloppe);dessous;
	ajLdlg(phrInvNomDuPolyedre,4,Sel_Tout);
	end;
cm_sphereCentreRayon:begin
	ajLdlg(phrInvNomDuCentre,4,Sel_Point);
	ajLdlg(phrInvRayon,80,Sel_Expression);
	ajLdlg(phrInvNomDeLaSphere,4,Sel_Tout);
	end;
cm_cylindreAxeRayon:begin
	ajLdlg(phrInvSegmentAxial,8,Sel_Point);
	ajLdlg(phrInvRayon,80,Sel_Expression);
	ajLdlg(phrInvNomDuCylindre,4,Sel_Tout);
	end;
cm_cone:begin
	ajLdlg(phrInvSommetDuCone,4,Sel_Point);
	ajLdlg(phrInvCentreDeLaBase,4,Sel_Point);
	ajLdlg(phrInvRayonDeLaBase,80,Sel_Expression);
	ajLdlg(phrInvNomDuCone,4,Sel_Tout);
	end;
cm_troncDeCone:begin
	ajLdlg(phrInvCentreDeLaBase1,4,Sel_Point);
	ajLdlg(phrInvRayonDeLaBase1,80,Sel_Expression);
	ajLdlg(phrInvCentreDeLaBase2,4,Sel_Point);
	ajLdlg(phrInvRayonDeLaBase2,80,Sel_Expression);
	ajLdlg(phrInvNomDuTroncDeCone,4,Sel_Tout);
	end;
cm_calotteSpherique:begin
	ajLdlg(phrInvPlanFrontiere,12,Sel_PointPlanNomme);
	ajLdlg(phrInvPointDuDemiEspace,4,Sel_Point);
	ajLdlg(phrInvNomDuPolyedre,4,Sel_Polyedre);
	ajLdlg(phrInvNomDeLaCalotte,4,Sel_Tout);
	end;
cm_patronPolyedre:begin
	ajLdlg(phrInvNomDuPolyedre,4,Sel_polyedre);
	ajLdlg(phrInvCoefficientDouverture,80,Sel_Expression);
	ajLdlg(phrInvNomDuPatron,4,Sel_Tout);
	end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsAutresMenusEtPrototypes(fig:PfigureGeospace);
var i:byte;
begin with fig^,LeDialogue^ do case commandeEnCours of
cm_DebutPrototype+1..cm_DebutPrototype+50:begin 
	NumeroPerso:=CommandeEnCours-cm_DebutPrototype;
	with PBlocModeles(figureMere^.BlocModeles)^.Modele[NumeroPerso]^ do begin
		texteDeLaidePerso:=texteAide;
		phraseDeTitrePerso:=@phrTitre[1];
		NbLignes:=NbPseudosAntecedents+1;
		for i:=1 to NbLignes do with lDlg[i] do begin
		 phraseDinvitePerso:=phrInvite[i];
		 invite:=1;Acote:=true;ReponseVideAutorisee:=false;
		 exprPermise:=(i<NbLignes)and(genreAntecedent[i] in [ge_scalaire,ge_vecteur]);
		 if i=NbLignes then longRep:=4
		 else case genreAntecedent[i] of
			 ge_scalaire,ge_vecteur:longRep:=80;
			 ge_droite:longrep:=8;
			 else longRep:=4;
		end;
		if i=NbLignes then typeRep:=Sel_tout
		else case genreAntecedent[i] of
			ge_scalaire,ge_vecteur:typeRep:=Sel_expression;
			ge_droite:typeRep:=Sel_PointDroite;
			ge_transformation:typeRep:=Sel_transformation;
			ge_cercle:typeRep:=sel_cercle;
			ge_point:typeRep:=sel_point;
			ge_repere:typeRep:=sel_repere;
			ge_uniteDeLongueur:typeRep:=sel_unite;
      ge_arc:typeRep:=sel_arc;
      ge_fonction:typeRep:=sel_fonction;
      ge_fonctionA2variables:typeRep:=sel_fonctionA2variables;
      ge_fonctionA3variables:typeRep:=sel_fonctionA3variables;
      ge_plan:typeRep:=sel_pointPlanNomme;
      ge_polyedreConvexe:typeRep:=sel_polyedre;
      ge_sphere:typeRep:=sel_sphere;
      ge_cone:typeRep:=sel_cone;
      ge_cylindre:typeRep:=sel_cylindre;
      ge_troncDeCone:typeRep:=sel_troncDeCone;
      ge_polygoneConvexe:typeRep:=sel_polygonePourLibre;
			else typeRep:=sel_tout;
		end;{case}
		end;{for}
	end;
end;
	{menu fichier}
cm_Imprimer:begin
	ajLdlg(phrInvNombreDeMillimetresUniteDeReference,4,sel_Rien);
  DlgAvec:=Dlg_AveclargeurImage;
  if copieImpressionMMdefaut<>0 then lDlg[1].Reponse:=chaine(copieImpressionMMdefaut);
	if CadreImpressionCopieAffiche then Commentaire:=phrComImageLimitee;
	end;
	{menu piloter}
cm_AffecterVariableNumerique:begin
	ajLdlg(phrInvNomDeLaVariable,4,Sel_VariablesPilotables);
	ajLdlg(phrInvValeurAttribuee,80,Sel_Expression);dessous;
	end;
cm_AffecterPointSurPoint:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_PointsPilotables);
	ajLdlg(phrInvAPlacerSur,4,Sel_Point);
	end;
cm_AffecterPointParCoordonnees:begin
	ajLdlg(phrInvNomDuPoint,4,Sel_PointsPilotables);
	ajLdlg(phrInvAbscisse,80,Sel_Expression);
	ajLdlg(phrInvOrdonnee,80,Sel_Expression);
	ajLdlg(phrInvCote,80,Sel_Expression);
	end;
cm_modifierParametresPilotage:begin commentaire:=phrComVariableConcernee;
	ajLdlg(phrInvPasDePilotage,40,Sel_Expression);
	ComboBoxSurDeuxLignes:=true;
	PrepareDonneesParametresPilotage(fig);
	end;
cm_DelaiDeMiseAlheure:begin
	ajLdlg(phrInvDelaiDeMiseAlheure,8,Sel_Rien);
	lDlg[1].reponse:=chaine(delaiTemps);
	end;
	{menu afficher}
cm_vuePlanIsole:begin dlgAvec:=dlg_avecVariable;
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	with lDlg[1] do if n1PI<>0 then begin reponse:=nomOC(n1PI);
		if n2PI<>0 then reponse:=reponse+nomOC(n2PI)+nomOC(n3PI);end;
	end;
	{menu divers}
cm_LimiteCadre:begin commentaire:=phrComSeparateurs;
	ajLdlg(phrInvNomDuConvexe,4,Sel_Cadre);
	ajLdlg(phrInvListeDesObjetsACadrer,80,Sel_Cadrable);dessous;
	end;
cm_Renommer:begin commentaire:=phrComSeparateurs;
	ajLdlg(phrInvAnciensNoms,80,Sel_renommable);dessous;
	ajLdlg(phrInvNouveauxNoms,80,Sel_Tout);dessous;
	end;
cm_ModifierDupliquer:begin
	ajLdlg(phrInvNomDeLObjet,10,Sel_Modifiables);
	if numObjetAModifier<>0 then lDlg[1].reponse:=NomOCavecVec(numObjetAModifier);
	end;
cm_creerPrototype:begin
	AjLdlg(phrInvTitreDuPrototype,40,sel_rien);dessous;
	AjLdlg(phrInvObjetsAntecedents,80,sel_tout);dessous;
	lDlg[2].reponseVideAutorisee:=true;
	AjLdlg(phrInvObjetResultant,9,sel_tout);
	AjLdlg(phrInvPhraseModele,120,sel_tout);dessous;
	end;  
	{menu éditer}
cm_CopierAjuster:begin
  DlgAvec:=Dlg_AvecTypeCopie;
	ajLdlg(phrInvNombreDeMillimetresUniteDeReference,4,sel_Rien);
	if CadreImpressionCopieAffiche then Commentaire:=phrComImageLimitee;
	ComboBoxSurDeuxLignes:=true;
	if copieImpressionMMdefaut<>0 then lDlg[1].reponse:=chaine(copieImpressionMMdefaut);
  DlgUL:=true;ULaDemander:=true;  
  PrepareDonneesComboBox2Copier(fig);
	end;
	{menu vue}
cm_parametresProjection:begin commentaire:=phrComParametresProjection;
	ajLdlg(phrInvAbscisseDuProjete,15,Sel_rien);
	lDlg[1].reponse:=chaine(abscisseProjete);
	ajLdlg(phrInvOrdonneeDuProjete,15,Sel_rien);
	lDlg[2].reponse:=chaine(ordonneeProjete);
	end;
cm_PlanDeFace:begin
	ajLdlg(phrInvNomDuPlan,12,Sel_PointPlanNomme);
	with lDlg[1] do if n1PF<>0 then begin reponse:=nomOC(n1PF);
		if n2PF<>0 then reponse:=reponse+nomOC(n2PF)+nomOC(n3PF);end;
	ajLdlg(phrInvNombreDetapes,2,Sel_rien);
	ldlg[2].reponse:=chaine(netaPF);
	end;
end;end;
{-----------------------------------------------------------------}
procedure initDialogueBoiteSaisie(figure:PfigureGeospace);
var i:byte;texte:string;
begin with figure^ do begin
if (commandePrecedente=cm_modifierDupliquer)and leDialogue^.boitePerso then exit;
if commandePrecedente<>cm_ModifierDupliquer then begin
	{Dans le cas ou CommandePrecedente est cm_ModifierDuppliquer,
	leDialogue est déjà rempli dans prepareDonnees...}
	LibereDialogueFigure(figure);
	LeDialogue:=New(PStructureDialogue);
	end;
with LeDialogue^ do begin
boitePerso:=(CommandeEnCours>cm_DebutPrototype) and (CommandeEnCours<cm_DebutPrototype+51);
{initialisations de base}
titre:=0;{numéro de la phrase de titre du dialogue}
commentaire:=0;{numéro de la phrase de titre de commentaire s'il y a lieu}
PartieDuCommentaire:='';{pour partie commentaire variable}
DlgAvec:=Dlg_AvecRien;{à changer dans les cas où on demande repère ou
												unité de longueur ou d'angle ou variable}
DlgUL:=false;ULaDemander:=false;{pour les unités de longueur
			supplémentaire dans les expressions}
ComboBoxSurDeuxLignes:=false;
NumLigne:=1;{numéro d'attente de la première réponse}
PosDebut:=0;PosFin:=0;{position début et fin de sélection dans la
			réponse courante}
NbLignes:=0;{nombre de lignes de dialogue sans la ligne 0}
if boitePerso then NumAide:=cm_Prototype else NumAide:=commandeEnCours;
Expression:='';
for i:=0 to 11 do with lDlg[i] do begin
	invite:=0;{numéro de la phrase d'invite, lue dans une table de chaînes}
	if CommandePrecedente<>cm_ModifierDupliquer then begin
		longRep:=0;{longueur de la réponse attendue}
		reponse:='';{réponse par défaut}
		end;
	aCote:=true;{si true :la réponse est attendue à côté, sinon en dessous}
  reponseVideAutorisee:=false;
	typeRep:=0;
	ExprPermise:=false;
	end;
if commandeEnCours<cm_debutPrototype then titre:=commandeEnCours+basePhrTit;
if commandeEnCours<256 then begin
	if commandeEnCours in ensCmAvecRepere then dlgAvec:=dlg_avecRepere;
	if commandeEnCours in ensCmAvecUniteDangle then dlgAvec:=dlg_avecUniteAngle;
	if commandeEnCours in ensCmAvecUniteDeLongueur then dlgAvec:=Dlg_AvecUniteLongueur;
	end;
{initialisations des lignes standards}
if (commandeEnCours<256)and(commandeEnCours in ensCmMenuCreer) then begin
	if	commandeEnCours in ensCmPoints then initialisationsPoints(figure)
	else if	commandeEnCours in ensCmLignes then initialisationsLignes(figure)
	else if	commandeEnCours in ensCmPlans then initialisationsPlans(figure)
	else if	commandeEnCours in ensCmAffichages then initialisationsAffichages(figure)
	else if	commandeEnCours in ensCmCommandes then initialisationsCommandes(figure)
	else initialisationsAutresCreations(figure)
end else initialisationsAutresMenusEtPrototypes(figure);
{initialisations sur les comboBox}
{lorsqu'il faut demander un repère ou une unité de longueur ou une unité
d'angle, il faut changer la variable DlgAvec, remplir la ligne 0 du dialogue
en mettant dans reponse en premier le repere (ou l'unité concernée) actif,
suivi de la liste des autres éléments du genre séparés par des points virgules
évidemment remplir l'invite avec par exemple: 'unité de longueur :' }
case DlgAvec of
	Dlg_AvecRepere:If not RepereUnique then	with lDlg[0] do begin
				invite:=phrInvChoixDuRepere;longRep:=4;
				if CommandePrecedente<>cm_ModifierDupliquer then
					Reponse:=listeDesReperesDeLaFigure(figure);
			end;
	Dlg_AvecUniteLongueur:If not UniteLongueurUnique then with lDlg[0] do begin
				invite:=phrInvChoixUniteLongueur;longRep:=4;
				if CommandePrecedente<>cm_modifierDupliquer then
					Reponse:=listeUnitesDeLongueurDeLaFigure(figure);
			end;
	Dlg_AvecUniteAngle:with lDlg[0] do begin
				invite:=phrInvChoixUniteAngle;
				if commandePrecedente<>cm_ModifierDupliquer then begin
					Reponse:=phraseDeNumero(MotRadian);
					texte:=phraseDeNumero(MotDegre);
					longRep:=round(max(length(Reponse),length(texte)));
					if degresEnCours then Reponse:=texte+';'+reponse
						else Reponse:=Reponse+';'+texte;
				end;
			end;
  Dlg_AvecTypeCopie:with lDlg[0] do begin
		invite:=phrInvTypeDeCopie;
			case typeDeCopieParDefaut of
        typCopie_BitmapCouleurAjustee:Reponse:=
        	phraseDeNumero(phrComboBitmapCouleur)
          +';'+phraseDeNumero(phrComboVectoriseCouleur)
          +';'+phraseDeNumero(phrComboVectoriseNoirEtBlanc);
        typCopie_VectoriseeCouleur:Reponse:=
        	phraseDeNumero(phrComboVectoriseCouleur)
          +';'+phraseDeNumero(phrComboBitmapCouleur)
          +';'+phraseDeNumero(phrComboVectoriseNoirEtBlanc);
        typCopie_VectoriseeNoirEtBlanc:Reponse:=
        	phraseDeNumero(phrComboVectoriseNoirEtBlanc)
          +';'+phraseDeNumero(phrComboVectoriseCouleur)
          +';'+phraseDeNumero(phrComboBitmapCouleur);
        end;
      end;
  Dlg_AveclargeurImage:with lDlg[0] do begin
    invite:=phrInvUniteDeReference;
		texte:=phraseDeNumero(phrLargeurFenetre);
		Reponse:=phraseDeNumero(phrUniteUxyz);
		if copieImpressionLargeurImageDefaut then Reponse:=texte+';'+Reponse
			else Reponse:=Reponse+';'+texte;
		end;    
	Dlg_AvecVariable:
			with lDlg[0] do if (CommandeEnCours=cm_Imprimer)
				or(commandeEnCours=cm_copierAjuster)
				or(commandeEnCours=cm_vuePlanIsole) then begin
				case commandeEnCours of
					cm_Imprimer:invite:=phrInvImpressionCouleur;
					cm_copierAjuster:invite:=phrInvCopieCouleur;
					cm_vuePlanIsole:invite:=phrInvPlanAmettreDeFace;
					end;
				Reponse:=phraseDeNumero(phrNON);
				texte:=phraseDeNumero(phrOUI);
				longRep:=round(max(length(Reponse),length(texte)));
				case CommandeEnCours of
					cm_imprimer,cm_copierAjuster:if not copieImpressionNBDefaut then Reponse:=texte+';'+reponse
						else Reponse:=Reponse+';'+texte;
					cm_vuePlanIsole:if planIsoleDeFaceParDefaut then Reponse:=texte+';'+reponse
						else Reponse:=Reponse+';'+texte;
				end;
			end else begin
				invite:=phrInvPasModifiable;
				Reponse:=phraseDeNumero(phrOui);
				texte:=phraseDeNumero(phrNon);
				longRep:=round(max(length(Reponse),length(texte)));
				if OC[nLibreActif].PasNonModifiable then Reponse:=texte+';'+reponse
				else Reponse:=Reponse+';'+texte;
			end;
	end;{case DlgAvec}
{unité de longueur pour une utilisation de longueur dans une expression}
If (CommandeEnCours<256)and(CommandeEnCours in ensCmAvecUniteDeLongueurPossible)
	and not UniteLongueurUnique then with lDlg[Nblignes+1] do begin
	DlgUL:=true;invite:=phrInvChoixUniteLongueur;longRep:=4;
		Reponse:=listeUnitesDeLongueurDeLaFigure(figure);
	end;
end;{of with LeDialogue^}
end;end;
{-----------------------------------------------------------------------}
procedure LibereDialogueFigure(figure:PfigureGeospace);
begin with figure^ do begin if LeDialogue<>nil then begin	dispose(LeDialogue);end;
LeDialogue:=nil;end;end;
{-------------------------------------------------------------------------}
procedure AjouteLigneDialogueFigure(figure:PfigureGeospace;ST:string);
begin
	with figure^ do if LeDialogue<>nil then with LeDialogue^,lDlg[numLigne] do
		if length(Reponse)+length(St)<=LongRep then begin
			reponse:=copy(reponse,1,posDebut)+St+
				copy(reponse,posFin+1,length(reponse));
			posFin:=PosDebut+length(St);posDebut:=PosFin;
		end;
end;
{-----------------------------------------------------------------}
procedure PrepareExpressionDialogueFigure(figure:PfigureGeospace;var correct:boolean);
var codeErreur:word;nomSuite:char;
begin codeErreur:=0;
with figure^,LeDialogue^ do begin
Expression:=lDlg[NumLigne].reponse;retireBlancsEnBouts(expression);
correct:=expression<>'';if not correct then exit;
case commandeEnCours of
  cm_affichageTexte:prepareTextePourDessinExpression(figure,expression);
	cm_comAffectation:prepareDessinListeMixte(figure,expression,codeErreur);
	cm_barycentre:prepareDessinListePointsPonderes(figure,expression,codeErreur);
	cm_FonctionNumerique:
		if lDlg[1].reponse='' then codeErreur:=er_ManqueVariableMuette
		else begin Expression:=lDlg[1].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
  cm_fonctionExpression2var:
		if (lDlg[1].reponse='')or(lDlg[2].reponse='') then codeErreur:=er_ManqueVariableMuette
    else if lDlg[1].reponse=lDlg[2].reponse then codeErreur:=er_variablesMuettesDeMemeNom
		else begin Expression:=lDlg[1].reponse+lDlg[2].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
  cm_fonctionExpression3var:
		if (lDlg[1].reponse='')or(lDlg[2].reponse='')or(lDlg[3].reponse='')then
    	codeErreur:=er_ManqueVariableMuette
    else if (lDlg[1].reponse=lDlg[2].reponse)or(lDlg[1].reponse=lDlg[3].reponse)or
      (lDlg[3].reponse=lDlg[2].reponse) then codeErreur:=er_variablesMuettesDeMemeNom
		else begin Expression:=lDlg[1].reponse+lDlg[2].reponse+lDlg[3].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;    
	cm_suiteNonRecurrente:begin if numLigne=2 then expression:='n;'+expression;
		prepareDessinExpression(figure,Expression,codeErreur);end;
	cm_suiteRecurrenteDordre1,cm_suiteRecurrenteDordre2:
		if ((commandeEnCours=cm_suiteRecurrenteDordre1)and(numLigne=3))or
			((commandeEnCours=cm_suiteRecurrenteDordre2)and(numLigne=4)) then
			begin {aller chercher le nom de la suite}
			if ldlg[NbLignes].reponse='' then codeErreur:=er_manqueNomdeLaSuite
			else begin nomSuite:=ldlg[NbLignes].reponse[1];
				if not(nomSuite in ensLettres-['n'])then
					codeErreur:=er_nomDuneSuiteIncorrect;
				if codeErreur=0 then begin expression:=';'+nomSuite+expression;
					prepareDessinExpression(figure,Expression,codeErreur);end;
				end;
		end else prepareDessinExpression(figure,expression,codeErreur);
	cm_CourbeParametree:case numLigne of
		2,3,4:if lDlg[1].reponse='' then codeErreur:=er_ManqueVariableMuette
			else begin Expression:=lDlg[1].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
		5:prepareDessinbornes(figure,Expression,codeErreur);
		else prepareDessinExpression(figure,Expression,codeErreur);end;
	cm_grapheFonction:if numLigne=3 then prepareDessinbornes(figure,Expression,codeErreur)
		else prepareDessinExpression(figure,Expression,codeErreur);
	cm_calculVectoriel,cm_vecteurRepere:
		if numLigne=NbLignes then prepareDessinNomVecteur(Expression,codeErreur)
		else prepareDessinExpression(figure,Expression,codeErreur);
	cm_variableReelle,cm_variableEntiere:
		prepareDessinbornes(figure,Expression,codeErreur);
  cm_grapheFonctionA2variables:if numLigne in [2,4] then prepareDessinbornes(figure,Expression,codeErreur)
  	else prepareDessinExpression(figure,Expression,codeErreur);
	else prepareDessinExpression(figure,Expression,codeErreur);
	end;
correct:=codeErreur<er_lim;
if not correct then afficheMessageErreurN(codeErreur);end;end;
{-------------------------------------------------------------------------}
procedure prepareDonneesObjetAModifier(fig:PfigureGeospace);
var donnees:shortString;i,numLigne:byte;st1,st2:mot;
begin with fig^,OC[numObjetAmodifier] do begin
AnalyseObjet(fig,numObjetAmodifier,donnees);CommandeEnCours:=code;
LibereDialogueFigure(fig);LeDialogue:=New(PStructureDialogue);
with LeDialogue^ do begin
{cas objet selon prototype}
	 	if numodele<>0 then with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do begin
			titre:=0;commentaire:=0;numAide:=cm_prototype;numLigne:=1;DlgAvec:=Dlg_AvecRien;
			DlgUL:=false;ULaDemander:=false;comboBoxSurDeuxLignes:=false;
			PartieDuCommentaire:='';PosDebut:=0;PosFin:=0;Expression:='';
			boitePerso:=true;
			numeroPerso:=numodele;commandeEnCours:=cm_debutPrototype+numeroPerso;
			NbLignes:=NbPseudosAntecedents+1;
			texteDeLaidePerso:=texteAide;
			phraseDeTitrePerso:=@phrTitre[1];
			for i:=1 to NbLignes do with Ldlg[i] do begin
				phraseDinvitePerso:=phrInvite[i];
				invite:=1;Acote:=true;reponseVideAutorisee:=false;
				exprPermise:=(i<NbLignes)and(genreAntecedent[i] in [ge_scalaire,ge_vecteur]);
				if i=NbLignes then longRep:=4
				else case genreAntecedent[i] of
					ge_scalaire,ge_vecteur:longRep:=80;
					ge_droite:longrep:=8;
					else longRep:=4;
					end;
				if i=NbLignes then typeRep:=Sel_tout
				else case genreAntecedent[i] of
					ge_scalaire,ge_vecteur:typeRep:=Sel_expression;
					ge_droite:typeRep:=Sel_PointDroite;
					ge_transformation:typeRep:=Sel_transformation;
					ge_cercle:typeRep:=sel_cercle;
					ge_point:typeRep:=sel_point;
					ge_repere:typeRep:=sel_repere;
					ge_uniteDeLongueur:typeRep:=sel_unite;
          ge_arc:typeRep:=sel_arc;
		      ge_fonction:typeRep:=sel_fonction;
    		  ge_fonctionA2variables:typeRep:=sel_fonctionA2variables;
      		ge_fonctionA3variables:typeRep:=sel_fonctionA3variables;
      		ge_plan:typeRep:=sel_pointPlanNomme;
      		ge_polyedreConvexe:typeRep:=sel_polyedre;
      		ge_sphere:typeRep:=sel_sphere;
      		ge_cone:typeRep:=sel_cone;
      		ge_cylindre:typeRep:=sel_cylindre;
      		ge_troncDeCone:typeRep:=sel_troncDeCone;
      		ge_polygoneConvexe:typeRep:=sel_polygonePourLibre;
					else typeRep:=sel_tout;
					end;
				reponse:=isoleDonnee(donnees);
				end;
			with LDlg[0] do begin reponse:='';LongRep:=0;phraseDinvitePerso:='';
				reponseVideAutorisee:=false;
				acote:=true;typeRep:=0;ExprPermise:=false;end;
			if NbLignes<11 then for i:=Nblignes+1 to 11 do with LDlg[i] do begin
				Reponse:='';LongRep:=0;phraseDinvitePerso:='';acote:=true;
				reponseVideAutorisee:=false;
				typeRep:=0;ExprPermise:=false;end;
			exit;
		end;
{fin du cas objet selon prototype}
		boitePerso:=false;
			with LDlg[0] do begin reponse:='';LongRep:=0;end;
			if code in ensCmAvecRepere then begin
				{on rétablit comme premier élément de la liste des repères,
				 le repère de l'objet et on efface son nom dans la chaine donnees}
				i:=pos(';',donnees);
				if i>0 then begin st1:=copy(donnees,1,i-1);delete(donnees,1,i);end;
				if not RepereUnique then begin
					st2:=ListeDesReperesDeLaFigure(fig);i:=pos(st1+';',st2+';');
					with LDlg[0] do begin
						reponse:=st1+';'+copy(st2,1,i-1);delete(st2,1,i+length(st1)-1);
						reponse:=reponse+';'+st2;
						while pos(';;',reponse)>0 do delete(reponse,pos(';;',reponse),1);
						{dans le cas où deux ';;' dans reponse}
					end;
				end;
			end;
			if (code in ensCmAvecUniteDangle) then begin
				i:=pos(';',donnees);
				if i>0 then begin st1:=copy(donnees,1,i-1);delete(donnees,1,i);end;
				if st1=phraseDeNumero(MotDegre) then
					st2:=phraseDeNumero(MotRadian) else st2:=phraseDeNumero(MotDegre);
				lDlg[0].longRep:=round(Max(length(st1),length(st2)));
				LDlg[0].reponse:=st1+';'+st2;
			end;
			if code in ensCmAvecUniteDeLongueur then begin
				{on rétablit comme premier élément de la liste des UL,
				 l'UL de l'objet et on efface son nom dans la chaine donnees}
				i:=pos(';',donnees);
				if i>0 then begin st1:=copy(donnees,1,i-1);delete(donnees,1,i);end;
				if not UniteLongueurUnique then begin
					st2:=listeUnitesDeLongueurDeLaFigure(fig);i:=pos(st1+';',st2+';');
					with LDlg[0] do begin
						reponse:=st1+';'+copy(st2,1,i-1);delete(st2,1,i+length(st1)-1);
						reponse:=reponse+';'+st2;
						while pos(';;',reponse)>0 do delete(reponse,pos(';;',reponse),1);
						{dans le cas où deux ';;' dans reponse}
					end;
				end;
			end;
			{on place les autres données dans les bonnes lignes de dialogue}
			numLigne:=1;
			while pos(';',donnees)>0 do begin
				i:=pos(';',donnees);lDlg[numLigne].reponse:=copy(donnees,1,i-1);
				delete(donnees,1,i);inc(NumLigne);
			end;
			lDlg[numLigne].reponse:=donnees;
			if NumLigne<11 then for i:=NumLigne+1 to 11 do with LDlg[i] do begin
				Reponse:='';LongRep:=0;
			end;
		end;{with dialogue}
	end;{with fig}
end;
{-----------------------------------------------------------------}
begin end.