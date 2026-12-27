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
{Version du 04-04-2004}
unit GPSelect;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses BaseType,BaseProc,GPType,GCconst,GPconst,GPnumero;

function codeSelectionSelonStyle(styleSelectionne:word):word;export;
	{détermine la constante de sel_ en fonction du styleSelectionne de fig
	 concerne la fenêtre de rappel pour les styles et les objets cliques quand
	 la fenetre de style est ouverte}

{dans les commentaires, on indique d'abord l'ensemble visé, puis, éventuellement,
après un "/" le type de situation concernée par cet ensemble}
procedure ConstruitSelection(Fig:PFigureGeoplan;CodeSelection:word;pourSouris:boolean;var Selection : byteSet);
function aucunObjetDisponible(fig:PfigureGeoplan;codeSelection:byte):boolean;
function selectionSelonOption(cm:word):word;

implementation

 function selectionSelonOption(cm:word):word;
begin case cm of
  cm_selectionTraces:selectionSelonOption:=Sel_Tracable;
  cm_retraitObjet:selectionSelonOption:=Sel_Retirable;
  cm_proteger:selectionSelonOption:=Sel_NonProteges;
  cm_deproteger:selectionSelonOption:=Sel_Proteges;
  cm_boucler:selectionSelonOption:=Sel_NonBoucles;
  cm_deBoucler:selectionSelonOption:=Sel_Boucles;
  cm_afficherCurseurs:selectionSelonOption:=Sel_SansCurseur;
  cm_retirerCurseurs:selectionSelonOption:=Sel_AvecCurseur;
  cm_Decadrer:selectionSelonOption:=Sel_Cadres;
  cm_Bloquer:selectionSelonOption:=Sel_NonBloques;
  cm_Debloquer:selectionSelonOption:=Sel_Bloques;
  cm_AutoriserAcces:selectionSelonOption:=Sel_AccesInterdit;
  cm_piloterAuClavier:selectionSelonOption:=Sel_Pilotable;
  else selectionSelonOption:=Sel_AccesAutorise;
end;end;
{-----------------------------------------------------------------}
function aucunObjetDisponible(fig:PfigureGeoplan;codeSelection:byte):boolean;
var ens:byteSet;
begin ens:=[];ConstruitSelection(fig,codeSelection,false,ens);
aucunObjetDisponible:=ens=[];end;
{-----------------------------------------------------------------}
function codeSelectionSelonStyle(styleSelectionne:word):word;
begin
	case styleSelectionne of
    Sty_deplacerNom:result:=Sel_Point;
		Sty_MarqueEtLettre,Sty_Marque,Sty_Lettre,Sty_MarqueFine,
		Sty_MarqueEpaisse,Sty_MarqueEpaisseEtLettre:result:=Sel_PointNP;
		Sty_ContinuFin,Sty_ContinuEpais,
		Sty_TireteFin,Sty_TireteEpais:result:=Sel_LigneContinueNP;
		Sty_NonGradue,Sty_Gradue,Sty_Chiffre:result:=Sel_RepereOuDroiteAvecRepereNP;
		Sty_Quadrille:result:=Sel_RepereNP;
		Sty_Transparent,Sty_CouleurFond,Sty_Plein,Sty_hHorizontal,
		Sty_hVertical,Sty_hDiagonal,Sty_hDiagonalInverse,Sty_Croise,
		Sty_CroiseDiagonal:result:=Sel_RemplissableNP;
		Sty_Dessine:result:=Sel_NonDessineNP;
		sty_NonDessine:result:=Sel_DessineNP;
		else result:=Sel_DessinableNP;{concerne la couleur}
	end;
end;
{-----------------------------------------------------------------}

procedure ConstruitSelection(Fig:PFigureGeoplan;CodeSelection:word;pourSouris:boolean;var Selection : byteSet);
	procedure selecParGenre(ensGenre:byteSet);
	var i:byte;
	begin with fig^ do begin
  for i:=1 to NbOC do with OC[i] do begin
		if OC[i].genre in ensGenre then include(Selection,i)
    else if pourSouris and(ge_droite in ensGenre)and(ge_point in ensGenre)
    	and(OC[i].code in [cm_segments,cm_DemiDroites,cm_Droites2pts]) then
      include(Selection,i);
    end;
  end;end;

