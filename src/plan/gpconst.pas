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
{version delphi du 23-10-2002 MLH}
unit GPconst;
interface
uses GCconst;
const
Basephrases=phrasesInterfaceCommunMax+1;
{phrases d'invites spécifiques à GP32}
phrInvCercleAntecedent=Basephrases+1;
phrInvCercleImage=Basephrases+2;
phrInvNomTangente=Basephrases+3;
phrInvAngleAvecOx=Basephrases+4;
phrInvDiagonaleDuCadre=Basephrases+5;
phrInvNomDuCadreNouveau=Basephrases+6;
phrInvRayonVecteur=basePhrases+7;
phrInvHorizontal=Basephrases+8;
phrInvVertical=Basephrases+9;
phrInvNomDuCadre=Basephrases+10;
phrInvNomDuDemiPlan=BasePhrases+12;
phrInvInequation=BasePhrases+13;
phrInvDiagonaleDuRectangle=Basephrases+14;
phrInvNomDuRectangle=Basephrases+15;
phrInvAbscisseGauche=Basephrases+16;
phrInvOrdonneeBas=Basephrases+17;
phrInvLargeur=Basephrases+18;

phrInvNomDeLaMediatrice=Basephrases+85;
phrInvCoefficientDirecteur=Basephrases+88;
phrInvNomDuGraphe=Basephrases+89;
phrInvNomDuParametreAngulaire=basePhrases+93;
phrInvNomDuCoefficientDirecteur=Basephrases+124;
phrInvBornesGrapheSuite=Basephrases+181;
phrInvNomDeLaSimilitude=Basephrases+184;
phrInvImageLimiteeAuCadre=Basephrases+185;
phrInvChoixOuvertFerme=BasePhrases+194;
phrInvProjectionSurLaDroite=BasePhrases+195;
phrInvParallelementALaDroite=BasePhrases+196;
phrInvDecoupageAsterisque=BasePhrases+203;

{ces phrases sont utilisées par GPexport}
basePhrasesDLL=BasePhrases+321;
phrUniteUoxy=BasePhrasesDLL+8;{225;}
phrAucun=BasePhrasesDLL+13;{135;}

NumPhraseMin=2000;

NumPhraseCreationMin=numphraseMin;

phrPrioritaire=numPhraseCreationMin;
phrRapAffichageTexte=phrPrioritaire;
phrAlias=phrPrioritaire+1;
phrGrosAlias=phrPrioritaire+2;
phrObjetDessinable=phrPrioritaire+3;
phrObjetLibre1param=phrPrioritaire+4;
phrObjetLibre2param=phrPrioritaire+5;
phrExistenceAvecCode2=phrPrioritaire+6;
phrTestExistenceAvecCode2=phrPrioritaire+7;
phrRapPoint=phrPrioritaire+8;
phrRapPointMobileSurArc=phrRapPoint;
phrRapPointMobileSurSegment=phrRapPoint+1;
phrRapPointMobileSurDroite=phrRapPoint+2;
phrRapPointMobileSurCercle=phrRapPoint+3;
phrRapPointMobileDansCadre=phrRapPoint+4;
phrRapPointACoordEntieres=phrRapPoint+5;
phrRapPointMobileSurDemiDroite=phrRapPoint+6;
phrRapPointLibre=phrRapPoint+7;
phrRapPointRepereSurCercleUL=phrRapPoint+8;
phrRapPointRepereSurCercle=phrRapPoint+9;
phrRapPointRepereDroiteUL=phrRapPoint+10;
phrRapPointRepereDroite=phrRapPoint+11;
phrRapPointReperePlanUL=phrRapPoint+12;
phrRapPointReperePlan=phrRapPoint+13;
phrRapMilieu=phrRapPoint+14;
phrRapBarycentreUL=phrRapPoint+15;
phrRapBarycentre=phrRapPoint+16;
phrRapPointSurDemiDroite=phrRapPoint+17;
phrRapPointInterDroites=phrRapPoint+18;
phrRapPointInterDroiteCercleAutre=phrRapPoint+19;
phrRapPointInterDeuxCerclesAutre=phrRapPoint+20;
phrRapUnPointInterDroiteCercle=phrRapPoint+21;
phrRapUnPointInterDeuxCercles=phrRapPoint+22;
phrRapCentreDeGravite=phrRapPoint+23;
phrRapCentreDuCercleCirconscrit=phrRapPoint+24;
phrRapCentreDuCercleInscrit=phrRapPoint+25;
phrRapOrthocentre=phrRapPoint+26;
phrRapCentreCercle=phrRapPoint+27;
{laisser le trou libre, il est occupé plus loin}
phrRapPointImageParTranslationUL=phrRapPoint+29;
phrRapPointImageParTranslation=phrRapPoint+30;
phrRapPointImageParSymetrieCentrale=phrRapPoint+31;
phrRapPointImageParSymetrieAxiale=phrRapPoint+32;
phrRapPointImageParProjectionOrthogonale=phrRapPoint+33;
phrRapPointImageParHomothetieDeRapportDonneUL=phrRapPoint+34;
phrRapPointImageParHomothetieDeRapportDonne=phrRapPoint+35;
phrRapPointImageParHomothetieDonneePar2Points=phrRapPoint+36;
phrRapPointImageParRotationAngleMesureUL=phrRapPoint+37;
phrRapPointImageParRotationAngleMesure=phrRapPoint+38;
phrRapPointImageParRotationAngleTroisPoints=phrRapPoint+39;
phrRapParSimilitudeCentreAngleRapportUL=phrRapPoint+40;
phrRapParSimilitudeCentreAngleRapport=phrRapPoint+41;
phrRapParSimilitudeCentrePointImage=phrRapPoint+42;
phrRapPointaAbscisseEntiere=phrRapPoint+43;
phrRapParTranslationPointImage=phrRapPoint+44;
phrRapParProjectionSurDroiteParallelementADroite=phrRapPoint+45;

phrRapLigne=phrRapPoint+46;
phrRapDroiteImage=phrRapLigne;
phrRapCercleImage=phrRapPoint+28;
phrRapPointImageParTransformationPredefinie=phrRapLigne+1;
phrRapBissectrice=phrRapLigne+2;
phrRapDemiDroite=phrRapLigne+3;
phrRapSegment=phrRapLigne+4;
phrRapDroite=phrRapLigne+5;
phrRapDroiteParallele=phrRapLigne+6;
phrRapDroitePerpendiculaire=phrRapLigne+7;
phrRapDroiteCoeffDirecteurUL=phrRapLigne+8;
phrRapDroiteCoeffDirecteur=phrRapLigne+9;
phrRapDroiteEquationUL=phrRapLigne+10;
phrRapDroiteEquation=phrRapLigne+11;
phrRapMediatrice=phrRapLigne+12;
phrRapPolygoneRegulierUL=phrRapLigne+13;
phrRapPolygoneRegulier=phrRapLigne+14;
phrRapPolygoneDefiniParSommets=phrRapLigne+15;
phrRapRectangleDonneParDiagonale=phrRapLigne+16;
phrRapRectangleDonneParCoordonneesUL=phrRapLigne+17;
phrRapRectangleDonneParCoordonnees=phrRapLigne+18;
phrRapLieuUL=phrRapLigne+19;
phrRapLieu=phrRapLigne+20;
PhrRapCourbeParametreeUL=phrRapLigne+21;
PhrRapCourbeParametree=phrRapLigne+22;
phrRapArcDemiCercle=phrRapLigne+23;
phrRapArcDefiniParCentre=phrRapLigne+24;
phrRapArcDefiniParCercle=phrRapLigne+25;
phrRapCercleCentrePoint=phrRapLigne+26;
phrRapCercleCentreRayon=phrRapLigne+27;
phrRapCercleCirconscrit=phrRapLigne+28;
phrRapCercleInscrit=phrRapLigne+29;
phrRapCercleCentreTangente=phrRapLigne+30;
phrRapCercleDiametre=phrRapLigne+31;
phrRapPolaireUL=phrRapLigne+32;
phrRapPolaire=phrRapLigne+33;
phrRapGrapheSuiteUL=phrRapLigne+34;
phrRapGrapheSuite=phrRapLigne+35;
phrRapGrapheExpressionUL=phrRapLigne+36;
phrRapGrapheExpression=phrRapLigne+37;
phrRapDroiteAvecRepereUL=phrRapLigne+38;
phrRapDroiteAvecRepere=phrRapLigne+39;
phrRapCourbeGrapheUL=phrRapLigne+40;
phrRapCourbeGraphe=phrRapLigne+41;
phrRapCourbeGrapheULSansDecoupage=phrRapLigne+42;
phrRapCourbeGrapheSansDecoupage=phrRapLigne+43;
phrRapDemiDroiteNommee=phrRapLigne+44;
phrRapSegmentNomme=phrRapLigne+45;
phrRapDroiteNommeeDeuxPoints=phrRapLigne+46;

phrRapTransformation=phrRapLigne+47;
phrRapTranslationUL=phrRapTransformation;
phrRapTranslation=phrRapTransformation+1;
phrRapComposee=phrRapTransformation+2;
phrRapSymetrieCentrale=phrRapTransformation+3;
phrRapSymetrieAxiale=phrRapTransformation+4;
phrRapHomothetieDefinieParRapportUL=phrRapTransformation+5;
phrRapHomothetieDefinieParRapport=phrRapTransformation+6;
phrRapHomothetieDefinieParImage=phrRapTransformation+7;
phrRapRotAngleNumUL=phrRapTransformation+8;
phrRapRotAngleNum=phrRapTransformation+9;
 phrRapRotAngle3Points=phrRapTransformation+10;
phrRapSimilitudeCentreAngleRapportUL=phrRapTransformation+11;
phrRapSimilitudeCentreAngleRapport=phrRapTransformation+12;
phrRapSimilitudeCentrePointImage=phrRapTransformation+13;
phrRapTranslationPointImage=phrRapTransformation+14;

phrRapComplexe=phrRapTransformation+15;
phrRapExpressionComplexe=phrRapComplexe;
phrRapPointRepereParAffixe=phrRapComplexe+1;
phrRapVecteurDaffixeDonnee=phrRapComplexe+2;
phrRapAffixeDunPoint=phrRapComplexe+3;
phrRapAffixeDunVecteur=phrRapComplexe+4;
phrRapFonctionDeCdansC=phrRapComplexe+5;

phrRapCommande=phrRapExpressionComplexe+6;
phrRapComCreationIterative=phrRapCommande;
phrRapComDessin=phrRapCommande+1;
phrRapComDessinParEtapes=phrRapCommande+2;
phrRapComAleatoire=phrRapCommande+3;
phrRapComPosition=phrRapCommande+4;
phrRapComTrace=phrRapCommande+5;
phrRapComAffectation=phrRapCommande+6;
phrRapComZoomSurPointUL=phrRapCommande+7;
phrRapComZoomSurPoint=phrRapCommande+8;
phrRapComTraceALaDemande=phrRapCommande+9;
phrRapComSelection=phrRapCommande+10;
PhrRapComRepetitionUL=phrRapCommande+11;
PhrRapComRepetition=phrRapCommande+12;
phrRapComNettoyageTraces=phrRapCommande+13;
phrRapComTableauDeValeurs=phrRapCommande+14;

phrRapAutresCreations=phrRapCommande+15;
phrRapCadre=phrRapAutresCreations;
phrRapRepereUL=phrRapAutresCreations+1;
phrRapRepere=phrRapAutresCreations+2;
phrRapCalCoefficientDirecteur=phrRapAutresCreations+3;
phrRapCalLongueurSegment=phrRapAutresCreations+4;
phrRapCalRayonCercle=phrRapAutresCreations+5;
phrRapCalDistancePointDroite=phrRapAutresCreations+6;
phrrapCalAngleVecteursUL=phrRapAutresCreations+7;
phrRapCalAngleVecteurs=phrRapAutresCreations+8;
phrRapCalAngleGeometrique=phrRapAutresCreations+9;
phrRapCalProduitScalaire=phrRapAutresCreations+10;
phrRapCalAireTriangle=phrRapAutresCreations+11;
phrRapCalAbscissePointSurDroite=phrRapAutresCreations+12;
phrRapCalAbscissePointOuVecteurUL=phrRapAutresCreations+13;
phrRapCalAbscissePointouVecteur=phrRapAutresCreations+14;
phrRapCalOrdonneePointOuVecteurUL=phrRapAutresCreations+15;
phrRapCalOrdonneePointouVecteur=phrRapAutresCreations+16;
phrRapDemiPlanDroitePoint=phrRapAutresCreations+17;
phrRapDemiPlanInequationUL=phrRapAutresCreations+18;
phrRapDemiPlanInequation=phrRapAutresCreations+19;
phrRapFonction3varUL=phrRapAutresCreations+20;
phrRapFonction3var=phrRapAutresCreations+21;
phrRapFonction2varUL=phrRapAutresCreations+22;
phrRapFonction2var=phrRapAutresCreations+23;
phrRapFonctionUL=phrRapAutresCreations+24;
phrRapFonction=phrRapAutresCreations+25;
phrRapVariableEntiereUL=phrRapAutresCreations+26;
phrRapVariableEntiere=phrRapAutresCreations+27;
phrRapVariableReelleUL=phrRapAutresCreations+28;
phrRapVariableReelle=phrRapAutresCreations+29;
phrRapSuiteRecurrenteDordre2UL=phrRapAutresCreations+30;
phrRapSuiteRecurrenteDordre2=phrRapAutresCreations+31;
phrRapSuiteRecurrenteDordre1UL=phrRapAutresCreations+32;
phrRapSuiteRecurrenteDordre1=phrRapAutresCreations+33;
phrRapSuiteNonRecurrenteUL=phrRapAutresCreations+34;
phrRapSuiteNonRecurrente=phrRapAutresCreations+35;
phrRapUniteDeLongueurUL=phrRapAutresCreations+36;
phrRapUniteDeLongueur=phrRapAutresCreations+37;
phrRapVecteurRepereUL=phrRapAutresCreations+38;
phrRapVecteurRepere=phrRapAutresCreations+39;
phrRapAffichageScalaireDejaDefini=phrRapAutresCreations+40;
phrRapAffichageCoordonneesPoint=phrRapAutresCreations+41;
phrRapAffichageEquationDeDroite=phrRapAutresCreations+42;
phrRapUnite=phrRapAutresCreations+43;
phrRapAffichageEquationDeDroiteReduite=phrRapAutresCreations+44;
phrRapVariableEntiereLibre=phrRapAutresCreations+45;
phrRapVariableReelleLibre=phrRapAutresCreations+46;
phrRapAffichageLongueurSegment=phrRapAutresCreations+47;
phrRapAffichageAireTriangle=phrRapAutresCreations+48;
phrRapAffichageAngleGeometrique=phrRapAutresCreations+49;
phrRapVariableMuette=phrRapAutresCreations+50;
phrRapFonctionDefinieParValeurs=phrRapAutresCreations+51;
phrRapIndicePremierNul=phrRapAutresCreations+52;
phrRapVariableComplexeMuette=phrRapAutresCreations+53;
phrRapCalculAlgebriqueUL=phrRapAutresCreations+54;
phrRapCalculAlgebrique=phrRapAutresCreations+55;
NumPhraseCreationMax=phrRapCalculAlgebrique;

phrDelaiDeMiseAlheure=numPhraseCreationMax+1;
phrAnglesEnDegresParDefaut=numPhraseCreationMax+2;
phrChangementDeCadrageInterdit=numPhraseCreationMax+3;
phrPositionRoxy=NumPhraseCreationMax+4;
phrNumeroVersion=NumPhraseCreationMax+5;
phrSelectionTrace=NumPhraseCreationMax+6;
phrLibreActif=NumPhraseCreationMax+7;
phrImportationActive=NumPhraseCreationMax+8;
phrHauteurZoneAffichage=NumPhraseCreationMax+9;
phrObjetsLibresBloques=NumPhraseCreationMax+10;
phrObjetsAccesInterdit=NumPhraseCreationMax+11;
phrObjetsProteges=NumPhraseCreationMax+12;
phrRepereParDefaut=numPhraseCreationMax+13;
phrUniteDeLongueurParDefaut=numPhraseCreationMax+14;
phrDessinLimite=NumPhraseCreationMax+15;
phrPilotageEnBoucle=NumPhraseCreationMax+16;
phrSuiteSelectionTrace=NumPhraseCreationMax+17;
phrFinDeLaFigure=numPhraseCreationMax+18;
phrNomDesPointsNonAffiches=NumPhraseCreationMax+19;
phrPositionDeLAffichage=NumPhraseCreationMax+20;
phrParametresComPosition=NumPhraseCreationMax+21;
phrCommentaire=NumPhraseCreationMax+22;
phrObjetLibrevaleur=NumPhraseCreationMax+23;
phrOptionsInterdites=NumPhraseCreationMax+24;
phrPasDePilotage=NumPhraseCreationMax+25;
phrDescriptionInterface=NumPhraseCreationMax+26;
phrParametresImpression=NumPhraseCreationMax+27;
phrParametresCopieAjustee=NumPhraseCreationMax+28;
phrParametresLimiteImage=NumPhraseCreationMax+29;
phrLimiteImage=numPhraseCreationMax+30;
phrDebutDe=NumPhraseCreationMax+31;
phrFinDe=NumPhraseCreationMax+32;
phrValeursPour=NumPhraseCreationMax+33;
phrPrefCopieImpression=NumPhraseCreationMax+34;
phrLargeurParDefaut=NumPhraseCreationMax+35;
phrCadreParDefaut=NumPhraseCreationMax+36;
phrTypeDeCopieParDefaut=NumPhraseCreationMax+37;
phrFigureGeoplanFrancais=NumPhraseCreationMax+38;
phrFigureGeoplanAnglais=NumPhraseCreationMax+39;
phrFigureGeoplanAllemand=NumPhraseCreationMax+40;
phrFigureGeoplanItalien=NumPhraseCreationMax+41;
phrFigureGeoplanEspagnol=NumPhraseCreationMax+42;

{On appelle ici phrase programmeur toute phrase qui ne pourra pas apparaître
dans le texte de la figure si elle n'y a pas été explicitement placée}
NumPhraseProgrammeurMin=NumPhraseCreationMax+43;
{phrases inaccessibles par menu ou fichier de configuration
écrites la première fois "à la main"
puis mémorisées et intégrées dans l'état de la figure}
phrProtegerSaufRedefinition=NumPhraseProgrammeurMin;
phrObjetsARappelLimite=NumPhraseProgrammeurMin+1;
phrExportationInterdite=numPhraseProgrammeurMin+2;
phrPointLibreColle=numPhraseProgrammeurMin+3;
{les deux phrases ci-dessous prennent le pas sur le fichier de
configuration éventuellement utilisé}
phrInterdireCreationDesHS=NumPhraseProgrammeurMin+4;
phrAutoriserCreationDesHS=NumPhraseProgrammeurMin+5;
{phrase exécutée et mémorisée indépendamment de l'état de la figure au moment de
la sauvegarde et du fichier de configuration éventuellement utilisé}
phrDemarrerAffichageEnGrosCaracteres=NumPhraseProgrammeurMin+6;
{phrases mémorisées à exécution différée}
phrDemarrerModeTrace=NumPhraseProgrammeurMin+7;
phrDemarrerModeTraceALaDemande=NumPhraseProgrammeurMin+8;
phrDemarrerExecuterCommande=NumPhraseProgrammeurMin+9;
phrDemarrerExecuterCommandeNom=NumPhraseProgrammeurMin+10;
phrDemarrerTempsActif=NumPhraseProgrammeurMin+11;
phrDemarrerEnAffichantLeCommentaire=NumPhraseProgrammeurMin+12;
phrCouleurDeFond=NumPhraseProgrammeurMin+13;
{phrase pour interdire à un prototype d'apparaître dans les menus}
phrPrototypePriveDeMenu=NumPhraseProgrammeurMin+14;
numPhraseProgrammeurPublicMax=NumPhraseProgrammeurMin+15;

{phrases utiles seulement dans une application autre que Geoplace}
phrSupprimerAntecedents=NumPhraseProgrammeurPublicMax+1;
phrAutoriserAcces=NumPhraseProgrammeurPublicMax+2;
phrDeproteger=NumPhraseProgrammeurPublicMax+3;
phrRenommer=NumPhraseProgrammeurPublicMax+4;
phrAffecterVariableNumerique=NumPhraseProgrammeurPublicMax+5;
phrAffecterPointSurPoint=NumPhraseProgrammeurPublicMax+6;
phrAffecterPointparCoordonnees=NumPhraseProgrammeurPublicMax+7;
phrHistorique=NumPhraseProgrammeurPublicMax+8;
phrAutoriserPiloter=NumPhraseProgrammeurPublicMax+9;
phrSortirModeTrace=NumPhraseProgrammeurPublicMax+10;
phrModeTrace=NumPhraseProgrammeurPublicMax+11;
phrModeTraceALaDemande=NumPhraseProgrammeurPublicMax+12;
phrTempsActif=NumPhraseProgrammeurPublicMax+13;
phrTempsInactif=NumPhraseProgrammeurPublicMax+14;
phrChangementDeCadrageAutorise=numPhraseProgrammeurPublicMax+15;
phrNomDesPointsAffiches=NumPhraseProgrammeurPublicMax+16;
phrDessiner=NumPhraseProgrammeurPublicMax+17;
phrGommer=NumPhraseProgrammeurPublicMax+18;
phrDebloquer=NumPhraseProgrammeurPublicMax+19;
phrAutoriserOptions=NumPhraseProgrammeurPublicMax+20;
phrAnnuler=NumPhraseProgrammeurPublicMax+21;
phrAnnulerAnnuler=NumPhraseProgrammeurPublicMax+22;
phrImportationInactive=NumPhraseProgrammeurPublicMax+23;
phrExportationAutorisee=NumPhraseProgrammeurPublicMax+24;
phrExecuterCommande=NumPhraseProgrammeurPublicMax+25;
phrExecuterCommandeNom=NumPhraseProgrammeurPublicMax+26;
phrTitre=NumPhraseProgrammeurPublicMax+26;
phrSupprimer=NumPhraseProgrammeurPublicMax+27;
phrChangerDessin=NumPhraseProgrammeurPublicMax+28;

{phrases pour fourniture de texte}
phrPourTexteMin=NumPhraseProgrammeurPublicMax+29;
phrTexteFigure=phrPourTexteMin;
phrLigneCreation=phrPourTexteMin+1;
phrLigneCreationAuDelaDe=phrPourTexteMin+2;
phrDernierLibreBouge=phrPourTexteMin+3;
phrNomPilotableAuClavier=phrPourTexteMin+4;
phrEnsembleReduit=phrPourTexteMin+5;
phrLigneRappel=phrPourTexteMin+6;
phrLigneRappelAuDelaDe=phrPourTexteMin+7;
phrLigneConditionAppartenance=phrPourTexteMin+8;
phrPourTexteMax=phrPourTexteMin+8;

{phrases de test}
phraseDeTestMin=phrPourTexteMax+1;
{anciennes phrases pour compatibilité}
phrExistenceDeGenre=phraseDeTestMin;
phrExistenceAvecAntecedents=phraseDeTestMin+1;
phrExistenceAvecCode=phraseDeTestMin+2;
phrExistence=phraseDeTestMin+3;
phrEgaliteDesValeursDesFonctionsPrecision=phraseDeTestMin+4;
phrEgaliteDesValeursDesFonctions=phraseDeTestMin+5;
phrEgaliteDesFonctionsPrecision=phraseDeTestMin+6;
phrEgaliteDesFonctions=phraseDeTestMin+7;
phrEgaliteDesValeursPrecision=phraseDeTestMin+8;
phrEgaliteDesValeurs=phraseDeTestMin+9;
phrEgaliteDesObjetsPrecision=phraseDeTestMin+10;
phrEgaliteDesObjets=phraseDeTestMin+11;
phrValeurDuPointSurValeurDePrecision=phraseDeTestMin+12;
phrValeurDuPointSurValeurDe=phraseDeTestMin+13;
phrPointSurPrecision=phraseDeTestMin+14;
phrPointSur=phraseDeTestMin+15;
phrParallelismeDesValeursDesDroitesPrecision=phraseDeTestMin+16;
phrParallelismeDesValeursDesDroites=phraseDeTestMin+17;
phrParallelismeDesDroitesPrecision=phraseDeTestMin+18;
phrParallelismeDesDroites=phraseDeTestMin+19;
phrOrthogonaliteDesValeursDesDroitesPrecision=phraseDeTestMin+20;
phrOrthogonaliteDesValeursDesDroites=phraseDeTestMin+21;
phrOrthogonaliteDesDroitesPrecision=phraseDeTestMin+22;
phrOrthogonaliteDesDroites=phraseDeTestMin+23;
{fin des anciennes phrases}
phrTestExistenceValeurEgaleAPrecision=phraseDeTestMin+24;
phrTestExistenceValeurEgaleA=phraseDeTestMin+25;
phrTestExistenceEgaleAPrecision=phraseDeTestMin+26;
phrTestExistenceEgaleA=phraseDeTestMin+27;
phrTestExistenceDeGenre=phraseDeTestMin+28;
phrTestExistenceAvecAntecedents=phraseDeTestMin+29;
phrTestExistenceAvecCode=phraseDeTestMin+30;
phrTestExistence=phraseDeTestMin+31;
phrTestMemesAntecedentsDirects=phraseDeTestMin+32;
phrTestEgaliteDesValeursDesFonctionsPrecision=phraseDeTestMin+33;
phrTestEgaliteDesValeursDesFonctions=phraseDeTestMin+34;
phrTestEgaliteDesFonctionsPrecision=phraseDeTestMin+35;
phrTestEgaliteDesFonctions=phraseDeTestMin+36;
phrTestEgaliteDesValeursDesSuitesPrecision=phraseDeTestMin+37;
phrTestEgaliteDesValeursDesSuites=phraseDeTestMin+38;
phrTestEgaliteDesSuitesPrecision=phraseDeTestMin+39;
phrTestEgaliteDesSuites=phraseDeTestMin+40;
phrTestEgaliteDesEnsemblesPrecision=phraseDeTestMin+41;
phrTestEgaliteDesEnsembles=phraseDeTestMin+42;
phrTestEgaliteDesValeursPrecision=phraseDeTestMin+43;
phrTestEgaliteDesValeurs=phraseDeTestMin+44;
phrTestEgaliteDesObjetsPrecision=phraseDeTestMin+45;
phrTestEgaliteDesObjets=phraseDeTestMin+46;
phrTestPartieR=phraseDeTestMin+47;
phrTestExpressionAlgebrique=phraseDeTestMin+48;
phrTestExpressionVectorielle=phraseDeTestMin+49;
phrTestOrdreCroissantDesValeursDesNombres=phraseDeTestMin+50;
phrTestOrdreCroissantDesNombres=phraseDeTestMin+51;
phrTestValeurDuPointSurValeurDePrecision=phraseDeTestMin+52;
phrTestValeurDuPointSurValeurDe=phraseDeTestMin+53;
phrTestPointSurPrecision=phraseDeTestMin+54;
phrTestPointSur=phraseDeTestMin+55;
phrTestParallelismeDesValeursDesDroitesPrecision=phraseDeTestMin+56;
phrTestParallelismeDesValeursDesDroites=phraseDeTestMin+57;
phrTestParallelismeDesDroitesPrecision=phraseDeTestMin+58;
phrTestParallelismeDesDroites=phraseDeTestMin+59;
phrTestOrthogonaliteDesValeursDesDroitesPrecision=phraseDeTestMin+60;
phrTestOrthogonaliteDesValeursDesDroites=phraseDeTestMin+61;
phrTestOrthogonaliteDesDroitesPrecision=phraseDeTestMin+62;
phrTestOrthogonaliteDesDroites=phraseDeTestMin+63;
phrTestObjetAAntecedentsVariables=phraseDeTestMin+64;
phrTestObjetVariable=phraseDeTestMin+65;

phraseDeTestMax=phraseDeTestMin+65;
NumPhraseProgrammeurMax=phraseDeTestMax;

{phrases de rappel d'objets donnés dans les macros}
numPhraseRapObjetDonneMin=phraseDeTestMax+1;
phrRapPointDonne=numPhraseRapObjetDonneMin;
phrRapDemiDroiteDonnee=numPhraseRapObjetDonneMin+1;
phrRapCercleDonne=numPhraseRapObjetDonneMin+2;
phrRapReelDonne=numPhraseRapObjetDonneMin+3;
phrRapVecteurDonne=numPhraseRapObjetDonneMin+4;
phrRapRepereDonne=numPhraseRapObjetDonneMin+5;
phrRapUniteDeLongueurDonnee=numPhraseRapObjetDonneMin+6;
phrRapTransformationDonnee=numPhraseRapObjetDonneMin+7;
phrRapArcDonne=numPhraseRapObjetDonneMin+8;
phrRapFonctionDonnee=numPhraseRapObjetDonneMin+9;
phrRapSuiteDonnee=numPhraseRapObjetDonneMin+10;
phrRapFonction2VariablesDonnee=numPhraseRapObjetDonneMin+11;
phrRapFonction3VariablesDonnee=numPhraseRapObjetDonneMin+12;
phrRapDroiteDonnee=numPhraseRapObjetDonneMin+13;
phrRapSegmentDonne=numPhraseRapObjetDonneMin+14;
phrRapComplexeDonne=numPhraseRapObjetDonneMin+15;
phrRapFonctionDeCdansCdonnee=numPhraseRapObjetDonneMin+16;
numPhraseRapObjetDonneMax=numPhraseRapObjetDonneMin+16;

{phrases de création périmées ou variantes acceptées}
numPhraseVarianteCreationMin=numPhraseRapObjetDonneMax+1;
phrRapBisPointImageParHomothetieDonneePar2Points=numPhraseVarianteCreationMin;
phrRapBisUniteDeLongueurDonnee=numPhraseVarianteCreationMin+1;
phrRapBisPointaAbscisseEntiere=numPhraseVarianteCreationMin+2;
numPhraseVarianteCreationMax=numPhraseVarianteCreationMin+2;
PhrBisObjetDessine=numPhraseVarianteCreationMax+1;

NumMotMin=numPhraseVarianteCreationMax+2;
MotEspace=NumMotMin;
MotBlanc=NumMotMin+1;
MotNoir=NumMotMin+2;
MotGris=NumMotMin+3;
MotGrisFonce=NumMotMin+4;
MotRose=NumMotMin+5;
MotRoseFonce=NumMotMin+6;
MotRouge=NumMotMin+7;
MotRougeFonce=NumMotMin+8;
MotCiel=NumMotMin+9;
MotCielFonce=NumMotMin+10;
MotBleu=NumMotMin+11;
MotBleuFonce=NumMotMin+12;
MotJaune=NumMotMin+13;
MotJauneFonce=NumMotMin+14;
MotVert=NumMotMin+15;
MotVertFonce=NumMotMin+16;
MotCouleurDuFond=NumMotMin+17;
MotMarqueNonDessinee=NumMotMin+18;
MotNomNonDessine=NumMotMin+19;
MotTirete=NumMotMin+20;
MotTraitEpais=NumMotMin+21;
MotNonGradue=NumMotMin+22;
MotChiffre=NumMotMin+23;
MotQuadrille=NumMotMin+24;
MotPlein=NumMotMin+25;
MothHorizontal=NumMotMin+26;
MothVertical=NumMotMin+27;
MothDiagonal=NumMotMin+28;
MothDiagonalInverse=NumMotMin+29;
MotCroise=NumMotMin+30;
MotCroiseDiagonal=NumMotMin+31;
MotNonDessine=NumMotMin+32;
MotRempliCouleurFond=NumMotMin+33;
MotPointsNonLies=NumMotMin+34;
MotDegre=NumMotMin+35;
MotRadian=NumMotMin+36;
MotModifiable=NumMotMin+37;
MotNonModifiable=NumMotMin+38;
MotRelatifFenetre=NumMotMin+39;
MotRelatifArc=NumMotMin+40;
MotRelatifCercle=NumMotMin+41;
MotRelatifSegment=NumMotMin+42;
MotRelatifRepereDemiDroite=NumMotMin+43;
MotRelatifRoxy=NumMotMin+44;
MotEnBoucle=NumMotMin+45;
MotRelatifRepereDroite=NumMotMin+46;
MotOuvert=numMotMin+47;
MotFerme=numMotMin+48;
MotDessine=numMotMin+49;
MotPointsLies=numMotMin+50;
motPointsFins=numMotMin+51;
MotMarqueFine=numMotMin+52;
MotMarqueEpaisse=numMotMin+53;
motNomAuDessus=numMotMin+54;
motNomAuDessous=numMotMin+55;
motNomAdroite=numMotMin+56;
motNomAgauche=numMotMin+57;
motLargeurImage=numMotMin+58;
motUniteUoxy=numMotMin+59;
MotNoirEtBlanc=numMotMin+60;
MotCouleur=numMotMin+61;
MotFenetre=numMotMin+62;
MotAirede=numMotMin+63; {ne devrait pas être là}
MotAngle=numMotMin+64;
MotPoint=numMotMin+65;
MotDemiDroite=numMotMin+66;
MotDroite=numMotMin+67;
MotSegment=numMotMin+68;
MotCourbe=numMotMin+69;
MotCercle=numMotMin+70;
MotArc=numMotMin+71;
MotRepere=numMotMin+72;
MotNombreReel=numMotMin+73;
Motvecteur=numMotMin+74;
MotFonction=numMotMin+75;
MotTransformation=numMotMin+76;
MotDemiPlan=numMotMin+77;
MotPolygone=numMotMin+78;
MotAffichage=numMotMin+79;
MotAvec=numMotMin+80;
MotSans=numMotMin+81;
MotSuite=numMotMin+82;
MotUniteDeLongueur=numMotMin+83;
MotRectangle=numMotMin+84;
MotCadre=numMotMin+85;
MotCommande=numMotMin+86;
MotFonctionA2Variables=numMotMin+87;
MotFonctionA3Variables=numMotMin+88;
MotVectoriseCouleur=numMotMin+89;
MotVectoriseNoirEtBlanc=numMotMin+90;
MotPointParPointCouleur=numMotMin+91;

NumMotMax=NumMotMin+91;
NumPhraseMaxTotal=NumMotMax;

phrRapIndisponible=NumPhraseMaxTotal+1;
phrRapNonValide=NumPhraseMaxTotal+2;
phrRapTitre=NumPhraseMaxTotal+3;
phrRapPointo=NumPhraseMaxTotal+4;
phrRapDroiteox=NumPhraseMaxTotal+5;
phrRapDroiteoy=NumPhraseMaxTotal+6;
phrRapRepereoxy=NumPhraseMaxTotal+7;
phrRapVecteuri=NumPhraseMaxTotal+8;
phrRapVecteurj=NumPhraseMaxTotal+9;
phrRapTime=NumPhraseMaxTotal+10;


{les constantes de choix de GPTest}
BasePoint=0;
Points_SurDroite=BasePoint+1;
Points_SurSegment=BasePoint+2;
Points_SurDemiDroite=BasePoint+3;
Points_SurCercle=BasePoint+4;
Points_SurArc=BasePoint+5;
Points_Alignes=BasePoint+6;
Points_Confondus=BasePoint+7;
Points_ConfondusAvec=BasePoint+8;
Milieu_De=BasePoint+9;
Transformes_EnPar=BasePoint+10;

BasePointJamais=10;
JamaisPoints_SurDroite=BasePointJamais+1;
JamaisPoints_SurSegment=BasePointJamais+2;
JamaisPoints_SurDemiDroite=BasePointJamais+3;
JamaisPoints_SurCercle=BasePointJamais+4;
JamaisPoints_SurArc=BasePointJamais+5;
JamaisPoints_Alignes=BasePointJamais+6;
JamaisPoints_Confondus=BasePointJamais+7;
JamaisMilieu_De=BasePointJamais+8;



BaseDroite=20;
Droites_Paralleles=BaseDroite+1;
Droites_PerpendiculairesA=BaseDroite+2;
Droites_Confondues=BaseDroite+3;
DemiDroites_Confondues=BaseDroite+4;
Segments_Confondus=BaseDroite+5;

BaseDroiteJamais=26;
JamaisDroites_Paralleles=BaseDroiteJamais+1;
JamaisDroites_PerpendiculairesA=BaseDroiteJamais+2;

BaseCercle=30;
Cercles_Confondus=BaseCercle+1;
Cercles_CentresEn=BaseCercle+2;
Cercles_TgtsInt=BaseCercle+3;
Cercles_TgtsExt=BaseCercle+4;
Arcs_Confondus=BaseCercle+5;
Cercles_Secants=BaseCercle+6;

BaseVecteur=37;
Vecteurs_Egaux=BaseVecteur+1;

BasePolygone=40;
Triangle_IsoceleEn=BasePolygone+1;
Triangle_Isocele=BasePolygone+2;
Triangle_RectangleEn=BasePolygone+3;
Triangle_Rectangle=BasePolygone+4;
Triangle_Equilateral=BasePolygone+5;
Parallelogramm_e=BasePolygone+6;
Losang_e=BasePolygone+7;
Rectangl_e=BasePolygone+8;
Carr_e=BasePolygone+9;
Triangles_Egaux=BasePolygone+10;{mêmes sommets à une permutation circulaire près}
Triangles_Isometriques=BasePolygone+11;
Polygones_Egaux=BasePolygone+12;
Rectangles_Egaux=BasePolygone+13;
DemiPlans_Egaux=BasePolygone+14;

BaseTransformation=55;
Transformations_Egales=BaseTransformation+1;

{conditions numériques}
BaseNumerique=60;
Egal_A=BaseNumerique+1;
Inferieur_A=BaseNumerique+2;
Superieur_A=BaseNumerique+3;
Double_Inegalite=BaseNumerique+4;
Fonctions_EgalesSurEn=BaseNumerique+5;
Suites_EgalesSur=BaseNumerique+6;
UnitesDeLongueur_Egales=BaseNumerique+7;

BaseRepere=70;
Reperes_Egaux=BaseRepere+1;

TestOK=0;
TestNonReconnu=50;
TestObjetAbsent=51;
TestPasVal=52;
TestValEtPasVar=53;
TestObjetHS=54;

implementation
Begin end.
