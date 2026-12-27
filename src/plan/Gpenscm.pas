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
{version delphi du 06-04-2004}
unit Gpenscm;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses GCConst,GPconst;
const
{sous-ensembles de points}
ensCmPointsLibresSurLigne=[cm_PointMobileSurSegment,cm_PointMobileSurdemiDroite,
	cm_PointMobileSurDroite,cm_PointMobileSurCercle,cm_PointMobileSurArc,
	cm_PointaAbscisseEntiere];
ensCmPointsLibres=[cm_PointLibre,cm_PointACoordonneesEntieres,
	cm_PointDansCadre]+ensCmPointsLibresSurLigne;
ensCmPointsReperes=[cm_PointReperedansPlan,cm_PointRepereSurDroite,
	cm_PointRepereSurDemiDroite,cm_PointRepereSurCercle];
ensCmPointsTransformes=[cm_ParSymetrieAxiale,cm_ParSymetrieCentrale,
	cm_ParHomRapport,cm_ParHomImage,cm_ParProjection,cm_ParRotAngleNum,
	cm_ParRotAngle3pt,cm_ParPredefinie,cm_ParSimilitudeCentreAngleRapport,
	cm_ParSimilitudeCentrePointImage,cm_ParTranslation,cm_parTranslationPointImage,
  cm_ParProjectionSurDroiteParallelementADroite];
ensCmIntersectionsDroiteCercle=[cm_InterDC2pts,cm_InterDC1pt];
ensCmIntersectionsCercles=[cm_InterCC2pts,cm_InterCC1pt];
ensCmCentres=[cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
	cm_Orthocentre,cm_CentreCerclePredefini];
ensCmMenuPoints=ensCmPointsLibres+ensCmPointsReperes+ensCmPointsTransformes
	+ensCmIntersectionsDroiteCercle+ensCmIntersectionsCercles+ensCmCentres
	+[cm_Barycentre,cm_Milieu,cm_InterDroites];
ensCmPoints=ensCmMenuPoints+[cm_pointRepereAffixe];
{-----------------------------------------------------------------}

{sous-ensembles de lignes}
ensCmSegments=[cm_segments,cm_segmentNomme];
ensCmDemiDroites=[cm_DemiDroites,cm_demiDroiteNommee];
ensCmDroites=[cm_Droites2pts,cm_Parallele,cm_Perpendiculaire,cm_Mediatrice,
	cm_Bissectrice,cm_DroiteImage,cm_DroitePtCoef,cm_DroiteEquation,
	cm_DroiteAvecRepere,cm_DroiteNommeeDeuxPoints];
ensCmCercles=[cm_CerCentreRayon,cm_CerCentrePoint,cm_CerCirconscrit,
	cm_CerInscrit,cm_CerCentreTangente,cm_CerDiametre,cm_CerImage];
ensCmArcs=[cm_DemiCercle,cm_ArcDefiniParCercle,cm_ArcDefiniParCentre];
ensCmCourbes=[cm_CourbeLieu,cm_CourbeGraphe,cm_courbeParametree,cm_polaire,
	cm_grapheFonction,cm_grapheSuite];
ensCmPolygones=[cm_PolygoneParSommets,cm_PolygoneRegulier];
ensCmRectangles=[cm_RectDiagonale,cm_RectNumerique];
ensCmLignes=ensCmSegments+EnsCmDemiDroites+EnsCmDroites+EnsCmCercles+ensCmArcs
	+ensCmCourbes+ensCmPolygones+ensCmRectangles;
{-----------------------------------------------------------------}

