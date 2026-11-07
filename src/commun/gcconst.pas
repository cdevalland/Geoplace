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
{version du 31-03-2004}
unit gcconst;
interface
uses Windows;
const
{0:réservé pour langue non détectée}
Francais=1;Anglais=2;Allemand=3;Italien=4;Espagnol=5;
{numéros des options des menus de communes à GP32 et GE32}
BasePhrTit=4500;{base pour les phrases de titre}
BasePhrCode=5000;{base pour les phrases de code
utilisées dans les tests d'existence selon code}
BasePhrCodeBis=5500;{pour gérer certaines anciennes phrases de code}
BasePhrPourGP0=6000;{base pour des phrases pour le contrôle GP0}
{les menus de la figure}
cm_PointaAbscisseEntiere=1;
cm_PointACoordonneesEntieres = 2;
cm_PointMobileSurSegment = 3;
cm_PointMobileSurdemiDroite = 4;
cm_PointMobileSurDroite = 5;
cm_PointMobileSurCercle = 6;
cm_PointMobileSurArc = 7;
cm_PointRepereSurDroite = 8;
cm_PointRepereSurDemiDroite = 9;
cm_InterDroites = 10;
cm_InterDC2pts = 11;
cm_InterDC1pt = 12;
cm_InterCC2pts = 13;
cm_InterCC1pt = 14;
cm_Milieu = 15;
cm_CentreDeGravite = 16;
cm_CentreCercleInscrit = 17;
cm_CentreCercleCirconscrit = 18;
cm_Orthocentre = 19;
cm_CentreCerclePredefini = 20;
cm_Barycentre = 21;
cm_comRepetition = 22;
cm_courbeParametree = 23;
cm_ParTranslation = 24;
cm_ParSymetrieAxiale = 25;
cm_ParSymetrieCentrale = 26;
cm_ParHomRapport = 27;
cm_ParHomImage = 28;
cm_ParPredefinie = 29;
cm_Droites2pts = 30;
cm_Bissectrice = 31;
cm_DroiteImage = 32;
cm_DemiDroites = 33;
cm_Segments = 34;
cm_CerCirconscrit = 35;
cm_CerInscrit = 36;
cm_CourbeLieu = 37;
cm_Translation = 38;
cm_SymetrieAxiale = 39;
cm_SymetrieCentrale = 40;
cm_HomothetieDefinieParRapport = 41;
cm_HomothetieDefinieParImage = 42;
cm_Composee = 43;
cm_VariableEntiere = 44;
cm_VariableReelle = 45;
cm_CalRayonCercle = 46;
cm_CalAireTriangle = 47;
cm_CalDistancePointDroite = 48;
cm_CalAbscissePointSurDroite = 49;
cm_CalAngleGeometrique = 50;
cm_CalAbscisseVecteur = 51;
cm_CalOrdonneeVecteur = 52;
cm_CalculAlgebrique = 53;
cm_FonctionNumerique = 54;
cm_Repere = 55;
cm_UniteDeLongueur = 56;
cm_Calculvectoriel = 57;
cm_VecteurRepere = 58;
cm_F9ScalaireDejaDefini = 59;
cm_F9CoordonneesPoint = 60;
cm_ComCreationIterative = 61;
cm_ComDessin = 62;
cm_ComDessinParEtapes = 63;
cm_ComTrace = 64;
cm_ComAffectation = 65;
cm_ComPosition = 66;
cm_ComAleatoire = 67;
cm_AffecterVariableNumerique=68;
cm_AffecterPointSurPoint=69;
cm_AffecterPointParCoordonnees=70;
cm_DroiteAvecRepere=71;
cm_ComTraceALaDemande=72;
cm_ComSelection=73;
cm_VariableReelleLibre = 74;
cm_VariableEntierelibre = 75;
cm_ComNettoyageTraces = 76;
cm_PiloterAuClavier = 77;
cm_Rappel = 78;
cm_Texte = 79;
cm_Lettres = 80;
cm_RepeteCommandeEnCours = 81;
cm_ModeTrace = 82;
cm_ModeTraceAlaDemande = 83;
cm_SelectionTraces = 84;
cm_separerLettres = 85;
cm_ZoomIn = 86;
cm_ZoomOut = 87;
cm_Style = 88;
cm_LimiteCadre = 89;
cm_Renommer = 90;
cm_ModifierDupliquer = 91;
cm_RetraitObjet = 92;
cm_Annuler = 93;
cm_Historique = 94;
cm_creerPrototype=95;
cm_boucler =96;
cm_deboucler =97;
cm_Proteger = 98;
cm_tempsActif =99;
cm_delaiDeMiseAlheure=100;
cm_suiteNonRecurrente=101;
cm_suiteRecurrenteDordre1=102;
cm_suiteRecurrenteDordre2=103;
cm_translationPointImage= 104;
cm_parTranslationPointImage	=	105;
cm_CopierRappels = 106;
cm_Bloquer = 107;
cm_DeBloquer = 108;
cm_AutoriserAcces = 109;
cm_InterdireAcces = 110;
cm_DeProteger = 111;
cm_Import = 112;
cm_F9LongueurSegment = 113;{à supprimer}
cm_AffichageLongueurSegment=113;
cm_ModifierMenus = 114;
cm_modifierParametresPilotage= 115;
cm_Decadrer = 116;
cm_ModeDeLoin = 117;
cm_EditerTexteFigure = 118;
cm_Prototype = 119;
cm_EditerCommentaire = 120;
cm_LimiterImage=121;
cm_AnnulerAnnuler = 122;
cm_Copier = 123;
cm_CopierAjuster=124;
cm_DroiteNommeeDeuxPoints=125;
cm_affichageTexte=126;
cm_comTableauDeValeurs=127;
cm_fonctionDefinieParValeurs=128;
cm_indicePremierNul=129;
cm_demiDroiteNommee=130;
cm_grapheFonction=131;{non déjà créée}
{à partir d'ici les chaines diffèrent entre le plan et l'espace}
cm_PointLibre = 132;{GP et GE}
cm_PointDansCadre = 133;{GP}
cm_PointRepereEspace = 133;{GE}
cm_PointReperedansPlan = 134;{GP et GE}
cm_PointRepereSurCercle = 135;{GP}
cm_polygoneEnveloppe=135;{GE}
cm_ParProjection = 136;{GP}
cm_ParProjectionOrthogonaleSurDroite=cm_ParProjection;{GE}
cm_ParRotAngleNum=137;{GP}
cm_ParRotationAxeAngle=cm_ParRotAngleNum;{GE}
cm_ParRotAngle3pt = 138;{GP}
cm_sectionPlanPolyedre = 138;{GE}
cm_ParSimilitudeCentreAngleRapport = 139;{GP}
cm_ParSymetriePlane = 139;{GE}
cm_ParSimilitudeCentrePointImage = 140;{GP}
cm_ParProjectionOrthogonaleSurPlan = 140;{GE}
cm_Parallele = 141;{GP et GE}
cm_Perpendiculaire = 142;{GP}
cm_droitePerpendiculaireAdroite=cm_Perpendiculaire;{GE}
cm_Mediatrice = 143;{GP}
cm_PlanMediateur = 143;{GE}
cm_DroitePtCoef = 144;{GP}
cm_DroiteVecteurDirecteur =cm_DroitePtCoef;{GE}
cm_DroiteEquation = 145;{GP}
cm_comRotationAbsolue = 145;{GE}
cm_CerCentreRayon = 146;{GP}
cm_CerPlanCentreRayon = cm_CerCentreRayon;{GE}
cm_CerCentrePoint = 147;{GP}
cm_CerPlanCentrePoint = cm_CerCentrePoint;{GE}
cm_CerCentreTangente = 148;{GP}
cm_pointMobileDansPlan =148;{GE}
cm_CerDiametre = 149;{GP}
cm_ComVueMemorisee = 149;{GE}
cm_CerImage = 150;{GP}
cm_polyedreImage = 150;{GE}
cm_DemiCercle = 151;{GP}
cm_CerAxePoint = 151;{GE}
cm_ArcDefiniParCercle = 152;{GP}
cm_oxyDeFace = 152;{GE}
cm_ArcDefiniParCentre = 153;{GP}
cm_ArcAxeOrigineExtremite = 153;{GE}
cm_CourbeGraphe = 154;{GP}
cm_ComPlanDeFace = 154;{GE}
cm_PolygoneParSommets = 155;{GP}
cm_PolygoneConvexeParSommets = 155;{GE}
cm_PolygoneRegulier = 156;{GP et GE}
cm_RectDiagonale = 157;{GP}
cm_planParallele = 157;{GE}
cm_RectNumerique = 158;{GP}
cm_planPerpendiculaire = 158;{GE}
cm_RotAngleNum = 159;{GP et GE}
cm_RotAngle3pt = 160;{GP}
cm_RotAxePointImage = cm_RotAngle3pt;{GE}
cm_SimilitudeCentreAngleRapport = 161;{GP}
cm_InterDroitePlan = 161;{GE}
cm_SimilitudeCentrePointImage = 162;{GP}
cm_DroitePerpendiculaireAplan = 162;{GE}
cm_CalLongueurSegment = 163;{GP}
cm_CalVolumeSolide = 163;{GE}
cm_CalCoefficientDirecteur = 164;{GP}
cm_CalDistancePointPlan = cm_CalCoefficientDirecteur;{GE}
cm_CalProduitScalaire = 165;{GP}
cm_CalAireConvexe = cm_CalProduitScalaire;{GE}
cm_CalAngleVecteurs = 166;{GP}
cm_planRepere = 166;{GE}
cm_CalAbscissePointDansPlan = 167;{GP}
cm_CalAbscissePointEspace = cm_CalAbscissePointDansPlan;{GE}
cm_CalOrdonneePointDansPlan = 168;{GP}
cm_CalOrdonneePointEspace = cm_CalOrdonneePointDansPlan;{GE}
cm_Cadre = 169;{GP}
cm_ComRotationRelative = 169;{GE}
cm_F9EquationDroite = 170;{GP}
cm_AffichageEquationPlan = cm_F9EquationDroite;{GE}
cm_F9EquationReduite = 171;{GP}
cm_VuePrecedente = 171;{GE}
cm_ComZoomSurPoint = 172;{GP}
cm_sphereCentreRayon = 172;{GE}
cm_DemiPlanDroitePoint = 173;{GP}
cm_interPlanSphere = 173;{GE}
cm_DemiPlanInequation = 174;{GP}
cm_interPolyedreDemiEspace =174;{GE}
cm_polaire =175;{GP}
cm_patronPolyedre=175;{GE}
cm_ParProjectionSurDroiteParallelementADroite = 176;{GP}
cm_InterPolyedres = 176;{GE}
cm_GrapheSuite  = 177;{GP}
cm_vueInitiale = 177;{GE}
cm_OxyDessine = 178;{GP et GE}
cm_CadrageInitial = 179;{GP}
cm_oyzDeFace = 179;{GE}
cm_AffichageAireTriangle=180;{GP}
cm_vueSuivante = 180;{GE}
cm_AffichageAngleGeometrique=181;{GP}
cm_polyedreConvexe=181;{GE}
cm_segmentNomme=182;
cm_pointRepereAffixe=183;{GP}
cm_fildeFer=183;{GE}
cm_vecteurRepereAffixe=184;{GP}
cm_droiteInterPlans=184;{GE}
cm_affixePoint=185;{GP}
cm_calCotePointEspace=185;{GE}
cm_affixeVecteur=186;{GP}
cm_calCoteVecteur=186;{GE}
cm_expressionComplexe=187;{GP}
cm_symetriePlane=187;{GE}
cm_fonctionDeCdansC=188;{GP}
cm_cylindreAxeRayon=188;{GE}
{tous les suivants sont pour GE}
cm_pointLibreDansPolygone=189;
cm_planParalleleA2droites=190;
cm_planNommeTroisPoints=191;
cm_ParProjectionSurPlanParallelementADroite=192;
cm_projectionOblique=193;
cm_parametresProjection=194;
cm_ozxDeFace=195;
cm_comProjectionOblique=196;
cm_cone=197;
cm_planDeFace=198;
cm_vuePlanIsole=199;
cm_planDeFaceMaintenu=200;
cm_troncDeCone=201;
cm_InterDroiteSphere2pts = 202;
cm_InterDroiteSphere1pt = 203;
cm_planPointDroite= 204;
cm_planDeuxDroites= 205;
cm_pointLibreSurSphere=206;
cm_calotteSpherique=207;
cm_perimetrePolygone=208;
cm_polygoneImage=209;
cm_cercleInterSpheres=210;
cm_prismeRegulier=211;
cm_pyramideReguliere=212;
cm_polyedreEnveloppe=213;
cm_PlanEquation = 214;
cm_partiesCacheesEnPointille=215;
cm_fonctionExpression2var=216;
cm_fonctionExpression3var=217;
cm_grapheFonctionA2variables=218;
cm_lieuA2pilotes=219;

baseSousMenu=230;
cm_Editer = baseSousMenu+1;
cm_Creer =  baseSousMenu+2;
cm_Piloter =  baseSousMenu+3;
cm_Afficher =  baseSousMenu+4;
cm_Divers = baseSousMenu+5;
cm_Point = baseSousMenu+6;
cm_Ligne = baseSousMenu+7;
cm_Transformation = baseSousMenu+8;
cm_Numerique = baseSousMenu+9;
cm_PointMobile = baseSousMenu+10;
cm_pointRepere = baseSousMenu+11;
cm_Centre = baseSousMenu+12;
cm_Transformes = baseSousMenu+13;
cm_InterDroiteCercle = baseSousMenu+14;
cm_InterCercles = baseSousMenu+15;
cm_Droite = baseSousMenu+16;
cm_Cercle = baseSousMenu+17;
cm_Courbe = baseSousMenu+18;
cm_Arc = baseSousMenu+19;{GP}
cm_solide = baseSousMenu+19;{GE}
cm_PolygoneGP = baseSousMenu+20;{GP}
cm_Plan = baseSousMenu+20;{GE}
cm_Rectangle = baseSousMenu+21;{GP}
cm_polygoneGE = baseSousMenu+21;{GE}
cm_CalculGeometrique = baseSousMenu+22;
cm_Vecteur = baseSousMenu+23;
cm_Filtrer = baseSousMenu+24;
cm_Commande = baseSousMenu+25;
cm_Affichage = baseSousMenu+26;
cm_demiPlan = baseSousMenu+27;{GP}
cm_polyedre = baseSousMenu+27;{GE}
cm_DemiDroite = baseSousMenu+28;
cm_segment = baseSousMenu+29;
cm_fonction = baseSousMenu+30;
cm_dansPlanComplexe = baseSousMenu+31;

maxMenuModifiableGP=baseSousMenu+31;
cm_interDroiteSphere= baseSousMenu+31;
cm_vue= baseSousMenu+32;
cm_comChangementDevue= baseSousMenu+33;
cm_maillage= baseSousMenu+34;
MaxMenuModifiableGE = baseSousMenu+34;

{les objets donnés dans les macros pas de phrase-menu associée}
{ces codes ne doivent pas dépasser 255 en étant supérieurs
aux autres codes d'objets voir ci-dessus actuellement 219}
BaseCmObjetsDonnes=226;
cm_pointDonne=BaseCmObjetsDonnes;
cm_demiDroiteDonnee=BaseCmObjetsDonnes+1;
cm_cercleDonne=BaseCmObjetsDonnes+2;
cm_reelDonne=BaseCmObjetsDonnes+3;
cm_vecteurDonne=BaseCmObjetsDonnes+4;
cm_repereDonne=BaseCmObjetsDonnes+5;
cm_uniteDeLongueurDonnee=BaseCmObjetsDonnes+6;
cm_transformationDonnee=BaseCmObjetsDonnes+7;
cm_arcDonne=BaseCmObjetsDonnes+8;
cm_fonctionDonnee=BaseCmObjetsDonnes+9;
cm_suiteDonnee=BaseCmObjetsDonnes+10;
cm_fonction2variablesDonnee=BaseCmObjetsDonnes+11;
cm_fonction3variablesDonnee=BaseCmObjetsDonnes+12;
cm_fonction2variablesParPrototype=BaseCmObjetsDonnes+13;{pour l'objet résultat}
cm_fonction3variablesParPrototype=BaseCmObjetsDonnes+14;{pour l'objet résultat}
cm_fonction1variableParPrototype=BaseCmObjetsDonnes+15;{pour l'objet résultat}
cm_variableMuette=BaseCmObjetsDonnes+16;
cm_droiteDonnee=BaseCmObjetsDonnes+17;
cm_segmentDonne =BaseCmObjetsDonnes+18;
cm_polyedreDonne=BaseCmObjetsDonnes+19;
cm_sphereDonnee=BaseCmObjetsDonnes+20;
cm_coneDonne=BaseCmObjetsDonnes+21;
cm_cylindreDonne=BaseCmObjetsDonnes+22;
cm_troncDeConeDonne=BaseCmObjetsDonnes+23;
cm_polygoneConvexeDonne=BaseCmObjetsDonnes+24;
cm_planDonne=BaseCmObjetsDonnes+25;
cm_complexeDonne=BaseCmObjetsDonnes+26;
cm_fonctionDeCdansCDonnee=BaseCmObjetsDonnes+27;
cm_fonctionDeCdansCParPrototype=BaseCmObjetsDonnes+28;{pour l'objet résultat}
cm_variableComplexeMuette=BaseCmObjetsDonnes+29;

{les menus de Geoplace}
BaseMenuGeoplanW=300;
cm_FondNoir=BaseMenuGeoplanW;
cm_Imprimer=BaseMenuGeoplanW+1;
cm_Aide=BaseMenuGeoplanW+2;
cm_boutonAvanceHistorique=BaseMenuGeoplanW+3;
cm_boutonReculeHistorique=BaseMenuGeoplanW+4;
cm_boutonAideHistorique=BaseMenuGeoplanW+5;

cm_DebutPrototype=1000;
{attention on a besoin jusqu'à 1050}

{constantes de phrases d'interface communes à GP32 et GE32}

{phrases de commentaire de certains dialogues}
phrasesInterfaceCommunMin=4000;
PhrComCommunesMin=phrasesInterfaceCommunMin;
phrComVariableConcernee=PhrComCommunesMin;
phrComSeparateurs=PhrComCommunesMin+1;
phrComBarycentre=PhrComCommunesMin+2;
phrComComTracesAlaDemande=PhrComCommunesMin+3;
phrComComTableauDeValeurs=PhrComCommunesMin+4;
phrComDroiteEquation=PhrComCommunesMin+5;
phrComDroiteAvecRepere=PhrComCommunesMin+6;
phrComComVueMemorisee=PhrComCommunesMin+7;
phrComPlanEquation=PhrComCommunesMin+8;
phrComRotationPointImage=PhrComCommunesMin+9;
phrComComRotationAbsolue=PhrComCommunesMin+10;
phrComImageLimitee=PhrComCommunesMin+11;
phrComParametresProjection=PhrComCommunesMin+12;
phrComPointsMaillage=PhrComCommunesMin+13;
phrComInequation=PhrComCommunesMin+14;
phrComPolaire=PhrComCommunesMin+15;
phrInfoSensArc=PhrComCommunesMin+16;
phrComDecoupageAsterisque=PhrComCommunesMin+17;

{phrases d'invite dans les dialogues}
phrInvCommunesMin=PhrComCommunesMin+20;
phrInvAbscisse=PhrInvCommunesMin+1;
phrInvOrdonnee=PhrInvCommunesMin+2;
phrInvNomDuPoint=PhrInvCommunesMin+3;
phrInvNomDuSegment=PhrInvCommunesMin+4;
phrInvNomDuMilieu=PhrInvCommunesMin+5;
phrInvNomDutriangle=PhrInvCommunesMin+6;
phrInvNomDuCentre=PhrInvCommunesMin+7;
phrInvNomDuCercle=PhrInvCommunesMin+8;
phrInvPointDuCercle=PhrInvCommunesMin+9;
phrInvRayon=PhrInvCommunesMin+10;
phrInvNomTransformation=PhrInvCommunesMin+11;
phrInvNomDiametre=PhrInvCommunesMin+12;
phrInvPointsPonderes=PhrInvCommunesMin+13;
phrInvTouchePourEntrerSortir=PhrInvCommunesMin+14;
phrInvBarycentre=PhrInvCommunesMin+15;
phrInvTouchePourRestituerPosition=PhrInvCommunesMin+16;
phrInvOrigine=PhrInvCommunesMin+17;
phrInvQuiTransformeLePoint=PhrInvCommunesMin+18;
phrInvEnLePoint=PhrInvCommunesMin+19;
phrInvDemiDroite=PhrInvCommunesMin+20;
phrInvDistanceOrigine=PhrInvCommunesMin+21;
phrInvCopieCouleur=PhrInvCommunesMin+22;
phrInvParametre=PhrInvCommunesMin+23;
phrInvExtremite=PhrInvCommunesMin+24;
phrInvNomDeLarc=PhrInvCommunesMin+25;
phrInvNomDeLaCourbe=PhrInvCommunesMin+26;
phrInvExpressionDeLaFonctionVariableX=PhrInvCommunesMin+27;
phrInvExpressionDeLabscisseX=PhrInvCommunesMin+28;
phrInvExpressionDeLordonneeY=PhrInvCommunesMin+29;
phrInvPasDeGraduation=PhrInvCommunesMin+30;
phrInvParRapportALechelle=PhrInvCommunesMin+31;
phrInvNomDuRepere=PhrInvCommunesMin+32;
phrInvNomDesPoints=PhrInvCommunesMin+33;
phrInvNomDeLaDroite=PhrInvCommunesMin+34;
phrInvBorne1=PhrInvCommunesMin+35;
phrInvBorne2=PhrInvCommunesMin+36;
phrInvNomDeLaVariable=PhrInvCommunesMin+37;
phrInvDelaiDeMiseAlheure=PhrInvCommunesMin+38;
phrInvVecteur=PhrInvCommunesMin+39;
phrInvNomDeLaTranslation=PhrInvCommunesMin+40;
phrInvNomDeLaSymetrie=PhrInvCommunesMin+41;
phrInvNomDeLaxe=PhrInvCommunesMin+42;
phrInvDefinieApartirDe=PhrInvCommunesMin+43;
phrInvDefinitionDuTermeDindiceN=PhrInvCommunesMin+44;
phrInvAngle=PhrInvCommunesMin+45;
phrInvNomDeLaRotation=PhrInvCommunesMin+46;
phrInvAngle3pt=PhrInvCommunesMin+47;
phrInvRapport=PhrInvCommunesMin+48;
phrInvAntecedent=PhrInvCommunesMin+49;
phrInvImage=PhrInvCommunesMin+50;
phrInvNomDeLhomothetie=PhrInvCommunesMin+51;
phrInvValeurDuPremierTerme=PhrInvCommunesMin+52;
phrInvValeurDuDeuxiemeTerme=PhrInvCommunesMin+53;
phrInvPremiereTransformation=PhrInvCommunesMin+54;
phrInvSuivieDe=PhrInvCommunesMin+55;
phrInvNomDeLaComposee=PhrInvCommunesMin+56;
phrInvObjetsAntecedents=PhrInvCommunesMin+57;
phrInvObjetResultant=PhrInvCommunesMin+58;
phrInvPhraseModele=PhrInvCommunesMin+59;
phrInvTitreDuPrototype=PhrInvCommunesMin+60;
phrInvDroiteDeuxPoints=PhrInvCommunesMin+61;
phrInvSurLaDroite=PhrInvCommunesMin+62;
phrInvTransformation=PhrInvCommunesMin+63;
phrInvPremiereDroite=PhrInvCommunesMin+64;
phrInvDeuxiemeDroite=PhrInvCommunesMin+65;
phrInvPointDintersection=PhrInvCommunesMin+66;
phrInvPointsDintersection=PhrInvCommunesMin+67;
phrInvPointDintersection2=PhrInvCommunesMin+68;
phrInvPointDejaConnu=PhrInvCommunesMin+69;
phrInvPremierCercle=PhrInvCommunesMin+70;
phrInvDeuxiemeCercle=PhrInvCommunesMin+71;
phrInvNomDeLaLongueur=PhrInvCommunesMin+72;
phrInvNomDuRayon=PhrInvCommunesMin+73;
phrInvDroiteAntecedent=PhrInvCommunesMin+74;
phrInvDroiteImage=PhrInvCommunesMin+75;
phrInvAntecedents=PhrInvCommunesMin+76;
phrInvImagesRespectives=PhrInvCommunesMin+77;
phrInvTranslationDeVecteur=PhrInvCommunesMin+78;
phrInvSymetrieDaxe=PhrInvCommunesMin+79;
phrInvSymetrieDeCentre=PhrInvCommunesMin+80;
phrInvDroitePassantPar=PhrInvCommunesMin+81;
phrInvNomDeLaBissectrice=PhrInvCommunesMin+82;
phrInvEtParalleleALaDroite=PhrInvCommunesMin+83;
phrInvEtPerpendiculaireALaDroite=PhrInvCommunesMin+84;
phrInvNomDeLaSuite=PhrInvCommunesMin+85;
phrInvInfoAngle3pt=PhrInvCommunesMin+86;
phrInvNomDeLaire=PhrInvCommunesMin+87;
phrInvEquation=PhrInvCommunesMin+88;
phrInvNomDeLaDistance=PhrInvCommunesMin+89;
phrInvNomDeLabscisse=PhrInvCommunesMin+90;
phrInvNomDeLaMesure=PhrInvCommunesMin+91;
phrInvNomDeLaMesureDeLangle=PhrInvCommunesMin+92;
phrInvNomDeLordonnee=PhrInvCommunesMin+93;
phrInvListeDesSommets=PhrInvCommunesMin+94;
phrInvNomDuPolygone=PhrInvCommunesMin+95;
phrInvNomDunSommet=PhrInvCommunesMin+96;
phrInvNombreDeCotes=PhrInvCommunesMin+97;
phrInvNomDeLaFonction=PhrInvCommunesMin+98;
phrInvDecoupage=PhrInvCommunesMin+99;
phrInvAffixe=PhrInvCommunesMin+100; 
phrInvNomDeLaffixe=PhrInvCommunesMin+101;
phrInvExpressionAlgebriqueComplexe=PhrInvCommunesMin+102;
phrInvNomDuComplexe=PhrInvCommunesMin+103;

phrasesInterfaceCommunMax=PhrInvCommunesMin+104;


{principalement pour les invites de prototype}
BasePhrInfo=9900;{à transférer au-dessus de 10000
dès que les phrases de l'espace de cette liste auront été transférées
dans les GPchaines}
phrInfoAccesInterdit=BasePhrInfo+1;
phrInfoBloque=BasePhrInfo+2;
phrInfoProtege=BasePhrInfo+3;
phrInfoBloqueProtege=BasePhrInfo+4;
phrInfoTit=BasePhrInfo+5;
phrInfoPoint=BasePhrInfo+6;
phrInfoCercle=BasePhrInfo+7;
phrInfoArc=BasePhrInfo+8;
phrInfoRepere=BasePhrInfo+9;
phrInfoNombre=BasePhrInfo+10;
phrInfoFonction=BasePhrInfo+11;
phrInfoUniteDeLongueur=BasePhrInfo+12;
phrInfoPlan=BasePhrInfo+13;
phrInfoPolygone=BasePhrInfo+14;{GP}
phrInfoVecteur=BasePhrInfo+15;
phrInfoTransformation=BasePhrInfo+16;
phrInfoCourbe=BasePhrInfo+17;
phrInfoAffichage=BasePhrInfo+18;
phrInfoCadre=BasePhrInfo+19;
phrInfoCommande=BasePhrInfo+20;
phrInfoDemiPlan=BasePhrInfo+21;
phrInfoDroite=basePhrInfo+22;
phrInfoProtegeArappelLimite=basePhrInfo+23;
phrInfoSuite=basePhrInfo+24;
phrInfoPolyedreConvexe=basePhrInfo+25;
phrInfoSphere=basePhrInfo+26;
phrInfoPatronPolyedre=basePhrInfo+27;
phrInfoCylindre=basePhrInfo+28;
phrInfoCone=basePhrInfo+29;
phrInfoTroncDeCone=basePhrInfo+30;
phrInfoCalotteSpherique=basePhrInfo+31;
phrInviteDefaut=basePhrInfo+32;
phrAideDefaut=basePhrInfo+33;
phrInviteResultatDefaut=basePhrInfo+34;
phrInfoFonction2variables=basePhrInfo+35;
phrInfoFonction3variables=basePhrInfo+36;
phrInfoDemiDroite=basePhrInfo+37;
phrInfoPolygoneConvexe=BasePhrInfo+38;
phrInfoRectangle=BasePhrInfo+39;
phrInfoSegment=BasePhrInfo+40;
phrInfoMaillage=BasePhrInfo+41;
phrInfoNombreComplexe=BasePhrInfo+42;
phrInfoFonctionDeCdansC=BasePhrInfo+43;
{phrases d'erreur}
BaseErreurs=416;
{motif d'invalidité autorisant la création}
er_MotifNonPrecise=baseErreurs;
er_DemiDroiteInvalide=baseErreurs+1;
er_PointsConfondus=baseErreurs+2;
er_PointsAlignes=baseErreurs+3;
er_PointsNonAlignes=baseErreurs+4;
er_AntecedentInvalide=baseErreurs+5;
er_BarycentreInexistant=baseErreurs+6;
er_RapportHomothetieNonNul=baseErreurs+7;
er_ActDistanceNegative=baseErreurs+8;
er_ActCalculImpossible=baseErreurs+9;
er_AucunPointSurCourbe=baseErreurs+10;
er_ActAngleNonDefini=baseErreurs+11;
er_ActAetBtousDeuxNuls=baseErreurs+12;{dans AX+BY=C, A ou B non constant}
er_ActDroitesNonSecantes=baseErreurs+13;
er_ActDroiteCercleNonSecants=baseErreurs+14;
er_ActCerclesNonSecants=baseErreurs+15;
er_PointNonSurDroite=baseErreurs+16;
er_PointNonSurCercle=baseErreurs+17;{pour les arcs dans GP}
er_ActNombreDeSommetsIncorrect=baseErreurs+18;
er_ActDecoupageIncorrect=baseErreurs+19;
er_PointActuellementSurDroite=baseErreurs+20;
er_CentresConfondus=baseErreurs+21;
er_droiteInvalide=baseErreurs+22;
er_vecteurNul=baseErreurs+23;
er_cercleDeRayonNul=baseErreurs+24;
er_droiteVerticale=baseErreurs+25;
er_premierPoint=baseErreurs+26;
er_RapportSimilitudeNonNul=baseErreurs+27;
er_AngleSimilitudeNonDefini=baseErreurs+28;
er_VecteurDuRepereNul=baseErreurs+29;
er_AxesRepereNonConforme=baseErreurs+30;
er_HauteurLargeurPositives=baseErreurs+31;
er_VecteursColineaires=BaseErreurs+32;
er_BornesIncorrectes=baseErreurs+33;
er_RayonPositif=baseErreurs+34;
er_UniteDeLongueurNonNul=baseErreurs+35;
er_ValeurHorsLimites=baseErreurs+36;
er_IndicePremierTermeIncorrect=baseErreurs+37;
er_AngleRotationNonDefini=baseErreurs+38;
er_piloteIndependant=baseErreurs+39;
er_piloteInvalide=baseErreurs+40;
er_RapportHomothetieNonDefini=baseErreurs+41;
er_RapportHomothetieHorsLimites=baseErreurs+42;
er_bornesHorsFenetre=baseErreurs+43;
er_indicePremierNulInvalide=baseErreurs+44;


{dans GE seulement}
er_ActABCtousTroisNuls=baseErreurs+51;{dans AX+BY+CZ+D=0, A ou B ou C non constant}
er_pourPolygoneEnveloppe=baseErreurs+52;
er_pourPolyedreEnveloppe=baseErreurs+53;
er_cerclesSecantsEnUnSeulPoint=baseErreurs+54;
er_droiteCercleSecantsEnUnSeulPoint=baseErreurs+55;
er_tropDaretes=baseErreurs+56;
er_tropDeCotes=baseErreurs+57;
er_sommetsCoplanaires=baseErreurs+58;
er_tropDeFaces=baseErreurs+59;
er_RayonPositifouNul=baseErreurs+60;{à revoir}
er_VecteursCoplanaires=baseErreurs+61;
er_PlanInvalide=baseErreurs+62;
er_DroitesParalleles=baseErreurs+63;
er_VecteurAxial=baseErreurs+64;
er_DroitesNonCoplanaires=baseErreurs+65;
er_PlanDroiteNonSecants=baseErreurs+66;
er_DroiteParalleleAuPlan=baseErreurs+67;
er_PlanNonSecants=baseErreurs+68;
er_BissectriceNonDefinie=baseErreurs+69;
er_CentreNonDansPlan=baseErreurs+70;
er_PointNonDansPlan=baseErreurs+71;
er_PointCentreConfondus=baseErreurs+72;
er_PointSurAxe=baseErreurs+73;
er_PlanSphereNonSecants=baseErreurs+74;
er_PointsNonEquidistantsAxe=baseErreurs+75;
er_PointNonDansPlanPerpendiculaireAxe=baseErreurs+76;
er_tropDeSommets=baseErreurs+77;
er_planPolyedreNonSecants=baseErreurs+78;
er_polyedreDemiEspaceNonSecants=baseErreurs+79;
er_sommetInterieurPolyedre=baseErreurs+80;
er_polyedresNonSecants=baseErreurs+81;
er_sommetInterieurPolygone=baseErreurs+82;
er_hauteurPositive=baseErreurs+83;
er_patronTropDeSommets=baseErreurs+84;
er_ActDroiteSphereNonSecantes=baseErreurs+85;
er_droitesConfondues=baseErreurs+86;
er_sommetsAlignes=baseErreurs+87;
er_sommetsNonCoplanaires=baseErreurs+88;
er_sommetInterieurFace=baseErreurs+89;
er_demiEspaceNonDefini=baseErreurs+90;
er_intersectionVide=baseErreurs+91;
er_intersectionReduiteAunPoint=baseErreurs+92;
er_spheresNonSecantes=baseErreurs+93;
er_sommetSurArete=baseErreurs+94;
er_sommetsConfondus=baseErreurs+95;

er_OptionImpossibleDeCreer=baseErreurs+99;
er_Lim=baseErreurs+100;{si le numéro est supérieur, création impossible,
 s'il est inférieur, l'objet sera HS mais pourra être créé}
 {Erreur interdisant la création}
er_NomIncorrect=er_lim+1;
er_creationAbandonnee=er_lim+2;{pas de message dans ce cas}
er_StructureSaturee=er_lim+3;
er_DefinitionCirculaire=er_lim+4;
er_NomInconnu=er_lim+5;
er_NomDejaUtilise=er_lim+6;
er_DonneeManquante=er_lim+7;
er_RedefinitionImpossible=er_lim+8;
er_PointsDifferentsExiges=er_lim+9;
er_SelectionTraceNonFaite=er_lim+10;
er_droiteDoitResterGraduee=er_lim+11;
er_SommeCoefNulle=er_lim+12;
er_RapportHomothetieNonValable=er_lim+13;
er_doitResterLibrePourCommande=er_lim+14;
er_NombreIncorrect=er_lim+15;
er_selectionPilotageNonFaite=er_lim+16;
er_DistanceNegative=er_lim+17;
er_EchelleNonPositive=er_lim+18;
er_AngleNonDefini=er_lim+19;
er_RepereNonOrthonorme=er_lim+20;
er_AetBtousDeuxNuls=er_lim+21;{dans AX+BY=C, A et B constants}
er_IncompatibleAvecUnLieu=er_lim+22;
er_NombreDeSommetsIncorrect=er_lim+23;
er_SommetsConsecutifsIdentiques=er_lim+24;
er_DecoupageIncorrect=er_lim+25;
er_NombreImpairDePoints=er_lim+26;
er_LigneDejaCreee=er_lim+27;
er_ExtremitesDistinctesExigees=er_lim+28;
er_TropDeVariables=er_lim+29;
er_objetDefiniApartirDeLuiMeme=er_lim+30;
er_SyntaxeIncorrecte=er_lim+31;
er_RapportSimilitudeNonValable=er_lim+32;
er_TropDeConstantes=er_lim+33;
er_CalculImpossible=er_lim+34;
er_AucuneVariableAutorisee=er_lim+35;
er_MajusculeOublieePourY=er_lim+36;
er_TropDeCreations=er_lim+37;
er_vecteurAttendu =er_lim+38;
er_nombreAttendu =er_lim+39;
er_BorneManquante=er_lim+40;
er_RetraitAffectantprotege=er_lim+41;
er_antecedentDifferentDuCentre=er_lim+42;
er_definitionDuTermedindiceN=er_lim+43;
er_confusionAvecNomDuneSuite=er_lim+44;
er_manqueNomDeLasuite=er_lim+45;
er_MaxObjets=er_lim+46;
er_libreNonAleatoire=er_lim+47;
er_parenthesageFonctionSuite=er_lim+48;
er_objetsIncompatiblesDansCommandeIterative=er_lim+49;
er_suiteRecurrenteDordre1MalDefinie=er_lim+50;
er_suiteRecurrenteDordre2MalDefinie=er_lim+51;
er_UtiliserVecPourUnVecteur=er_lim+52;
er_operationNonDefinieSurPoints=er_lim+53;
er_typesIncompatiblesDansUneOperation=er_lim+54;
er_AmbiguAsurBfoisC=er_lim+55;
er_AmbiguAsurBsurC=er_lim+56;
er_AmbiguApuissanceBpuissanceC=er_lim+57;
er_UtiliserMuPourUneRelation=er_lim+58;
er_ArgumentDeMuDoitEtreRelation=er_lim+59;
er_ArgumentDeVecNonValable=er_lim+60;
er_virguleManquanteDansFonctionAdeuxVariables=er_lim+61;
er_virguleHorsFonctionAdeuxVariables=er_lim+62;
er_nomDuneSuiteIncorrect=er_lim+63;
er_nomDunObjetExistantNeConvenantPas=er_lim+64;{mauvais genre}
er_ToucheNonValable=er_lim+65;
er_toucheReservee=er_lim+66;{commande à acces interdit}
er_pointAuLieuDeDroite=er_lim+67;
er_objetNonAccessible=er_lim+68;
er_objetNePouvantEtrePilote=er_lim+69;
er_listesIncompatibles=er_lim+70;
{les 2 listes ne comportent pas le même nombre d'éléments}
er_ManqueVariableMuette=er_lim+71;
er_ObjetNonLibre=er_lim+72;
er_AffectationImpossible=er_lim+73;
er_ObjetNonModifiable=er_lim+74;
er_RedefinitionImpossibleDroiteGraduee=er_lim+75;
er_PasDePilotagePositif=er_lim+76;
er_PasDePilotageEntier=er_lim+77;
er_EquationDeDroiteIncorrecte=er_lim+78;
er_CreationInvalide=er_lim+79;
er_ULAPreciser=er_lim+80;
er_PressePapierNonDisponible=er_lim+81;
er_entierNaturelAttendu=er_lim+82;
er_listeRemplacantsDansCommandeIterative=er_lim+83;
er_PhraseIncorrecte=er_lim+84;
er_Erreur=er_lim+85;
er_LigneNonExecutable=er_lim+86;
er_ObjetNonDessinable=er_lim+87;
er_MotNonReconnu=er_lim+88;
er_ObjetBloque=er_lim+89;
er_relationAttendue=er_lim+90;
er_DroiteNonReperee=er_lim+91;
er_ValeurIncorrecte=er_lim+92;
er_UniteDAngleIncorrecte=er_lim+93;
er_ListeIncorrecte=er_lim+94;
er_numeroMenuIncorrect=er_lim+95;
er_ChoixPas=er_lim+96;
er_RenommerProtege=er_lim+97;
er_PointSurDroite=er_lim+98;
er_MajusculeOublieePourX=er_lim+99;
er_InequationIncorrecte=er_lim+100;
er_equationAttendue=er_lim+101;
er_inequationAttendue=er_lim+102;
er_TropDExpressions=er_lim+103;
er_fermeOuvert=er_lim+104;
er_tailleNom=er_lim+105;
er_premierCaractere=er_lim+106;
er_pointOuDroitexOuy=er_lim+107;
er_deuxiemeCaractere=er_lim+108;
er_troisiemeCaractere=er_lim+109;
er_quatriemeCaractere=er_lim+110;
er_objetNePouvantLaisserDeTraces=er_lim+111;
er_contientNomDeFonction=er_lim+112;
er_donneesIncompatibles=er_lim+113;
er_bornesIdentiques=er_lim+114;
er_NomGenantPourLobjet=er_lim+115;
er_Impression=er_lim+116;
er_ProblemeLargeurImpression=er_lim+117;
er_ProblemeHauteurImpression=er_lim+118;
er_listesNonDisjointesDansCommandeIterative=er_lim+119;
er_dependanceDirecteDansCommandeIterative=er_lim+120;
er_RedefinitionIncompatibleAvecUneCommande=er_lim+121;
er_dependanceDirecteBisDansCommandeIterative=er_lim+122;
er_repetitionDansUneListe=er_lim+123;
er_objetNonReproductible=er_lim+124;
er_cadrerAffichage=er_lim+125;
er_cadreHS=er_lim+126;
er_cadreHorsEcran=er_lim+127;
er_descriptionInterface=er_lim+128;
er_objetRappelLimite=er_lim+129;
er_parenthesage=er_lim+130;
er_objetNonRenommable=er_lim+131;
er_premierPilote=er_lim+132;
er_virguleManquanteDansFonctionAtroisVariables=er_lim+133;
er_fonctionNonParValeurs=er_lim+134;
er_avecSans=er_lim+135;
er_SeparerAvecEspace=er_lim+136;
er_couleurRVB=er_lim+137;
er_variablesMuettesDeMemeNom=er_lim+138;

{dans GE}
er_planDoitResterRepere=er_lim+151;
er_sommetsNonTousDifferents=er_lim+152;
er_EquationDePlanIncorrecte=er_lim+153;
er_ABCtousTroisNuls=er_lim+154;{dans AX+BY+CZ=D, A et B et C constants}
er_planNonRepere=er_lim+155;
er_objetNonConvexe=er_lim+156;
er_nonSolide=er_lim+157;
er_planInexistant=er_lim+158;
er_MajusculeOublieePourZ=er_lim+159;
er_pasVraimentOblique=er_lim+160;
er_pilotesDifferents=er_lim+161;

BaseErreursPrototype=er_lim+180;
er_ProtoTitreEntreCrochets=BaseErreursPrototype;
er_protoPasDeLigneDeFin=BaseErreursPrototype+1;
er_protoTexteTropLong=BaseErreursPrototype+2;
er_protoNeFabriqueRien=BaseErreursPrototype+3;
er_protoObjetsDonnesEnTete=BaseErreursPrototype+4;
er_protoObjetPasDuBonCode=BaseErreursPrototype+5;
er_protoAbsenceInterface=BaseErreursPrototype+6;
er_protoPhraseModeleAbsente=BaseErreursPrototype+7;
er_protoErreurDansVec=BaseErreursPrototype+8;
er_protoNomInconnu=BaseErreursPrototype+9;
er_protoPasDeNomEnTetePhraseModele=BaseErreursPrototype+10;
er_protoDeuxNomsCollesIncompatibles=BaseErreursPrototype+11;
er_protoManqueObjetsDonnesDansPhraseModele=BaseErreursPrototype+12;
er_protoAntecedentMauvaisGenre=BaseErreursPrototype+13;
er_protoTitreIncorrect=BaseErreursPrototype+14;
er_protoObjetDonneInutilise=baseErreursPrototype+15;
er_protoObjetResultatDonne=baseErreursPrototype+16;
er_protoTropDeVariablesmuettes=baseErreursPrototype+17;
er_protoInviteManquante=baseErreursPrototype+18;

{********************************************************}
{*********** numeros de phrases communes ****************}
{********************************************************}

basePhrasesCommunes=10000;
{principe : toutes les phrases utilisées par Geoplace ou GE32
ayant un numéro supérieur à celui-là seront prise dans GP32
Elles sont réparties en 3 parties : les invites, les erreurs et les autres}
{à terme, toutes les phrases d'interface seront là}
baseInvitesCommunes=basePhrasesCommunes;
baseAutresCommunes=basePhrasesCommunes+1000;
baseErreursCommunes=BasePhrasesCommunes+2000;
{phrases d'invite communes}
phrInvVariableMuette1=baseInvitesCommunes+1;
phrInvVariableMuette2=baseInvitesCommunes+2;
phrInvVariableMuette3=baseInvitesCommunes+3;
phrInvNomDuMaillage=baseInvitesCommunes+4;
phrInvTypeDeCopie=baseInvitesCommunes+5;
phrComboBitmapCouleur=baseInvitesCommunes+6;
phrComboVectoriseCouleur=baseInvitesCommunes+7;
phrComboVectoriseNoirEtBlanc=baseInvitesCommunes+8;
phrInvPremierVecteur=baseInvitesCommunes+9;
phrInvDeuxiemeVecteur=baseInvitesCommunes+10;
phrInvNomDuProduitScalaire=baseInvitesCommunes+11;
phrInvRepereDeLaDroite=baseInvitesCommunes+12;
phrInvPilote=baseInvitesCommunes+13;
phrInvNomDuPointQuiDecritLeLieu=baseInvitesCommunes+14;
phrInvBornes=baseInvitesCommunes+15;
phrInvNomDesDroites=baseInvitesCommunes+16;
phrInvNomsDesSegments=baseInvitesCommunes+17;
phrInvNomsDesDemiDroites=baseInvitesCommunes+18;
phrInvValeursAPrendre=baseInvitesCommunes+19;
phrInvValeurAttribuee=baseInvitesCommunes+20;
phrInvValeurInitiale=baseInvitesCommunes+21;
phrInvValeur=baseInvitesCommunes+22;
phrInvTexteAafficher=baseInvitesCommunes+23;
phrInvVariablesEtDecimales=baseInvitesCommunes+24;
phrInvPasDeCalcul=baseInvitesCommunes+25;
phrInvNombreDeLignes=baseInvitesCommunes+26;
phrInvNomDeLindice=baseInvitesCommunes+27;
phrInvPointDeLaDemiDroite=baseInvitesCommunes+28;
phrInvNomDesExtremites=baseInvitesCommunes+29;
phrInvNomDeLaVariableMuette=baseInvitesCommunes+30;
phrInvExpressionDeLaFonction=baseInvitesCommunes+31;
phrInvNomDuCalcul=baseInvitesCommunes+32;
phrInvExpressionDuCalcul=baseInvitesCommunes+33;
phrInvNomDuScalaire=baseInvitesCommunes+34;
phrInvCentreDeGravite=baseInvitesCommunes+35;
phrInvCentreDuCercleInscrit=baseInvitesCommunes+36;
phrInvCentreDuCercleCirconscrit=baseInvitesCommunes+37;
phrInvOrthoCentre=baseInvitesCommunes+38;
phrInvPeriodeMinimum=baseInvitesCommunes+39;
phrInvImpressionCouleur=baseInvitesCommunes+40;
phrInvUniteDeReference=baseInvitesCommunes+41;
phrInvNombreDeMillimetresUniteDeReference=baseInvitesCommunes+42;
phrInvNomDeLaDemiDroite=baseInvitesCommunes+43;
phrInvCommandesArepeter=baseInvitesCommunes+44;
phrInvNombreDeFois=baseInvitesCommunes+45;
phrInvChoixDuRepere=baseInvitesCommunes+46;
phrInvChoixUniteLongueur=baseInvitesCommunes+47;
phrInvChoixUniteAngle=baseInvitesCommunes+48;
phrInvVecteurUnitaire=baseInvitesCommunes+49;
phrInvNomDeLunite=baseInvitesCommunes+50;
phrInvExpressionvectorielle=baseInvitesCommunes+51;
phrInvNomDuVecteur=baseInvitesCommunes+52;
phrInvNomDeLAffichage=baseInvitesCommunes+53;
phrInvNombreDeDecimales=baseInvitesCommunes+54;
phrInvObjetsAReproduire=baseInvitesCommunes+55;
phrInvAntecedentsARemplacer=baseInvitesCommunes+56;
phrInvRespectivementPar=baseInvitesCommunes+57;
phrInvParLaTouche=baseInvitesCommunes+58;
phrInvObjetsAChangerDEtat=baseInvitesCommunes+59;
phrInvObjetsAAffecterAleatoirement=baseInvitesCommunes+60;
phrInvAnciensNoms =baseInvitesCommunes+61;
phrInvNouveauxNoms=baseInvitesCommunes+62;
phrInvListeDesObjetsACadrer=baseInvitesCommunes+63;
phrInvListeDesObjetsAPositionner=baseInvitesCommunes+64;
phrInvListeDesObjetsGarderTrace=baseInvitesCommunes+65;
phrInvListeDesObjetsAAffecter=baseInvitesCommunes+66;
phrInvAPlacerSur=baseInvitesCommunes+67;
phrInvNomDeLObjetLibre=baseInvitesCommunes+68;
phrInvNomDeLObjet=baseInvitesCommunes+69;
phrInvPasDePilotage=baseInvitesCommunes+70;
phrInvNomDeLaDroiteAvecRepere=baseInvitesCommunes+71;
phrInvChoixParametrePilotage=baseInvitesCommunes+72;
phrInvNomDeLaCommande=baseInvitesCommunes+73;
phrInvPasModifiable=baseInvitesCommunes+74;
phrInvDimensionReference=baseInvitesCommunes+75;
phrInvHauteur=baseInvitesCommunes+76;
phrInvNomDuParametre=baseInvitesCommunes+77;
phrQuestionAcreerQuandMeme=baseInvitesCommunes+78;
phrVoulezVousRedefinir=baseInvitesCommunes+79;
phrOUI=baseInvitesCommunes+80;
phrNON=baseInvitesCommunes+81;
phrLargeurFenetre=baseInvitesCommunes+82;
phrLongueurCercle=baseInvitesCommunes+83;
phrLongueurArc=baseInvitesCommunes+84;
phrLongueurSegment=baseInvitesCommunes+85;
phrUniteRepereDroite=baseInvitesCommunes+86;
phrPilotageBoucle=baseInvitesCommunes+87;
phrPilotageNonBoucle=baseInvitesCommunes+88;
MotAucuneSousEntenduTouche=baseInvitesCommunes+89;
phrAucunSousEntenduObjetApiloter=baseInvitesCommunes+90;

{autres phraseCommunes}
cm_fichier=baseAutresCommunes+1;
cm_ToutSelectionner=baseAutresCommunes+2;
cm_redo=baseAutresCommunes+3;
cm_ListeDesPhrases =baseAutresCommunes+4;
cm_exit = baseAutresCommunes+5;{à faire}
cm_fileSaveAs = baseAutresCommunes+6;
cm_fileSave = baseAutresCommunes+7;
cm_FileNew = baseAutresCommunes+8;{sans doute inutile}
cm_FileOpen = baseAutresCommunes+9;{idem}
cm_EditCut = baseAutresCommunes+10;
cm_EditCopy = baseAutresCommunes+11;
cm_EditPaste = baseAutresCommunes+12;
cm_EditDelete = baseAutresCommunes+13;
cm_EditClear = baseAutresCommunes+14;
cm_EditUndo = baseAutresCommunes+15;
cm_EditFind = baseAutresCommunes+16;
cm_EditReplace = baseAutresCommunes+17;
cm_EditFindNext = baseAutresCommunes+18;
phrEnregistrerUneImage = baseAutresCommunes+19;{avec &}
phrFiltreEnregistrerImage = baseAutresCommunes+20;
phrToucheCommandeDejaUtilisee=baseAutresCommunes+21;

BaseMenuEditeur=baseAutresCommunes+50;
{pour l'éditeur de texte}
cm_AideEditeur=BaseMenuEditeur;
cm_HelpTexteEditeur=BaseMenuEditeur+1;
cm_PrintTexteEditeur=BaseMenuEditeur+3;
PhrOuvreListePhrasesCreationPourTreeview=BaseMenuEditeur+4;
PhrOuvreListeAutresPhrasesPourTreeview=BaseMenuEditeur+5;
PhrOuvreListeElementsDePhrasePourTreeview=BaseMenuEditeur+6;
PhrOuvreListePhrasesParametresPourTreeview=BaseMenuEditeur+8;  {ajout ML}
PhrFigureGeoplanPourTreeview=BaseMenuEditeur+9;  {ajout ML}
PhrFigureGeospacePourTreeview=BaseMenuEditeur+10;  {ajout ML}
cm_ExecuterTexte =BaseMenuEditeur+11;{ 167;maintenant 251}
cm_ActualiserCommentaire =BaseMenuEditeur+12;{ 169;maintenant 252}
cm_Inserer=BaseMenuEditeur+15;
cm_guillemetsFrancais=BaseMenuEditeur+16;
PhrOuvreListePhrasesEditerImprimerPourTreeview=BaseMenuEditeur+17;  {ajout ML}

BaseMotEditWnds=BaseMenuEditeur+50;
MotEditWndsPasTrouve=BaseMotEditWnds;
MotEditWndsChercherRemplacer=BaseMotEditWnds+1;
MotEditWndsRemplacerCetteOccurrence=BaseMotEditWnds+2;
MotEditWndsSansNom=BaseMotEditWnds+3;
MotEditWndsEnregistrer=BaseMotEditWnds+4;
MotEditWndsAChangeEnregistrer=BaseMotEditWnds+5;
MotEditWndsTexteModifie=BaseMotEditWnds+6;
MotEditWndsRemplacerSelection=BaseMotEditWnds+7;
MotEditWndsInsertion=BaseMotEditWnds+8;
MotEditWndsTexteAInsererTropLong=BaseMotEditWnds+9;
MotEditWndsErreurdInsertion=BaseMotEditWnds+10;
MotEditWndsFichierTropLong=BaseMotEditWnds+11;
MotEditWndsChargementImpossible=BaseMotEditWnds+12;
MotEditWndsFaireSelection=BaseMotEditWnds+13;
MotEditWndsErreur=BaseMotEditWnds+14;
MotEditWndsProblemeMemoire=BaseMotEditWnds+15;
MotEditWndsFermerCommentaire=BaseMotEditWnds+16;
MotEditWndsCommentaireModifie=BaseMotEditWnds+17;

BasePhrasesSupplements=BaseMotEditWnds+50;
PhrSuppAide=BasePhrasesSupplements;{GPMenu}
PhrSuppFichiers=BasePhrasesSupplements+1;{BaseProc}
PhrSuppFichierEnLectureSeule=BasePhrasesSupplements+2;{BaseProc}
PhrSuppDessinNonCopiable=BasePhrasesSupplements+3;{FenEditExpr}
PhrSuppEditeurExpression=BasePhrasesSupplements+4;{FenEditExpr}
PhrSuppEditeurTexteMath=BasePhrasesSupplements+5;{FenEditExpr}
PhrSuppEditeurTexteFigure=BasePhrasesSupplements+6;{GPEdit}
PhrSuppEditeurCeTexteEstExecutable=BasePhrasesSupplements+7;{GPEdit}
PhrSuppEditeurTexteIncorrect=BasePhrasesSupplements+8;{GPEdit}
PhrSuppEditeurFichierIncorrect=BasePhrasesSupplements+9;{GPEdit}
PhrSuppEditeurEnregistrerTexteIncorrect=BasePhrasesSupplements+10;{GPEdit}
PhrSuppEditeurEnregistrerTexteModifie=BasePhrasesSupplements+11;{GPEdit}
MotSuppCouleurRVB=BasePhrasesSupplements+12;{GPExetex}
PhrSuppObjetsDeLaFigure=BasePhrasesSupplements+13;{GPFenRap}
PhrSuppAucunObjet=BasePhrasesSupplements+14;{GPRapour}
PhrSuppUneCouleurStandard=BasePhrasesSupplements+15;{GPSouris}
PhrSuppTableauDeValeurs=BasePhrasesSupplements+16;{GPTabVal}
PhrSuppCopierLeTableau=BasePhrasesSupplements+17;{GPTabVal}
PhrSuppOption=BasePhrasesSupplements+18;{GPTabVal}
PhrSuppVirguleDecimale=BasePhrasesSupplements+19;{GPTabVal}
PhrSuppMenusAutorises=BasePhrasesSupplements+20;{GPTriMen}
PhrSuppMenusInterdits=BasePhrasesSupplements+21;{GPTriMen}
PhrSuppFiltrerLesMenus=BasePhrasesSupplements+22;{GPTriMen}
PhrSuppInviteNomFonction=BasePhrasesSupplements+23;{GPValFon}
PhrSuppAntecedentImage=BasePhrasesSupplements+24;{GPValFon}
PhrSuppAjouter=BasePhrasesSupplements+25;{GPValFon}
PhrSuppAntecedents=BasePhrasesSupplements+26;{GPValFon}
PhrSuppImages=BasePhrasesSupplements+27;{GPValFon}
PhrSuppAvecInterpolation=BasePhrasesSupplements+28;{GPValFon}
{Pour FenEditTM et FenEditExpr}
cm_EditeurTexteMathAppliquer=BasePhrasesSupplements+29;
cm_EditeurTexteMathCopierLeDessin=BasePhrasesSupplements+30;
MotLabelExpressionEnLigne=BasePhrasesSupplements+31;
MotLabelExpressionDessinee=BasePhrasesSupplements+32;
MotLabelTexteEnLigne=BasePhrasesSupplements+33;
MotLabelTexteDessine=BasePhrasesSupplements+34;
PhraseExpressionIncorrecte=BasePhrasesSupplements+35;
{phrSupp suite}
PhrSuppEditionCommentaire=BasePhrasesSupplements+36;{GPEditCom}
{Pour InfoEtBoutons:}
PhrSuppAlerteEnHaut=BasePhrasesSupplements+37;{MsgBx}
PhrSuppAlerteEnBas=BasePhrasesSupplements+38;{MsgBx}
PhrSuppAlerteAGauche=BasePhrasesSupplements+39;{MsgBx}
PhrSuppAlerteADroite=BasePhrasesSupplements+40;{MsgBx}

{Pour les boutons Ok, Annuler, Aide}
BaseMotBouton=BasePhrasesSupplements+100;

MotBoutonOk=BaseMotBouton;
MotBoutonAide=BaseMotBouton+1;
MotBoutonAnnuler=BaseMotBouton+2;
MotBoutonCopier=BaseMotBouton+3;
{MotComboBoxOuvert=BaseMotBouton+4;
MotComboBoxFerme=BaseMotBouton+5; }

{fichier GOFENETR}
BaseMessGOFenetr=BaseMotBouton+10;
MessGoFenetrNomFigure=BaseMessGoFenetr;
MessGoFenetrFigureChangee=BaseMessGoFenetr+1;
MessGoFenetrSauvegarde=BaseMessGoFenetr+2;
MessGoFenetrFermerEditeurTexte=BaseMessGoFenetr+3;
MessGoFenetrAvantdeFermer=BaseMessGoFenetr+4;
MessGoFenetrChoisirSelectionTrace=BaseMessGoFenetr+5;
MessGoFenetrTrace=BaseMessGoFenetr+6;
MessGoFenetrTraceALaDemande=BaseMessGoFenetr+7;
MessGoFenetrPasDeLibreActif=BaseMessGoFenetr+8;
MessGoFenetrModifParamPilotage=BaseMessGoFenetr+9;
MessGoFenetrImpressionInutile=BaseMessGoFenetr+10;
MessGoFenetrFenetreAImprimerVide=BaseMessGoFenetr+11;
MessGoFenetrImpression=BaseMessGoFenetr+12;
MessGoFenetrAffichagesTropSerres=BaseMessGoFenetr+13;
MessGOFenetrZoneAffichagesTropPetite=BaseMessGoFenetr+14;
MessGOFenetrObjetsHorsZone=BaseMessGoFenetr+15;
MessGOFenetrNomFichierIncorrect=BaseMessGoFenetr+16;
MessGOFenetrNomDunFichierDejaOuvert=BaseMessGoFenetr+17;
MessGOFenetrFichierExisteDeja=BaseMessGoFenetr+18;
MessGOFenetrFichierExisteEtProtege=BaseMessGoFenetr+19;
MessGOFenetrVerifiezLeLecteur=BaseMessGoFenetr+20;
MessGOFenetrLecteurNonPret=BaseMessGoFenetr+21;
MessGOFenetrPasAssezDePlace=BaseMessGoFenetr+22;

MessGOFenetrEditionImpossible=BaseMessGoFenetr+24;

BaseMotGoFenetr=BaseMessGOFenetr+25;
MotGoFenetrOptionsMenu=BaseMotGoFenetr;

MotGOFenetrErreurEnregistrement=BaseMotGoFenetr+2;
MotGOFenetrEnregistrement=BaseMotGoFenetr+3;
MotGOFenetrEnregistrementDe=BaseMotGoFenetr+4;

{Fichier GoDlgs}
BaseMotGoDlgs=BaseMotGoFenetr+5;
MotGoDlgsLecteurNonPret=BaseMotGoDlgs;
MotGoDlgsErreur=BaseMotGoDlgs+1;
MotGoDlgsAucunLecteurPret=BaseMotGoDlgs+2;

{Fichier GoStyle}
BaseMotGoStyle=BaseMotGoDlgs+5;
MotGoStyleTitre=BaseMotGoStyle;
MotGoStyleFermer=BaseMotGoStyle+1;
MotGoStylePoint=BaseMotGoStyle+2;
MotGoStyleLigne=BaseMotGoStyle+3;
MotGoStyleMaillage=BaseMotGoStyle+4;
MotGoStyleRepere=BaseMotGoStyle+5;
MotGoStyleMotif=BaseMotGoStyle+6;
MotGoStyleSelection=BaseMotGoStyle+7;
MotGoStyleNon=BaseMotGoStyle+8;
MotGoStyleDessine=BaseMotGoStyle+9;
MotGoStyleCouleurCourante=BaseMotGoStyle+10;

{fichier GoSaisie}
BaseMessGoSaisie=BaseMotGoStyle+11;
MotGoSaisieExpression=BaseMessGoSaisie;
MessGoSaisieSaisieIncomplete=BaseMessGoSaisie+1;
MessGoSaisieAttention=BaseMessGoSaisie+2;

{fichier GoInfobj}
BaseMotGoInfObj=BaseMessGoSaisie+5;
MotGoInfObjHistorique=BaseMotGoInfObj;
MotGoInfobjHistoInterdit=BaseMotGoInfObj+1;
MotGoInfobjAccesInterdit=BaseMotGoInfObj+2;
MotGoInfobjBloque=BaseMotGoInfObj+3;
MotGoInfobjProtege=BaseMotGoInfObj+4;
MotGoInfobjBloqueEtProtege=BaseMotGoInfObj+5;
MotGoInfobjProtegeRappelLimite=BaseMotGoInfObj+6;
MotGoInfobjProtegeSaufRedefinition=BaseMotGoInfObj+7;
MotGoInfobjTitreFenInfo=BaseMotGoInfObj+8;

{fichier GORappel}
BaseMotGoRappel=BaseMotGoInfobj+10;
MotGoRappelPasDObjetConcerne=BaseMotGoRappel;
MotGoRappelObjetsPredefinis=BaseMotGoRappel+1;
MotGoRappelObjetsConstruits=BaseMotGoRappel+2;
MotGoRappelAffichages=BaseMotGoRappel+3;
MotGoRappelCommandes=BaseMotGoRappel+4;
MotGoRappelRappelsUtiles=BaseMotGoRappel+5;

{pour Geoplace}
BaseGeoplace=BaseMotGoRappel+50;
itemNouvelleFigureDuPlan=BaseGeoplace+1;
itemNouvelleFigureDeLespace=BaseGeoplace+2;
itemOuvrir=BaseGeoplace+3;
itemQuitterGeoplace=BaseGeoplace+4;
itemOptionsGeoplace=BaseGeoplace+5;
itemLangueGeoplace=BaseGeoplace+6;
itemFrancaisGeoplace=BaseGeoplace+7;
itemAnglaisGeoplace=BaseGeoplace+8;
itemAllemandGeoplace=BaseGeoplace+9;
itemAideGP32PourGeoplace=BaseGeoplace+10;
itemAideGE32PourGeoplace=BaseGeoplace+11;
itemAproposGeoplace=BaseGeoplace+12;
itemFenetreGeoplace=BaseGeoplace+13;
itemCascadeGeoplace=BaseGeoplace+14;
itemMosaiqueHGeoplace=BaseGeoplace+15;
itemMosaiqueVGeoplace=BaseGeoplace+16;
itemBarreDoutilsGeoplace=BaseGeoplace+17;
itemFermerFigureActiveGeoplace=BaseGeoplace+18;
survolBoutonChargerGeoplace=BaseGeoplace+19;
survolBoutonSauverGeoplace=BaseGeoplace+20;
survolBoutonRappelsGeoplace=BaseGeoplace+21;
survolBoutonStyleGeoplace=BaseGeoplace+22;
survolBoutonInferieurGeoplace=BaseGeoplace+23;
survolBoutonSuperieurGeoplace=BaseGeoplace+24;
survolBoutonLoupeGeoplace=BaseGeoplace+25;
survolBoutonRepereOxyGeoplace=BaseGeoplace+26;
survolBoutonLimiteImageGeoplace=BaseGeoplace+27;
survolBoutonBisGeoplace=BaseGeoplace+28;
survolBoutonModifierDupliquerGeoplace=BaseGeoplace+29;
survolBoutonTraceGeoplace=BaseGeoplace+30;
survolBoutonTraceAlaDemandeGeoplace=BaseGeoplace+31;
survolBoutonFilDeFerGeoplace=BaseGeoplace+32;
survolBoutonPointillesGeoplace=BaseGeoplace+33;
survolBoutonVuePrecedenteGeoplace=BaseGeoplace+34;
survolBoutonVueSuivanteGeoplace=BaseGeoplace+35;
survolBoutonProjectionObliqueGeoplace=BaseGeoplace+36;
survolBoutonPlanDeFaceMaintenuGeoplace=BaseGeoplace+37;
survolBoutonPlanIsoleGeoplace=BaseGeoplace+38;
figureGeoplanOuGeospace=BaseGeoplace+39;
texteErroneAcorriger=BaseGeoplace+40;
itemFermer=BaseGeoplace+41;{utilisé dans GPEdit et GEedit}
itemAutreTexte=BaseGeoplace+42;{utilisé dans GPEdit et GEedit}
phrTexteAuxiliaireModifie=BaseGeoplace+43;
phrTitAidePourPrototype=BaseGeoplace+44;
phrBtnAideGenerale=BaseGeoplace+45;
phrConfiguereImprimante=BaseGeoplace+46;
itemAideGeoplace=BaseGeoplace+47;
itemEspagnolGeoplace=BaseGeoplace+48;
fermerDialogueAvantChangementDeLangue=BaseGeoplace+49;
itemAssocierGeoplace=BaseGeoplace+50;
phrVoulezVousAssocier=BaseGeoplace+51;
phrTitAssocierFichiers=BaseGeoplace+52;
phrPreferences=BaseGeoplace+53;
phrFichierDInitialisations=BaseGeoplace+54;
phrOptionsDesMenus=BaseGeoplace+55;
phrAutresChoix=BaseGeoplace+56;
phrDossierTravailInitial=BaseGeoplace+57;
motBoutonParcourir=BaseGeoplace+58;
phrVoirAideNouvelleFigure=BaseGeoplace+59;
phrOuvrirUneFigureDuPlan=BaseGeoplace+60;
phrOuvrirUneFigureDeLespace=BaseGeoplace+61;
phrFigureGeoplanPourOuvrir=BaseGeoplace+62;
phrFigureGeospacePourOuvrir=BaseGeoplace+63;
phrFiguresSurFondNoir=BaseGeoplace+64;
phrPrefInterdireCreationDesHS=BaseGeoplace+65;
phrPrefOuvrirFiguresSurFondNoir=BaseGeoplace+66;
phrPrefOuvrirUneSeuleFigureAlaFois=BaseGeoplace+67;
phrPrefOuvrirSansBarreDoutils=BaseGeoplace+68;
phrPrefSansMessageSauvegarde=BaseGeoplace+69;
phrOptionsDesMenusAretirer=BaseGeoplace+70;
phrInfoMonoFenetre=BaseGeoplace+71;
phrFichierNonValide=BaseGeoplace+72;
phrCopieNonEffectuee=BaseGeoplace+73;
phrHauteurDessinTropGrande=BaseGeoplace+74;
phrPrefSansFichierRecent=BaseGeoplace+75;
survolBoutonAvanceHistorique=BaseGeoplace+76;
survolBoutonReculeHistorique=BaseGeoplace+77;
survolBoutonAideHistorique=BaseGeoplace+78;
survolBoutonArretHistorique=BaseGeoplace+79;
phrPrefInterdireMultiLancement=BaseGeoplace+80;
itemItalienGeoplace=BaseGeoplace+81;
{Pour GP0}
PhrGP0DessinPassif=BasePhrPourGP0;{Pour GP0}

{*******************************************************}
{********************************************************}
{********* Constantes non associées à des phrases ******}
{********************************************************}
{********************************************************}

 {Constantes utilisées dans des messages utilisateur}
  wm_Saisie=1001;
	id_SaisieOk=1002;
	id_SaisieAnnuler=1003;
	wm_SaisieRappel=1004;
	wm_toucheAppuyee=1005;
  wm_AgitSurMenuPrincipal=1006;
  id_SaisieOkSansFermer=1007;
  wm_texteFauxAcorriger=1008;
  wm_lancerImpression=1009;
  wm_GeoplaceAGeoplaceDejaOuvert=1010;
  wm_lancerFichierParametreBis=1011;
  BasePourKeyUp=1024;{pour le controleActiveX}
  {pour la fenetre de la DLL}
  id_executionDifferee=1;
  id_controlePeintureControle=2;
  id_fermeBoiteRappelPour=3;
  id_fermeBoiteDeStyle=4;
  id_importationAintegrer=5;
  {constantes à partir de 1050 définies dans baseType
  et en usage commun dans GP32 etGE32}

 {constantes de windows }
	wm_First    = $0000;  { $0000-$7FFF window messages }

  Timer_Id  = 271;
Timer_wmSize = Timer_Id+1;{utilisé par gpfenFig pour rafraichissements}

  {constantes de genre pour GP et GE}
	ge_point=1;
	ge_segment=2;
	ge_droite=3;
	ge_demiDroite=4;
	ge_cercle=5;
	ge_arc=6;
	ge_repere=7;
	ge_scalaire=8;
	ge_fonction=9;
	ge_UniteDeLongueur=10;
	ge_rectangle=11;
	ge_polygone=12;
	ge_ligneBrisee=13;
	ge_vecteur=14;
	ge_transformation=15;
	ge_courbe=16;
	ge_affichage=17;
	ge_condition=18;
	ge_cadre=19;
	ge_commande=20;
	ge_demiPlan=21;
	ge_suite=22;
  ge_fonctionA2variables=23;
  ge_fonctionA3variables=24;
	ge_polyedreConvexe=25;
	ge_polygoneConvexe=26;
	ge_sphere=27;
	ge_plan=28;
	ge_cylindre=29;
	ge_cone=30;
	ge_patronPolyedre=31;
	ge_troncDeCone=32;
	ge_calottespherique=33;
  ge_maillage=34;
  ge_complexe=35;
  ge_fonctionDeCdansC=36;

  GenreInutile=255;

 {utile pour rechercheObjet de GPObjCli et GEobjCli}
TypSel_FenSaisie=1;
TypSel_FenStyle=2;
 {pour les types de copie ajustée}
 typCopie_BitmapCouleurAjustee=1;
 typCopie_VectoriseeCouleur=2;
 typCopie_VectoriseeNoirEtBlanc=3;
 typCopie_BitmapCouleurNonAjustee=4;

{constantes pour les dialogues de saisie}
Dlg_AvecRien=45;
Dlg_AvecRepere=46;
Dlg_AvecUniteLongueur=47;
Dlg_AvecUniteAngle=48;
Dlg_AvecVariable=49;
Dlg_AvecOuvertFerme=50;
Dlg_AvecTypeCopie=51;
Dlg_AvecLargeurImage=52;

	{Constantes de sélection (Yves)}
	 Sel_Tout=0;
	 Sel_Point=1;{tous les points (y compris o)}
	 Sel_Cercle=3;{tous les cercles}
	 Sel_Arc=4;{tous les arcs}
	 Sel_Repere=5;
	 Sel_RepereON=6;
	 Sel_Cadre=7;{objets pouvant limiter des dessins}
	 Sel_PointPlanNomme=8;{points et plans nommés}
	 Sel_PilotepourLieu=9;{tous les points mobiles sur segment, cercle, arc
		et les variables réelles/choix du point ou de la variable pilote}
	 Sel_PointSegment=10;{tous les points ou segments/milieu ou diamètre}
	 Sel_PointDemidroite=11;{/choix de la demidr sur laquelle est un point mobile}
	 Sel_PointDroite=12;{/idem pour point sur droite ou intersection de droite}
	 {Sel_PointSegmentDemidroiteDroite=13;{/choix de direction de parallélisme}
	 Sel_Transformation=14;{/pour ensemble image}
	 Sel_Scalaire=15;
   Sel_DessineNP=16;
	 Sel_Dessinable=17;{non utilisé dans GPinterF}
	 Sel_Tracable=18;{liste avec séparateur}
	 sel_Retirable=19;
	 Sel_Renommable=20;{liste avec séparateur}
	 Sel_PointOuDroiteAvecRepere=21;
	 Sel_suite=22;{objet unique}
	 Sel_pointOuPlanAvecRepere=23;
	 sel_polyedre=24;
	 sel_sphere=25;{objet unique}
	 sel_solide=26;
	 sel_convexe=27;
	 sel_polygonePourLibre=28;
	 sel_pourPolyedreEnveloppe=29;
	 sel_pourPolygoneEnveloppe=30;
		 {constantes de sélection en vue d'une modification (Style)
	 ou d'une redefinition donc ne concerne que les objets non-préservés (NP)}
	 Sel_DessinableNP=51;{tous les objets dessinables NP plus oxy}{liste avec séparateur}
	 Sel_LignecontinueNP=52;{tout(NP)sauf points(et repères et maillage?)}
	 Sel_LignenoncontinueNP=53;{droites,demidr,seg,courbe,maillage}
	 Sel_PointNP=54;
	 Sel_DroitenommeeNP=55;{redefinition de droites}
	 Sel_CercleNP=56;{tous les cercles}
	 Sel_ArcNP=57;{tous les arcs}
	 Sel_RepereNP=58;{y compris oxy/style gradué ou quadrillé}
	 Sel_ReperecreeNP=59;{/style non gradué}
	 Sel_CadreNP=60;{/redéfinition de cadre}
	 Sel_CourbeNP=61;{graphes et lieu/ pour redéfinir}
	 Sel_PolygoneNP=62;
   Sel_RectangleNP=63;
   Sel_RectangleCadreNP=64;{/pour style "ombré"}
	 Sel_RemplissableNP=65;{cercle,arc,cadre(?),polygone}
	 Sel_TransformationNP=66;
	 Sel_ScalaireNP=67;
	 Sel_FonctionNP=68;
	 sel_polyedreNP=69;
	 sel_sphereNP=70;
   Sel_PlanNP=71;
	 Sel_AffichageNP=72;
	 {Constantes de sélection des objets pilotables}
	 Sel_PointsPilotables=73;
	 Sel_VariablesPilotables=74;
	 Sel_Pilotable=75;
	 Sel_PointScalaire=76;
	 Sel_Proteges=77;
	 Sel_NonProteges=78;
	 Sel_Bloques=79;
	 Sel_NonBloques=80;
	 Sel_AccesAutorise=81;
	 Sel_AccesInterdit=82;
	 Sel_Fonction=83;
	 Sel_DemiCercleNP=84;
	 Sel_GrapheNP=85;
	 Sel_LieuNP=86;
	 Sel_UniteNP=87;
	 Sel_VecteurNP=88;
	 Sel_Vecteur=89;
	 Sel_Unite=90;
	 Sel_NonDessineNP=91;
	 Sel_ListeObjets=92;
	 Sel_caractere=93;
	 Sel_DroiteAvecRepere=94;
	 Sel_RepereOuDroiteAvecRepereNP=95;{utile pour les styles}
	 Sel_Cadres=96;
	 Sel_Rien=97;
	 Sel_expression=98;
	 Sel_Modifiables=99;
	 Sel_Commande=100;
	 Sel_boucles=101;
	 Sel_nonBoucles=102;
	 Sel_Affectables=103;
	 Sel_Affectablesalea=104;
	 Sel_Memorisables=105;
	 Sel_Cadrable=106;
   Sel_fonctionA2variables=107;
   Sel_fonctionA3variables=108;
   Sel_cone=109;
   Sel_troncDeCone=110;
   Sel_cylindre=111;
   Sel_MaillageNP=112;
   Sel_fonctionDeCdansC=113;
   ensSelListeAvecSeparateur=[Sel_DessinableNP,Sel_Affectablesalea,Sel_Memorisables,
   Sel_Tracable,Sel_Pilotable];
   {les codes de sélection de cet ensemble doivent provoquer les actions suivantes :
   - si un objet est sélectionné alors que la ligne
   n'est pas vide, un séparateur doit être ajouté s'il n'y est pas déjà
   - le nom doit être mis avec si nécessaire parenthèses ou crochets}
   ensSelListeObjetSimple=[Sel_Cercle,Sel_Arc,Sel_Repere,Sel_Cadre,Sel_PilotepourLieu,
   	Sel_Transformation,Sel_Scalaire,Sel_VariablesPilotables,Sel_PointsPilotables];
   {Les codes de sélection de cet ensemble doivent provoquer les actions suivantes :
   - Le nom de l'objet sélectionné remplace la réponse précédente
   - Passage automatique à la réponse suivante}
   ensSelPointsLigne=[Sel_PointSegment,Sel_PointDemidroite,Sel_PointDroite];
   {les codes de sélection de cet ensemble doivent provoquer les actions suivantes :
   - Si l'objet sélectionné est une ligne, il remplace la réponse et on passe à la ligne
   - Si l'objet sélectionné est un point et que la réponse n'était pas vide :
     - si la réponse contenait un point, on ajoute l'autre et on passe à la ligne
     - si la réponse contenait une ligne, on la remplace par le nom du point}
   {---------------------------------------------------------------------}
implementation
Begin end.
