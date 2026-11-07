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
{MLH 17-1-03}
Unit GEchainesAllemand;
interface
Uses GCconst,GEconst,GPGEimpor;
Function ChaineSelonNumeroAllemand(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroAllemand(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
	{Une phrase par langue pour Figure Geospace}
	phrFigureGeospaceFrancais:P:='Figure Géospace';
	phrFigureGeospaceAnglais:P:='Geospace figure (English)';
	phrFigureGeospaceAllemand:P:='Geospace Figur (Deutsch)';
  phrFigureGeospaceItalien:P:='Geospace Figura (Italiano)';

	phrGrosAlias:P:='Anstatt #1, gross anzeigen: #2';
	phralias:P:='Anstatt #1, anzeigen: #2';

	phrRapPointLibre:P:='#1 freier Punkt im Raum';
	phrRapPointMobileDansPlan:P:='#2 freier Punkt in der Ebene #1';
	phrRapPointMobileSurSegment:P:='#2 freier Punkt auf der Strecke #1';
	phrRapPointMobileSurDroite:P:='#2 freier Punkt auf der Geraden #1';
	phrRapPointMobileSurCercle:P:='#2 freier Punkt auf dem Kreis #1';
	phrRapPointACoordEntieres:P:='#2 freier Punkt mit ganzzahligen Koordinaten (Koordinatensystem #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 freier Punkt auf der Halbgeraden #1';
	phrRapPointMobileSurArc:P:='#2 freier Punkt auf dem Kreisbogen #1';
	phrRapPointaAbscisseEntiere:P:='#2 freier Punkt mit ganzzahliger Abszisse im Koordinatensystem der Geraden #1';
	phrRapPointLibreDansPolygone:P:='#2 freier Punkt auf dem Vieleck #1';
	phrRapPointLibreSurSphere:P:='#2 freier Punkt auf der Kugeloberfläche #1';

	phrRapPointRepereDroiteUL:P:='#3 Punkt mit der Abszisse #2 im Koordinatensystem #1 (Längenmass #4)';
	phrRapPointRepereDroite:P:='#3 Punkt mit der Abszisse #2 im Koordinatensystem #1';
	phrRapPointReperePlanUL:P:='#4 Punkt mit den Koordinaten (#2,#3) im Koordinatensystem #1 (Längenmass #5)';
	phrRapPointReperePlan:P:='#4 Punkt mit den Koordinaten (#2,#3) im Koordinatensystem #1';
	phrRapPointRepereEspaceUL:P:='#5 Punkt mit den Koordinaten (#2,#3,#4) im Koordinatensystem #1 (Längenmass #6)';
	phrRapPointRepereEspace:P:='#5 Punkt mit den Koordinaten (#2,#3,#4) im Koordinatensystem #1';
	phrRapPointSurDemiDroite:P:='#4 Punkt auf der Halbgeraden #2, Entfernung zum Ursprung #3 (Längenmass #1)';
	phrRapMilieu:P:='#2 Mittelpunkt der Strecke #1';

	phrRapInterDroitePlan:P:='#3 Schnittpunkt der Geraden #1 mit der Ebene #2';
	phrRapPointInterDroites:P:='#3 Schnittpunkt der Geraden #1 und #2';
	phrRapUnPointInterDroiteCercle:P:='#4 Schnittpunkt #1 der Geraden #2 mit dem Kreis #3';
	phrRapUnPointInterDeuxCercles:P:='#4 Schnittpunkt #1 der Kreise #2 und #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 Schnittpunkt der Geraden #1 mit dem Kreis #2 jedoch nicht #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 Schnittpunkt der Kreise #1 und #2 jedoch nicht #3';
	phrRapInterDroiteSphere2pts:P:='#4 Schnittpunkt #1 der Geraden #2 mit der Kugeloberfläche #3';
	phrRapInterDroiteSphere1pt:P:='#4 Schnittpunkt der Geraden #1 mit der Kugeloberfläche #2 jedoch nicht #3';

	phrRapCentreDeGravite:P:='#2 Schwerpunkt des Dreiecks #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 Umkreismittelpunkt des Dreiecks #1';
	phrRapCentreDuCercleInscrit:P:='#2 Inkreismittelpunkt des Dreiecks #1';
	phrRapOrthocentre:P:='#2 Höhenschnittpunkt des Dreiecks #1';
	phrRapCentreCercle:P:='#2 Mittelpunkt des Kreises #1';
	phrRapBarycentreUL:P:='#2 Schwerpunkt von #1 (Längenmass #3)';
	phrRapBarycentre:P:='#2 Schwerpunkt von #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 Bildpunkt von #2 bei der Abbildung #1';
	phrRapPointImageParTranslationUL:P:='#3 Bildpunkt von #2 bei der Verschiebung um den Vektor #1 (Längenmass #4)';
	phrRapPointImageParTranslation:P:='#3 Bildpunkt von #2 bei der Verschiebung um den Vektor #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 Bildpunkt von #2 bei der Punktspiegelung am Zentrum #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 Bildpunkt von #2 bei der Geradenspiegelung an der Geraden #1';
	phrRapPointImageParProjectionOrthogonaleSurDroite:P:='#3 Bildpunkt von #2 bei der Orthogonalprojektion auf die Gerade #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 Bildpunkt von #3 bei der zentrischen Streckung (Streckzentrum #1, Streckfaktor #2 (Längenmass #5))';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 Bildpunkt von #3 bei der zentrischen Streckung (Streckzentrum #1, Streckfaktor #2)';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 Bildpunkt von #4 bei der zentrischen Streckung (Streckzentrum #1), die #2 in #3 überführt';
	phrRapPointImageParRotationAxeAngleUL:P:='#5 Bildpunkt von #4 bei der Drehung (Achse #2, Winkel #3 (#1) (Längenmass #6))';
	phrRapPointImageParRotationAxeAngle:P:='#5 Bildpunkt von #4 bei der Drehung (Achse #2, Winkel #3 (#1))';
	phrRapPointImageParSymetriePlane:P:='#3 Bildpunkt von #2 bei der Spiegelung an der Ebene #1';
	phrRapPointImageParProjectionOrthogonaleSurPlan:P:='#3 Bildpunkt von #2 bei der Orthogonalprojektion auf die Ebene #1';
	phrRapParTranslationPointImage:P:='#4 Bildpunkt von #3 bei der Verschiebung, die #1 in #2 überführt';
	phrRapPointImageParProjectionSurPlanParallelementADroite:P:='#4 Bildpunkt von #3 bei der Projektion auf die Ebene #1 parallel zur Geraden #2';

	phrRapSegment:P:='Strecke #1';
	phrRapDemiDroite:P:='Halbgerade #1';
	phrRapDroite:P:='Gerade #1';
	phrRapDroiteParallele:P:='#3 Gerade parallel zu #2 durch den Punkt #1';
	phrRapDroitePerpendiculaireAplan:P:='#3 Gerade senkrecht zur Ebene #2 durch den Punkt #1';
	phrRapDroitePerpendiculaire:P:='#3 Gerade senkrecht zur Geraden #2 und durch den Punkt #1';
	phrRapDroiteInterPlans:P:='#3 Schnittgerade der Ebenen #1 und #2';
	phrRapDroitevecteurDirecteurUL:P:='#3 Gerade durch den Punkt #1 mit Richtungsvektor #2 (Längenmass #4)';
	phrRapDroiteVecteurDirecteur:P:='#3 Gerade durch den Punkt #1 mit Richtungsvektor #2';
	phrRapBissectrice:P:='#2 Winkelhalbierende von #1';
	phrRapDroiteImage:P:='#3 Bildgerade von #1 bei der Abbildung #2';
	phrRapDroiteAvecRepereUL:P:='#5 Gerade mit dem Koordinatensystem (#1,#2) Gradierungsschritt #3 auf [#4] (Längenmass #6)';
	phrRapDroiteAvecRepere:P:='#5 Gerade mit dem Koordinatensystem (#1,#2) Gradierungsschritt #3 auf [#4]';
	phrRapDroiteNommeeDeuxPoints:P:='#2 Gerade (#1)';
	phrRapDemiDroiteNommee:P:='#3 Halbgerade mit Anfangspunkt #1 durch den Punkt #2';
	phrRapSegmentNomme:P:='#2 Strecke [#1]';

	phrRapCerclePlanCentrePoint:P:='#4 Kreis mit dem Mittelpunkt #2 durch den Punkt #3 in der Ebene #1';
	phrRapCercleAxePoint:P:='#3 Kreis mit der Achse #1 durch den Punkt #2';
	phrRapCercleCirconscrit:P:='#2 Umkreis des Dreiecks #1';
	phrRapCercleInscrit:P:='#2 Inkreis des Dreiecks #1';
	phrRapCerclePlanCentreRayon:P:='#5 Kreis mit dem Mittelpunkt #3 und dem Radius #4 in der Ebene #2 (Längenmass #1)';
	phrRapInterPlanSphere:P:='#3 Schnitt der Kugeloberfläche #1 mit der Ebene #2';
	phrRapCercleInterSpheres:P:='#3 Schnittkreis der Kugeloberflächen #1 und #2';

	phrRapArcAxeOrigineExtremite:P:='#4 Kreisbogen um die Achse #1, mit dem Anfangspunkt #2 und dem Endpunkt #3';

	phrRapPlanParallele:P:='#3 Ebene durch den Punkt #1 parallel zur Ebene #2';
	phrRapPlanPerpendiculaire:P:='#3 Ebene durch den Punkt #1 senkrecht zur Geraden #2';
	phrRapPlanEquationUL:P:='#3 Ebene mit der Gleichung #2 im Koordinatensystem #1 (Längenmass #4)';
	phrRapPlanEquation:P:='#3 Ebene mit der Gleichung #2 im Koordinatensystem #1';
	phrRapPlanMediateur:P:='#2 Mittelsenkrechte Ebene der Strecke #1';
	phrRapPlanRepereUL:P:='#4 Ebene mit dem Koordinatensystem (#1,#2,#3) (Längenmass #5)';
	phrRapPlanRepere:P:='#4 Ebene mit dem Koordinatensystem (#1,#2,#3)';
	phrRapPlanParalleleA2droites:P:='#4 Ebene durch den Punkt #1 parallel zu den Geraden #2 und #3';
	phrRapPlanNommeTroisPoints:P:='#2 Ebene (#1)';
	phrRapPlanPointDroite:P:='#3 Ebene mit dem Punkt #1 und der Geraden #2';
	phrRapPlanDeuxDroites:P:='#3 Ebene mit den Geraden #1 und #2';

	phrRapLieuUL:P:='#4 Ort des Punktes #2, Steuerobjekt #1 (#3 Punkte) (Längenmass #5)';
	phrRapLieu:P:='#4 Ort des Punktes #2, Steuerobjekt #1 (#3 Punkte)';
	phrRapCourbeParametreeUL:P:='#8 Parametrische Kurve durch X=#3, Y=#4, Z=#5, #2 auf [#6] (#7 Punkte, Koordinatensystem #1) (Längenmass #9)';
	phrRapCourbeParametree:P:='#8 Parametrische Kurve durch X=#3, Y=#4, Z=#5, #2 auf [#6] (#7 Punkte, Koordinatensystem #1)';
	phrRapGrapheFonctionUL:P:='#5 Kurve definiert durch Y=#2, X auf [#3] (#4 Punkte, Koordinatensystem #1) (Längenmass #6)';
	phrRapGrapheFonction:P:='#5 Kurve definiert durch Y=#2, X auf [#3] (#4 Punkte, Koordinatensystem #1)';

	phrRapGrapheFonctionA2variablesUL:P:='#7 Graph von #2 auf [#3] x [#5] (#4 x #6 Punkte, Koordinatensystem #1) (Längenmass #8)';
	phrRapGrapheFonctionA2variables:P:='#7 Graph von #2 auf [#3] x [#5] (#4 x #6 Punkte, Koordinatensystem #1)';
	phrRapLieuA2pilotesUL:P:='#6 Ort des Punktes #5, Steuerobjekte #1 und #3 (#2 x #4 Punkte) (Längenmass #7)';
	phrRapLieuA2pilotes:P:='#6 Ort des Punktes #5, Steuerobjekte #1 und #3 (#2 x #4 Punkte)';

	phrRapTranslationUL:P:='#2 Verschiebung um den Vektor #1 (Längenmass #3)';
	phrRapTranslation:P:='#2 Verschiebung um den Vektor #1';
	phrRapComposee:P:='#3 Verkettung: #1 gefolgt von #2';
	phrRapSymetrieCentrale:P:='#2 Punktspiegelung an dem Zentrum #1';
	phrRapSymetrieAxiale:P:='#2 Geradenspiegelung an der Geraden #1';
	phrRapSymetriePlane:P:='#2 Ebenespiegelung an der Ebene #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 zentrische Streckung mit Streckzentrum #1 und Streckfaktor #2 (Längenmass #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 zentrische Streckung mit Streckzentrum #1 und Streckfaktor #2';
	phrRapHomothetieDefinieParImage:P:='#4 zentrische Streckung mit Streckzentrum #1 die #2 in #3 überführt';
	phrRapRotAngleNumUL:P:='#4 Drehung um die Achse #2 mit dem Winkel #3 (#1) (Längenmass #5)';
	phrRapRotAngleNum:P:='#4 Drehung um die Achse #2 mit dem Winkel #3 (#1)';
	phrRapRotAxePointImage:P:='#4 Drehung durch die Achse #1 und die Punkte #2 und #3 bestimmt';
	phrRapTranslationPointImage:P:='#3 Verschiebung die #1 in #2 überführt';

	phrRapComDessin:P:='#3 (Taste #2) Zeichnung (im Ganzen) von #1';
	phrRapComDessinParEtapes:P:='#3 (Taste #2) Zeichnung (etappenweise) von #1';
	phrRapComAleatoire:P:='#3 (Taste #2) zufällige Zuweisung(en) von #1';
	phrRapComPosition:P:='#3 (Taste #2) gespeicherte Position(en) von #1';
	phrRapComVueMemorisee:P:='#2 (Taste #1) gespeicherte Ansicht';
	phrRapComPlanDeFace:P:='#4 (Taste #3) Ansicht der Ebene #1 von Vorne in #2 Etappe(n)';
	phrRapComRotationRelativeUL:P:='#5 (Taste #4) relative Drehung um den Winkel #3 (#1) und um den Vektor #2 (Längenmass #6)';
	phrRapComRotationRelative:P:='#5 (Taste #4) relative Drehung um den Winkel #3 (#1) und um den Vektor #2';
	phrRapComRotationAbsolueUL:P:='#7 (Taste #6) absolute Drehung um den Winkel #3 (#1) und um den Vektor (#2,#3,#4) (Längenmass #8)';
	phrRapComRotationAbsolue:P:='#7 (Taste #6) absolute Drehung um den Winkel #3 (#1) und um den Vektor (#2,#3,#4)';
	phrRapComTrace:P:='#3 (Taste #2) Spur von #1 behalten';
	phrRapComTraceALaDemande:P:='#3 (Taste #2) Spur von #1 nach Wahl behalten';
	phrRapComSelection:P:='#3 (Taste #2) Auswahl von #1 für die Steuerung mit der Tastatur';
	phrRapComAffectation:P:='#4 (Taste #3) Wert(e) von #2 zugewiesen zu #1';
	phrRapComRepetitionUL:P:='#5 (Taste #4) #2 mal wiederholen: #1 (Zeitabstand #3 ms) (Längenmass #6)';
	phrRapComRepetition:P:='#5 (Taste #4) #2 mal wiederholen: #1 (Zeitabstand #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (Taste #1) Spur-Modus verlassen';
	phrRapComCreationIterative:P:='#5 (Taste #4) Iteration: #1 indem #2 durch #3 ersetzt wird';
	phrRapComProjectionOblique:P:='#4 (Taste #3) Parallelprojektion mit Parametern #1, #2';
	phrRapComProjectionObliqueUL:P:='#4 (Taste #3 Parallelprojektion mit Parametern #1, #2 (Längenmass #5)';
	phrRapComTableauDeValeurs:P:='#6 (Taste #5) für #1 Wertetabelle, von #2 (Schritt #3) (#4 Linien)';

	phrRapCalDistancePointPlan:P:='#4 Entfernung des Punktes #2 zu der Ebene #3 (Längenmass #1)';
	phrRapCalDistancePointDroite:P:='#4 Entfernung des Punktes #2 zu der Geraden #3 (Längenmass #1)';
	phrRapCalRayonCercle:P:='#3 Radius von #2 (Längenmass #1)';
	phrrapCalVolumeSolide:P:='#3 Volumen des Körpers #2 (Längenmass #1)';
	phrRapCalAngleGeometrique:P:='#3 Grösse des Winkels #2 (Winkelmass #1)';
	phrRapCalAireConvexe:P:='#3 Flächeninhalt des konvexen Körpers #2 (Längenmass #1)';
	phrRapCalAireTriangle:P:='#3 Flächeninhalt des Dreiecks #2 (Längenmass #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 Abszisse von #1 im Koordinatensystem #2';
	phrRapCalAbscissePoint:P:='#3 x-Koordinate des Punktes #2 (Koordinatensystem #1)';
	phrRapCalOrdonneePoint:P:='#3 y-Koordinate des Punktes #2 (Koordinatensystem #1)';
	phrRapCalCotePoint:P:='#3 Höhenkoordinate des Punktes #2 (Koordinatensystem #1)';
	phrRapCalAbscisseVecteurUL:P:='#3 x-Koordinate des Vektors #2 (Koordinatensystem #1) (Längenmass #4)';
	phrRapCalAbscisseVecteur:P:='#3 x-Koordinate des Vektors #2 (Koordinatensystem #1)';
	phrRapCalOrdonneeVecteurUL:P:='#3 y-Koordinate des Vektors #2 (Koordinatensystem #1) (Längenmass #4)';
	phrRapCalOrdonneeVecteur:P:='#3 y-Koordinate des Vektors #2 (Koordinatensystem #1)';
	phrRapCalCoteVecteurUL:P:='#3 z-Koordinate des Vektors #2 (Koordinatensystem #1) (Längenmass #4)';
	phrRapCalCoteVecteur:P:='#3 z-Koordinate des Vektors #2 (Koordinatensystem #1)';
	phrRapPerimetrePolygone:P:='#3 Umfang des Vielecks #2 (Längenmass #1)';

	phrRapRepereUL:P:='#5 Koordinatensystem (#1,#2,#3,#4) (Längenmass #6)';
	phrRapRepere:P:='#5 Koordinatensystem (#1,#2,#3,#4)';
	phrRapUniteDeLongueurUL:P:='#2 Längenmass (Einheitsvektor #1) (Längenmass #3)';
	phrRapUniteDeLongueur:P:='#2 Längenmass (Einheitsvektor #1)';
	phrRapVecteurRepere:P:='#5 (#2,#3,#4) (Koordinatensystem #1)';
  phrRapFonction3varUL:P:='#5 Funktion:(#1,#2,#3)|->#4 (Längenmass #6)';
	phrRapFonction3var:P:='#5 Funktion: (#1,#2,#3)|->#4';
  phrRapFonction2varUL:P:='#4 Funktion:(#1,#2)|->#3 (Längenmass #5)';
	phrRapFonction2var:P:='#4 Funktion: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 Funktion:#1|->#2 (Längenmass #4)';
	phrRapFonction:P:='#3 Funktion: #1|->#2';
	phrRapFonctionDefinieParValeurs:P:='#2 Funktion durch ihre Werte bestimmt (#1 Interpolation)';
	phrRapPolygoneConvexeDefiniParSommets:P:='#2 konvexes Vieleck mit Ecken #1';
	phrRapPolygoneImage:P:='#3 Bild des Vielecks #1 bei der Abbildung #2';
	phrRapPolygoneRegulierUL:P:='#4 regelmässiges Vieleck (Achse #1, Ecke #2, und #3 Seiten) (Längenmass #5)';
	phrRapPolygoneRegulier:P:='#4 regelmässiges Vieleck (Achse #1, Ecke #2, und #3 Seiten)';
	phrRapPolygoneEnveloppe:P:='#2 Vieleck als konvexe Hülle von #1';
	phrRapPolyedreConvexe:P:='#2 konvexes Polyeder mit Ecken #1';
	phrRapInterPolyedreDemiEspace:P:='#4 Schnitt des Polyeders #3 und des Halbraumes (#1,#2)';
	phrRapInterPolyedres:P:='#3 Schnitt der Polyedern #1 und #2';
	phrRapPolyedreImage:P:='#3 Bild des Polyeders #1 bei der Abbildung #2';
	phrRapSectionPlanPolyedre:P:='#3 Schnitt des Polyeders #1 mit der Ebene #2';
	phrRapPrismeRegulier:P:='#6 regelmässiges Prisma (Achse #2, Höhe #3, Ecke der Grundfläche : #4) mit  #5 Seiten (Längenmass #1)';
	phrRapPyramideReguliere:P:='#6 regelmässige Pyramide (Achse #2, Höhe #3, Ecke der Grundfläche : #4) mit #5 Seiten (Längenmass #1)';
	phrRapPolyedreEnveloppe:P:='#2 Polyeder als konvexe Hülle von #1';
	phrRapSphereCentreRayon:P:='#4 Kugeloberfläche (Kugelmittelpunkt #2, Kugelradius #3) (Längenmass #1)';
	phrRapPatronPolyedreUL:P:='#3 Netz des Polyeders #1 (Eröffnungsfaktor  #2) (Längenmass #4)';
	phrRapPatronPolyedre:P:='#3 Netz des Polyeders #1 (Eröffnungsfaktor #2)';
	phrRapCylindreAxeRayon:P:='#4 Zylinder (Radius #3, Strecke #2 als Achse) (Längenmass #1)';
	phrRapCone:P:='#5 Kegel (Spitze #2 ,Grundfläche mit dem Zentrum #3 und dem Radius #4 )(Längenmass #1)';
	phrRapTroncDeCone:P:='#6 Kegelstumpf mit den Grundflächen (#2, #3) und (#4, #5) (Längenmass #1)';
	phrRapCalotteSpherique:P:='#4 Schnitt der Kugeloberfläche #3 und des Halbraumes (#1,#2)';

	phrRapVariableEntiereUL:P:='#2 freie ganze Zahl in [#1] (Längenmass #3)';
	phrRapVariableEntiere:P:='#2 freie ganze Zahl in [#1]';
	phrRapVariableReelleUL:P:='#2 freie reelle Zahl in [#1] (Längenmass #3)';
	phrRapVariableReelle:P:='#2 freie reelle Zahl in [#1]';
	phrRapVariableEntiereLibre:P:='#1 freie ganze Zahl ';
	phrRapVariableReelleLibre:P:='#1 freie reelle Zahl';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 rekursiv definierte Folge ab #1 mit #4 und den Anfangsgliedern #2 und #3 (Längenmass #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 rekursiv definierte Folge ab #1 mit #4 und den Anfangsgliedern #2 und #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 rekursiv definierte Folge ab #1 mit #3 und dem Anfangsglied #2 (Längenmass #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 rekursiv definierte Folge ab #1 mit #3 und dem Anfangsglied #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 Folge ab #1 mit #2 definiert (Längenmass #4)';
	phrRapSuiteNonRecurrente:P:='#3 Folge ab #1 mit #2 definiert';
	phrRapIndicePremierNul:P:='#2 Index des ersten nullwertigen Gliedes der Folge #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 Anzeige des Werts von #1 (Stellenzahl #2)';
	phrRapAffichageLongueurSegment:P:='#4 Anzeige der Länge der Strecke #2 (Längenmass #1) (Stellenzahl #3)';
	phrRapAffichageCoordonneesPoint:P:='#4 Anzeige der Koordinaten des Punktes #2 (Koordinatensystem #1) (Stellenzahl #3)';
	phrRapAffichageEquationPlan:P:='#4 Anzeige einer Gleichung der Ebene #2 (Koordinatensystem #1) (Stellenzahl #3)';
	phrRapAffichageTexte:P:='#2 Anzeige des Textes: #1';

	phrRapVecteurRepereUL:P:='#5 (#2,#3,#4) (Koordinatensystem #1) (Längenmass #6)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (Längenmass #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 Ursprung des Koordinatensystems #2';
	phrRapDroiteox:P:='#1 Gerade der x-Achse von #2';
	phrRapDroiteoy:P:='#1 Gerade der y-Achse von #2';
	phrRapDroiteoz:P:='#1 Gerade der z-Achse von #2';
	phrRapRepereRxyz:P:='#1 direktes rechtwinkliges Koordinatensystem';
	phrRapVecteuri:P:='#1 erster Basisvektor von #2';
	phrRapVecteurj:P:='#1 zweiter Basisvektor von #2';
	phrRapVecteurk:P:='#1 dritter Basisvektor von #2';
	phrRapUnite:P:='#1 Einheitsstrecke des Koordinatensystems #2';
	phrRapTime:P:='#1 steht für die Uhrzeit (in Sekunden)';
	phrRapIndisponible:P:='(*) kann (momentan) nicht gesteuert werden';
	phrRapNonValide:P:='xx Objekt jetzt ungültig';
	phrRapTitre:P:=' : Liste der Objekte';

	phrRapPointDonne:P:='#1 gegebener Punkt';
	phrRapDroiteDonnee :P:='#1 gegebene Gerade';
	phrRapDemiDroiteDonnee:P:='#1 gegebene Halbgerade';{SH}
	phrRapCercleDonne:P:='#1 gegebener Kreis';
	phrRapArcDonne:P:='#1 gegebener Kreisbogen';
	phrRapReelDonne:P:='#1 gegebene reelle Zahl';
	phrRapVecteurDonne:P:='#1 gegebener Vektor';
	phrRapRepereDonne:P:='#1 gegebenes Koordinatensystem';
	phrRapUniteDeLongueurDonnee:P:='#1 gegebenes Längenmass';
	phrRapBisUniteDeLongueurDonnee:P:='#1 gegebenes Längenmass';
	phrRapTransformationDonnee:P:='#1 gegebene Abbildung';
  phrRapFonctionDonnee :P:='#1 gegebene Funktion';
  phrRapSuiteDonnee :P:='#1 gegebene Folge';
	phrRapVariableMuette:P:='#1 lokale Variable';
  phrRapFonction2VariablesDonnee :P:='#1 gegebene Funktion von zwei Variablen';
  phrRapFonction3VariablesDonnee :P:='#1 gegebene Funktion von drei Variablen';
  phrRapPlanDonne :P:='#1 gegebene Ebene';
  phrRapPolyedreDonne :P:='#1 gegebenes Polyeder';
  phrRapSphereDonnee :P:='#1 gegebene Kugeloberfläche';
  phrRapConeDonne :P:='#1 gegebener Kegel';
  phrRapCylindreDonne :P:='#1 gegebener Zylinder';
  phrRapTroncDeConeDonne :P:='#1 gegebener Kegelstumpf';
  phrRapPolygoneConvexeDonne :P:='#1 gegebenes konvexe Vieleck';
	phrRapSegmentDonne:P:='#1 gegebene Strecke';

	phrObjetLibre1param:P:='freies Objekt #1, mit Parameter: #2';
	phrObjetLibre2param:P:='freies Objekt #1, Parameter: #2, #3';
	phrObjetLibre3param:P:='freies Objekt #1, Parameter: #2, #3, #4';
	phrObjetLibrevaleur:P:='freies Objekt #1, Wert: #2';
	phrObjetDessinable:P:='Zeichnung von #1: #2';
	phrUxyzParRapportAFenetre:P:='Uxyz im Vergleich zu der kleinen Grösse des Fensters: #1';
	phrOrientationRxyz:P:='Drehungen von Rxyz: vertikal: #1 horizontal: #2 frontal: #3';
	phrPositionRxyz:P:='Positionsparameter von Rxyz: #1, #2';
	phrNumeroVersion:P:='Versionnummer: #1';
	phrTitre:P:='Titel: #1';
	phrLibreActif:P:='freies Objekt aktiv mit der Tastatur: #1';
	phrHauteurZoneAffichage:P:='Höhe der Anzeigezone: #1';
	phrObjetsLibresBloques:P:='Freie Objekte mit verbotener Steuerung: #1';
	phrObjetsAccesInterdit:P:='Objekte mit verbotenem Zugang: #1';
	phrObjetsProteges:P:='Geschützte Objekte: #1';
	phrDessinLimite:P:='Zeichnungen begrenzt zum konvexen Körper #1: #2';
	phrPilotageEnBoucle:P:='Steuerung mit Iterationsschleife für: #1';
	phrAffichageEnGrosCaracteres:P:='Anzeige in dicken Buchstaben';{?}
	phrNomDesPointsNonAffiches:P:='Namen der Punkte nicht anzeigen';
	phrPositionDeLAffichage:P:='Position der Anzeige #1: (#2,#3)';
	phrParametresComPosition:P:='Parameter für #1: #2';
	phrCommentaire:P:='Kommentar';
	phrOptionsInterdites:P:='Verbotene Optionen #1';
	phrPasDePilotage:P:='Schritt der Steuerung von #1: #2 (#3) mit der Tastatur';
	phrDelaiDeMiseAlheure:P:='Uhrzeit erneut jede #1 ms';
	phrRepereParDefaut:P:='Standardes Koordinatensystem: #1';
	phrUniteDeLongueurParDefaut:P:='Standardes Längenmass: #1';
	phrAnglesEnDegresParDefaut:P:='Grad als standardes Winkelmass';{?}
	phrChangementDeCadrageInterdit:P:='Rahmenwechsel verboten';
	phrFilDeFer:P:='Kantenmodell';
	phrPartiesCacheesEnPointille:P:='Versteckte Teile punktiert';
	phrRepereRxyzAffiche:P:='Koordinatensystem Rxyz angezeigt';
	phrLimiteImage:P:='Doppelte Rahmen für das Bild (Druck oder Kopie) : (#1 , #2) >> (#3 , #4) im Vergleich zum Fenster';
	phrParametresImpression:P:='Druckparameter: #1, #2 gleich #3 mm';
	phrParametresCopieAjustee:P:='Angepasste Kopie Parameter: #1, #2 gleich #3 mm';
	phrProjectionOblique:P:='Parallelprojektion (an/aus)';
	phrParametresProjection:P:='Projektionsparameter: #1, #2';
	phrPlanDeFaceParDefaut:P:='Standarde vornere Ebene: #1 in #2 Etappen';
	phrPlanIsoleParDefaut:P:='Ebene #1 als vorgegebene isolierte Ebene';
	phrPlanIsole:P:='Ebene #1 isoliert';
	phrPlanDeFaceMaintenu:P:='Vornere Ebene festhalten';
	phrFinDeLaFigure:P:='Ende der Figur';
	phrChangementDeVueInterdit:P:='Ansichtswechsel verboten';
	phrParametresLimiteImage:P:='Parameter des doppelten Rahmens für Bildes Begrenzung : #1, #2 gleich #3 mm';
	phrSelectionTrace:P:='Auswahl für die Spur: #1';
	phrSuiteSelectionTrace:P:='Auswahl für die Spur (Folge): #1';
	phrValeursPour:P:='Werte für #1: #2';
  phrPrefCopieImpression:P:='Druckoptionen oder Optionen zum Anpassen der Kopien :';
	phrLargeurParDefaut:P:='Referenz-Einheit : #1 gleich #2 mm';
	phrTypeDeCopieParDefaut:P:='Art der Kopie : #1';

{#pragma Phrases liées aux prototypes}
	phrDebutDe:P:='Anfang von #1';
	phrFinDe:P:='Ende von #1';
	phrDescriptionInterface:P:='Beschreibung der Schnittstelle';

{phrases programmeur devant être écrites initialement dans le texte}
  phrProtegerSaufRedefinition:P:='#1 Schützen ausser von neu definieren';
	phrObjetsARappelLimite:P:='Geschützte Objekte mit limitierten Wiederruf: #1';
	phrExportationInterdite:P:='Export verboten';
	phrPointLibreColle:P:='Der Punkt #1 muss an den Punkt #2 geklebt sein';
  phrCouleurDeFond:P:='Grundfarbe: #1';
	phrInterdireCreationDesHS:P:='Die Erzeugung von ungültigen Objekten verbieten';
	phrAutoriserCreationDesHS:P:='Die Erzeugung von ungültigen Objekten erlauben';
	phrDemarrerAffichageEnGrosCaracteres:P:='Mit dicken Buchstaben anfangen';
	phrDemarrerModeTrace:P:='Im Spur-Modus anfangen';
	phrDemarrerModeTraceALaDemande:P:='Im Spur-nach-Wahl-Modus anfangen';
	phrDemarrerExecuterCommande:P:='Anfangen und #1 mal den Befehl assoziiert zur Taste #2 ausführen';
	phrDemarrerExecuterCommandeNom:P:='Anfangen und #1 mal die Befehle #2 ausführen';
	phrDemarrerTempsActif:P:='Anfangen mit der Zeitmessung an';
	phrDemarrerEnAffichantLeCommentaire:P:='Mit angezeigten Kommentare anfangen';
	phrPrototypePriveDeMenu:P:='Prototyp durch das Menü unzugänglich';

{phrases utiles seulement en programmation extérieure}
	phrSupprimer:P:=' #1 löschen';
	phrAutoriserAcces:P:='Erlaubter Zugang zu #1';
	phrDeproteger:P:='#1 nicht mehr schützen';
        phrDebloquer:P:='Steuerung von #1 wieder erlauben';
	phrRenommer:P:='#1 umbenennen: #2';
	phrAffecterVariableNumerique:P:='Die numerische Variable #1 zuweisen, Wert: #2';
	phrAffecterPointSurPoint:P:='Den freien Punkt #1 zuweisen, Wert: #2';
	phrAffecterPointparCoordonnees:P:='Den freien Punkt #1 zuweisen, Koordinaten: (#2,#3,#4) im Koordinatensystem #5';
	phrHistorique:P:='Entwicklungsgeschichte der Figur';
	phrAutoriserPiloter:P:='Steuern erlauben #1';
	phrModeTrace:P:='Spur-Modus';
	phrModeTraceALaDemande:P:='Spur-nach-Wahl-Modus';
	phrSortirModeTrace:P:='Spur-Modus beenden';
	phrAnnulerAnnuler:P:='Rückgängig machen löschen';
	phrAnnuler:P:='Rückgängig machen';
	phrExecuterCommande:P:='#1 mal den(die) Befehl(e) assoziiert zur Taste #2 ausführen';
	phrExecuterCommandeNom :P:='#1 mal die Befehle #2 ausführen';
	phrImportationActive:P:='Import an';
	phrImportationInactive:P:='Import aus';
	phrChangementDeCadrageAutorise:P:='Rahmenwechsel erlaubt';
	phrDessiner:P:='Zeichnen #1';
	phrGommer:P:='Radieren #1';
	phrAutoriserOptions:P:='Optionen erlauben: #1';
	phrMettrePlanDeFace:P:='Die Ebene #1 in #2 Etappen nach Vorne bringen';
	phrNePlusIsolerUnPlan:P:='Eine Ebene nicht mehr isolieren';
	phrProjectionOrthogonale:P:='Orthogonalprojektion';
	phrModeOpaque:P:='Undurchsichtige Weise';
	phrRepereRxyzNonAffiche:P:='Koordinatensystem Rxyz nicht angezeigt';
	phrPasDeRotationClavier:P:='Schritt der Drehung in Grad mit der Tastatur: #1';
	phrPlanDeFaceNonMaintenuDeFace:P:='Vornere Ebene nicht festhalten';
	phrModeOpaqueAvecPointille:P:='Punktierte Art';
	phrNomDesPointsAffiches:P:='Namen der Punkte anzeigen';
	phrExportationAutorisee:P:='Export erlaubt';
	phrTempsActif:P:='Zeitmessung an';
	phrTempsInactif:P:='Zeitmessung aus';
	phrChangementDeVueAutorise:P:='Ansichtswechsel erlaubt';
	phrImportationRotationsActive:P:='Import der Drehungen von Rxyz an';
	phrImportationRotationsInactive:P:='Import der Drehungen von Rxyz aus';
	phrExportationRotationsActive:P:='Export der Drehungen von Rxyz an';
	phrExportationRotationsInactive:P:='Export der Drehungen von Rxyz aus';
	phrSupprimerAntecedents:P:='Löschen für #1 die Bilder von: #2';
	phrChangerDessin:P:='Zeichnungwechsel von #1, Besonderheiten: #2';{SH}

{#pragma phrases pour fourniture de texte}
  phrTexteFigure:P:='Text der Figur';
	phrLigneCreation:P:='Erzeugungssatz von #1';
	phrLigneCreationAuDelaDe:P:='Erzeugungssätze nach #1';
	phrDernierLibreBouge:P:='Name des letzten bewegten freien Objektes';
	phrNomPilotableAuClavier:P:='Name des mit der Tastatur steuerbaren Objektes';

	phrBisObjetDessinable:P:='Darstellbares Objekt #1, Besonderhaiten: #2';{Ne pas utiliser Zeichnenbares à cause de phrDessiner}
	phrBisSphere:P:='#4 Kugeloberfläche mit Zentrum #2 und Radius #3 (Längenmass #1)';

	MotBlanc:P:='weiss';
	MotNoir:P:='schwarz';
	MotGris:P:='grau';
	MotGrisFonce:P:='dunkel grau';
	MotRose:P:='rosa';
	MotRoseFonce:P:='dunkel rosa';
	MotRouge:P:='rot';
	MotRougeFonce:P:='dunkel rot';
	MotCiel:P:='himmelblau';
	MotCielFonce:P:='dunkel himmelblau';
	MotBleu:P:='blau';
	MotBleuFonce:P:='dunkelblau ';
	MotJaune:P:='gelb';
	MotJauneFonce:P:='dunkel gelb';
	MotVert:P:='grün';
	MotVertFonce:P:='dunkel grün';
	MotMarqueNonDessinee:P:='nicht gezeichnete Markierung';
	MotNomNonDessine:P:='nicht gezeichneter Name';
	MotTirete:P:='gestrichelt';
	MotTraitEpais:P:='dicke Linie';
	MotNonGradue:P:='nicht graduiert';
	MotChiffre:P:='mit numerischer Beschriftung';
	MotQuadrille:P:='mit Gitterlinien';
	motOpaque:P:='undurchsichtig';
	MothHorizontal:P:='horizontale Schraffur';
	MothVertical:P:='vertikale Schraffur';
	MothDiagonal:P:='diagonale Schraffur';
	MothDiagonalInverse:P:='inverse diagonale Schraffur';
	MotNonDessine:P:='nicht gezeichnet';
	MotPointsLies:P:='verbundene Punkte';
	MotEspace:P:='Leertaste';
	MotDegre:P:='Grad';
	MotRadian:P:='Bogenmass';
	MotModifiable:P:='veränderbar';
	MotNonModifiable:P:='nicht veränderbar';
	MotRelatifFenetre:P:='/ Fenster';
	MotRelatifArc:P:='/ Kreisbogen';
	MotRelatifCercle:P:='/ Kreis';
	MotRelatifSegment:P:='/ Strecke';
	MotRelatifRepereDemiDroite:P:='/ Koordinatensystem der Halbgeraden';
	MotRelatifUxyz:P:='/ Uxyz';
	MotEnBoucle:P:='mit Iterationsschleife';
	MotRelatifRepereDroite:P:='/ Koordinatensystem der Geraden';
	MotOuvert:P:='offen';
	MotFerme:P:='abgeschlossen';{OR}
	MotDessine:P:='gezeichnet';
	MotPointsNonLies:P:='nicht verbundene Punkte';
	MotPointsFins:P:='dünne Punkte';
	MotMarqueFine:P:='dünne Marke';
	MotMarqueEpaisse:P:='dicke Marke';
	motNomAuDessus:P:='Name oben';
	motNomAuDessous:P:='Name unten';
	motNomAdroite:P:='Name rechts';
	motNomAgauche:P:='Name links';
	motLargeurImage:P:='Breite des Bildes';
	motUniteUxyz:P:='Einheitsstrecke Uxyz';
	MotNoirEtBlanc:P:='schwarz und weiss';
	MotCouleur:P:='Farbe';
	MotPoint:P:='Punkt';
	MotDemiDroite:P:='Halbgerade';
	MotDroite:P:='Gerade';
	MotSegment:P:='Strecke';
	MotCourbe:P:='Kurve';
	MotCercle:P:='Kreis';
	MotArc:P:='Kreisbogen';
	MotRepere:P:='Koordinatensystem';
	MotNombreReel:P:='reelle Zahl';
	Motvecteur:P:='Vektor';
	MotFonction:P:='Funktion';
	MotTransformation:P:='Abbildung';
	MotPlan:P:='Ebene';
	MotPolygoneConvexe:P:='konvexes Vieleck';
	MotAffichage:P:='Anzeige';
  MotSphere:P:='Kugeloberfläche';
  MotCone:P:='Kegel';
  MotAvec:P:='mit';
	MotSans:P:='ohne';
  MotTroncDeCone:P:='Kegelstumpf';
  MotCylindre:P:='Zylinder';
  MotPolyedreConvexe:P:='konvexes Polyeder';
  MotSuite:P:='Folge';
  MotMain:P:='Hand';
  MotUniteDeLongueur:P:='Längenmass';
  MotCommande:P:='Befehl';
  MotFonctionA2Variables:P:='Funktion von 2 Variablen';
  MotFonctionA3Variables:P:='Funktion von 3 Variablen';
  MotPatronPolyedre:P:='Netz eines Polyeders';
  MotCalotteSpherique:P:='Kugelhaube';{PS actuellement inutilisé}
  MotVectoriseCouleur:P:='farbiges Vektorenbild';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='schwarz-weisses Vektorenbild';{type de copie :}
  MotPointParPointCouleur:P:='Punktweise und farbig';{type de copie :}
  MotPointLiePilote1:P:='Schichtenlinien des ersten Parameters';
  MotPointLiePilote2:P:='Schichtenlinien des zweiten Parameters';
{
#pragma  *****************************************
#pragma  ***  TABLE DE CHAINES POUR LES MENUS  ***
#pragma  *****************************************
}
	cm_Creer:P:='&Erzeugen';
		cm_Point:P:='&Punkt';
			cm_PointMobile:P:='&Freier Punkt';
				cm_PointLibre:P:='Im &Raum';
				cm_PointACoordonneesEntieres:P:='Mit gan&zzahligen Koordinaten';
				cm_PointMobileSurSegment:P:='Auf einer &Strecke';
				cm_PointMobileSurdemiDroite:P:='Auf einer &Halbgeraden';
				cm_PointMobileSurDroite:P:='Auf einer &Geraden';
				cm_PointMobileSurCercle:P:='Auf einem &Kreis';
				cm_PointMobileSurArc:P:='Auf einem Kr&eisbogen';
				cm_PointaAbscisseEntiere:P:='Mit ganzzahliger &Abszisse';
				cm_PointMobileDansPlan:P:='In einer E&bene';
				cm_pointLibreDansPolygone:P:='In einem &Vieleck';
				cm_pointLibreSurSphere:P:='Auf einer K&ugeloberfläche';
			cm_pointRepere:P:='Punkt in einem &Koordinatensystem';
				cm_pointRepereEspace:P:='Im &Raum';
				cm_PointReperedansPlan:P:='In einer &Ebene';
				cm_PointRepereSurDroite:P:='Auf einer &Geraden';
				cm_PointRepereSurDemiDroite:P:='Auf einer &Halbgeraden';
			cm_InterDroites:P:='S&chnittpunkt Gerade-Gerade';
			cm_interDroitePlan:P:='Sc&hnittpunkt Gerade-Ebene';
			cm_InterDroiteCercle:P:='Sch&nittpunkt Gerade-Kreis';{sous-menu dans les GPchaines}
			cm_InterCercles:P:='Schni&ttpunkt Kreis-Kreis';{sous-menu dans les GPchaines}
			cm_InterDroiteSphere:P:='Schnitt&punkt Gerade-Kugeloberfläche';
				cm_InterDroiteSphere2pts:P:='&Zwei Punkte';
				cm_InterDroiteSphere1pt:P:='Z&weiter Punkt';
			cm_Milieu:P:='&Mittelpunkt';
			cm_Centre:P:='&Besondere Punkte';{sous-menu dans les GPchaines}
			cm_Barycentre:P:='&Schwerpunkt';
			cm_Transformes:P:='B&ildpunkt bei';
				cm_ParPredefinie:P:='&Schon erzeugter Abbildung';
				cm_ParSymetrieAxiale:P:='&Geradenspiegelung';
				cm_ParSymetrieCentrale:P:='&Punktspiegelung';
				cm_ParTranslation:P:='&Verschiebung (Vektor)';
				cm_ParTranslationPointImage:P:='Ve&rschiebung (Punkt-Bildpunkt)';
				cm_parRotationAxeAngle:P:='&Drehung (Achse-Winkel)';
				cm_ParHomRapport:P:='&Zentrische Streckung (Zentrum-Streckfaktor)';
				cm_ParHomImage:P:='Ze&ntrische Streckung (Zentrum, Punkt-Bildpunkt)';
				cm_ParSymetriePlane:P:='&Ebenespiegelung';
				cm_ParProjectionOrthogonaleSurPlan:P:='&Orthogonalprojektion auf eine Ebene';
				cm_ParProjectionOrthogonaleSurDroite:P:='Or&thogonalprojektion auf eine Gerade';
				cm_parProjectionSurPlanParallelementADroite :P:='Pro&jektion auf eine Ebene, parallel zu einer Geraden';
{#pragma -----------------------------------------------------------}
		cm_Ligne:P:='&Linie';
			cm_Droite:P:='&Gerade(n)';
				cm_Droites2pts:P:='&Durch zwei Punkte';
				cm_Parallele:P:='&Parallel zu';
				cm_droitePerpendiculaireAplan:P:='S&enkrecht zu einer Ebene';
				cm_droitePerpendiculaireAdroite:P:='&Senkrecht zu einer Geraden';
				cm_droiteInterPlans:P:='S&chnitt Ebene-Ebene';
				cm_Bissectrice:P:='&Winkelhalbierende';
				cm_DroiteImage:P:='&Bild einer Geraden';
				cm_DroiteVecteurDirecteur:P:='P&unkt und Richtungsvektor';
				cm_DroiteAvecRepere:P:='&Mit Koordinatensystem';
				cm_droiteNommeeDeuxPoints:P:='Du&rch zwei Punkte gehend, benannt';
			cm_DemiDroite:P:='&Halbgerade(n)';{sous-menu dans les GPchaines}
			cm_Segment:P:='&Strecke(n)';{sous-menu dans les GPchaines}
			cm_polygoneGE:P:='Konvexes &Vieleck';
				cm_PolygoneConvexeParSommets:P:='&Durch seine Eckpunkte';
				cm_sectionPlanPolyedre:P:='&Schnitt eines Polyeders mit einer Ebene';
				cm_polygoneImage:P:='&Bild eines Vielecks';
				cm_polygoneRegulier:P:='&Regelmässiges Vieleck';
				cm_polygoneEnveloppe:P:='Konvexe &Hülle';
			cm_Cercle:P:='&Kreis';
				cm_CerPlanCentreRayon:P:='Durch Ebene, Mittelpunkt und &Radius';
				cm_cerAxePoint:P:='Durch &Achse und Kreispunkt';
				cm_CerPlancentrePoint:P:='Durch Ebene, Mittelpunkt und &Kreispunkt';
				cm_CerCirconscrit:P:='&Umkreis';
				cm_CerInscrit:P:='&Inkreis';
				cm_interPlanSphere:P:='&Schnitt Ebene-Kugeloberfläche';
				cm_cercleInterSpheres:P:='Schnitt &zwei Kugeloberflächen';
			cm_ArcAxeOrigineExtremite:P:='Kreis&bogen';
			cm_Courbe:P:='K&urve';
				cm_courbeParametree:P:='&Parametrische Kurve';
				cm_CourbeLieu:P:='&Ortskurve eines Punktes';
				cm_grapheFonction:P:='&Graph einer Funktion';
			cm_maillage:P:='&Maschennetz';
				cm_grapheFonctionA2variables:P:='&Graph einer Funktion von 2 Variablen';
				cm_lieuA2pilotes:P:='&Ort eines Punktes mit 2 Steuerobjekten';
{#pragma -----------------------------------------------------------}
	cm_Plan:P:='&Ebene';
		cm_PlanParallele:P:='&Parallel zu einer Ebene';
		cm_PlanPerpendiculaire:P:='&Senkrecht zu einer Geraden';
		cm_PlanMediateur:P:='Mitt&elsenkrechte Ebene einer Strecke';
		cm_planEquation:P:='Du&rch eine Gleichung';
		cm_planRepere:P:='&Mit Koordinatensystem';
		cm_planParalleleA2droites:P:='P&arallel zu zwei Geraden';
		cm_planNommeTroisPoints:P:='Durch drei Punkte, &benannt';
		cm_planPointdroite:P:='&Durch Punkt und Gerade';
		cm_planDeuxDroites:P:='D&urch zwei Geraden';
{#pragma -----------------------------------------------------------}
	cm_Transformation:P:='&Abbildung';
		cm_SymetriePlane:P:='&Ebenespiegelung';
		cm_SymetrieAxiale:P:='&Geradenspiegelung';
		cm_SymetrieCentrale:P:='&Punktspiegelung';
		cm_Translation:P:='&Verschiebung (Vektor)';
		cm_TranslationPointImage:P:='Ve&rschiebung (Punkt-Bildpunkt)';
		cm_RotAngleNum:P:='&Drehung (Achse-Winkel)';
		cm_RotAxePointImage:P:='Dre&hung (Achse und zwei Punkte)';
		cm_HomothetieDefinieParRapport:P:='&Zentrische Streckung (Zentrum-Streckfaktor)';
		cm_HomothetieDefinieParImage:P:='Zentrische &Streckung (Zentrum, Punkt-Bildpunkt)';
		cm_Composee:P:='Ver&kettung zweier Abbildungen';
{#pragma -----------------------------------------------------------}
		cm_Numerique:P:='&Numerisch';
			cm_VariableEntiere:P:='Fr&eie ganze Variable in einem Intervall';
			cm_VariableReelle:P:='&Freie reelle Variable in einem Intervall';
			cm_VariableEntierelibre:P:='Fre&ie ganze Variable';
			cm_VariableReelleLibre:P:='F&reie reelle Variable';
			cm_CalculGeometrique:P:='&Geometrische Berechnung';
				cm_CalRayonCercle:P:='&Radius eines Kreises';
				cm_CalAireTriangle:P:='&Flächeninhalt eines Dreiecks';
				cm_CalDistancePointDroite:P:='&Entfernung Punkt-Gerade';
				cm_CalDistancePointPlan:P:='E&ntfernung Punkt-Ebene';
				cm_CalAireConvexe:P:='F&lächeninhalt eines konvexen Körpers';
				cm_CalAngleGeometrique:P:='&Grösse eines Winkels';
				cm_CalVolumeSolide:P:='&Volumen eines Körpers';
				cm_CalAbscissePointSurDroite:P:='&Abszisse eines Punktes auf einer Geraden';
				cm_CalAbscissePointEspace:P:='&x-Koordinate eines Punktes im Raum';
				cm_CalOrdonneePointEspace:P:='&y-Koordinate eines Punktes im Raum ';
				cm_calCotePointEspace:P:='&z-Koordinate eines Punktes im Raum ';
				cm_CalAbscisseVecteur:P:='x-K&oordinate eines Vektors';
				cm_CalOrdonneeVecteur:P:='y-Koor&dinate eines Vektors';
				cm_CalCoteVecteur:P:='z-Koord&inate eines Vektors';
				cm_perimetrePolygone:P:='&Umfang eines Vielecks';
			cm_CalculAlgebrique:P:='&Algebraische Berechnung';
      cm_Fonction:P:='&Numerische Funktion';{sous-menu dans les GPchaines}
			cm_suiteNonRecurrente:P:='&Folge (nicht rekursiv definiert)';
			cm_suiteRecurrenteDordre1:P:='F&olge (rekursiv definiert mit Anfangsglied)';
			cm_suiteRecurrenteDordre2:P:='Fo&lge (rekursiv definiert mit zwei Anfangsgliedern)';
			cm_indicePremierNul:P:='&Inde&x des ersten nullwertigen Gliedes einer Folge';
{#pragma -----------------------------------------------------------}
		cm_Repere:P:='&Koordinatensystem';
		cm_UniteDeLongueur:P:='Län&genmass';
		cm_Vecteur:P:='&Vektor';
			cm_Calculvectoriel:P:='Vektorieller &Ausdruck';
			cm_VecteurRepere:P:='Durch seine &Koordinaten';
{#pragma -----------------------------------------------------------}
		cm_solide:P:='Kö&rper';
			cm_polyedre:P:='Konvexes &Polyeder';
				cm_polyedreConvexe:P:='&Durch seine Eckpunkte';
				cm_InterPolyedreDemiEspace:P:='&Schnitt Polyeder-Halbraum';
				cm_InterPolyedres:P:='S&chnitt Polyeder-Polyeder';
				cm_polyedreImage:P:='&Bild eines Polyeders';
				cm_prismeRegulier:P:='&Regelmässiges Prisma';
				cm_pyramideReguliere:P:='R&egelmässige Pyramide';
				cm_polyedreEnveloppe:P:='Konvexe &Hülle';
			cm_sphereCentreRayon:P:='&Kugeloberfläche';
			cm_cylindreAxeRayon:P:='&Zylinder';
			cm_cone:P:='K&egel';
			cm_troncDeCone:P:='Kegel&stumpf';
			cm_calotteSpherique:P:='K&ugelstumpf';
			cm_patronPolyedre:P:='&Netz eines Polyeders';
{#pragma -----------------------------------------------------------}
		cm_Affichage:P:='An&zeige';
			cm_F9ScalaireDejaDefini:P:='&Wert einer schon erzeugten numerischen Variablen';
			cm_affichageLongueurSegment:P:='&Länge einer Strecke';
			cm_F9CoordonneesPoint:P:='&Koordinaten eines Punktes';
			cm_AffichageEquationPlan:P:='&Gleichung einer Ebene';
      cm_affichageTexte:P:='&Text';
{#pragma -----------------------------------------------------------}
		cm_Commande:P:='&Befehl';
			cm_ComCreationIterative:P:='&Iterative Erzeugung';
			cm_ComDessin:P:='&Zeichnung im Ganzen';
			cm_ComDessinParEtapes:P:='Z&eichnung in Etappen';
			cm_ComTrace:P:='&Spur';
			cm_ComAffectation:P:='&Direkte Zuweisungen';
			cm_ComPosition:P:='&Gespeicherte Zuweisungen';
			cm_ComAleatoire:P:='Z&ufällige Zuweisungen';
			cm_comChangementDeVue:P:='Die Ansicht &wechseln';
				cm_ComVueMemorisee:P:='&Durch Speicherung';
				cm_comPlanDeFace:P:='D&urch Auswahl einer Ebene von Vorne';
				cm_comRotationRelative:P:='Du&rch eine relative Drehung';
				cm_comRotationAbsolue:P:='Dur&ch eine absolute Drehung';
			cm_ComTraceALaDemande:P:='S&pur nach Wahl';
			cm_ComSelection:P:='S&teuerung mit der Tastatur';
			cm_ComRepetition:P:='für &Befehlewiederholung';
			cm_ComNettoyageTraces:P:='Spur-&Modus beenden';
			cm_comProjectionOblique:P:='P&arametrische Parallelprojektion';
      cm_comTableauDeValeurs:P:='We&rtetabelle';
{#pragma -----------------------------------------------------------}
	cm_Piloter:P:='&Steuern';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Afficher:P:='&Anzeigen';
		cm_SelectionTraces:P:='&Objektwahl für Spur';
		cm_ModeTrace:P:='&Spur-Modus (an/aus)';
		cm_ModeTraceAlaDemande:P:='S&pur-nach-Wahl-Modus (an/aus)';
		cm_Rappel:P:='&Erinnerungen (F2)';
		cm_Texte:P:='&Kommentar (F3)';
		cm_Lettres:P:='&Namen der Punkte anzeigen (Shift N)';
		cm_SeparerLettres:P:='N&amen der Punkte trennen (Shift S)';
		cm_OxyDessine:P:='Koordinatensystem &Rxyz angezeigt (Shift R)';
		cm_FilDeFer:P:='Kanten&modell';
		cm_PartiesCacheesEnPointille :P:='Versteckte &Teile punktiert';
		cm_ModeDeLoin:P:='&Dicke Linien (an/aus)';
		cm_ZoomIn:P:='&Vergrössern (>)';
		cm_ZoomOut:P:='Verk&leinern (<)';
		cm_vuePlanIsole:P:='&Isolierte Ebene';
{#pragma -----------------------------------------------------------}
	cm_Divers:P:='&Verschiedenes';
		cm_Style:P:='&Stilkasten';
		cm_LimiteCadre:P:='&Zeichnungen begrenzen';
		cm_Decadrer:P:='Z&eichnungen nicht begrenzen';
		cm_ModifierDupliquer:P:='&Verändern/verdoppeln (Ctrl M)';
		cm_RepeteCommandeEnCours:P:='&Wiederholen (Ctrl B)';
		cm_RetraitObjet:P:='&Löschen';
		cm_Renommer:P:='&Umbenennen';
		cm_Historique:P:='Entwicklungs&geschichte der Figur';
		cm_Filtrer:P:='&Filtrieren';{sous-menu dans les GPchaines}
		cm_Proteger:P:='S&chützen';
		cm_DeProteger:P:='Sc&hutz aufheben';
		cm_ModifierMenus:P:='&Menüs verändern';
		cm_creerPrototype:P:='&Prototyp erzeugen';
{#pragma -----------------------------------------------------------}
	cm_Editer:P:='&Bearbeiten';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Vue:P:='A&nsichten';
		cm_vueInitiale:P:='&Ursprüngliche Ansicht(CTRL-F1)';
		cm_oyzDeFace:P:='&Standardansicht mit oyz von Vorne (F7)';
		cm_oxyDeFace:P:='S&tandardansicht mit oxy von Vorne (F8)';
		cm_ozxDeFace:P:='St&andardansicht mit ozx von Vorne (F9)';
		cm_planDeFace:P:='Ans&icht mit einer anderen Ebene von Vorne';
		cm_planDeFaceMaintenu:P:='V&orne Ebene von Vorne behalten';
		cm_vuePrecedente:P:='&Vorausgehende Ansicht (F11)';
		cm_vueSuivante:P:='&Nachfolgende Ansicht (F12)';
		cm_projectionOblique:P:='&Parallelprojektion';
		cm_parametresProjection:P:='P&rojektionsparameter';
{#pragma -----------------------------------------------------------}
	cm_Prototype:P:='&Objekt nach Prototyp';

{************************************************************************
***  TABLE DE CHAINES POUR LES PHRASES D''INVITE ***}
	phrInvCote:P:='z-Koordinate:';
	phrInvPolyedreAntecedent:P:='Ursprüngliches Polyeder:';
	phrInvPolyedreImage:P:='Bild dieses Polyeders:';
	phrInvNomDeLaCalotte:P:='Name der Kugelstumpf:';
	phrInvNomDuPerimetre:P:='Name des Umfangs:';
	phrInvPremiereSphere:P:='Erste Kugeloberfläche:';
	phrInvDeuxiemeSphere:P:='Zweite Kugeloberfläche:';
	phrInvPremierPlan:P:='Erste Ebene:';
	phrInvDeuxiemePlan:P:='Zweite Ebene:';
	phrInvPlanPassantPar:P:='Ebene durch:';
	phrInvNomDuPlan:P:='Name der Ebene:';
	phrInvDeuxiemePolyedre:P:='Zweites Polyeder:';
	phrInvPolygoneAntecedent:P:='Ursprüngliches Vieleck:';
	phrInvPolygoneImage:P:='Bild dieses Vielecks:';
	phrInvVecteurDirecteur:P:='Richtungvektor:';
	phrInvTroisiemeVecteur:P:='Dritter Vektor:';
	phrInvNomDuPlanAvecRepere:P:='Ebene (3 Punkte oder mit Koordinatensystem):';
	phrInvPlanAmettreDeFace:P:='Diese Ebene nach vorne bringen:';
	phrInvNomIntersection:P:='Name der Schnitt:';
	phrInvPremierPolyedre:P:='Erstes Polyeder:';
	phrInvNomDuPolyedre:P:='Name des Polyeders:';
	phrInvBornesPourLeDessin:P:='Schranken für die Zeichnung:';
	phrInvEtPerpendiculaireAuPlan:P:='und senkrecht zu der Ebene:';
	phrInvEtParalleleAuPlan:P:='und parallel zu der Ebene:';
	phrInvExpressionDeLaCoteZ:P:='Ausdruck der Höhenkoordinate Z:';
	phrInvPointDuPremierDemiPlan:P:='Punkt der ersten Halbebene:';
	phrInvPointDuDeuxiemeDemiPlan:P:='Punkt der zweiten Halbebene:';
	phrInvNomDuConvexe:P:='Name des konvexen Körpers:';
	phrInvNomDeLaSphere:P:='Name der Kugeloberfläche:';
	phrInvNomDuVolume:P:='Name des Volumen:';
	phrInvNomDuSolide:P:='Name des Körpers:';
	phrInvPlanFrontiere:P:='Grenzebene:';
	phrInvPointDuDemiEspace:P:='Punkt des Halbraumes:';
	phrInvNomDeLaCote:P:='Name der Koordinate:';
	phrInvVecteurAxial:P:='Achsenvektor:';
	phrInvAbscisseVersLavant:P:='x-Koordinate (+ nach vorne):';
	phrInvOrdonneeVersLaDroite:P:='y-Koordinate (+ nach rechts):';
	phrInvCoteVersLeHaut:P:='z-Koordinate (+ nach oben):';
	phrInvNombreDetapes:P:='Anzahl der Etappen (1 bis 50):';
	phrInvCoefficientDouverture:P:='Eröffnungsfaktor (0 bis 1):';
	phrInvNomDuPatron:P:='Name des Netzes:';
	phrInvSegmentAxial:P:='Achse (Strecke):';
	phrInvNomDuCylindre:P:='Name des Zylinders:';
	phrInvPlanTroisPoints:P:='Ebene (3 Punkte):';
	phrInvAbscisseDuProjete:P:='x-Koordinate des Ergebnisses (-2 bis 2):';
	phrInvOrdonneeDuProjete:P:='y-Koordinate des Ergebnisses (-2 bis 2):';
	phrInvSommetDuCone:P:='Spitze des Kegels:';
	phrInvCentreDeLaBase:P:='Mittelpunkt der Grundfläche:';
	phrInvRayonDeLaBase:P:='Radius der Grundfläche:';
	phrInvNomDuCone:P:='Name des Kegels:';
	phrInvCentreDeLaBase1:P:='Mittelpunkt der Grundfläche 1:';
	phrInvCentreDeLaBase2:P:='Mittelpunkt der Grundfläche 2:';
	phrInvRayonDeLaBase1:P:='Radius der Grundfläche 1:';
	phrInvRayonDeLaBase2:P:='Radius der Grundfläche 2:';
	phrInvNomDuTroncDeCone:P:='Name des Kegelstumpfes:';
	phrInvNomDuPrisme:P:='Name des Prismas:';
	phrInvNomDeLaPyramide:P:='Name der Pyramide:';
	phrInvUnSommetDeLaBase:P:='Für die Grundfläche, Name eines Ecks:';
	phrInvListePourPolyedreEnveloppe:P:='Liste von Punkten, Vielecken oder Polyedern:';
	phrInvListePourPolygoneEnveloppe:P:=' Liste von Punkten oder Vielecken:';
	phrInvNombreDeValeurs:P:='Anzahl der Werte:';
	phrInvBornesPourLaVariable1:P:='Schranken für die Variable 1:';
	phrInvBornesPourLaVariable2:P:='Schranken für die Variable 2:';
	phrInvNomDuPremierPilote :P:='Name des ersten Steuerobjektes:';
	phrInvNomDuSecondPilote:P:='Name des zweiten Steuerobjektes:';
	phrInvNomDuLieu:P:='Name des Ortes:';
 	phrUniteUxyz:P:='Längenmass Uxyz';

{TABLE DE CHAINES POUR LES TITRES ET COMMENTAIRES}

{PHRASES TITRES POUR LES POINTS}
 	BasePhrTit+cm_PointLibre:P:='Freier Punkt im Raum';
	BasePhrTit+cm_PointMobileDansPlan:P:='Freier Punkt in einer Ebene';
	BasePhrTit+cm_PointLibreDansPolygone:P:='Freier Punkt in einem Vieleck';{?}{à l'intérieur de}
	BasePhrTit+cm_PointLibreSurSphere:P:='Freier Punkt auf einer Kugeloberfläche';

	BasePhrTit+cm_PointRepereEspace:P:='Punkt mit Koordinaten im Raum';
	BasePhrTit+cm_PointReperedansPlan:P:='Punkt mit Koordinaten in einer Ebene';
	BasePhrTit+cm_PointRepereSurDroite:P:='Punkt mit Koordinate auf einer Geraden';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Punkt mit Koordinate auf einer Halbgeraden';

	BasePhrTit+cm_InterDroitePlan:P:='Schnittpunkt Gerade-Ebene';
	BasePhrTit+cm_InterDroiteSphere2pts:P:='Schnittpunkte Gerade-Kugeloberfläche (2 Punkte)';
	BasePhrTit+cm_InterDroiteSphere1pt:P:='Schnittpunkt Gerade-Kugeloberfläche (2° Punkt)';

	BasePhrTit+cm_ParSymetriePlane:P:='Bilder bei einer Ebenespiegelung';
	BasePhrTit+cm_ParRotationAxeAngle:P:='Bilder bei einer Drehung (Achse-Winkel)';
	BasePhrTit+cm_ParProjectionOrthogonaleSurDroite:P:='Bilder bei einer Orthogonalprojektion auf eine Gerade';
	BasePhrTit+cm_ParProjectionOrthogonaleSurPlan:P:='Bilder bei einer Orthogonalprojektion auf eine Ebene';
	BasePhrTit+cm_ParProjectionSurPlanParallelementADroite:P:='Bilder bei einer Projektion auf eine Ebene, parallel zu einer Geraden';

{PHRASES TITRES POUR LES LIGNES}
	BasePhrTit+cm_Parallele:P:='Gerade parallel zu einer Geraden';
	BasePhrTit+cm_DroitePerpendiculaireAdroite:P:='Gerade senkrecht zu einer Geraden';
	BasePhrTit+cm_DroitePerpendiculaireAplan:P:='Gerade senkrecht zu einer Ebene';
	BasePhrTit+cm_DroiteInterPlans:P:='Schnittgerade von 2 Ebenen';
	BasePhrTit+cm_DroiteVecteurDirecteur:P:='Gerade durch Punkt und Richtungsvektor';
	BasePhrTit+cm_CerPlanCentreRayon:P:='Kreis durch Ebene, MittelPunkt und Radius';
	BasePhrTit+cm_CerAxePoint:P:='Kreis durch Achse und Punkt';
	BasePhrTit+cm_CerPlanCentrePoint:P:='Kreis durch Ebene, MittelPunkt und Punkt';
	BasePhrTit+cm_InterPlanSphere:P:='Schnitt Kugeloberfläche-Ebene';
	BasePhrTit+cm_CercleInterSpheres:P:='Schnitt 2 Kugeloberflächen';
	BasePhrTit+cm_ArcAxeOrigineExtremite:P:='Kreisbogen';
	BasePhrTit+cm_PolygoneConvexeParSommets:P:='Konvexes Vieleck, mit seinen Ecken';
	BasePhrTit+cm_SectionPlanPolyedre:P:='Schnitt eines Polyeders mit einer Ebene';
	BasePhrTit+cm_PolygoneImage:P:='Bild eines Vielecks ';
	BasePhrTit+cm_PolygoneRegulier:P:='Regelmässiges Vieleck';
	BasePhrTit+cm_PolygoneEnveloppe:P:='Vieleck als konvexe Hülle';
	BasePhrTit+cm_grapheFonctionA2variables:P:='Graph einer Funktion von 2 Variablen';
	BasePhrTit+cm_lieuA2pilotes:P:='Ort eines Punktes mit 2 Steuerobjekten';

{PHRASES TITRES POUR LES PLANS}
	BasePhrTit+cm_PlanParallele:P:='Parallele Ebene';
	BasePhrTit+cm_PlanPerpendiculaire:P:='Senkrechte Ebene';
	BasePhrTit+cm_PlanEquation:P:='Ebene durch eine Gleichung';
	BasePhrTit+cm_PlanRepere:P:='Ebene mit Koordinatensystem';
	BasePhrTit+cm_PlanMediateur:P:='Mittelsenkrechte Ebene';
	BasePhrTit+cm_PlanParalleleA2droites:P:='Ebene parallel zu 2 Geraden';
	BasePhrTit+cm_PlanNommeTroisPoints:P:='Benannte Ebene durch 3 Punkte';
	BasePhrTit+cm_PlanPointDroite:P:='Ebene durch Punkt und Geraden';
	BasePhrTit+cm_PlanDeuxDroites:P:='Ebene durch zwei Gerade';

{PHRASES TITRES POUR LES TRANSFORMATIONS}
	BasePhrTit+cm_SymetriePlane:P:='Ebenespiegelung';
	BasePhrTit+cm_RotAngleNum:P:='Drehung (Achse, Winkel)';
	BasePhrTit+cm_RotAxePointImage:P:='Drehung (Achse, zwei Punkte)';

{PHRASES TITRES POUR LE NUMERIQUE}
	BasePhrTit+cm_CalDistancePointPlan:P:='Entfernung Punkt-Ebene';
	BasePhrTit+cm_CalVolumeSolide:P:='Volumen eines Körpers';
	BasePhrTit+cm_CalAireConvexe:P:='Flächeninhalt eines Konvexen';
	BasePhrTit+cm_CalAbscissePointEspace:P:='x-Koordinate eines Punktes im Raum';
	BasePhrTit+cm_CalOrdonneePointEspace:P:='y-Koordinate eines Punktes im Raum ';
	BasePhrTit+cm_calCotePointEspace:P:='z-Koordinate eines Punktes im Raum ';
	BasePhrTit+cm_CalCoteVecteur:P:='z-Koordinate eines Vektors';
	BasePhrTit+cm_PerimetrePolygone:P:='Umfang eines Vielecks';

{PHRASES TITRES POUR LES SOLIDES}
	BasePhrTit+cm_PolyedreConvexe:P:='Konvexes Polyeder';
	BasePhrTit+cm_InterPolyedreDemiEspace:P:='Schnitt Polyeder-Halbraum';
	BasePhrTit+cm_PolyedreImage:P:='Bild eines Polyeders';
	BasePhrTit+cm_InterPolyedres:P:='Schnitt 2 Polyedern';
	BasePhrTit+cm_SphereCentreRayon:P:='Kugeloberfläche (Mittelpunkt, Radius)';
	BasePhrTit+cm_PatronPolyedre:P:='Netz eines Polyeders';
	BasePhrTit+cm_CylindreAxeRayon:P:='Zylinder (Achse, Radius)';
	BasePhrTit+cm_Cone:P:='Kegel (Spitze, Grundfläche)';
	BasePhrTit+cm_TroncDeCone:P:='Kegelstumpf (Radien und Mittelpunkte der Basen)';
	BasePhrTit+cm_CalotteSpherique:P:='Schnitt Kugeloberfläche-Halbraum';
	BasePhrTit+cm_PrismeRegulier:P:='Regelmässiges Prisma';
	BasePhrTit+cm_PyramideReguliere:P:='Regelmässige Pyramide';
	BasePhrTit+cm_PolyedreEnveloppe:P:='Polyeder als konvexe Hülle';

{PHRASES TITRES POUR LES AFFICHAGES}
	BasePhrTit+cm_AffichageEquationPlan:P:='Anzeige einer Gleichung einer Ebene';

{PHRASES TITRES POUR LES COMMANDES}
	BasePhrTit+cm_ComVueMemorisee:P:='Befehl für die Speicherung einer Ansicht';
	BasePhrTit+cm_ComPlanDeFace:P:='Befehl um eine Ebene von Vorne zu sehen';
	BasePhrTit+cm_ComRotationRelative:P:='Befehl für eine relative Drehung';
	BasePhrTit+cm_ComRotationAbsolue:P:='Befehl für eine absolute Drehung';
	BasePhrTit+cm_ComProjectionOblique:P:='Befehl für die Parallelprojektion';

{PHRASES TITRES POUR LES AUTRES MENUS}
	BasePhrTit+cm_LimiteCadre:P:='Zeichnungen zu einem Konvexen Körper einschränken';
	BasePhrTit+cm_ParametresProjection:P:='Parameter für die Parallelprojektion';
	BasePhrTit+cm_PlanDeFace:P:='Ansicht mit einer Ebene von Vorne';
	BasePhrTit+cm_VuePlanIsole:P:='Ansicht einer isolierten Ebene';

{FIN DES PHRASES A TRADUIRE^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^}
{PHRASES DE TEST}
  phrTestExistenceDeGenre:P:='Test: Existenz eines Objektes #1 mit der Sorte #2';
	phrTestExistenceAvecAntecedents:P:='Test: Existenz eines Objektes #1 mit #2 in seinen Urbildern';
  phrTestExistenceValeurEgaleA:P:='Test: Existenz eines Objektes dessen Wert gleich zu dem Wert von #1 ist';
  phrTestExistenceValeurEgaleAPrecision:P:='Test: Existenz eines Objektes dessen Wert gleich zu dem Wert von #1 ist (Toleranz: #2)';
  phrTestExistenceEgaleA:P:='Test: Existenz eines Objektes gleich zu #1';
  phrTestExistenceEgaleAPrecision:P:='Test: Existenz eines Objektes gleich zu #1 (Toleranz: #2)';
	phrTestExistenceAvecCode:P:='Test: Existenz eines Objektes #1, #2';
	phrTestExistence:P:='Test: Existenz eines Objektes #1';
  phrTestMemesAntecedentsDirects:P:='Test: #1 und #2 haben die selben direkten Urbilder';
  phrTestEgaliteDesValeursDesFonctions:P:='Test: Gleichheit der Werten der Funktionen #1 und #2 auf #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Test: Gleichheit der Werten der Funktionen #1 und #2 auf #3,#4 (Toleranz: #5)';
	phrTestEgaliteDesFonctions:P:='Test: Gleichheit der Funktionen #1 und #2 auf #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Test: Gleichheit der Funktionen #1 und #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Test: Gleichheit der Werten der Folgen #1 et #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Test: Gleichheit der Werten der Folgen #1 et #2 auf #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Test: Gleichheit der Folgen #1 et #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesSuites:P:='Test: Gleichheit der Folgen #1 et #2 auf #3,#4';
	phrTestEgaliteDesValeursPrecision:P:='Test: Gleichheit der Werten von #1 und #2 (Toleranz: #3)';
	phrTestEgaliteDesValeurs:P:='Test: Gleichheit der Werten von #1 und #2';
	phrTestEgaliteDesObjetsPrecision:P:='Test: Gleichheit von #1 und #2 (Toleranz: #3)';
	phrTestEgaliteDesObjets:P:='Test: Gleichheit von #1 und #2';
  phrTestOrdreCroissantDesValeursDesNombres:P:='Test: Wert von #1 kleiner als Wert von #2';
  phrTestOrdreCroissantDesNombres:P:='Test: #1 kleiner als #2';
	phrTestValeurDuPointSurValeurDe:P:='Test: Wert des Punktes #1 auf Wert von #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Test: Wert des Punktes #1 auf Wert von #2 (Toleranz: #3)';
	phrTestPointSur:P:='Test: Punkt #1 auf #2';
	phrTestPointSurPrecision:P:='Test: Punkt #1 auf #2 (Toleranz: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Test: Parallelität der Werten der Geraden #1 und #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Test: Parallelität der Werten der Geraden #1 und #2 (Toleranz: #3)';
	phrTestParallelismeDesDroites:P:='Test: Parallelität der Geraden #1 und #2';
	phrTestParallelismeDesDroitesPrecision:P:='Test: Parallelität der Geraden #1 und #2 (Toleranz: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Test: Senkrechtheit der Werten der Geraden #1 und #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Test: Senkrechtheit der Werten der Geraden #1 und #2 (Toleranz: #3)';
	phrTestOrthogonaliteDesDroites:P:='Test: Senkrechtheit der Geraden #1 und #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Test: Senkrechtheit der Geraden #1 und #2 (Toleranz: #3)';
	phrTestCoplanariteDesValeursDesDroitesPrecision:P:='Test: Komplanarheit der Werten der Geraden #1 und #2 (Toleranz: #3)';
	phrTestCoplanariteDesValeursDesDroites:P:='Test: Komplanarheit der Werten der Geraden #1 und #2';
	phrTestCoplanariteDesDroitesPrecision:P:='Test: Komplanarheit der Geraden #1 und #2 (Toleranz: #3)';
	phrTestCoplanariteDesDroites:P:='Test: Komplanarheit der Geraden #1 und #2';
  phrTestValeursDesDroitesSecantesPrecision:P:='Test: schneidende Werte der Geraden #1 und #2 (Toleranz: #3)';
  phrTestValeursDesDroitesSecantes:P:='Test: schneidende Werte der Geraden #1 und #2';
  phrTestDroitesSecantesPrecision:P:='Test: schneidende Geraden #1 und #2 (Toleranz: #3)';
  phrTestDroitesSecantes:P:='Test: schneidende Geraden #1 und #2';
  phrTestValeurDeDroiteDansValeurDePlan:P:='Test: Wert der Geraden #1 in Wert der Ebene #2';
  phrTestValeurDeDroiteDansValeurDePlanPrecision:P:='Test: Wert der Geraden #1 in Wert der Ebene #2 (Toleranz: #3)';
  phrTestDroiteDansPlan:P:='Test: Gerade #1 in Ebene #2';
  phrTestDroiteDansPlanPrecision:P:='Test: Gerade #1 in Ebene #2 (Toleranz: #3)';
  phrTestValeurDeDroiteParalleleAValeurDePlan:P:='Test: Wert der Geraden #1 parallel zu Wert der Ebene #2';
  phrTestValeurDeDroiteParalleleAValeurDePlanPrecision:P:='Test: Wert der Geraden #1 parallel zu Wert der Ebene #2 (Toleranz: #3)';
  phrTestDroiteParalleleAPlanPrecision:P:='Test: Gerade #1 parallel zu Ebene #2 (Toleranz: #3)';
  phrTestDroiteParalleleAPlan:P:='Test: Gerade #1 parallel zu Ebene #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlan:P:='Test: Wert der Geraden #1 senkrecht zu Wert der Ebene #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision:P:='Test: Wert der Geraden #1 senkrecht zu Wert der Ebene #2 (Toleranz: #3)';
  phrTestDroitePerpendiculaireAPlan:P:='Test: Gerade #1 senkrecht zu Ebene #2';
  phrTestDroitePerpendiculaireAPlanPrecision:P:='Test: Gerade #1 senkrecht zu Ebene #2 (Toleranz: #3)';
  phrTestParallelismeDesValeursDesPlans:P:='Test: Parallelität der Werten der Ebenen #1 und #2';
  phrTestParallelismeDesValeursDesPlansPrecision:P:='Test: Parallelität der Werten der Ebenen #1 und #2 (Toleranz: #3)';
  phrTestParallelismeDesPlans:P:='Test: Parallelität der Ebenen #1 und #2';
  phrTestParallelismeDesPlansPrecision:P:='Test: Parallelität der Ebenen #1 und #2 (Toleranz: #3)';
  phrTestObjetAAntecedentsVariables:P:='Test: #1 hat gewisse variable Urbilder';
  phrTestObjetVariable:P:='Test: #1 variable';
  phrTestValeurDuCercleDansValeurDuPlanPrecision:P:='Test: Wert des Kreises #1 in Wert der Ebene #2 (Toleranz: #3)';
  phrTestValeurDuCercleDansValeurDuPlan:P:='Test: Wert des Kreises #1 in Wert der Ebene #2';
  phrTestCercleDansPlanPrecision:P:='Test: Kreis #1 in Ebene #2 (Toleranz: #3)';
  phrTestCercleDansPlan:P:='Test: Kreis #1 in Ebene #2';
  phrTestValeurDuCercleSurValeurDeSpherePrecision:P:='Test: Wert des Kreises #1 auf Wert der Kugeloberfläche #2 (Toleranz: #3)';
  phrTestValeurDuCercleSurValeurDeSphere:P:='Test: Wert des Kreises #1 auf Wert der Kugeloberfläche #2';
  phrTestCercleSurSpherePrecision:P:='Test: Kreis #1 auf Kugeloberfläche #2 (Toleranz: #3)';
  phrTestCercleSurSphere:P:='Test: Kreis #1 auf Kugeloberfläche #2';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision:P:='Test: Eckpunkte des Werts des Vielecks #1 in der Eckpunktemenge des Werts des Vielecks #2 (Toleranz: #3)';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygone:P:='Test: Eckpunkte des Werts des Vielecks #1 in der Eckpunktemenge des Werts des Vielecks #2';
  phrTestPolygoneInclusDansPolygonePrecision:P:='Test: Eckpunkte des Vielecks #1 in der Eckpunktemenge des Vielecks #2 (Toleranz: #3)';
  phrTestPolygoneInclusDansPolygone:P:='Test: Eckpunkte des Vielecks #1 in der Eckpunktemenge des Vielecks #2';
  phrTestExpressionAlgebrique:P:='Test: #1 ist ein algebraischer Ausdruck';
  phrTestExpressionVectorielle:P:='Test: #1 ist ein vektorieller Ausdruck';

{PHRASES CODES POUR LES POINTS}
	BasePhrCode+cm_PointLibre:P:='freier Punkt im Raum';
	BasePhrCode+cm_PointMobileDansPlan:P:='freier Punkt in einer Ebene';
	BasePhrCode+cm_PointLibreDansPolygone:P:='freier Punkt in einem Vieleck';
	BasePhrCode+cm_PointLibreSurSphere:P:='freier Punkt auf einer Kugeloberfläche';
	BasePhrCode+cm_PointRepereEspace:P:='Punkt mit Koordinaten im Raum';
	BasePhrCode+cm_PointReperedansPlan:P:='Punkt mit Koordinaten in einer Ebene';
	BasePhrCode+cm_InterDroitePlan:P:='Schnittpunkt Gerade-Ebene';
	BasePhrCode+cm_InterDroiteSphere2pts:P:='Schnittpunkt Gerade-Kugeloberfläche (2 Punkte)';
	BasePhrCode+cm_InterDroiteSphere1pt:P:='Schnittpunkt Gerade-Kugeloberfläche (2° Punkt)';
	BasePhrCode+cm_ParSymetrieAxiale:P:='Bild bei einer Geradenspiegelung';
	BasePhrCode+cm_ParSymetrieCentrale:P:='Bild bei einer Punktspiegelung';
	BasePhrCode+cm_ParSymetriePlane:P:='Bild bei einer Ebenespiegelung';
	BasePhrCode+cm_ParRotationAxeAngle:P:='Bild bei einer Drehung (Achse-Winkel)';
	BasePhrCode+cm_ParProjectionOrthogonaleSurPlan:P:='Bild bei einer Orthogonalprojektion auf eine Ebene';
	BasePhrCode+cm_ParProjectionSurPlanParallelementADroite:P:='Bilder bei einer Projektion auf eine Ebene, parallel zu einer Geraden';
{PHRASES CODES POUR LES LIGNES}
	BasePhrCode+cm_Parallele:P:='Gerade parallel zu einer Geraden';
	BasePhrCode+cm_DroitePerpendiculaireAdroite:P:='Gerade senkrecht zu einer Geraden';
	BasePhrCode+cm_DroitePerpendiculaireAplan:P:='Gerade senkrecht zu einer Ebene';
	BasePhrCode+cm_DroiteInterPlans:P:='Schnittgerade von 2 Ebenen';
	BasePhrCode+cm_DroiteVecteurDirecteur:P:='Gerade durch Punkt und Richtungsvektor';
	BasePhrCode+cm_CerPlanCentreRayon:P:='Kreis durch Ebene, MittelPunkt und Radius';
	BasePhrCode+cm_CerAxePoint:P:='Kreis durch Achse und Punkt';
	BasePhrCode+cm_CerPlanCentrePoint:P:='Kreis durch Ebene, MittelPunkt und Punkt';
	BasePhrCode+cm_InterPlanSphere:P:='Schnitt Kugeloberfläche-Ebene';
	BasePhrCode+cm_CercleInterSpheres:P:='Schnitt 2 Kugeloberflächen';
	BasePhrCode+cm_ArcAxeOrigineExtremite:P:='Kreisbogen';
	BasePhrCode+cm_PolygoneConvexeParSommets:P:='konvexes Vieleck, mit seinen Ecken';
	BasePhrCode+cm_SectionPlanPolyedre:P:='Schnitt eines Polyeders mit einer Ebene';
	BasePhrCode+cm_PolygoneImage:P:='Bild eines Vielecks';
	BasePhrCode+cm_PolygoneRegulier:P:='Regelmässiges Vieleck';
	BasePhrCode+cm_PolygoneEnveloppe:P:='Vieleck als konvexe Hülle';
{PHRASES CODES POUR LES PLANS}
	BasePhrCode+cm_PlanParallele:P:='parallele Ebene';
	BasePhrCode+cm_PlanPerpendiculaire:P:='senkrechte Ebene';
	BasePhrCode+cm_PlanEquation:P:='Ebene durch eine Gleichung';
	BasePhrCode+cm_PlanRepere:P:='Ebene mit Koordinatensystem';
	BasePhrCode+cm_PlanMediateur:P:='Mittelsenkrechte Ebene';
	BasePhrCode+cm_PlanParalleleA2droites:P:='Ebene parallel zu 2 Geraden';
	BasePhrCode+cm_PlanNommeTroisPoints:P:='Benannte Ebene durch 3 Punkte';
	BasePhrCode+cm_PlanPointDroite:P:='Ebene durch Punkt und Geraden';
	BasePhrCode+cm_PlanDeuxDroites:P:='Ebene durch zwei Gerade';
{PHRASES CODES POUR LES TRANSFORMATIONS}
	BasePhrCode+cm_SymetriePlane:P:='Ebenespiegelung';
	BasePhrCode+cm_RotAngleNum:P:='Drehung (Achse, Winkel)';
	BasePhrCode+cm_RotAxePointImage:P:='Drehung (Achse, zwei Punkte)';
{PHRASES CODES POUR LE NUMERIQUE}
	BasePhrCode+cm_CalDistancePointPlan:P:='Entfernung Punkt-Ebene';
	BasePhrCode+cm_CalVolumeSolide:P:='Volumen eines Körpers';
	BasePhrCode+cm_CalAireConvexe:P:='Flächeninhalt eines Konvexen';
	BasePhrCode+cm_CalAbscissePointEspace:P:='x-Koordinate eines Punktes im Raum';
	BasePhrCode+cm_CalOrdonneePointEspace:P:='y-Koordinate eines Punktes im Raum';
	BasePhrCode+cm_CalCotePointEspace:P:='z-Koordinate eines Punktes im Raum';
	BasePhrCode+cm_CalCoteVecteur:P:='z-Koordinate eines Vektors';
	BasePhrCode+cm_PerimetrePolygone:P:='Umfang eines Vielecks';
{PHRASES CODES POUR LES SOLIDES}
	BasePhrCode+cm_PolyedreConvexe:P:='konvexes Polyeder';
	BasePhrCode+cm_InterPolyedreDemiEspace:P:='Schnitt Polyeder-Halbraum';
	BasePhrCode+cm_PolyedreImage:P:='Bild eines Polyeders';
	BasePhrCode+cm_InterPolyedres:P:='Schnitt 2 Polyedern';
	BasePhrCode+cm_SphereCentreRayon:P:='Kugeloberfläche (Mittelpunkt, Radius)';
	BasePhrCode+cm_PatronPolyedre:P:='Netz eines Polyeders';
	BasePhrCode+cm_CylindreAxeRayon:P:='Zylinder (Achse, Radius)';
	BasePhrCode+cm_Cone:P:='Kegel (Spitze, Grundfläche)';
	BasePhrCode+cm_TroncDeCone:P:='Kegelstumpf (Radien und Mittelpunkte der Basen)';
	BasePhrCode+cm_CalotteSpherique:P:='Schnitt Kugeloberfläche-Halbraum';
	BasePhrCode+cm_PrismeRegulier:P:='Regelmässiges Prisma';
	BasePhrCode+cm_PyramideReguliere:P:='Regelmässige Pyramide';
	BasePhrCode+cm_PolyedreEnveloppe:P:='Polyeder als konvexe Hülle';
{PHRASES CODES POUR LES AFFICHAGES}
	BasePhrCode+cm_AffichageEquationPlan:P:='Anzeige einer Gleichung einer Ebene';
{PHRASES CODES POUR LES COMMANDES}
	BasePhrCode+cm_ComVueMemorisee:P:='Befehl für die Speicherung eines Ansichtes';
	BasePhrCode+cm_ComPlanDeFace:P:='Befehl um eine Ebene von Vorne zu sehen';
	BasePhrCode+cm_ComRotationRelative:P:='Befehl für eine relative Drehung';
	BasePhrCode+cm_ComRotationAbsolue:P:='Befehl für eine absolute Drehung';
	BasePhrCode+cm_ComProjectionOblique:P:='Befehl für die Parallelprojektion';

{Phrases utilisées pour compatibilité par d'anciens documents en français : Ne pas traduire}
  {#pragma anciennes phrases de test pour compatibilité}
	phrExistenceDeGenre:P:='Existence d''un objet #1 de genre #2';
	phrExistenceAvecAntecedents:P:='Existence d''un objet #1 ayant #2 parmi ses antécédents';
	phrExistenceAvecCode:P:='Existence d''un objet #1, #2';
	phrExistence:P:='Existence d''un objet #1';
	phrEgaliteDesValeursPrecision:P:='Egalité des valeurs de #1 et #2 (tolérance: #3)';
	phrEgaliteDesValeurs:P:='Egalité des valeurs de #1 et #2';
	phrEgaliteDesObjetsPrecision:P:='Egalité de #1 et #2 (tolérance: #3)';
	phrEgaliteDesObjets:P:='Egalité de #1 et #2';
	phrValeurDuPointSurValeurDe:P:='Valeur du point #1 sur valeur de #2';
	phrValeurDuPointSurValeurDePrecision:P:='Valeur du point #1 sur valeur de #2 (tolérance: #3)';
	phrPointSur:P:='Point #1 sur #2';
	phrPointSurPrecision:P:='Point #1 sur #2 (tolérance: #3)';
	phrParallelismeDesValeursDesDroites:P:='Parallélisme des valeurs des droites #1 et #2';
	phrParallelismeDesValeursDesDroitesPrecision:P:='Parallélisme des valeurs des droites #1 et #2 (tolérance: #3)';
	phrParallelismeDesDroites:P:='Parallélisme des droites #1 et #2';
	phrParallelismeDesDroitesPrecision:P:='Parallélisme des droites #1 et #2 (tolérance: #3)';
	phrOrthogonaliteDesValeursDesDroites:P:='Orthogonalité des valeurs des droites #1 et #2';
	phrOrthogonaliteDesValeursDesDroitesPrecision:P:='Orthogonalité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrOrthogonaliteDesDroites:P:='Orthogonalité des droites #1 et #2';
	phrOrthogonaliteDesDroitesPrecision:P:='Orthogonalité des droites #1 et #2 (tolérance: #3)';
	phrCoplanariteDesValeursDesDroitesPrecision:P:='Coplanarité des valeurs des droites #1 et #2 (tolérance: #3)';
	phrCoplanariteDesValeursDesDroites:P:='Coplanarité des valeurs des droites #1 et #2';
	phrCoplanariteDesDroitesPrecision:P:='Coplanarité des droites #1 et #2 (tolérance: #3)';
	phrCoplanariteDesDroites:P:='Coplanarité des droites #1 et #2';
{fin des anciennes phrases de test}  
 else P:=GPphraseDeNumero(numeroPhrase);
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.

