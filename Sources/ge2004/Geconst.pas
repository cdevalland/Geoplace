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
unit GEconst;
interface
uses GCconst;
const
Basephrases=phrasesInterfaceCommunMax+1;
{*** PHRASES D'INVITE ***}
phrInvPolyedreAntecedent=Basephrases+1;
phrInvPolyedreImage=Basephrases+2;
phrInvNombreDetapes=basePhrases+3;
phrInvNomDeLaCalotte=Basephrases+4;
phrInvNomDuPerimetre=Basephrases+5;
phrInvCote=Basephrases+6;
phrInvNomIntersection=basePhrases+7;
phrInvExpressionDeLaCoteZ=basePhrases+8;
phrInvPremiereSphere=Basephrases+9;
phrInvDeuxiemeSphere=Basephrases+10;
phrInvNomDeLaSphere=Basephrases+12;
phrInvPremierPlan=Basephrases+14;
phrInvDeuxiemePlan=Basephrases+15;
phrInvPremierPolyedre=Basephrases+16;
phrInvPointDuPremierDemiPlan=Basephrases+17;
phrInvPointDuDeuxiemeDemiPlan=Basephrases+18;
phrInvPlanFrontiere=Basephrases+19;
phrInvPointDuDemiEspace=Basephrases+20;
phrInvNomDuPlan=Basephrases+21;
phrInvDeuxiemePolyedre=Basephrases+22;
phrInvNomDeLaCote=BasePhrases+23;
phrInvPolygoneAntecedent=Basephrases+24;
phrInvPolygoneImage=Basephrases+25;
phrInvPlanPassantPar=Basephrases+26;
phrInvEtPerpendiculaireAuPlan=Basephrases+31;
phrInvEtParalleleAuPlan=Basephrases+34;
phrInvNomDuConvexe=BasePhrases+91;
phrInvVecteurAxial=BasePhrases+92;
phrInvAbscisseVersLavant=BasePhrases+93;
phrInvOrdonneeVersLaDroite=BasePhrases+94;
phrInvCoteVersLeHaut=BasePhrases+95;
phrInvCoefficientDouverture=BasePhrases+96;
phrInvTroisiemeVecteur=Basephrases+104;
phrInvNomDuPatron=BasePhrases+105;
phrInvSegmentAxial=BasePhrases+106;
phrInvNomDuCylindre=BasePhrases+107;
phrInvplanTroisPoints=BasePhrases+108;
phrInvNomDuSolide=BasePhrases+124;
phrInvNomDuVolume=BasePhrases+135;
phrInvNomDuPolyedre=Basephrases+136;
phrInvAbscisseDuProjete=BasePhrases+142;
phrInvOrdonneeDuProjete=BasePhrases+143;
phrInvBornesPourLeDessin=basePhrases+156;
phrInvNomDuPlanAvecRepere=Basephrases+174;
phrInvPlanAmettreDeFace=BasePhrases+181;
phrInvVecteurDirecteur=basePhrases+185;
phrInvSommetDuCone=BasePhrases+212;
phrInvCentreDeLaBase=BasePhrases+213;
PhrInvRayonDeLaBase=BasePhrases+214;
PhrInvNomDuCone=BasePhrases+215;
phrInvCentreDeLaBase1=BasePhrases+216;
phrInvCentreDeLaBase2=BasePhrases+217;
PhrInvRayonDeLaBase1=BasePhrases+218;
PhrInvRayonDeLaBase2=BasePhrases+219;
PhrInvNomDuTroncDeCone=BasePhrases+220;
phrInvNomDuPrisme=BasePhrases+221;
phrInvNomDeLaPyramide=BasePhrases+222;
phrInvUnSommetDeLaBase=BasePhrases+223;
phrInvListePourPolyedreEnveloppe=BasePhrases+225;
phrInvListePourPolygoneEnveloppe=BasePhrases+226;
phrInvNombreDeValeurs=basePhrases+239;
phrInvBornesPourLaVariable1=basePhrases+240;
phrInvBornesPourLaVariable2=basePhrases+241;
phrInvNomDuPremierPilote=basePhrases+242;
phrInvNomDuSecondPilote=basePhrases+243;
phrInvNomDuLieu=basePhrases+244;
phrUniteUxyz=BasePhrases+245;

NumPhraseMin=2000;

NumPhraseCreationMin=numphraseMin;

phrPrioritaire=numPhraseCreationMin;
phrRapAffichageTexte=phrPrioritaire;
phrAlias=phrPrioritaire+1;
phrGrosAlias=phrPrioritaire+2;

phrRapPoint=phrPrioritaire+3;
phrRapPointMobileSurArc=phrRapPoint;
phrRapPointMobileSurSegment=phrRapPoint+1;
phrRapPointMobileSurDroite=phrRapPoint+2;
phrRapPointMobileSurCercle=phrRapPoint+3;
phrRapPointACoordEntieres=phrRapPoint+4;
phrRapPointMobileSurDemiDroite=phrRapPoint+5;
phrRapPointLibre=phrRapPoint+6;
phrRapPointRepereEspaceUL=phrRapPoint+7;
phrRapPointRepereEspace=phrRapPoint+8;
phrRapPointRepereDroiteUL=phrRapPoint+9;
phrRapPointRepereDroite=phrRapPoint+10;
phrRapPointReperePlanUL=phrRapPoint+11;
phrRapPointReperePlan=phrRapPoint+12;
phrRapMilieu=phrRapPoint+13;
phrRapBarycentreUL=phrRapPoint+14;
phrRapBarycentre=phrRapPoint+15;
phrRapPointSurDemiDroite=phrRapPoint+16;
phrRapPointInterDroites=phrRapPoint+17;
phrRapPointInterDroiteCercleAutre=phrRapPoint+18;
phrRapPointInterDeuxCerclesAutre=phrRapPoint+19;
phrRapUnPointInterDroiteCercle=phrRapPoint+20;
phrRapUnPointInterDeuxCercles=phrRapPoint+21;
phrRapCentreDeGravite=phrRapPoint+22;
phrRapCentreDuCercleCirconscrit=phrRapPoint+23;
phrRapCentreDuCercleInscrit=phrRapPoint+24;
phrRapOrthocentre=phrRapPoint+25;
phrRapCentreCercle=phrRapPoint+26;
phrRapPointImageParTransformationPredefinie=phrRapPoint+27;
phrRapPointImageParTranslationUL=phrRapPoint+28;
phrRapPointImageParTranslation=phrRapPoint+29;
phrRapPointImageParSymetrieCentrale=phrRapPoint+30;
phrRapPointImageParSymetrieAxiale=phrRapPoint+31;
phrRapPointImageParProjectionOrthogonaleSurDroite=phrRapPoint+32;
phrRapPointImageParHomothetieDeRapportDonneUL=phrRapPoint+33;
phrRapPointImageParHomothetieDeRapportDonne=phrRapPoint+34;
phrRapPointImageParHomothetieDonneePar2Points=phrRapPoint+35;
phrRapPointImageParRotationAxeAngleUL=phrRapPoint+36;
phrRapPointImageParRotationAxeAngle=phrRapPoint+37;
phrRapPointImageParSymetriePlane=phrRapPoint+38;
phrRapPointImageParProjectionOrthogonaleSurPlan=phrRapPoint+39;
phrRapInterDroitePlan=phrRapPoint+40;
phrRapPointaAbscisseEntiere=phrRapPoint+41;
phrRapParTranslationPointImage=phrRapPoint+42;
phrRapPointMobileDansPlan=phrRapPoint+43;
phrRapPointLibreDansPolygone=phrRapPoint+44;
phrRapPointImageParProjectionSurPlanParallelementADroite=phrRapPoint+45;
phrRapInterDroitesphere1pt=phrRapPoint+46;
phrRapInterDroitesphere2pts=phrRapPoint+47;
phrRapPointLibreSurSphere=phrRapPoint+48;

phrRapLigne=phrRapPoint+49;
phrRapDroiteImage=phrRapLigne;
phrRapPolyedreImage=phrRapLigne+1;
phrRapBissectrice=phrRapLigne+2;
phrRapDemiDroite=phrRapLigne+3;
phrRapSegment=phrRapLigne+4;
phrRapDroite=phrRapLigne+5;
phrRapDroiteParallele=phrRapLigne+6;
phrRapDroitePerpendiculaire=phrRapLigne+7;
phrRapDroiteVecteurDirecteurUL=phrRapLigne+8;
phrRapDroiteVecteurDirecteur=phrRapLigne+9;
phrRapLieuA2pilotesUL=phrRapLigne+10;
phrRapLieuA2pilotes=phrRapLigne+11;
PhrRapCourbeParametreeUL=phrRapLigne+12;
PhrRapCourbeParametree=phrRapLigne+13;
phrRapCercleAxePoint=phrRapLigne+14;
phrRapArcAxeOrigineExtremite=phrRapLigne+15;
phrRapCerclePlanCentrePoint=phrRapLigne+16;
phrRapCerclePlanCentreRayon=phrRapLigne+17;
phrRapCercleCirconscrit=phrRapLigne+18;
phrRapCercleInscrit=phrRapLigne+19;
phrRapInterPlanSphere=phrRapLigne+20;
phrRapDroiteAvecRepereUL=phrRapLigne+21;
phrRapDroiteAvecRepere=phrRapLigne+22;
phrRapDroiteInterPlans=phrRapLigne+23;
phrRapDroitePerpendiculaireAplan=phrRapLigne+24;
phrRapGrapheFonctionUL=phrRapLigne+25;
phrRapGrapheFonction=phrRapLigne+26;
phrRapPolygoneImage=phrRapLigne+27;
phrRapCercleInterSpheres=phrRapLigne+28;
phrRapPolygoneRegulierUL=phrRapLigne+29;
phrRapPolygoneRegulier=phrRapLigne+30;
phrRapPolygoneEnveloppe=phrRapLigne+31;
phrRapGrapheFonctionA2variablesUL=phrRapLigne+32;
phrRapGrapheFonctionA2variables=phrRapLigne+33;
phrRapLieuUL=phrRapLigne+34;
phrRapLieu=phrRapLigne+35;

phrRapPlan=phrRapLigne+36;
phrRapPlanParallele=phrRapPlan;
phrRapPlanPerpendiculaire=phrRapPlan+1;
phrRapPlanEquationUL=phrRapPlan+2;
phrRapPlanEquation=phrRapPlan+3;
phrRapPlanRepereUL=phrRapPlan+4;
phrRapPlanRepere=phrRapPlan+5;
phrRapPlanMediateur=phrRapPlan+6;
phrRapPlanParalleleA2droites=phrRapPlan+7;
phrRapPlanPointDroite=phrRapPlan+8;
phrRapPlanDeuxDroites=phrRapPlan+9;
phrRapPlanNommeTroisPoints=phrRapPlan+10;
phrRapDemiDroiteNommee=phrRapPlan+11;
phrRapDroiteNommeeDeuxPoints=phrRapPlan+12;
phrRapSegmentNomme=phrRapPlan+13;

phrRapTransformation=phrRapPlan+14;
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
phrRapRotAxePointImage=phrRapTransformation+10;
phrRapTranslationPointImage=phrRapTransformation+11;
phrRapSymetriePlane=phrRapTransformation+12;

phrRapObjetOpacifiable=PhrRapTransformation+13;
phrRapPolygoneConvexeDefiniParSommets=phrRapObjetOpacifiable;
phrRapPolyedreConvexe=phrRapObjetOpacifiable+1;
phrRapSectionPlanPolyedre=phrRapObjetOpacifiable+2;
phrRapSphereCentreRayon=phrRapObjetOpacifiable+3;
phrRapInterPolyedreDemiEspace=phrRapObjetOpacifiable+4;
phrRapInterPolyedres=phrRapObjetOpacifiable+5;
phrRapPatronPolyedreUL=phrRapObjetOpacifiable+6;
phrRapPatronPolyedre=phrRapObjetOpacifiable+7;
phrRapCylindreAxeRayon=phrRapObjetOpacifiable+8;
phrRapCone=phrRapObjetOpacifiable+9;
phrRapTroncDeCone=phrRapObjetOpacifiable+10;
phrRapCalotteSpherique=phrRapObjetOpacifiable+11;
phrRapPrismeRegulier=phrRapObjetOpacifiable+12;
phrRapPyramideReguliere=phrRapObjetOpacifiable+13;
phrRapPolyedreEnveloppe=phrRapObjetOpacifiable+14;

phrRapCommande=phrRapObjetOpacifiable+15;
phrRapComCreationIterative=phrRapCommande;
phrRapComDessin=phrRapCommande+1;
phrRapComDessinParEtapes=phrRapCommande+2;
phrRapComAleatoire=phrRapCommande+3;
phrRapComPosition=phrRapCommande+4;
phrRapComTrace=phrRapCommande+5;
phrRapComAffectation=phrRapCommande+6;
phrRapComVueMemorisee=phrRapCommande+7;
phrRapComTraceALaDemande=phrRapCommande+8;
phrRapComSelection=phrRapCommande+9;
PhrRapComRepetitionUL=phrRapCommande+10;
PhrRapComRepetition=phrRapCommande+11;
phrRapComNettoyageTraces=phrRapCommande+12;
phrRapComRotationRelativeUL=phrRapCommande+13;
phrRapComRotationRelative=phrRapCommande+14;
phrRapComRotationAbsolueUL=phrRapCommande+15;
phrRapComRotationAbsolue=phrRapCommande+16;
phrRapComPlanDeFace=phrRapCommande+17;
phrRapComProjectionObliqueUL=phrRapCommande+18;
phrRapComProjectionOblique=phrRapCommande+19;
phrRapComTableauDeValeurs=phrRapCommande+20;

phrRapCalculGeometrique=phrRapCommande+21;
phrRapCalDistancePointPlan=phrRapCalculGeometrique;
{phrRapCalLongueurSegment=phrRapCalculGeometrique+1;}
phrRapCalRayonCercle=phrRapCalculGeometrique+2;
phrRapCalDistancePointDroite=phrRapCalculGeometrique+3;
phrRapCalVolumeSolide=phrRapCalculGeometrique+4;
phrRapCalAngleGeometrique=phrRapCalculGeometrique+5;
phrRapCalAireConvexe=phrRapCalculGeometrique+6;
phrRapCalAireTriangle=phrRapCalculGeometrique+7;
phrRapCalAbscissePointSurDroite=phrRapCalculGeometrique+8;
phrRapCalAbscissePoint=phrRapCalculGeometrique+9;
phrRapCalOrdonneePoint=phrRapCalculGeometrique+10;
phrRapCalCotePoint=phrRapCalculGeometrique+11;
phrRapCalAbscisseVecteurUL=phrRapCalculGeometrique+12;
phrRapCalAbscisseVecteur=phrRapCalculGeometrique+13;
phrRapCalOrdonneeVecteurUL=phrRapCalculGeometrique+14;
phrRapCalOrdonneeVecteur=phrRapCalculGeometrique+15;
phrRapCalCoteVecteurUL=phrRapCalculGeometrique+16;
phrRapCalCoteVecteur=phrRapCalculGeometrique+17;
phrRapPerimetrePolygone=phrRapCalculGeometrique+1;


phrRapAutresCreations=phrRapCalculGeometrique+18;
phrRapRepereUL=phrRapAutresCreations;
phrRapRepere=phrRapAutresCreations+1;
phrRapFonction3varUL=phrRapAutresCreations+2;
phrRapFonction3var=phrRapAutresCreations+3;
phrRapFonction2varUL=phrRapAutresCreations+4;
phrRapFonction2var=phrRapAutresCreations+5;
phrRapFonctionUL=phrRapAutresCreations+6;
phrRapFonction=phrRapAutresCreations+7;
phrRapVariableEntiereUL=phrRapAutresCreations+8;
phrRapVariableEntiere=phrRapAutresCreations+9;
phrRapVariableReelleUL=phrRapAutresCreations+10;
phrRapVariableReelle=phrRapAutresCreations+11;
phrRapSuiteRecurrenteDordre2UL=phrRapAutresCreations+12;
phrRapSuiteRecurrenteDordre2=phrRapAutresCreations+13;
phrRapSuiteRecurrenteDordre1UL=phrRapAutresCreations+14;
phrRapSuiteRecurrenteDordre1=phrRapAutresCreations+15;
phrRapSuiteNonRecurrenteUL=phrRapAutresCreations+16;
phrRapSuiteNonRecurrente=phrRapAutresCreations+17;
phrRapUniteDeLongueurUL=phrRapAutresCreations+18;
phrRapUniteDeLongueur=phrRapAutresCreations+19;
phrRapVecteurRepereUL=phrRapAutresCreations+20;
phrRapVecteurRepere=phrRapAutresCreations+21;
phrRapAffichageScalaireDejaDefini=phrRapAutresCreations+22;
phrRapAffichageCoordonneesPoint=phrRapAutresCreations+23;
phrRapAffichageLongueurSegment=phrRapAutresCreations+24;{SH 20-03-01}
phrRapAffichageEquationPlan=phrRapAutresCreations+25;
phrRapVariableEntiereLibre=phrRapAutresCreations+26;
phrRapVariableReelleLibre=phrRapAutresCreations+27;
phrRapVariableMuette=phrRapAutresCreations+28;
phrRapFonctionDefinieParValeurs=phrRapAutresCreations+29;
phrRapIndicePremierNul=phrRapAutresCreations+30;
phrRapCalculAlgebriqueUL=phrRapAutresCreations+31;
phrRapCalculAlgebrique=phrRapCalculAlgebriqueUL+1;
NumPhraseCreationMax=phrRapCalculAlgebrique;

phrObjetLibre1param=NumPhraseCreationMax+1;
phrObjetLibre3param=NumPhraseCreationMax+2;
phrObjetDessinable=NumPhraseCreationMax+3;
phrUxyzParRapportAFenetre=NumPhraseCreationMax+4;
phrOrientationRxyz=numPhraseCreationMax+5;
phrNumeroVersion=NumPhraseCreationMax+6;
phrTitre=NumPhraseCreationMax+7;
phrLibreActif=NumPhraseCreationMax+8;
phrHauteurZoneAffichage=NumPhraseCreationMax+9;
phrObjetsLibresBloques=NumPhraseCreationMax+10;
phrObjetsAccesInterdit=NumPhraseCreationMax+11;
phrObjetsProteges=NumPhraseCreationMax+12;
phrRepereParDefaut=numPhraseCreationMax+13;
phrUniteDeLongueurParDefaut=numPhraseCreationMax+14;
phrDessinLimite=NumPhraseCreationMax+15;
phrPilotageEnBoucle=NumPhraseCreationMax+16;
phrValeursPour=NumPhraseCreationMax+17;
phrParametresLimiteImage=NumPhraseCreationMax+18;
phrAffichageEnGrosCaracteres=NumPhraseCreationMax+19;
phrNomDesPointsNonAffiches=NumPhraseCreationMax+20;
phrPositionDeLAffichage=NumPhraseCreationMax+21;
phrParametresComPosition=NumPhraseCreationMax+22;
phrObjetLibrevaleur=NumPhraseCreationMax+23;
phrPasDePilotage=NumPhraseCreationMax+24;
phrOptionsInterdites=NumPhraseCreationMax+25;
phrDelaiDeMiseAlheure=numPhraseCreationMax+26;
phrAnglesEnDegresParDefaut=numPhraseCreationMax+27;
phrChangementDeCadrageInterdit=numPhraseCreationMax+28;
phrFilDeFer=NumPhraseCreationMax+29;
phrPartiesCacheesEnPointille=NumPhraseCreationMax+30;
phrObjetLibre2param=NumPhraseCreationMax+31;
phrRepereRxyzAffiche=NumPhraseCreationMax+32;
phrPositionRxyz=numPhraseCreationMax+33;
phrLimiteImage=numPhraseCreationMax+34;
phrParametresImpression=numPhraseCreationMax+35;
phrParametresCopieAjustee=numPhraseCreationMax+36;
phrProjectionOblique=numPhraseCreationMax+37;
phrParametresProjection=numPhraseCreationMax+38;
phrPlanDeFaceParDefaut=numPhraseCreationMax+39;
phrPlanIsoleParDefaut=numPhraseCreationMax+40;
phrPlanIsole=numPhraseCreationMax+41;
phrPlanDeFaceMaintenu=numPhraseCreationMax+42;
phrPasDeRotationClavier=numPhraseCreationMax+43;
phrFinDeLaFigure=numPhraseCreationMax+44;
phrChangementDeVueInterdit=numPhraseCreationMax+45;
phrSelectionTrace=numPhraseCreationMax+46;
phrImportationActive=NumPhraseCreationMax+47;
phrSuiteSelectionTrace=NumPhraseCreationMax+48;
phrDescriptionInterface=NumPhraseCreationMax+49;
phrCommentaire=NumPhraseCreationMax+50;
phrDebutDe=NumPhraseCreationMax+51;
phrFinDe=NumPhraseCreationMax+52;
phrPrefCopieImpression=NumPhraseCreationMax+53;
phrLargeurParDefaut=NumPhraseCreationMax+54;
phrTypeDeCopieParDefaut=NumPhraseCreationMax+55;
phrFigureGeospaceFrancais=NumPhraseCreationMax+56;
phrFigureGeospaceAnglais=NumPhraseCreationMax+57;
phrFigureGeospaceAllemand=NumPhraseCreationMax+58;
phrFigureGeospaceItalien=NumPhraseCreationMax+59;

{On appelle ici phrase programmeur toute phrase qui ne pourra pas apparaître
dans le texte de la figure si elle n'y a pas été explicitement placée}
NumPhraseProgrammeurMin=NumPhraseCreationMax+60;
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

{phrases utiles seulement dans une application autre que GeospacW}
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
phrMettrePlanDeFace=NumPhraseProgrammeurPublicMax+27;
phrNePlusIsolerUnPlan=NumPhraseProgrammeurPublicMax+28;
phrProjectionOrthogonale=numPhraseProgrammeurPublicMax+29;
phrModeOpaque=numPhraseProgrammeurPublicMax+30;
phrRepereRxyzNonAffiche=numPhraseProgrammeurPublicMax+31;
phrPlanDeFaceNonMaintenuDeFace=numPhraseProgrammeurPublicMax+32;
phrModeOpaqueAvecPointille=numPhraseProgrammeurPublicMax+33;
phrChangementDeVueAutorise=numPhraseProgrammeurPublicMax+34;
phrImportationRotationsActive=numPhraseProgrammeurPublicMax+35;
phrImportationRotationsInactive=numPhraseProgrammeurPublicMax+36;
phrExportationRotationsActive=numPhraseProgrammeurPublicMax+37;
phrExportationRotationsInactive=numPhraseProgrammeurPublicMax+38;
phrSupprimer=NumPhraseProgrammeurPublicMax+39;
phrChangerDessin=NumPhraseProgrammeurPublicMax+40;

{phrases pour fourniture de texte}
phrPourTexteMin=NumPhraseProgrammeurPublicMax+41;
phrTexteFigure=phrPourTexteMin;
phrLigneCreation=phrPourTexteMin+1;
phrLigneCreationAuDelaDe=phrPourTexteMin+2;
phrDernierLibreBouge=phrPourTexteMin+3;
phrNomPilotableAuClavier=phrPourTexteMin+4;
phrPourTexteMax=phrPourTexteMin+4;

{phrases de test}
phraseDeTestMin=phrPourTexteMax+1;
{anciennes phrases pour compatibilité}
phrExistenceDeGenre=PhraseDeTestMin;
phrExistenceAvecAntecedents=phraseDeTestMin+1;
phrExistenceAvecCode=phraseDeTestMin+2;
phrExistence=phraseDeTestMin+3;
phrEgaliteDesValeursPrecision=phraseDeTestMin+4;
phrEgaliteDesValeurs=phraseDeTestMin+5;
phrEgaliteDesObjetsPrecision=phraseDeTestMin+6;
phrEgaliteDesObjets=phraseDeTestMin+7;
phrValeurDuPointSurValeurDePrecision=phraseDeTestMin+8;
phrValeurDuPointSurValeurDe=phraseDeTestMin+9;
phrPointSurPrecision=phraseDeTestMin+10;
phrPointSur=phraseDeTestMin+11;
phrParallelismeDesValeursDesDroitesPrecision=phraseDeTestMin+12;
phrParallelismeDesValeursDesDroites=phraseDeTestMin+13;
phrParallelismeDesDroitesPrecision=phraseDeTestMin+14;
phrParallelismeDesDroites=phraseDeTestMin+15;
phrOrthogonaliteDesValeursDesDroitesPrecision=phraseDeTestMin+16;
phrOrthogonaliteDesValeursDesDroites=phraseDeTestMin+17;
phrOrthogonaliteDesDroitesPrecision=phraseDeTestMin+18;
phrOrthogonaliteDesDroites=phraseDeTestMin+19;
phrCoplanariteDesValeursDesDroitesPrecision=phraseDeTestMin+20;
phrCoplanariteDesValeursDesDroites=phraseDeTestMin+21;
phrCoplanariteDesDroitesPrecision=phraseDeTestMin+22;
phrCoplanariteDesDroites=phraseDeTestMin+23;
{fin des anciennes phrases}
phrTestExistenceValeurEgaleAPrecision=phraseDeTestMin+24;
phrTestExistenceValeurEgaleA=phraseDeTestMin+25;
phrTestExistenceEgaleAPrecision=phraseDeTestMin+26;
phrTestExistenceEgaleA=phraseDeTestMin+27;
phrTestExistenceDeGenre=PhraseDeTestMin+28;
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
phrTestEgaliteDesValeursPrecision=phraseDeTestMin+41;
phrTestEgaliteDesValeurs=phraseDeTestMin+42;
phrTestEgaliteDesObjetsPrecision=phraseDeTestMin+43;
phrTestEgaliteDesObjets=phraseDeTestMin+44;
phrTestOrdreCroissantDesValeursDesNombres=phraseDeTestMin+45;
phrTestOrdreCroissantDesNombres=phraseDeTestMin+46;
phrTestValeurDuPointSurValeurDePrecision=phraseDeTestMin+47;
phrTestValeurDuPointSurValeurDe=phraseDeTestMin+48;
phrTestPointSurPrecision=phraseDeTestMin+49;
phrTestPointSur=phraseDeTestMin+50;
phrTestParallelismeDesValeursDesDroitesPrecision=phraseDeTestMin+51;
phrTestParallelismeDesValeursDesDroites=phraseDeTestMin+52;
phrTestParallelismeDesDroitesPrecision=phraseDeTestMin+53;
phrTestParallelismeDesDroites=phraseDeTestMin+54;
phrTestOrthogonaliteDesValeursDesDroitesPrecision=phraseDeTestMin+55;
phrTestOrthogonaliteDesValeursDesDroites=phraseDeTestMin+56;
phrTestOrthogonaliteDesDroitesPrecision=phraseDeTestMin+57;
phrTestOrthogonaliteDesDroites=phraseDeTestMin+58;
phrTestCoplanariteDesValeursDesDroitesPrecision=phraseDeTestMin+59;
phrTestCoplanariteDesValeursDesDroites=phraseDeTestMin+60;
phrTestCoplanariteDesDroitesPrecision=phraseDeTestMin+61;
phrTestCoplanariteDesDroites=phraseDeTestMin+62;
phrTestValeursDesDroitesSecantesPrecision=phraseDeTestMin+63;
phrTestValeursDesDroitesSecantes=phraseDeTestMin+64;
phrTestDroitesSecantesPrecision=phraseDeTestMin+65;
phrTestDroitesSecantes=phraseDeTestMin+66;
phrTestValeurDeDroiteDansValeurDePlanPrecision=phraseDeTestMin+67;
phrTestValeurDeDroiteDansValeurDePlan=phraseDeTestMin+68;
phrTestDroiteDansPlanPrecision=phraseDeTestMin+69;
phrTestDroiteDansPlan=phraseDeTestMin+70;
phrTestValeurDeDroiteParalleleAValeurDePlanPrecision=phraseDeTestMin+71;
phrTestValeurDeDroiteParalleleAValeurDePlan=phraseDeTestMin+72;
phrTestDroiteParalleleAPlanPrecision=phraseDeTestMin+73;
phrTestDroiteParalleleAPlan=phraseDeTestMin+74;
phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision=phraseDeTestMin+75;
phrTestValeurDeDroitePerpendiculaireAValeurDePlan=phraseDeTestMin+76;
phrTestDroitePerpendiculaireAPlanPrecision=phraseDeTestMin+77;
phrTestDroitePerpendiculaireAPlan=phraseDeTestMin+78;
phrTestParallelismeDesValeursDesPlansPrecision=phraseDeTestMin+79;
phrTestParallelismeDesValeursDesPlans=phraseDeTestMin+80;
phrTestParallelismeDesPlansPrecision=phraseDeTestMin+81;
phrTestParallelismeDesPlans=phraseDeTestMin+82;
phrTestExpressionAlgebrique=phraseDeTestMin+83;
phrTestExpressionVectorielle=phraseDeTestMin+84;
phrTestObjetAAntecedentsVariables=phraseDeTestMin+85;
phrTestObjetVariable=phraseDeTestMin+86;
phrTestValeurDuCercleDansValeurDuPlanPrecision=phraseDeTestMin+87;
phrTestValeurDuCercleDansValeurDuPlan=phraseDeTestMin+88;
phrTestCercleDansPlanPrecision=phraseDeTestMin+89;
phrTestCercleDansPlan=phraseDeTestMin+90;
phrTestValeurDuCercleSurValeurDeSpherePrecision=phraseDeTestMin+91;
phrTestValeurDuCercleSurValeurDeSphere=phraseDeTestMin+92;
phrTestCercleSurSpherePrecision=phraseDeTestMin+93;
phrTestCercleSurSphere=phraseDeTestMin+94;
phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision=phraseDeTestMin+95;
phrTestValeurDuPolygoneInclusDansValeurDuPolygone=phraseDeTestMin+96;
phrTestPolygoneInclusDansPolygonePrecision=phraseDeTestMin+97;
phrTestPolygoneInclusDansPolygone=phraseDeTestMin+98;
phraseDeTestMax=phraseDeTestMin+98;
NumPhraseProgrammeurMax=phraseDeTestMax;

{phrases de création périmées ou variantes acceptées}
numPhraseVarianteCreationMin=NumPhraseProgrammeurMax+1;
phrBisObjetDessinable	=numPhraseVarianteCreationMin;
phrBisSphere=numPhraseVarianteCreationMin+1;
phrRapBisPointaAbscisseEntiere=numPhraseVarianteCreationMin+2;
numPhraseVarianteCreationMax=numPhraseVarianteCreationMin+2;

{phrases de rappel d'objets donnés dans les macros}
numPhraseRapObjetDonneMin=NumPhraseVarianteCreationMax+1;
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
phrRapPlanDonne=numPhraseRapObjetDonneMin+13;
phrRapPolyedreDonne=numPhraseRapObjetDonneMin+14;
phrRapSphereDonnee=numPhraseRapObjetDonneMin+15;
phrRapTroncDeConeDonne=numPhraseRapObjetDonneMin+16;
phrRapConeDonne=numPhraseRapObjetDonneMin+17;
phrRapCylindreDonne=numPhraseRapObjetDonneMin+18;
phrRapPolygoneConvexeDonne=numPhraseRapObjetDonneMin+19;
phrRapDroiteDonnee=numPhraseRapObjetDonneMin+20;
phrRapSegmentDonne=numPhraseRapObjetDonneMin+21;
phrRapBisUniteDeLongueurDonnee=numPhraseRapObjetDonneMin+22;
numPhraseRapObjetDonneMax=numPhraseRapObjetDonneMin+22;

NumMotMin=numPhraseRapObjetDonneMax+1;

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
MotOpaque=NumMotMin+17;
MotMarqueNonDessinee=NumMotMin+18;
MotNomNonDessine=NumMotMin+19;
MotTirete=NumMotMin+20;
MotTraitEpais=NumMotMin+21;
MotNonGradue=NumMotMin+22;
MotChiffre=NumMotMin+23;
MotQuadrille=NumMotMin+24;
MothHorizontal=NumMotMin+25;
MothVertical=NumMotMin+26;
MothDiagonal=NumMotMin+27;
MothDiagonalInverse=NumMotMin+28;
motNomAgauche=numMotMin+29;
motNomAuDessus=numMotMin+30;
motNomAuDessous=numMotMin+31;
motNomAdroite=numMotMin+32;
MotNonDessine=NumMotMin+33;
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
MotRelatifUxyz=NumMotMin+44;
MotEnBoucle=NumMotMin+45;
MotRelatifRepereDroite=NumMotMin+46;
MotOuvert=numMotMin+47;
MotFerme=numMotMin+48;
MotDessine=numMotMin+49;
MotPointsLies=numMotMin+50;
motPointsFins=numMotMin+51;
MotMarqueFine=numMotMin+52;
MotMarqueEpaisse=numMotMin+53;
MotLargeurImage=numMotMin+54;
MotUniteUxyz=numMotMin+55;
MotNoirEtBlanc=numMotMin+56;
MotCouleur=numMotMin+57;
MotPoint=numMotMin+58;
MotDemiDroite=numMotMin+59;
MotDroite=numMotMin+60;
MotSegment=numMotMin+61;
MotCourbe=numMotMin+62;
MotCercle=numMotMin+63;
MotArc=numMotMin+64;
MotRepere=numMotMin+65;
MotNombreReel=numMotMin+66;
Motvecteur=numMotMin+67;
MotFonction=numMotMin+68;
MotTransformation=numMotMin+69;
MotPlan=numMotMin+70;
MotPolygoneConvexe=numMotMin+71;
MotCouleurDuFond=NumMotMin+72;
MotAffichage=NumMotMin+73;
MotSphere=NumMotMin+74;
MotCone=NumMotMin+75;
MotAvec=numMotMin+76;
MotSans=numMotMin+77;
MotTroncDeCone=NumMotMin+78;
MotCylindre=NumMotMin+79;
MotPolyedreConvexe=NumMotMin+80;
MotSuite=NumMotMin+81;
MotMain=NumMotMin+82;
MotUniteDeLongueur=numMotMin+83;
MotCommande=numMotMin+84;
MotFonctionA2Variables=numMotMin+85;
MotFonctionA3Variables=numMotMin+86;
MotPatronPolyedre=numMotMin+87;
MotCalotteSpherique=numMotMin+88;
MotVectoriseCouleur=numMotMin+89;
MotVectoriseNoirEtBlanc=numMotMin+90;
MotPointParPointCouleur=numMotMin+91;
MotPointLiePilote1=numMotMin+92;
MotPointLiePilote2=numMotMin+93;

NumMotMax=NumMotMin+93;
NumPhraseMaxTotal=NumMotMax;

phrRapIndisponible=NumPhraseMaxTotal+1;
phrRapNonValide=NumPhraseMaxTotal+2;
phrRapTitre=NumPhraseMaxTotal+3;
phrRapPointo=NumPhraseMaxTotal+4;
phrRapDroiteox=NumPhraseMaxTotal+5;
phrRapDroiteoy=NumPhraseMaxTotal+6;
phrRapRepereRxyz=NumPhraseMaxTotal+7;
phrRapVecteuri=NumPhraseMaxTotal+8;
phrRapVecteurj=NumPhraseMaxTotal+9;
phrRapTime=NumPhraseMaxTotal+10;
phrRapDroiteoz=NumPhraseMaxTotal+11;
phrRapVecteurk=NumPhraseMaxTotal+12;
phrRapUnite=NumPhraseMaxTotal+13;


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
Points_DansPlan=BasePoint+11;
Points_SurSphere=BasePoint+12;


BasePointJamais=12;
JamaisPoints_SurDroite=BasePointJamais+1;
JamaisPoints_SurSegment=BasePointJamais+2;
JamaisPoints_SurDemiDroite=BasePointJamais+3;
JamaisPoints_SurCercle=BasePointJamais+4;
JamaisPoints_SurArc=BasePointJamais+5;
JamaisPoints_Alignes=BasePointJamais+6;
JamaisPoints_Confondus=BasePointJamais+7;
JamaisMilieu_De=BasePointJamais+8;
JamaisPoints_DansPlan=BasePointJamais+9;


BaseDroite=21;
Droites_Paralleles=BaseDroite+1;
Droites_OrthogonalesADroite=BaseDroite+2;
Droites_Confondues=BaseDroite+3;
DemiDroites_Confondues=BaseDroite+4;
Segments_Confondus=BaseDroite+5;
Droites_DansPlan=BaseDroite+6;
Droites_ParallelesAPlan=BaseDroite+7;
Droites_PerpendiculairesAPlan=BaseDroite+8;
DeuxDroites_Secantes=BaseDroite+9;
Droites_Coplanaires=BaseDroite+10;

BaseDroiteJamais=31;
JamaisDroites_Paralleles=BaseDroiteJamais+1;
JamaisDroites_OrthogonalesADroite=BaseDroiteJamais+2;

BaseVecteur=33;
Vecteurs_Egaux=BaseVecteur+1;


BasePlan=40;
Plans_Confondus=BasePlan+1;
Plans_Paralleles=BasePlan+2;

BaseCercle=45;
Cercles_Confondus=BaseCercle+1;
Cercles_DansPlan=BaseCercle+2;
Cercles_SurSphere=BaseCercle+3;
Arcs_Confondus=BaseCercle+4;

BaseSolide=50;
Spheres_Confondues=BaseSolide+1;
TroncsDeCones_Confondus=BaseSolide+2;
deuxpolyedresconvexes_egaux=baseSolide+3;

BasePolygone=55;
deuxpolygonesconvexes_egaux=basepolygone+0;
{Deuxpolygonesconvexes_Inclus=basepolygone+1;}
PolygoneConvexe_InclusDansPolygoneConvexe=basepolygone+1;

BaseTransformation=58;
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

{-----------------------------------------------------------------}
implementation
Begin end.
