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
{version delphi du 04-04-2004}
unit GPinterf;
interface

uses Windows,GCconst,GPconst,baseType,baseProc,GPensCm,GPNumero,GPtype,GPbasCal,
	GPatome,GPconstr,GPdesFig,GPCtExpr,GPctrl,GPcreObj,GPanObj,GPmodele;

{concerne le style}
procedure ModifieStyleObjet(fig:PfigureGeoplan;i:byte);export;
procedure ModifieStyleSelection(fig:PfigureGeoplan);
{concerne les les saisies}
procedure prepareDonneesObjetAModifier(fig:PfigureGeoplan);
procedure initDialogueBoiteSaisie(Figure:PFigureGeoplan);export;
procedure LibereDialogueFigure(figure:PfigureGeoplan);export;
procedure AjouteLigneDialogueFigure(figure:PFigureGeoplan;ST:string);export;
procedure PrepareExpressionDialogueFigure(figure:PFigureGeoplan;
		var correct:boolean);export;
{-----------------------------------------------------------------}
implementation


procedure ModifieStyleSelection(fig:PfigureGeoplan);
var i:byte;
begin with fig^ do begin
for i:=1 to NbOC do if (i in ensembleSelectionne) then
    with OC[i] do begin GD.recoitStyle(styleSelectionne);
	  if (styleSelectionne in [sty_dessine,Sty_ContinuFin,Sty_ContinuEpais])
    	and(genre=ge_courbe) then construitObjet(fig,i);
	  end;
figureModifiee:=true;redessine(fig);
end;end;
{-----------------------------------------------------------------}
procedure ModifieStyleObjet(fig:PfigureGeoplan;i:byte);
begin with fig^,OC[i] do begin
if (genre=ge_courbe)and(not GD.Adessiner)and(styleSelectionne=sty_dessine)
	then begin GD.recoitStyle(styleSelectionne);construitObjet(fig,i);
    figureModifiee:=true;redessine(fig);exit;end;
GD.recoitStyle(styleSelectionne);
figureModifiee:=true;redessine(fig);
end;end;
{-----------------------------------------------------------------}
function ListeDesReperesDeLaFigure(fig:PfigureGeoplan):mot;
var i:word;m:mot;
begin with fig^ do begin
if (repereEnCours=0)or OC[repereEnCours].accesInterdit then repereEnCours:=4;
m:=nomOC(RepereEnCours);
if repereEnCours<>4 then m:=m+';'+nomOC(4);
for i:=premOC to NbOC do if i<>RepereEnCours then with OC[i] do
	if not accesInterdit and(code=cm_Repere) then m:=m+';'+nomOC(i);
listeDesReperesDeLaFigure:=m;end;end;
{-----------------------------------------------------------------}
function listeUnitesDeLongueurDeLaFigure(fig:PfigureGeoplan):mot;
var i:word;m:mot;
begin with fig^ do begin
if (commandePrecedente=cm_modifierDupliquer) then with OC[numObjetAmodifier] do
	if (code in ensCmAvecUniteDeLongueurPossible)and(nuUL<>0) then begin
  m:=nomOC(nuUL);
  for i:=1 to NbOC do if i<>nuUL then with OC[i] do
			if not accesInterdit and(code=cm_UniteDeLongueur) then m:=m+';'+nomOC(i);
  result:=m;exit;end;
if (UniteDeLongueurEnCours=0)or OC[UniteDeLongueurEnCours].accesInterdit
	then UniteDeLongueurEnCours:=7;
m:=nomOC(UniteDeLongueurEnCours);
if uniteDeLongueurEnCours<>7 then m:=m+';'+nomOC(7);
for i:=premOC to NbOC do if i<>UniteDeLongueurEnCours then with OC[i] do
			if not accesInterdit and(code=cm_UniteDeLongueur) then m:=m+';'+nomOC(i);
listeUnitesDeLongueurDeLaFigure:=m;end;end;
{-----------------------------------------------------------------}
{***** concerne les boites de saisie *************}
{-----------------------------------------------------------------}
procedure PrepareDonneesComboBox2Copier(figure:PfigureGeoplan);
var Texte:string;
begin	with figure^,LeDialogue^,lDlg[nbLignes+1] do begin
invite:=phrInvUniteDeReference;
texte:=phraseDeNumero(phrLargeurFenetre);
Reponse:=phraseDeNumero(phrUniteUoxy);
if copieImpressionLargeurImageDefaut then Reponse:=texte+';'+Reponse
	else Reponse:=Reponse+';'+texte;
end;end;
{-----------------------------------------------------------------}
procedure PrepareDonneesParametresPilotage(figure:PfigureGeoplan);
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
		cm_PointLibre,cm_PointDansCadre:txt:=phraseDeNumero(phrUniteUoxy);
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
			if (Ant1=2) or (Ant1=3) then txt:=phraseDeNumero(phrUniteUoxy)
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
			end else if OC[An1(nlibreActif)].code=cm_DroiteAvecRepere then begin
				{droite repérée}
				txt:=phraseDeNumero(phrUniteRepereDroite);
				i:=pos('#',txt);delete(txt,i,2);
				txt:=copy(txt,1,i-1)+nomOC(AN1(nLibreActif))+copy(txt,i,length(txt)-i);
			end else txt:=phraseDeNumero(phrUniteUoxy);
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
		cm_PointACoordonneesEntieres,cm_PointaAbscisseEntiere:exit;
		cm_VariableReelle,cm_VariableEntiere:begin {bouclé ou non}
			DlgUL:=true;ULaDemander:=true;
			with lDlg[nbLignes+1] do begin
				invite:=phrInvChoixParametrePilotage;LongRep:=10;
				if commandePrecedente<>cm_ModifierDupliquer then begin
					Reponse:=phraseDeNumero(phrPilotageNonBoucle);
					texte:=phraseDeNumero(phrPilotageBoucle);
					longRep:=round(max(length(Reponse),length(texte)));
					if OC[NLibreActif].EnBoucle then Reponse:=Texte+';'+Reponse else Reponse:=Reponse+';'+texte;
				end;
			end;
		end;
		cm_PointLibre,cm_PointDansCadre,cm_PointMobileSurSegment,
		cm_PointMobileSurdemiDroite,cm_PointMobileSurDroite,
		cm_PointMobileSurCercle,cm_PointMobileSurArc:begin
			DlgUL:=true;ULaDemander:=true;
			with lDlg[nbLignes+1] do begin
				Reponse:=RepSelonCode;
				invite:=phrInvDimensionReference;
				texte:=phraseDeNumero(phrLargeurFenetre);
				longRep:=round(max(length(Reponse),length(texte)));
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
procedure InitialisationsPoints(fig:PfigureGeoplan);
begin with fig^,LeDialogue^ do case commandeEnCours of
	{points libres}