{sous-ensembles d'autres objets dessinables}
ensCmDemiPlans=[cm_DemiPlanDroitePoint,cm_DemiPlanInequation];
ensCmAffichages=[cm_F9ScalaireDejaDefini,cm_F9CoordonneesPoint,
	cm_F9EquationDroite,cm_F9EquationReduite,cm_AffichageLongueurSegment,
  cm_AffichageAireTriangle,cm_AffichageAngleGeometrique,cm_affichageTexte];
{-----------------------------------------------------------------}

{sous-ensembles d'objets non dessinables}
ensCmTransformations=[cm_Translation,cm_translationPointImage,
	cm_SymetrieAxiale,cm_SymetrieCentrale,cm_RotAngleNum,cm_RotAngle3pt,
	cm_HomothetieDefinieParRapport,cm_HomothetieDefinieParImage,
	cm_SimilitudeCentreAngleRapport,cm_SimilitudeCentrePointImage
	,cm_Composee];
ensCmMenuVecteurs=[cm_CalculVectoriel,cm_VecteurRepere];
ensCmVecteurs=ensCmMenuVecteurs+[cm_vecteurRepereAffixe];
ensCmScalairesLibres=[cm_VariableEntiere,cm_VariableReelle,
	cm_VariableEntiereLibre,cm_VariableReelleLibre];
ensCmScalairesGeometriques=[cm_CalLongueurSegment,cm_CalRayonCercle,
	cm_CalAireTriangle,cm_CalCoefficientDirecteur,cm_CalDistancePointDroite,
	cm_CalProduitScalaire,cm_CalAbscissePointSurDroite,cm_CalAngleGeometrique,
	cm_CalAngleVecteurs,cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan,
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur];
ensCmScalaires=EnsCmScalairesLibres+EnsCmScalairesGeometriques
	+[cm_CalculAlgebrique,cm_indicePremierNul];
ensCmSuites=[cm_suiteNonRecurrente,cm_suiteRecurrenteDordre1,
	cm_suiteRecurrenteDordre2];
ensCmCommandes=[cm_ComDessin,cm_ComDessinParEtapes,cm_ComCreationIterative,
	cm_ComTrace,cm_ComTraceALaDemande,cm_ComAffectation,cm_ComPosition,
	cm_ComAleatoire,cm_ComZoomSurPoint,cm_ComSelection,cm_comRepetition,
	cm_comNettoyageTraces,cm_comTableauDeValeurs];
{-----------------------------------------------------------------}

{autres sous-ensembles utiles pour les menus}
ensCmMenuFonction=[cm_FonctionNumerique,cm_fonctionDefinieParValeurs,
	cm_fonctionexpression2var,cm_fonctionExpression3var];
ensCmMenuNumerique=ensCmScalaires+ensCmMenuFonction+ensCmSuites;
ensCmMenuFiltrer=[cm_Bloquer,cm_Debloquer,cm_InterdireAcces,cm_AutoriserAcces];
ensCmMenuAffecterObjetLibre=[cm_AffecterVariableNumerique,cm_AffecterPointSurPoint,
	cm_AffecterPointParCoordonnees];
ensCmMenuComplexe=[cm_pointRepereAffixe,cm_vecteurRepereAffixe,cm_affixePoint,
  cm_affixeVecteur,cm_expressionComplexe,cm_fonctionDeCdansC];
ensCmMenuCreer=EnsCmPoints+ensCmLignes+ensCmTransformations
	+ensCmMenuNumerique+ensCmDemiPlans
	+[cm_Repere,cm_UniteDeLongueur]+ensCmVecteurs+[cm_Cadre]
	+ensCmAffichages+ensCmCommandes+ensCmMenuComplexe;
ensCmMenuPiloter=[cm_PiloterAuClavier,cm_ModifierParametresPilotage,
	cm_boucler,cm_deboucler,cm_afficherCurseurs,cm_retirerCurseurs,cm_tempsActif,cm_delaiDeMiseAlheure,cm_import]
	+ensCmMenuAffecterObjetLibre;
ensCmMenuAfficher=[cm_SelectionTraces,cm_ModeTrace,cm_ModeTraceAlaDemande,
	cm_Rappel,cm_Texte,cm_Lettres,cm_separerLettres,cm_ModeDeLoin,cm_OxyDessine]
	+[cm_zoomIn,cm_ZoomOut,cm_CadrageInitial];
ensCmMenuDivers=[cm_style,cm_limiteCadre,cm_decadrer]+ensCmMenuFiltrer
	+[cm_ModifierDupliquer,cm_RepeteCommandeEnCours,cm_RetraitObjet,
	cm_Renommer,cm_Historique,cm_Proteger,cm_DeProteger,cm_ModifierMenus
	,cm_creerPrototype];
ensCmMenuEditer=[cm_Copier,cm_CopierAjuster,cm_CopierRappels,cm_Editertextefigure,
	cm_EditerCommentaire,cm_Annuler,cm_AnnulerAnnuler,cm_limiterImage];
EnsCmMenusModifiables=ensCmMenuCreer+ensCmMenuPiloter+ensCmMenuAfficher
	+ensCmMenuDivers+ensCmMenuEditer;
{-----------------------------------------------------------------}

{sous-ensembles pour les boites de dialogue}
ensCmAvecUniteDangle=[cm_PointRepereSurCercle,cm_ParRotAngleNum,
	cm_ParSimilitudeCentreAngleRapport,cm_RotAngleNum,
	cm_SimilitudeCentreAngleRapport,cm_CalAngleGeometrique,
	cm_CalAngleVecteurs,cm_AffichageAngleGeometrique];
ensCmAvecRepere=[cm_PointACoordonneesEntieres,cm_PointRepereDansPlan,
	cm_DroitePtCoef,cm_DroiteEquation,cm_CourbeGraphe,cm_CourbeParametree,
	cm_Polaire,cm_grapheFonction,cm_RectNumerique,cm_CalCoefficientDirecteur,
	cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan,
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,cm_VecteurRepere,
	cm_demiPlanInequation,cm_F9CoordonneesPoint,cm_F9equationdroite,
	cm_F9equationReduite,cm_grapheSuite,cm_AffecterPointParCoordonnees];
ensCmAvecUniteDeLongueur=[cm_PointRepereSurDemiDroite,cm_CerCentreRayon,
	cm_CalLongueurSegment,cm_CalRayonCercle,cm_CalAireTriangle,
	cm_CalDistancePointDroite,cm_CalProduitScalaire,cm_AffichageLongueurSegment,
  cm_AffichageAireTriangle];
ensCmAvecUniteDeLongueurPossible=[cm_PointRepereDansPlan,
	cm_PointRepereSurDroite,cm_PointRepereSurCercle,cm_Barycentre,
	cm_ParTranslation,cm_ParHomRapport,cm_ParRotAngleNum,
	cm_ParSimilitudeCentreAngleRapport,cm_DroitePtCoef,cm_DroiteEquation,
	cm_DroiteAvecRepere,cm_PolygoneRegulier,cm_RectNumerique]+ensCmCourbes
	+[cm_Translation,cm_RotAngleNum,cm_HomothetieDefinieParRapport,
	cm_SimilitudeCentreAngleRapport,cm_VariableEntiere,cm_VariableReelle,
	cm_CalAngleVecteurs,cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,
	cm_CalculAlgebrique,cm_Repere,cm_CalculVectoriel,cm_VecteurRepere,
	cm_UniteDeLongueur,cm_FonctionNumerique,cm_fonctionexpression2var,
  cm_fonctionExpression3var,cm_demiPlanInequation,cm_ComRepetition]
  +ensCmSuites;
{-----------------------------------------------------------------}

{sousEnsembles divers}
ensCmLignesDefiniesParDeuxPoints=[cm_segments,cm_demiDroites,cm_droites2pts];
ensCmAreconstruireSiNouveauCadre=ensCmCourbes+ensCmPolygones+[cm_repere];
ensCmDessinables=ensCmPoints+ensCmLignes+[cm_repere,cm_cadre]
	+ensCmAffichages+ensCmDemiPlans;
ensCmTraitesParOuvreFenetreSaisie=ensCmMenuCreer
	+ensCmMenuAffecterObjetLibre+[cm_modifierDupliquer,cm_Renommer,
	cm_limiteCadre,cm_modifierParametresPilotage,cm_delaiDeMiseAlheure
	,cm_creerPrototype,cm_style,cm_copierAjuster];
ensCmTraitesParBoiteListe=[cm_selectionTraces,cm_copierRappels,
	cm_retraitObjet,cm_proteger,cm_deproteger,cm_boucler,cm_deBoucler,
	cm_afficherCurseurs,cm_retirerCurseurs,
	cm_Decadrer,cm_Bloquer,cm_Debloquer,cm_AutoriserAcces,
	cm_InterdireAcces,cm_piloterAuClavier,cm_modifierMenus];
ensCmActualiserMenu=[cm_modeTrace,cm_lettres,cm_modeDeLoin,cm_oxydessine,
	cm_annuler,cm_annulerAnnuler,cm_modeTraceAlaDemande,cm_import,
	cm_tempsActif,cm_limiterImage];
ensCmResultatPossibleModele=ensCmPoints+ensCmLignes+ensCmDemiPlans
	+ensCmTransformations+ensCmVecteurs+ensCmMenuNumerique+ensCmMenuComplexe
	+[cm_Repere,cm_UniteDeLongueur,cm_Cadre,cm_fonction2variablesParPrototype,
  	cm_fonction3variablesParPrototype,cm_fonction1variableParPrototype,
    cm_fonctionDeCdansCParPrototype]
	-ensCmLignesDefiniesParDeuxPoints{-ensCmLibres};
ensCmObjetsDonnes=[cm_pointDonne,cm_droiteDonnee,cm_cercleDonne,cm_reelDonne,cm_arcDonne,
	cm_vecteurDonne,cm_repereDonne,cm_uniteDeLongueurDonnee,cm_transformationDonnee,
  cm_fonctionDonnee,cm_suiteDonnee,cm_fonction2variablesDonnee,cm_fonction3variablesDonnee,
  cm_demiDroiteDonnee,cm_segmentDonne,cm_complexeDonne,cm_fonctionDeCdansCDonnee];
ensCmDonnesPossibles=ensCmPoints+ensCmDemiDroites+ensCmMenuComplexe+
	ensCmDroites+ensCmCercles+ensCmMenuNumerique+ensCmArcs+ensCmVecteurs
  +ensCmTransformations+[cm_repere,cm_uniteDeLongueur,cm_fonction2variablesParPrototype,
  	cm_fonction3variablesParPrototype,cm_fonction1variableParPrototype,
    cm_fonctionDeCdansCParPrototype]
	-ensCmLignesDefiniesParDeuxPoints;
EnsCmAnciensCodes=[cm_Courbegraphe,cm_grapheFonction,cm_FonctionNumerique,cm_InterDroites,
cm_InterDC2pts,cm_InterCC2pts,cm_PointDansCadre,cm_PointMobileSurDroite,
cm_PointMobileSurSegment,cm_PointMobileSurCercle,
  cm_PointMobileSurdemiDroite,cm_PointMobileSurArc,cm_ParPredefinie,cm_Parallele,cm_Perpendiculaire,
cm_Composee,cm_F9ScalaireDejaDefini,cm_F9EquationDroite,cm_F9EquationReduite,
cm_CalAbscissePointDansPlan,cm_CalOrdonneePointDansPlan];
{-----------------------------------------------------------------}
implementation begin end.
