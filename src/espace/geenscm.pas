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
{version delphi du 12-09-2002}
unit GEensCm;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses gcconst,Geconst;
const

{sous-ensembles de points}
ensCmPointsLibres=[cm_PointLibre,cm_PointACoordonneesEntieres,
	cm_PointMobileSurSegment,cm_PointMobileSurdemiDroite,cm_PointLibreSurSphere,
	cm_PointMobileSurDroite,cm_PointMobileSurCercle,cm_PointMobileSurArc,
	cm_PointaAbscisseEntiere,cm_PointMobileDansPlan,cm_pointLibreDansPolygone];
ensCmPointsReperes=[cm_PointReperedansPlan,cm_PointRepereSurDroite,
	cm_PointRepereSurDemiDroite,cm_pointRepereEspace];
ensCmPointsTransformes=[cm_ParSymetrieAxiale,cm_ParSymetrieCentrale,
	cm_ParHomRapport,cm_ParHomImage,cm_ParProjectionOrthogonaleSurDroite,
	cm_ParPredefinie,cm_parSymetriePlane,cm_parProjectionOrthogonaleSurPlan,
	cm_ParTranslation,cm_parTranslationPointImage,
	cm_parProjectionSurPlanParallelementADroite,cm_parRotationAxeAngle];
ensCmIntersectionsDroiteCercle=[cm_InterDC2pts,cm_InterDC1pt];
ensCmIntersectionsDroiteSphere=[cm_InterDroitesphere2pts,cm_InterDroiteSphere1pt];
ensCmIntersectionsCercles=[cm_InterCC2pts,cm_InterCC1pt];
ensCmCentres=[cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
	cm_Orthocentre,cm_CentreCerclePredefini];
ensCmPoints=ensCmPointsLibres+ensCmPointsReperes+ensCmPointsTransformes
	+ensCmIntersectionsDroiteCercle+ensCmIntersectionsCercles+ensCmCentres
	+ensCmIntersectionsDroiteSphere
	+[cm_Barycentre,cm_Milieu,cm_InterDroites,cm_interDroitePlan];
{-----------------------------------------------------------------}

{sous-ensembles de lignes}
ensCmSegments=[cm_segments,cm_segmentNomme];
ensCmDemiDroites=[cm_DemiDroites,cm_demiDroiteNommee];
ensCmDroites=[cm_Droites2pts,cm_Parallele,cm_droitePerpendiculaireAdroite,
	cm_Bissectrice,cm_DroiteImage,cm_DroiteVecteurDirecteur,
	cm_DroiteAvecRepere,cm_droiteInterPlans,cm_droitePerpendiculaireAplan,
	cm_droiteNommeeDeuxPoints];
ensCmCercles=[cm_CerPlanCentreRayon,cm_CerPlanCentrePoint,cm_CerCirconscrit,
	cm_CerInscrit,cm_cerAxePoint,cm_interPlanSphere,cm_cercleInterSpheres,cm_cercleDonne];
ensCmCourbes=[cm_CourbeLieu,cm_courbeParametree,cm_grapheFonction];
ensCmPolygones=[cm_polygoneConvexeParSommets,cm_sectionPlanPolyedre,cm_polygoneImage
	,cm_polygoneRegulier,cm_polygoneEnveloppe,cm_polygoneConvexeDonne];
ensCmMaillages=[cm_grapheFonctionA2variables,cm_lieuA2pilotes];  
ensCmLignes=ensCmSegments+EnsCmDemiDroites+EnsCmDroites+[cm_ArcAxeOrigineExtremite]
	+EnsCmCercles+ensCmCourbes+ensCmPolygones+ensCmMaillages;
{-----------------------------------------------------------------}