cm_PointLibre:AjLdlg(phrInvNomDesPoints,40,Sel_Tout);
cm_PointACoordonneesEntieres:AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
cm_PointDansCadre:begin
	AjLdlg(phrInvNomDuCadre,4,Sel_Cadre);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurSegment:begin
	AjLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurdemiDroite:begin
	AjLdlg(phrInvNomDeLaDemiDroite,8,Sel_PointDemidroite);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurDroite:begin
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurCercle:begin
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointMobileSurArc:begin
	AjLdlg(phrInvNomDeLArc,4,Sel_Arc);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointaAbscisseEntiere:begin
	AjLdlg(phrInvNomDeLaDroiteAvecRepere,8,Sel_PointOuDroiteAvecRepere);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
	{points repérés}
cm_PointReperedansPlan:begin
	AjLdlg(phrInvAbscisse,80,Sel_Expression);
	AjLdlg(phrInvOrdonnee,80,Sel_Expression);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointRepereSurDroite:begin
	AjLdlg(phrInvNomDeLaDroiteAvecRepere,8,Sel_PointouDroiteAvecRepere);
	AjLdlg(phrInvAbscisse,80,Sel_Expression);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointRepereSurDemiDroite:begin
	AjLdlg(phrInvDemiDroite,8,Sel_PointDemidroite);
	AjLdlg(phrInvDistanceOrigine,80,Sel_Expression);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
cm_PointRepereSurCercle:begin
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvAngleAvecOx,80,Sel_Expression);
	AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
	end;
	{points d'intersection}
cm_InterDroites:begin
	AjLdlg(phrInvPremiereDroite,8,Sel_PointDroite);
	AjLdlg(phrInvDeuxiemeDroite,8,Sel_PointDroite);
	AjLdlg(phrInvPointDintersection,4,Sel_Tout);
	end;
cm_InterDC2pts:begin
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvPointsDintersection,8,Sel_Tout);
	end;
cm_InterDC1pt:begin
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvPointDejaConnu,4,Sel_Point);
	AjLdlg(phrInvPointDintersection2,4,Sel_Tout);
	end;
cm_InterCC2pts:begin
	AjLdlg(phrInvPremierCercle,4,Sel_Cercle);
	AjLdlg(phrInvDeuxiemeCercle,4,Sel_Cercle);
	AjLdlg(phrInvPointsDintersection,8,Sel_Tout);
	end;
cm_InterCC1pt:begin
	AjLdlg(phrInvPremierCercle,4,Sel_Cercle);
	AjLdlg(phrInvDeuxiemeCercle,4,Sel_Cercle);
	AjLdlg(phrInvPointDejaConnu,4,Sel_Point);
	AjLdlg(phrInvPointDintersection2,4,Sel_Tout);
	end;
	{points divers}
cm_Milieu:begin
	AjLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	AjLdlg(phrInvNomDuMilieu,4,Sel_Tout);
	end;
cm_CentreDeGravite:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvCentreDeGravite,4,Sel_Tout);
	end;
cm_CentreCercleInscrit:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvCentreDuCercleInscrit,4,Sel_Tout);
	end;
cm_CentreCercleCirconscrit:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvCentreDuCercleCirconscrit,4,Sel_Tout);
	end;
cm_Orthocentre:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvOrthocentre,4,Sel_Tout);
	end;
cm_CentreCerclePredefini:begin
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvNomDuCentre,4,Sel_Tout);
	end;
cm_Barycentre:begin commentaire:=phrComBarycentre;
	AjLdlg(phrInvPointsPonderes,80,Sel_Expression);dessous;
	AjLdlg(phrInvBarycentre,4,Sel_Tout);
	end;
	{point image}
cm_ParTranslation:begin
	AjLdlg(phrInvTranslationDeVecteur,80,Sel_Expression);dessous;
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParTranslationPointimage:begin
	AjLdlg(phrInvQuiTransformeLePoint,4,Sel_Point);
	AjLdlg(phrInvEnLePoint,4,Sel_Point);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSymetrieAxiale:begin
	AjLdlg(phrInvSymetrieDaxe,8,Sel_PointDroite);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSymetrieCentrale:begin
	AjLdlg(phrInvSymetrieDeCentre,4,Sel_Point);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParHomImage,cm_ParSimilitudeCentrePointImage:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAntecedent,4,Sel_Point);
	AjLdlg(phrInvImage,4,Sel_Point);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParHomRapport:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvRapport,80,Sel_Expression);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParProjection:begin
	AjLdlg(phrInvSurLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParRotAngleNum:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle,80,Sel_Expression);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParRotAngle3pt:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle3pt,12,Sel_Point);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParSimilitudeCentreAngleRapport:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle,80,Sel_Expression);
	AjLdlg(phrInvRapport,80,Sel_Expression);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParPredefinie:begin
	AjLdlg(phrInvTransformation,4,Sel_Transformation);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
	end;