var i: integer;AFiltrer:Boolean;
Begin with fig^ do begin  
Selection:=[];AFiltrer:=true;
case CodeSelection of
		 Sel_Point:selecParGenre([ge_point]);
		 Sel_Cercle:selecParGenre([ge_cercle]);
		 Sel_Arc:selecParGenre([ge_arc]);
		 Sel_suite:selecParGenre([ge_suite]);
		 Sel_Repere:selecParGenre([ge_repere]);
		 Sel_Cadre:selecParGenre([ge_cadre]);
		 Sel_PilotepourLieu:for i:=1 to NbOC do with OC[i] do
				if pilotePossible then include(Selection,i);
		 Sel_PointSegment:selecParGenre([ge_point,ge_segment]);
		 Sel_PointDemidroite:selecParGenre([ge_point,ge_demidroite]);
		 Sel_PointDroite:selecParGenre([ge_point,ge_droite]);
		 Sel_Vecteur:selecParGenre([ge_vecteur]);
		 Sel_Unite:selecParGenre([ge_UniteDeLongueur]);
		 Sel_Transformation:selecParGenre([ge_transformation]);
		 Sel_Scalaire:selecParGenre([ge_scalaire,ge_complexe]);
		 Sel_Fonction:selecParGenre([ge_fonction]);
     Sel_FonctionA2variables:selecParGenre([ge_fonctionA2variables]);
     Sel_FonctionA3variables:selecParGenre([ge_fonctionA3variables]);
     Sel_FonctionDeCdansC:selecParGenre([ge_fonctionDeCdansC]);
		 Sel_Expression:
			selecParGenre([ge_scalaire,ge_point,ge_vecteur,ge_fonction,ge_suite,ge_complexe,
      ge_fonctionA2variables,ge_fonctionA3variables,ge_fonctionDeCdansC]);
		 Sel_Dessinable:begin Afiltrer:=false;
				Selection:=[4];{repere oxy}
			 for i:=premOC to NbOC do with OC[i] do
				if dessinable and not HS  then include(Selection,i);
		 end;
		 Sel_Tracable:for i:=premOC to NbOC do with OC[i] do
			 if dessinable and (genre <>ge_repere)and (genre<>ge_affichage)
			 and objetVariable(fig,i) then include(selection,i);
		 Sel_PointScalaire:for i:=1 to NbOC do with OC[i] do
			 if (genre=ge_scalaire) or (genre=ge_point) then include(selection,i);
			Sel_PointOuDroiteAvecRepere:for i:=1 to NbOc do with OC[i] do
			 if (genre=ge_point)or(code=cm_DroiteAvecRepere)
				 then include(selection,i);
{--------------------------------------------------------------------------------------------}
{selection d'objets non-protégés}

			Sel_DessineNP:begin
			 if OC[4].GD.Adessiner then Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do
					 if not(protege) and (dessinable)and (GD.Adessiner)
					 then include(selection,i);
					 end;
		 Sel_DessinableNP:begin
			 Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do
					 if not(protege) and (dessinable)
					 then include(selection,i);
					 end;
								 Sel_Cadrable :with fig^ do begin
				Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do
					 if not(protege) and (dessinable)
																				 and (genre<>ge_affichage)
					 then include(selection,i);
					 end;
		 Sel_NonDessineNP:begin
			 if not OC[4].GD.ADessiner then Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do
				 if Dessinable and not protege and not GD.Adessiner then
						include(selection,i);
		 end;
		 Sel_LignecontinueNP:for i:=premOC to NbOC do with OC[i] do
			if not protege and dessinable  and
				not (genre in [ge_point,ge_repere,ge_demiPlan, ge_affichage]) then include(selection,i);
		 Sel_LignenoncontinueNP:for i:=premOC to NbOC do with OC[i] do
					 if not protege and dessinable and
						(genre in [ge_segment,ge_droite,ge_demidroite,ge_courbe])
						then include(selection,i);
		 Sel_PointNP:for i:=2 to NbOC do with OC[i] do
									if not(protege) and (genre=ge_point) then include(selection,i);

		 Sel_RepereNP:begin Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do
			 if not(protege)and(genre=ge_repere) then include(selection,i);
			 end;
		 Sel_RepereOuDroiteAvecRepereNP:begin Selection:=[4];
			 for i:=premOC to NbOc do with OC[i] do if not(protege)and
						((genre=ge_repere)or((genre=ge_droite)and (code=cm_DroiteAvecRepere)))
				 then include(selection,i);
			 end;

 Sel_RemplissableNP:for i:=1 to NbOC do with OC[i] do
				if not(protege)and((genre=ge_rectangle)
			 or(genre=ge_cercle)or(genre=ge_arc)or(genre=ge_polygone)or (genre=ge_demiplan))
												 then include(selection,i);

{--------------------------------------------------------------------------------------------}
		 Sel_PointsPilotables:for i:=premOC to NbOC do with OC[i] do
		 if libre and(genre=ge_point) and not HS and not bloque
						 then include(selection,i);
		 Sel_VariablesPilotables:for i:=premOC to NbOC do with OC[i] do
			 if libre and (genre=ge_scalaire) and not HS and not bloque then include(selection,i);
		 Sel_Pilotable: with fig^ do for i:=premOC to NbOC do with OC[i] do
					 if libre and not HS and not bloque  then include(selection,i);

		 Sel_Affectables:for i:=premOC to NbOC do with OC[i] do
					 if libre then include(selection,i);
		 Sel_Affectablesalea:for i:=premOC to NbOC do with OC[i] do
					 if librePourAleatoire and not HS then include(selection,i);
		 Sel_Memorisables:begin Selection:=[4];
			 for i:=premOC to NbOC do with OC[i] do if libre and not HS  then include(selection,i);
			 end;
		 Sel_proteges:begin if OC[4].protege then Selection:=[4];
			 for i:=premOC to NbOC do with OC[i] do if protege then include(selection,i);
			 end;
		 Sel_Nonproteges:begin if not OC[4].protege then Selection:=[4];
			 for i:=premOC to NbOC do with OC[i] do if not protege then include(selection,i);
			 end;
		 Sel_Retirable :for i:=premOC to NbOC do with OC[i] do
			 if not protege then include(selection,i);
		 Sel_Renommable :for i:=premOC to NbOC do with OC[i] do
			 if not protege and not (code in [cm_segments,cm_demiDroites])
				then include(selection,i);
		 Sel_Bloques:for i:=1 to NbOC do with OC[i] do
			 if bloque and not accesInterdit and not protege then include(selection,i);
		 Sel_NonBloques:for i:=1 to NbOC do with OC[i] do
			 if libre and not bloque and not protege
													then include(selection,i);
		 Sel_Boucles:for i:=1 to NbOC do with OC[i] do
			 if pilotableEnBoucle and not protege and enBoucle then include(selection,i);
		 Sel_NonBoucles:for i:=1 to NbOC do with OC[i] do
			 if pilotableEnBoucle and not protege and not enBoucle then include(selection,i);
		 Sel_SansCurseur:for i:=1 to NbOC do with OC[i] do
			 if curseurPossible and not protege and not avecCurseur then include(selection,i);
		 Sel_AvecCurseur:for i:=1 to NbOC do with OC[i] do
			 if avecCurseur and not protege then include(selection,i);
		 Sel_AccesAutorise:for i:=1 to NbOC do with OC[i] do
			 if not accesInterdit then include(selection,i);
		 Sel_AccesInterdit: begin AFiltrer:=false;
			 for i:=1 to NbOC do with OC[i] do if accesInterdit then include(selection,i);
			 end;
		 Sel_Cadres:for i:=1 to NbOC do with OC[i] do
			 if NuCdr<>0 then include(selection,i);
		 Sel_Modifiables:for i:=premOC to NbOC do with OC[i] do
			 if not accesInterdit and not rappelLimite then include(selection,i);
		 Sel_Commande:for i:=premOC to NbOC do with OC[i] do
			 if genre=ge_commande then include(selection,i);

{--------------------------------------------------------------------------------------------}
		 Sel_Tout: Selection:=[1..255];
		 Sel_Rien: Selection:=[];

		 else  Selection:=[1..255];{provisoire}

end;{of case}
{retire les objets d'accès interdit sauf pour le message autoriser acces}
if AFiltrer then for i:=1 to NbOC do with OC[i] do
								 if accesInterdit then exclude(selection,i);
end;end;



begin end.