{sous-ensembles d'autres objets dessinables}
ensCmPolyedres=[cm_polyedreConvexe,cm_InterPolyedreDemiEspace,cm_InterPolyedres
	,cm_polyedreImage,cm_prismeRegulier,cm_pyramideReguliere,cm_polyedreEnveloppe
  ,cm_polyedreDonne];
ensCmSolides=ensCmPolyedres	+[cm_patronPolyedre,cm_cylindreAxeRayon,cm_cone
	,cm_troncDecone,cm_sphereCentreRayon,cm_sphereDonnee,cm_coneDonne,cm_cylindreDonne,
  cm_troncDeConeDonne{,cm_calotteSpherique}];
ensCmOpacifiables=ensCmSolides+ensCmCercles+ensCmPolygones;
ensCmAffichages=[cm_F9ScalaireDejaDefini,cm_AffichageLongueurSegment,cm_F9CoordonneesPoint,
	cm_AffichageEquationPlan,cm_affichageTexte];
{-----------------------------------------------------------------}

{sous-ensembles d'objets non dessinables}
ensCmPlans=[cm_planParallele,cm_planPerpendiculaire,cm_planEquation,
	cm_planMediateur,cm_planRepere,cm_planParalleleA2droites,cm_planNommeTroisPoints,
	cm_planPointDroite,cm_planDeuxDroites];
EnsCmRotations=[cm_RotAngleNum,cm_RotAxePointImage];
ensCmHomotheties=[cm_HomothetieDefinieParRapport,cm_HomothetieDefinieParImage];
ensCmTranslations=[cm_translation,cm_translationPointImage];
ensCmTransformations=EnsCmRotations+ensCmHomotheties+ensCmTranslations
	+[cm_SymetrieAxiale,cm_SymetrieCentrale,cm_symetriePlane,cm_Composee];
ensCmVecteurs=[cm_CalculVectoriel,cm_VecteurRepere];
ensCmScalairesLibres=[cm_VariableEntiere,cm_VariableReelle,
	cm_VariableEntiereLibre,cm_VariableReelleLibre];
ensCmScalairesGeometriques=[cm_CalRayonCercle,cm_perimetrePolygone,
	cm_CalAireTriangle,cm_CalDistancePointPlan,cm_CalDistancePointDroite,
	cm_CalAireConvexe,cm_CalAbscissePointSurDroite,cm_CalAngleGeometrique,
	cm_CalVolumeSolide,cm_CalAbscissePointEspace,cm_CalOrdonneePointEspace,
	cm_calCotePointEspace,cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,cm_calcoteVecteur];
ensCmScalaires=EnsCmScalairesLibres+EnsCmScalairesGeometriques
	+[cm_CalculAlgebrique,cm_indicePremierNul];
ensCmComChangementDeVue=[cm_comVueMemorisee,cm_comPlanDeFace,cm_comRotationRelative,
	cm_comRotationAbsolue];
ensCmCommandes=[cm_ComDessin,cm_ComDessinParEtapes,cm_ComCreationIterative,
	cm_ComTrace,cm_ComTraceALaDemande,cm_ComAffectation,cm_ComPosition,
	cm_ComAleatoire,cm_ComSelection,cm_comRepetition,cm_comNettoyageTraces,
	cm_comProjectionOblique,cm_comTableauDeValeurs]
	+ensCmComChangementDeVue;
ensCmSuites=[cm_suiteNonRecurrente,cm_suiteRecurrenteDordre1,
	cm_suiteRecurrenteDordre2];
{-----------------------------------------------------------------}

{autres sous-ensembles utiles pour les menus}
ensCmMenuFonction=[cm_FonctionNumerique,cm_fonctionDefinieParValeurs,
	cm_fonctionExpression2var,cm_fonctionExpression3var];
ensCmMenuNumerique=ensCmScalairesLibres+ensCmScalairesGeometriques+ensCmMenuFonction
	+[cm_CalculAlgebrique,cm_indicePremierNul]+ensCmSuites;
ensCmMenuFiltrer=[cm_Bloquer,cm_Debloquer,cm_InterdireAcces,cm_AutoriserAcces];
ensCmMenuAffecterObjetLibre=[cm_AffecterVariableNumerique,cm_AffecterPointSurPoint,
	cm_AffecterPointParCoordonnees];
ensCmMenuCreer=EnsCmPoints+ensCmLignes+ensCmTransformations
	+ensCmMenuNumerique+ensCmPlans
	+[cm_Repere,cm_UniteDeLongueur]+ensCmVecteurs+ensCmOpacifiables
	+ensCmAffichages+ensCmCommandes;
ensCmMenuPiloter=[cm_PiloterAuClavier,cm_ModifierParametresPilotage,
	cm_boucler,cm_deboucler,cm_afficherCurseurs,cm_retirerCurseurs,cm_tempsActif,cm_delaiDeMiseAlheure,cm_import];
ensCmMenuAfficher=[cm_SelectionTraces,cm_ModeTrace,cm_ModeTraceAlaDemande,
	cm_Rappel,cm_Texte,cm_Lettres,cm_separerLettres,cm_ModeDeLoin,cm_OxyDessine,
	cm_zoomIn,cm_ZoomOut,cm_filDeFer,cm_vuePlanIsole,cm_partiesCacheesEnPointille];
ensCmMenuDivers=[cm_style,cm_limiteCadre,cm_decadrer]+ensCmMenuAffecterObjetLibre+ensCmMenuFiltrer
	+[cm_ModifierDupliquer,cm_RepeteCommandeEnCours,cm_RetraitObjet,
	cm_Renommer,cm_Historique,cm_Proteger,cm_DeProteger,cm_ModifierMenus,cm_creerPrototype];
ensCmMenuEditer=[cm_Copier,cm_CopierRappels,cm_CopierAjuster,cm_Editertextefigure,
	cm_EditerCommentaire,cm_Annuler,cm_AnnulerAnnuler,cm_LimiterImage];
ensCmMenuVue=[cm_vueInitiale,cm_oyzDeFace,cm_oxyDeFace,cm_vuePrecedente,
	cm_ozxDeFace,cm_vueSuivante,cm_projectionOblique,cm_parametresProjection,
	cm_planDeFace,cm_planDeFaceMaintenu];
EnsCmMenusModifiables=ensCmMenuCreer+ensCmMenuPiloter+ensCmMenuAfficher
	+ensCmMenuDivers+ensCmMenuEditer+ensCmMenuVue;
{-----------------------------------------------------------------}

{sous-ensembles pour les boites de dialogue}
ensCmAvecUniteDangle=[cm_ParRotationAxeAngle,
	cm_RotAngleNum,cm_CalAngleGeometrique,cm_comRotationRelative,cm_comRotationAbsolue];
ensCmAvecRepere=[cm_PointACoordonneesEntieres,cm_pointRepereEspace,
	cm_CourbeParametree,cm_planEquation,cm_AffichageEquationPlan,
	cm_CalAbscissePointEspace,cm_CalOrdonneePointEspace,cm_calCotePointEspace,
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,cm_calcoteVecteur,cm_VecteurRepere,
	cm_F9CoordonneesPoint,cm_AffecterPointParCoordonnees,cm_grapheFonctionA2variables];
ensCmAvecUniteDeLongueur=[cm_PointRepereSurDemiDroite,cm_CerPlanCentreRayon,
	cm_AffichageLongueurSegment,cm_CalRayonCercle,cm_CalAireTriangle,cm_CalDistancePointPlan,
	cm_CalDistancePointDroite,cm_CalAireConvexe,cm_sphereCentreRayon,
	cm_calVolumeSolide,cm_cylindreAxeRayon,cm_cone,cm_troncDecone,cm_perimetrePolygone,
	cm_prismeRegulier,cm_pyramideReguliere];
ensCmAvecUniteDeLongueurPossible=[cm_PointRepereDansPlan,
	cm_PointRepereSurDroite,cm_Barycentre,
	cm_ParTranslation,cm_ParHomRapport,cm_ParRotationAxeAngle,
	cm_DroiteVecteurDirecteur,cm_DroiteAvecRepere,cm_planEquation]+ensCmCourbes
	+[cm_Translation,cm_RotAngleNum,cm_HomothetieDefinieParRapport,
	cm_VariableEntiere,cm_VariableReelle,cm_patronPolyedre,cm_polygoneRegulier,
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,
	cm_CalculAlgebrique,cm_Repere,cm_CalculVectoriel,cm_VecteurRepere,
	cm_UniteDeLongueur,cm_FonctionNumerique,cm_fonctionExpression2var,
  cm_fonctionExpression3var,cm_pointRepereEspace,cm_planRepere,cm_comRotationAbsolue,
  cm_comRotationRelative,cm_ComRepetition,cm_comProjectionOblique,
  cm_grapheFonctionA2variables,cm_lieuA2pilotes]
  +ensCmSuites;
{-----------------------------------------------------------------}

{sousEnsembles divers}
ensCmLignesDefiniesParDeuxPoints=[cm_segments,cm_demiDroites,cm_droites2pts];
ensCmPilotePossible=[cm_PointMobileSurSegment,cm_PointMobileSurCercle,
	cm_PointMobileSurArc,cm_VariableReelle,cm_variableEntiere];
ensCmLibres=ensCmPointsLibres+ensCmScalairesLibres;
ensCmLibresPourAleatoire=[cm_PointMobileSurSegment,cm_PointMobileSurCercle,
	cm_PointMobileSurArc,cm_VariableEntiere,cm_VariableReelle,cm_pointLibreSurSphere
	,cm_pointLibreDansPolygone];
ensCmAreconstruireSiZoom=ensCmCourbes;
ensCmDessinables=ensCmPoints+ensCmLignes+ensCmAffichages+ensCmSolides;
ensCmPossiblesPourTraces=ensCmPoints+ensCmLignes+ensCmPolyedres;
ensCmTraitesParOuvreFenetreSaisie=ensCmMenuCreer
	+ensCmMenuAffecterObjetLibre+[cm_modifierDupliquer,cm_Renommer,cm_parametresProjection,
	cm_limiteCadre,cm_modifierParametresPilotage,cm_delaiDeMiseAlheure,
	cm_copierAjuster,cm_style,cm_plandeFace,cm_creerPrototype];
ensCmTraitesParBoiteListe=[cm_selectionTraces,cm_copierRappels,
	cm_retraitObjet,cm_proteger,cm_deproteger,cm_boucler,cm_deBoucler,
	cm_afficherCurseurs,cm_retirerCurseurs,
	cm_Decadrer,cm_Bloquer,cm_Debloquer,cm_AutoriserAcces,
	cm_InterdireAcces,cm_piloterAuClavier,cm_modifierMenus];
ensCmTraitesParTraiteMessage =
	ensCmTraitesParOuvreFenetreSaisie
	+ensCmTraitesParBoiteListe
	+[cm_zoomIn,cm_ZoomOut,cm_oyzDeFace,cm_oxyDeFace,cm_separerLettres,
	cm_lettres,cm_ozxDeFace,cm_vueInitiale,cm_vuePrecedente,cm_vueSuivante,
	{cm_lettres en double, refusé par FPC} cm_OxyDessine,cm_modeDeLoin,cm_ModeTraceAlaDemande,
	cm_ModeTrace,cm_annuler,cm_annulerAnnuler,cm_copier,cm_tempsActif,
	cm_import,cm_partiesCacheesEnPointille,cm_fildeFer,cm_projectionOblique,
	cm_planDeFaceMaintenu,cm_rappel,cm_texte];
ensCmActualiserMenu=[cm_tempsActif,cm_ModeTrace,cm_Lettres,cm_OxyDessine,
	cm_separerLettres,cm_Annuler,cm_ModeDeLoin,cm_AnnulerAnnuler,
	cm_partiesCacheesEnPointille,cm_fildeFer,cm_projectionOblique,
	cm_planDeFaceMaintenu,cm_limiterImage,cm_vuePlanIsole,cm_creerPrototype];
ensCmConvexe=ensCmOpacifiables-[cm_patronPolyedre];{pour limiteDessin}
ensCmResultatPossibleModele=ensCmPoints+ensCmLignes+ensCmPlans+ensCmOpacifiables
	+ensCmTransformations+ensCmVecteurs+ensCmMenuNumerique
	+[cm_Repere,cm_UniteDeLongueur,cm_fonction2variablesParPrototype,
  	cm_fonction3variablesParPrototype,cm_fonction1variableParPrototype]
	-ensCmLignesDefiniesParDeuxPoints{-ensCmLibres};
ensCmObjetsDonnes=[cm_pointDonne,cm_droiteDonnee,cm_cercleDonne,cm_reelDonne,cm_arcDonne,
	cm_vecteurDonne,cm_repereDonne,cm_uniteDeLongueurDonnee,cm_transformationDonnee,
  cm_fonctionDonnee,cm_suiteDonnee,cm_fonction2variablesDonnee,cm_fonction3variablesDonnee,
  cm_planDonne,cm_polyedreDonne,cm_sphereDonnee,cm_coneDonne,cm_cylindreDonne,
  cm_troncDeConeDonne,cm_polygoneConvexeDonne,cm_demiDroiteDonnee,cm_segmentDonne];
ensCmDonnesPossibles=ensCmPoints+ensCmDroites+ensCmCercles+ensCmMenuNumerique
	+ensCmVecteurs+ensCmTransformations+ensCmDemiDroites
  	+[cm_repere,cm_uniteDeLongueur,cm_fonction2variablesParPrototype,
  	cm_fonction3variablesParPrototype,cm_fonction1variableParPrototype,cm_ArcAxeOrigineExtremite]
  +ensCmPlans+ensCmConvexe+ensCmSegments
	-ensCmLignesDefiniesParDeuxPoints;
ensCmPilotablesEnBoucle=[cm_VariableReelle,cm_variableEntiere];
ensCmAvecObjetLibre=[cm_pointLibreDansPolygone];
ensCmAvecObjetMaillage=ensCmMaillages;
ensCmDessinablesDansPlanIsole=ensCmPoints+ensCmLignes+ensCmSolides-[cm_SphereCentreRayon];
ensCmPourPolyedreEnveloppe=ensCmPoints+ensCmPolygones+ensCmPolyedres;
ensCmPourPolygoneEnveloppe=ensCmPoints+ensCmPolygones;
EnsCmAnciensCodesGE=[cm_grapheFonction,cm_FonctionNumerique,cm_InterDroites,cm_InterDC2pts,cm_InterDC1pt,
cm_InterCC2pts,cm_InterCC1pt,cm_InterDroiteSphere2pts,cm_InterDroiteSphere1pt,cm_ParPredefinie
,cm_F9ScalaireDejaDefini,cm_ParProjectionOrthogonaleSurDroite,cm_ParProjectionOrthogonaleSurPlan,
cm_AffichageEquationPlan,cm_TranslationPointImage,cm_HomothetieDefinieParRapport,cm_HomothetieDefinieParImage,
cm_RotAngleNum,cm_RotAxePointImage];
{-----------------------------------------------------------------}
implementation begin end.