cm_ParProjectionSurDroiteParallelementADroite:begin
	AjLdlg(phrInvSurLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvParallelementALaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvAntecedents,80,Sel_Point);dessous;
	AjLdlg(phrInvImagesRespectives,80,Sel_Tout);dessous;
  end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsLignes(fig:PfigureGeoplan);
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
	AjLdlg(phrInvDroitePassantPar,4,Sel_Point);
	AjLdlg(phrInvEtParalleleALaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_Perpendiculaire:begin
	AjLdlg(phrInvDroitePassantPar,4,Sel_Point);
	AjLdlg(phrInvEtPerpendiculaireALaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_Mediatrice:begin
	AjLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	AjLdlg(phrInvNomDeLaMediatrice,4,Sel_Tout);
	end;
cm_Bissectrice:begin
	AjLdlg(phrInvAngle3pt,12,Sel_Point);
	AjLdlg(phrInvNomDeLaBissectrice,4,Sel_Tout);
	end;
cm_DroiteImage:begin
	AjLdlg(phrInvDroiteAntecedent,8,Sel_PointDroite);
	AjLdlg(phrInvNomTransformation,4,Sel_Transformation);
	AjLdlg(phrInvDroiteImage,4,Sel_Tout);
	end;
cm_DroitePtCoef:begin
	AjLdlg(phrInvDroitePassantPar,4,Sel_Point);
	AjLdlg(phrInvCoefficientDirecteur,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_DroiteEquation:begin commentaire:=phrComDroiteEquation;
	AjLdlg(phrInvEquation,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_DroiteNommeeDeuxPoints:begin
	AjLdlg(phrInvDroiteDeuxPoints,8,Sel_Point);
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
cm_DroiteAvecRepere:begin
	AjLdlg(phrInvDroitePassantPar,4,Sel_Point);
	AjLdlg(phrInvVecteurUnitaire,80,Sel_Expression);
	AjLdlg(phrInvPasDeGraduation,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaDroite,4,Sel_Tout);
	end;
	{cercles}
cm_CerCentreRayon:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvRayon,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerCentrePoint:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvPointDuCercle,4,Sel_Point);
	AjLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerCirconscrit,cm_CerInscrit:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerCentreTangente:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvNomTangente,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerDiametre:begin
	AjLdlg(phrInvNomDiametre,8,Sel_PointSegment);
	AjLdlg(phrInvNomDuCercle,4,Sel_Tout);
	end;
cm_CerImage:begin
	AjLdlg(phrInvCercleAntecedent,4,Sel_Cercle);
	AjLdlg(phrInvNomTransformation,4,Sel_Transformation);
	AjLdlg(phrInvCercleImage,4,Sel_Tout);
	end;
	{arcs}
cm_DemiCercle:begin Commentaire:=phrInfoSensArc;
	AjLdlg(phrInvOrigine,4,Sel_Point);
	AjLdlg(phrInvExtremite,4,Sel_Point);
	AjLdlg(phrInvNomDeLarc,4,Sel_Tout);
	end;
cm_ArcDefiniParCercle:begin Commentaire:=phrInfoSensArc;
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvOrigine,4,Sel_Point);
	AjLdlg(phrInvExtremite,4,Sel_Point);
	AjLdlg(phrInvNomDeLarc,4,Sel_Tout);
	end;
cm_ArcDefiniParCentre:begin	Commentaire:=phrInfoSensArc;
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvOrigine,4,Sel_Point);
	AjLdlg(phrInvExtremite,4,Sel_Point);
	AjLdlg(phrInvNomDeLarc,4,Sel_Tout);
	end;
	{courbes}
cm_CourbeLieu:begin
	AjLdlg(phrInvPilote,4,Sel_PilotePourLieu);
	AjLdlg(phrInvNomDuPointQuiDecritLeLieu,4,Sel_Point);
	AjLdlg(phrInvDecoupage,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
  if commandePrecedente<>cm_modifierDupliquer then lDlg[3].reponse:='300';
	end;
cm_CourbeGraphe:begin
	AjLdlg(phrInvNomDeLaFonction,4,Sel_Fonction);
	AjLdlg(phrInvBornes,80,Sel_Expression);
	AjLdlg(phrInvDecoupageAsterisque,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
  if commandePrecedente<>cm_modifierDupliquer then lDlg[3].reponse:='300';
  numeroAsterisque:=phrComDecoupageAsterisque;
	end;
cm_grapheFonction:begin
	AjLdlg(phrInvExpressionDeLafonctionVariableX,80,Sel_Expression);dessous;
	AjLdlg(phrInvBornes,80,Sel_Expression);
	AjLdlg(phrInvDecoupage,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
  if commandePrecedente<>cm_modifierDupliquer then lDlg[3].reponse:='300';
	end;
cm_CourbeParametree:begin numLigne:=2;
	AjLdlg(phrInvNomDuParametre,1,Sel_Rien);
	if commandePrecedente<>cm_modifierDupliquer then lDlg[1].reponse:='t';
	AjLdlg(phrInvExpressionDeLabscisseX,80,Sel_Expression);dessous;
	AjLdlg(phrInvExpressionDeLordonneeY,80,Sel_Expression);dessous;
	AjLdlg(phrInvBornes,80,Sel_Expression);
	AjLdlg(phrInvDecoupage,80,Sel_Expression);
  if commandePrecedente<>cm_modifierDupliquer then lDlg[5].reponse:='300';
	AjLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
  end;
cm_Polaire:begin commentaire:=phrComPolaire;numLigne:=2;
	AjLdlg(phrInvNomDuParametreAngulaire,1,Sel_Rien);
	if commandePrecedente<>cm_modifierDupliquer then lDlg[1].reponse:='t';
	AjLdlg(phrInvRayonVecteur,80,Sel_Expression);dessous;
	AjLdlg(phrInvBornes,80,Sel_Expression);
	AjLdlg(phrInvDecoupage,80,Sel_Expression);
  if commandePrecedente<>cm_modifierDupliquer then lDlg[4].reponse:='300';
	AjLdlg(phrInvNomDeLaCourbe,4,Sel_Tout);
	end;
cm_GrapheSuite:begin
	AjLdlg(phrInvNomDeLaSuite,4,Sel_Suite);
	AjLdlg(phrInvBornesGrapheSuite,80,Sel_Expression);
	AjLdlg(phrInvNomDuGraphe,4,Sel_Tout);
	end;
	{polygones}
cm_PolygoneParSommets:begin
	AjLdlg(phrInvListeDesSommets,80,Sel_Point);dessous;
	AjLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
cm_PolygoneRegulier:begin
	AjLdlg(phrInvNombreDeCotes,80,Sel_Expression);
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvNomDunSommet,4,Sel_Point);
	AjLdlg(phrInvNomDuPolygone,4,Sel_Tout);
	end;
	{rectangles}
cm_RectDiagonale:begin
	AjLdlg(phrInvDiagonaleDuRectangle,8,Sel_PointSegment);
	AjLdlg(phrInvNomDuRectangle,4,Sel_Tout);
	end;
cm_RectNumerique:begin
	AjLdlg(phrInvAbscisseGauche,80,Sel_Expression);
	AjLdlg(phrInvOrdonneeBas,80,Sel_Expression);
	AjLdlg(phrInvLargeur,80,Sel_Expression);
	AjLdlg(phrInvHauteur,80,Sel_Expression);
	AjLdlg(phrInvNomDuRectangle,4,Sel_Tout);
	end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsAffichages(fig:PfigureGeoplan);
var num:byte;
begin with fig^,LeDialogue^ do begin
case commandeEnCours of
	cm_F9ScalaireDejaDefini:ajLdlg(phrInvNomDuScalaire,4,Sel_Scalaire);
		cm_F9CoordonneesPoint:begin
			AjLdlg(phrInvNomDuPoint,4,Sel_Point);
			end;
		cm_F9equationreduite:begin
			AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
			end;
		cm_F9equationdroite:begin
			AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
			end;
		cm_AffichageLongueurSegment:begin
			AjLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
			end;
		cm_AffichageAireTriangle:begin
			AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
			end;
		cm_AffichageAngleGeometrique: begin
			AjLdlg(phrInvAngle3pt,12,Sel_Point);
			end;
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
procedure InitialisationsCommandes(fig:PfigureGeoplan);
var num:byte;
begin with fig^,LeDialogue^ do begin case commandeEnCours of
	cm_ComCreationIterative:begin commentaire:=phrComSeparateurs;
		ajLdlg(phrInvObjetsAReproduire,40,Sel_Tout);
		ajLdlg(phrInvAntecedentsARemplacer,40,Sel_Tout);
		ajLdlg(phrInvRespectivementPar,40,Sel_Tout);
		ajLdlg(phrInvParLaTouche,7,Sel_Commande);end;
	cm_ComDessin:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvObjetsAChangerDEtat,80,Sel_DessinableNP);dessous;
		AjLdlg(phrInvParLaTouche,7,Sel_Commande);
		end;
	cm_ComDessinParEtapes:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvObjetsAChangerDEtat,80,Sel_dessinableNP);dessous;
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComAleatoire:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvObjetsAAffecterAleatoirement,80,Sel_Affectablesalea);dessous;
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComPosition:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvListeDesObjetsAPositionner,80,Sel_Memorisables);dessous;
		AjLdlg(phrInvTouchePourRestituerPosition,7,Sel_commande);
		end;
	cm_ComTrace:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvListeDesObjetsGarderTrace,80,Sel_Tracable);dessous;
		AjLdlg(phrInvTouchePourEntrerSortir,7,Sel_commande);
		end;
	cm_ComTraceALaDemande:begin commentaire:=phrComComTracesAlaDemande;
		AjLdlg(phrInvListeDesObjetsGarderTrace,80,Sel_Tracable);dessous;
		AjLdlg(phrInvTouchePourEntrerSortir,7,Sel_commande);
		end;
	cm_ComAffectation:begin commentaire:=phrComSeparateurs;
		AjLdlg(phrInvListeDesObjetsAAffecter,80,Sel_Pilotable);dessous;
		AjLdlg(phrInvValeursAPrendre,80,Sel_expression);dessous;
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComZoomSurPoint:begin
		AjLdlg(phrInvNomDuPoint,4,Sel_Point);
		AjLdlg(phrInvRapport,80,Sel_expression);
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComSelection:begin
		AjLdlg(phrInvNomDeLObjetLibre,4,Sel_Pilotable);dessous;
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComRepetition:begin
		AjLdlg(phrInvcommandesArepeter,80,Sel_Commande);dessous;
		AjLdlg(phrInvNombreDeFois,80,Sel_Expression);
		AjLdlg(phrInvPeriodeMinimum,80,Sel_Expression);
		AjLdlg(phrInvParLaTouche,7,Sel_commande);
		end;
	cm_ComNettoyageTraces:AjLdlg(phrInvParLaTouche,7,Sel_commande);
  cm_comTableauDeValeurs:begin commentaire:=phrComComTableauDeValeurs;
    AjLdlg(phrInvVariablesEtDecimales,80,Sel_expression);dessous;
    AjLdlg(phrInvValeurInitiale,80,sel_expression);
    AjLdlg(phrInvPasDeCalcul,80,sel_expression);
    AjLdlg(phrInvNombreDeLignes,80,sel_expression);
    AjLdlg(phrInvParLaTouche,7,Sel_commande);
  	end;
	end;
AjLdlg(phrInvNomDeLaCommande,4,Sel_Tout);
with lDlg[NbLignes] do if reponse='' then begin num:=0;
	while numOCSelonNomAvecVec('Cm'+chaine(num))>0 do inc(num);
	reponse:='Cm'+chaine(num);end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsComplexes(fig:PfigureGeoplan);
begin with fig^,LeDialogue^ do case commandeEnCours of
cm_pointRepereAffixe:begin
  AjLdlg(phrInvAffixe,80,Sel_Expression);dessous;
  AjLdlg(phrInvNomDuPoint,4,Sel_Tout);
  end;
cm_vecteurRepereAffixe:begin
  AjLdlg(phrInvAffixe,80,Sel_Expression);dessous;
  AjLdlg(phrInvNomDuVecteur,9,Sel_Tout);
  end;
cm_affixePoint:begin
  AjLdlg(phrInvNomDuPoint,4,Sel_Point);
  AjLdlg(phrInvNomDeLaffixe,4,Sel_Tout);
  end;
cm_affixeVecteur:begin
  AjLdlg(phrInvVecteur,80,Sel_Expression);
  AjLdlg(phrInvNomDeLaffixe,4,Sel_Tout);
  end;
cm_expressionComplexe:begin
	AjLdlg(phrInvExpressionAlgebriqueComplexe,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDuComplexe,4,Sel_Tout);
  end;
cm_fonctionDeCdansC:begin
	AjLdlg(phrInvNomDeLaVariableMuette,1,Sel_Rien);
	AjLdlg(phrInvExpressionDeLaFonction,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaFonction,4,Sel_Tout);
  end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsAutresCreations(fig:PfigureGeoplan);
begin with fig^,LeDialogue^ do case commandeEnCours of
	{*** TRANSFORMATIONS ***}
cm_Translation:begin
	AjLdlg(phrInvVecteur,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaTranslation,4,Sel_Tout);
	end;
cm_TranslationPointImage:begin
	AjLdlg(phrInvQuiTransformeLePoint,4,Sel_Point);
	AjLdlg(phrInvEnLePoint,4,Sel_Point);
	AjLdlg(phrInvNomDeLaTranslation,4,Sel_Tout);
	end;
cm_SymetrieAxiale:begin
	AjLdlg(phrInvNomDeLaxe,8,Sel_PointDroite);
	AjLdlg(phrInvNomDeLaSymetrie,4,Sel_Tout);
	end;
cm_SymetrieCentrale:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvNomDeLaSymetrie,4,Sel_Tout);
	end;
cm_RotAngleNum:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaRotation,4,Sel_Tout);
	end;
cm_RotAngle3pt:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle3pt,12,Sel_Point);
	AjLdlg(phrInvNomDeLaRotation,4,Sel_Tout);
	end;
cm_HomothetieDefinieParRapport:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvRapport,80,Sel_Expression);
	AjLdlg(phrInvNomDeLhomothetie,4,Sel_Tout);
	end;
cm_HomothetieDefinieParImage:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAntecedent,4,Sel_Point);
	AjLdlg(phrInvImage,4,Sel_Point);
	AjLdlg(phrInvNomDeLhomothetie,4,Sel_Tout);
	end;
cm_SimilitudeCentreAngleRapport:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAngle,80,Sel_Expression);
	AjLdlg(phrInvRapport,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaSimilitude,4,Sel_Tout);
	end;
cm_SimilitudeCentrePointImage:begin
	AjLdlg(phrInvNomDuCentre,4,Sel_Point);
	AjLdlg(phrInvAntecedent,4,Sel_Point);
	AjLdlg(phrInvImage,4,Sel_Point);
	AjLdlg(phrInvNomDeLaSimilitude,4,Sel_Tout);
	end;
cm_Composee:begin
	AjLdlg(phrInvPremiereTransformation,4,Sel_Transformation);
	AjLdlg(phrInvSuivieDe,4,Sel_Transformation);
	AjLdlg(phrInvNomDeLaComposee,4,Sel_Tout);
	end;
	{*** NUMERIQUE ***}
cm_VariableEntiere,cm_variableReelle:begin
	AjLdlg(phrInvBornes,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
	end;
cm_VariableEntiereLibre,cm_VariableReelleLibre:
	AjLdlg(phrInvNomDeLaVariable,4,Sel_Tout);
cm_CalculAlgebrique:begin
	AjLdlg(phrInvExpressionDuCalcul,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDuCalcul,4,Sel_Tout);
	end;
cm_indicePremierNul:begin
	AjLdlg(phrInvNomDeLaSuite,4,Sel_Suite);
	AjLdlg(phrInvNomDeLindice,4,Sel_Tout);
	end;
cm_FonctionNumerique:begin
	AjLdlg(phrInvNomDeLaVariableMuette,1,Sel_Rien);
	AjLdlg(phrInvExpressionDeLaFonction,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaFonction,4,Sel_Tout);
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
	AjLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	AjLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
cm_suiteRecurrenteDordre1:begin
	AjLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	AjLdlg(phrInvValeurDuPremierTerme,80,Sel_Expression);
	AjLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
cm_suiteRecurrenteDordre2:begin
	AjLdlg(phrInvDefinieApartirDe,80,Sel_Expression);
	AjLdlg(phrInvValeurDuPremierTerme,80,Sel_Expression);
	AjLdlg(phrInvValeurDuDeuxiemeTerme,80,Sel_Expression);
	AjLdlg(phrInvDefinitionDuTermeDindiceN,80,Sel_Expression);dessous;
	AjLdlg(phrInvNomDeLaSuite,1,Sel_Tout);
	end;
	{calculs géométriques}
cm_CalLongueurSegment:begin
	AjLdlg(phrInvNomDuSegment,8,Sel_PointSegment);
	AjLdlg(phrInvNomDeLaLongueur,4,Sel_Tout);
	end;
cm_CalRayonCercle:begin
	AjLdlg(phrInvNomDuCercle,4,Sel_Cercle);
	AjLdlg(phrInvNomDuRayon,4,Sel_Tout);
	end;
cm_CalAireTriangle:begin
	AjLdlg(phrInvNomDuTriangle,12,Sel_Point);
	AjLdlg(phrInvNomDeLaire,4,Sel_Tout);
	end;
cm_CalCoefficientDirecteur:begin
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuCoefficientDirecteur,4,Sel_Tout);
	end;
cm_CalDistancePointDroite:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_Point);
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDeLaDistance,4,Sel_Tout);
	end;
cm_CalProduitScalaire:begin
	AjLdlg(phrInvPremierVecteur,80,Sel_Expression);
	AjLdlg(phrInvDeuxiemeVecteur,80,Sel_Expression);
	AjLdlg(phrInvNomDuProduitScalaire,4,Sel_Tout);
	end;
cm_CalAbscissePointSurDroite:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_Point);
	AjLdlg(phrInvRepereDeLaDroite,8,Sel_PointouDroiteAvecRepere);dessous;
	AjLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalAngleGeometrique:begin
	AjLdlg(phrInvAngle3pt,12,Sel_Point);
	AjLdlg(phrInvNomDeLaMesure,4,Sel_Tout);
	end;
cm_CalAngleVecteurs:begin
	AjLdlg(phrInvPremierVecteur,80,Sel_Expression);
	AjLdlg(phrInvDeuxiemeVecteur,80,Sel_Expression);
	AjLdlg(phrInvNomDeLaMesureDeLangle,4,Sel_Tout);
	end;
cm_CalAbscissePointDansPlan:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_Point);
	AjLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalOrdonneePointDansPlan:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_Point);
	AjLdlg(phrInvNomDeLordonnee,4,Sel_Tout);
	end;
cm_CalAbscisseVecteur:begin
	AjLdlg(phrInvVecteur,80,Sel_Expression);
	AjLdlg(phrInvNomDeLabscisse,4,Sel_Tout);
	end;
cm_CalOrdonneeVecteur:begin
	AjLdlg(phrInvVecteur,80,Sel_Expression);
	AjLdlg(phrInvNomDeLordonnee,4,Sel_Tout);
	end;
	{*** REPËRE, UNITE DE LONGUEUR, CADRE ***}
cm_Repere:begin
	AjLdlg(phrInvOrigine,4,Sel_Point);
	AjLdlg(phrInvPremierVecteur,80,Sel_Expression);
	AjLdlg(phrInvDeuxiemeVecteur,80,Sel_Expression);
	AjLdlg(phrInvHorizontal,48,Sel_Expression);
	AjLdlg(phrInvVertical,48,Sel_Expression);
	AjLdlg(phrInvNomDuRepere,4,Sel_Tout);
	end;
cm_UniteDeLongueur:begin
	AjLdlg(phrInvVecteurUnitaire,80,Sel_Expression);
	AjLdlg(phrInvNomDeLunite,4,Sel_Tout);
	end;
cm_Cadre:begin
	AjLdlg(phrInvDiagonaleDuCadre,8,Sel_PointSegment);
	AjLdlg(phrInvNomDuCadreNouveau,4,Sel_Tout);
	end;
	{*** VECTEUR ***}
cm_CalculVectoriel:begin
	AjLdlg(phrInvExpressionvectorielle,80,Sel_Expression);
	AjLdlg(phrInvNomDuVecteur,9,Sel_Tout);
	lDlg[2].ExprPermise:=true;
	end;
cm_VecteurRepere:begin
	AjLdlg(phrInvAbscisse,80,Sel_Expression);
	AjLdlg(phrInvOrdonnee,80,Sel_Expression);
	AjLdlg(phrInvNomDuVecteur,9,Sel_Tout);
	Ldlg[3].ExprPermise:=true;
	end;
	{*** DEMI-PLAN ***}
cm_DemiPlanDroitePoint:begin
	DlgAvec:=Dlg_AvecOuvertFerme;
	AjLdlg(phrInvNomDeLaDroite,8,Sel_PointDroite);
	AjLdlg(phrInvNomDuPoint,4,Sel_Point);
	AjLdlg(phrInvNomDuDemiPlan,4,Sel_Tout);
	end;
 cm_DemiPlanInequation:begin commentaire:=phrComInEquation;
	 AjLdlg(phrInvInequation,80,Sel_Expression);
	 AjLdlg(phrInvNomDuDemiPlan,4,Sel_Tout);
	 end;
end;end;
{-----------------------------------------------------------------}
procedure InitialisationsAutresMenusEtPrototypes(fig:PfigureGeoplan);
var i:byte;
begin with fig^,LeDialogue^ do case commandeEnCours of
	{menus additionnels dus aux prototypes}
cm_DebutPrototype+1..cm_DebutPrototype+50:begin 
	NumeroPerso:=CommandeEnCours-cm_DebutPrototype;
	with PBlocModeles(BlocModeles)^.Modele[NumeroPerso]^ do begin
		texteDeLaidePerso:=texteAide;
		phraseDeTitrePerso:=@phrTitre[1];
		NbLignes:=NbPseudosAntecedents+1;
		for i:=1 to NbLignes do with lDlg[i] do begin
		 phraseDinvitePerso:=phrInvite[i];
		 invite:=1;Acote:=true;ReponseVideAutorisee:=false;
		 exprPermise:=(i<NbLignes)and(genreAntecedent[i] in [ge_scalaire,ge_vecteur,ge_complexe]);
		 if i=NbLignes then longRep:=4
		 else case genreAntecedent[i] of
			 ge_scalaire,ge_vecteur,ge_complexe:longRep:=80;
			 ge_droite:longrep:=8;
			 else longRep:=4;
		end;
		if i=NbLignes then typeRep:=Sel_tout
		else case genreAntecedent[i] of
			ge_scalaire,ge_vecteur,ge_complexe:typeRep:=Sel_expression;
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
      ge_fonctionDeCdansC:typeRep:=sel_fonctionDeCdansC;
      else typeRep:=sel_tout;
		end;{case}
		end;{for}
	end;
end;
	{menu fichier}
cm_Imprimer:begin
	AjLdlg(phrInvNombreDeMillimetresUniteDeReference,4,Sel_Rien);
  DlgAvec:=Dlg_AveclargeurImage;
  with lDlg[1] do if copieImpressionMMdefaut<>0 then Reponse:=chaine(copieImpressionMMdefaut);
	if CadreImpressionCopieAffiche then commentaire:=phrComImageLimitee
	{code pour limitation à cadre utilisateur} {else begin
		AjLdlg(phrInvImageLimiteeAuCadre,6,Sel_cadre);
		with ldlg[2] do if copieImpressionCadreDefaut=0 then Reponse:=phraseDeNumero(phrAucun)
			else reponse:=nomOC(copieImpressionCadreDefaut);
		end};
	end;
	{menu piloter}
cm_DelaiDeMiseAlheure:begin
	AjLdlg(phrInvDelaiDeMiseAlheure,8,Sel_Rien);
	Ldlg[1].reponse:=chaine(delaiTemps);
	end;
cm_AffecterVariableNumerique:begin
	AjLdlg(phrInvNomDeLaVariable,4,Sel_VariablesPilotables);
	AjLdlg(phrInvValeurAttribuee,80,Sel_Expression);dessous;
	end;
cm_AffecterPointSurPoint:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_PointsPilotables);
	AjLdlg(phrInvAPlacerSur,4,Sel_Point);
	end;
cm_AffecterPointParCoordonnees:begin
	AjLdlg(phrInvNomDuPoint,4,Sel_PointsPilotables);
	AjLdlg(phrInvAbscisse,40,Sel_Expression);dessous;
	AjLdlg(phrInvOrdonnee,40,Sel_Expression);dessous;
	end;
cm_modifierParametresPilotage:begin commentaire:=phrComVariableConcernee;
	AjLdlg(phrInvPasDePilotage,40,Sel_Expression);
	ComboBoxSurDeuxLignes:=true;
	PrepareDonneesParametresPilotage(fig);
	end;
	{menu divers}
cm_Renommer:begin commentaire:=phrComSeparateurs;
	AjLdlg(phrInvAnciensNoms,80,Sel_renommable);dessous;
	AjLdlg(phrInvNouveauxNoms,80,Sel_Tout);dessous;
	end;
cm_ModifierDupliquer:begin
	AjLdlg(phrInvNomDeLObjet,10,Sel_Modifiables);
	if numObjetAModifier<>0 then Ldlg[1].reponse:=NomOCavecVec(numObjetAModifier);
	end;
cm_LimiteCadre:begin commentaire:=phrComSeparateurs;
	AjLdlg(phrInvNomDuCadre,4,Sel_Cadre);
	AjLdlg(phrInvListeDesObjetsACadrer,80,Sel_Cadrable);dessous;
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
	AjLdlg(phrInvNombreDeMillimetresUniteDeReference,4,Sel_Rien);
	ComboBoxSurDeuxLignes:=true;
  with lDlg[1] do if copieImpressionMMdefaut<>0 then Reponse:=chaine(copieImpressionMMdefaut);
	if CadreImpressionCopieAffiche then commentaire:=phrComImageLimitee
	{code pour limitation à un cadre défini par l'utilisateur}{else begin
		AjLdlg(phrInvImageLimiteeAuCadre,6,Sel_cadre);
		with lDlg[2] do if copieImpressionCadreDefaut=0 then Reponse:=phraseDeNumero(phrAucun)
				else reponse:=nomOC(copieImpressionCadreDefaut);
		end};
  DlgUL:=true;ULaDemander:=true;  
  PrepareDonneesComboBox2Copier(fig);
	end;
end;end;
{-----------------------------------------------------------------}
procedure initDialogueBoiteSaisie(figure:PfigureGeoplan);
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
titre:=0;{numéro de la phrase de titre du dialogue}
commentaire:=0;{numéro de la phrase de titre de commentaire s'il y a lieu}
PartieDuCommentaire:='';{pour partie commentaire variable}
DlgAvec:=Dlg_AvecRien;{à changer dans les cas où on demande repère ou
										unité de longueur ou d'angle ou variable}
DlgUL:=false;ULaDemander:=false;{pour les unités de longueur
	supplémentaire dans les expressions}
ComboBoxSurDeuxLignes:=false;
numeroAsterisque:=0;{numéro d'une phrase de remarque}
NumLigne:=1;{numéro d'attente de la première réponse}
PosDebut:=0;PosFin:=0;{position début et fin de sélection dans la
	réponse courante}
NbLignes:=0;{nombre de lignes de dialogue sans la ligne 0}
if boitePerso then NumAide:=cm_Prototype else NumAide:=commandeEnCours;
Expression:='';
for i:=0 to 11 do with lDlg[i] do begin
	invite:=0;{numéro de la phrase d'invite, la phrase sera lue
	dans une table de chaînes}
	if CommandePrecedente<>cm_ModifierDupliquer then begin
		longRep:=0;{longueur de la réponse attendue}
		reponse:='';{réponse par défaut}
		end;
		aCote:=true;{si true :la réponse est attendue à côté,
		 sinon elle est attendue en dessous}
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
  if	commandeEnCours in ensCmMenuComplexe then initialisationsComplexes(figure)
	else if	commandeEnCours in ensCmPoints then initialisationsPoints(figure)
	else if	commandeEnCours in ensCmLignes then initialisationsLignes(figure)
	else if	commandeEnCours in ensCmAffichages then initialisationsAffichages(figure)
	else if	commandeEnCours in ensCmCommandes then initialisationsCommandes(figure)
	else initialisationsAutresCreations(figure)
end else initialisationsAutresMenusEtPrototypes(figure);
{PREPARATION DES COMBO-BOX}
{lorsqu'il faut demander un repère ou une unité de longueur ou une unité
d'angle, il faut changer la variable DlgAvec, remplir la ligne 0 du dialogue
en mettant dans reponse en premier le repere (ou l'unité concernée) actif,
suivi de la liste des autres éléments du genre séparés par des points virgules
évidemment remplir l'invite avec par exemple: 'unité de longueur :' }
case DlgAvec of
	Dlg_AvecRepere:If not RepereUnique then	with lDlg[0] do begin
		invite:=phrInvChoixDuRepere;
		if CommandePrecedente<>cm_ModifierDupliquer then
			Reponse:=listeDesReperesDeLaFigure(figure);
	end;
	Dlg_AvecUniteLongueur:If not UniteLongueurUnique then with lDlg[0] do begin
		invite:=phrInvChoixUniteLongueur;
    if CommandePrecedente<>cm_modifierDupliquer then
			Reponse:=listeUnitesDeLongueurDeLaFigure(figure);
	end;
	Dlg_AvecUniteAngle:with lDlg[0] do begin
		invite:=phrInvChoixUniteAngle;
		if commandePrecedente<>cm_ModifierDupliquer then begin
			Reponse:=phraseDeNumero(MotRadian);
			texte:=phraseDeNumero(MotDegre);
			if degresEnCours then Reponse:=texte+';'+reponse
				else Reponse:=Reponse+';'+texte;
		end;
	end;
	Dlg_AvecOuvertFerme:with lDlg[0] do begin
				invite:=phrInvChoixOuvertFerme;
				if commandePrecedente<>cm_ModifierDupliquer then begin
					Reponse:=phraseDeNumero(MotOuvert);
					texte:=phraseDeNumero(MotFerme);
					Reponse:=Reponse+';'+texte;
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
		Reponse:=phraseDeNumero(phrUniteUoxy);
		if copieImpressionLargeurImageDefaut then Reponse:=texte+';'+Reponse
			else Reponse:=Reponse+';'+texte;
		end;
	Dlg_AvecVariable: with lDlg[0] do begin
			invite:=phrInvPasModifiable;
			Reponse:=phraseDeNumero(phrOui);
			texte:=phraseDeNumero(phrNon);
			if OC[nLibreActif].PasNonModifiable then Reponse:=texte+';'+reponse
			else Reponse:=Reponse+';'+texte;
		end;
	end;{case DlgAvec}
If (CommandeEnCours<256)and(CommandeEnCours in ensCmAvecUniteDeLongueurPossible)
	and not UniteLongueurUnique then with lDlg[Nblignes+1] do begin
	DlgUL:=true;
	invite:=phrInvChoixUniteLongueur;LongRep:=4;
		 Reponse:=listeUnitesDeLongueurDeLaFigure(figure);
	end;
end;{of with LeDialogue^}
end;end;
{-----------------------------------------------------------------------}
procedure LibereDialogueFigure(figure:PFigureGeoplan);
begin with figure^ do begin if LeDialogue<>nil then dispose(LeDialogue);
LeDialogue:=nil;end;end;
{-------------------------------------------------------------------------}
procedure AjouteLigneDialogueFigure(figure:PFigureGeoplan;ST:string);
begin
	with figure^ do if LeDialogue<>nil then with LeDialogue^,lDlg[numLigne] do
		if length(Reponse)+length(St)<=LongRep then begin
			reponse:=copy(reponse,1,posDebut)+St+
				copy(reponse,posFin+1,length(reponse));
			posFin:=PosDebut+length(St);posDebut:=PosFin;
		end;
end;
{-------------------------------------------------------------------------}
procedure PrepareExpressionDialogueFigure(figure:PFigureGeoplan;var correct:boolean);
var codeErreur:word;nomSuite:char;
begin codeErreur:=0;
with figure^,LeDialogue^ do begin
Expression:=lDlg[NumLigne].reponse;retireBlancsEnBouts(expression);
correct:=expression<>'';if not correct then exit;
case commandeEnCours of
  cm_affichageTexte:prepareTextePourDessinExpression(figure,expression);
	cm_comAffectation:prepareDessinListeMixte(figure,expression,codeErreur);
	cm_barycentre:prepareDessinListePointsPonderes(figure,expression,codeErreur);
  cm_comTableauDeValeurs:if numLigne=1 then prepareDessinListeVariablesEtDecimales(figure,expression,codeErreur)
    else prepareDessinExpression(figure,Expression,codeErreur);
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
	cm_courbeGraphe,cm_grapheSuite:if numLigne=2 then prepareDessinbornes(figure,Expression,codeErreur)
		else prepareDessinExpression(figure,Expression,codeErreur);
	cm_calculVectoriel,cm_vecteurRepere:begin
		if numLigne=NbLignes then prepareDessinNomVecteur(Expression,codeErreur)
		else prepareDessinExpression(figure,Expression,codeErreur);
    end;
	cm_CourbeParametree:case numLigne of
		2,3:if lDlg[1].reponse='' then codeErreur:=er_ManqueVariableMuette
			else begin Expression:=lDlg[1].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
		4:prepareDessinbornes(figure,Expression,codeErreur);
		else prepareDessinExpression(figure,Expression,codeErreur);end;
	cm_Polaire:case numLigne of
		2:if lDlg[1].reponse='' then codeErreur:=er_ManqueVariableMuette
			else begin Expression:=lDlg[1].reponse+';'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
		3:prepareDessinbornes(figure,Expression,codeErreur);
		else prepareDessinExpression(figure,Expression,codeErreur);end;
	cm_grapheFonction:case numLigne of
		1:begin Expression:='X;'+expression;
			prepareDessinExpression(figure,Expression,codeErreur);end;
		2:prepareDessinbornes(figure,Expression,codeErreur);
		else prepareDessinExpression(figure,Expression,codeErreur);end;
	cm_variableReelle,cm_variableEntiere:
		prepareDessinbornes(figure,Expression,codeErreur);
	else prepareDessinExpression(figure,Expression,codeErreur);
	end;
correct:=codeErreur<er_lim;
if not correct then afficheMessageErreurN(fenetre,codeErreur);end;end;
{-------------------------------------------------------------------------}
procedure prepareDonneesObjetAModifier(fig:PfigureGeoplan);
var donnees:shortString;i,numLigne:byte;st1,st2:mot;
begin with fig^,OC[numObjetAmodifier] do begin
AnalyseObjet(fig,numObjetAmodifier,donnees);CommandeEnCours:=code;
LibereDialogueFigure(fig);LeDialogue:=New(PStructureDialogue);
with LeDialogue^ do begin
{cas objet selon prototype}
		if numodele<>0 then with PblocModeles(blocModeles)^,modele[numodele]^ do begin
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
					ge_scalaire,ge_vecteur,ge_complexe:longRep:=80;
					ge_droite:longrep:=8;
					else longRep:=4;
					end;
				if i=NbLignes then typeRep:=Sel_tout
				else case genreAntecedent[i] of
					ge_scalaire,ge_vecteur,ge_complexe:typeRep:=Sel_expression;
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
          ge_fonctionDeCdansC:typeRep:=sel_fonctionDeCdansC;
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
			if code=cm_DemiPlanDroitePoint then begin
				i:=pos(';',donnees);
				if i>0 then begin st1:=copy(donnees,1,i-1);delete(donnees,1,i);end;
				if st1=phraseDeNumero(MotOuvert) then
					st2:=phraseDeNumero(MotFerme) else st2:=phraseDeNumero(MotOuvert);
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
