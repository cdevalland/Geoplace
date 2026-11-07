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
{ML 17-01-03}
{*******************************************
 ***  TABLE DE CHAINES POUR LES RAPPELS  ***
 *******************************************}
Unit GPchainesAllemand;
interface
Uses GCconst,GPconst;
Function ChaineSelonNumeroAllemand(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroAllemand(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
  {Une phrase par langue pour Figure Geoplan}
	phrFigureGeoplanFrancais:P:='Figure Géoplan';
  phrFigureGeoplanAnglais:P:='Geoplan figure (English)';
  phrFigureGeoplanAllemand:P:='Geoplan Figur (Deutsch)';
  phrFigureGeoplanItalien:P:='Geoplan Figura (Italiano)';
	phrFigureGeoplanEspagnol:P:='Figura Geoplan (Español)';
{Ces deux là sont placées au début de la table car elles peuvent contenir un signe =}
	phrGrosAlias:P:='Anstatt #1, gross anzeigen: #2';
	phralias:P:='Anstatt #1, anzeigen: #2';

	phrRapPointLibre:P:='#1 freier Punkt';
	phrRapPointMobileSurSegment:P:='#2 freier Punkt auf der Strecke #1';
	phrRapPointMobileSurDroite:P:='#2 freier Punkt auf der Geraden #1';
	phrRapPointMobileSurCercle:P:='#2 freier Punkt auf dem Kreis #1';
	phrRapPointMobileDansCadre:P:='#2 freier Punkt im Rahmen #1';
	phrRapPointACoordEntieres:P:='#2 freier Punkt mit ganzzahligen Koordinaten (Koordinatensystem #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 freier Punkt auf der Halbgeraden #1';
	phrRapPointMobileSurArc:P:='#2 freier Punkt auf dem Kreisbogen #1';
	phrRapPointaAbscisseEntiere,
	phrRapBisPointaAbscisseEntiere:P:='#2 freier Punkt mit ganzzahliger Abszisse in Koordinatensystem der Geraden #1';
	phrRapPointRepereSurCercleUL:P:='#4 Punkt auf dem Kreis #2, Winkel /ox: #3 (#1) (Längenmass #5)';
	phrRapPointRepereSurCercle:P:='#4 Punkt auf dem Kreis #2, Winkel /ox: #3 (#1)';
	phrRapPointRepereDroiteUL:P:='#3 Punkt mit der Abszisse #2 im Koordinatensystem #1 (Längenmass #4)';
	phrRapPointRepereDroite:P:='#3 Punkt mit der Abszisse #2 im Koordinatensystem #1';
	phrRapPointReperePlanUL:P:='#4 Punkt mit den Koordinaten (#2,#3) im Koordinatensystem #1 (Längenmass #5)';
	phrRapPointReperePlan:P:='#4 Punkt mit den Koordinaten (#2,#3) im Koordinatensystem #1';
	phrRapPointSurDemiDroite:P:='#4 Punkt auf der Halbgeraden #2, Entfernung zum Ursprung #3 (Längenmass #1)';
	phrRapMilieu:P:='#2 Mittelpunkt der Strecke #1';

	phrRapPointInterDroites:P:='#3 Schnittpunkt der Geraden #1 und #2';
	phrRapUnPointInterDroiteCercle:P:='#4 Schnittpunkt #1 der Geraden #2 mit dem Kreis #3';
	phrRapUnPointInterDeuxCercles:P:='#4 Schnittpunkt #1 der Kreise #2 und #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 Schnittpunkt der Geraden #1 mit dem Kreis #2 jedoch nicht #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 Schnittpunkt der Kreise #1 und #2 jedoch nicht #3';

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
	phrRapPointImageParProjectionOrthogonale:P:='#3 Bildpunkt von #2 bei der Orthogonalprojektion auf #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 Bildpunkt von #3 bei der zentrischen Streckung (Streckzentrum #1, Streckfaktor #2) (Längenmass #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 Bildpunkt von #3 bei der zentrischen Streckung (Streckzentrum #1, Streckfaktor #2)';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 Bildpunkt von #4 bei der zentrischen Streckung (Streckzentrum #1), die #2 in #3 überführt';
	phrRapBisPointImageParHomothetieDonneePar2Points:P:='#5 Bildpunkt von #4 bei der zentrischen Streckung (Streckzentrum #1), die #2 in #3 überführt';
	phrRapPointImageParRotationAngleMesureUL:P:='#5 Bildpunkt von #4 bei der Drehung (Zentrum #2,  Winkel #3 (#1) (Längenmass #6))';
	phrRapPointImageParRotationAngleMesure:P:='#5 Bildpunkt von #4 bei der Drehung (Zentrum #2, Winkel #3 (#1))';
	phrRapPointImageParRotationAngleTroisPoints:P:='#4 Bildpunkt von #3 bei der Drehung (Zentrum #1, Winkel #2)';
	phrRapParSimilitudeCentreAngleRapportUL:P:='#6 Bildpunkt von #5 bei der Drehstreckung (Zentrum #2, Winkel #3 (#1), Streckfaktor #4 (Längenmass #7))';
	phrRapParSimilitudeCentreAngleRapport:P:='#6 Bildpunkt von #5 bei der Drehstreckung (Zentrum #2, Winkel #3 (#1), Streckfaktor #4)';
	phrRapParSimilitudeCentrePointImage:P:='#5 Bildpunkt von #4  bei der Drehstreckung mit dem Zentrum #1, die #2 in #3 überführt';
	phrRapParTranslationPointImage:P:='#4 Bildpunkt von #3 bei der Verschiebung, die #1 in #2 überführt';
	phrRapParProjectionSurDroiteParallelementADroite:P:='#4 Bildpunkt von #3 bei der Parallelprojektion auf die Geraden #1 parallel zur Geraden #2';

	phrRapSegment:P:='Strecke #1';
	phrRapDemiDroite:P:='Halbgerade #1';
	phrRapDroite:P:='Gerade #1';
	phrRapDroiteParallele:P:='#3 Gerade parallel zu #2 durch den Punkt #1';
	phrRapDroitePerpendiculaire:P:='#3 Gerade senkrecht zu der Geraden #2 und durch den Punkt #1';
	phrRapDroiteCoeffDirecteurUL:P:='#4 Gerade durch den Punkt #2 mit dem Steigungsfaktor #3 (Koordinatensystem #1) (Längenmass #5)';
	phrRapDroiteCoeffDirecteur:P:='#4 Gerade durch den Punkt #2 mit Steigungsfaktor #3 (Koordinatensystem #1)';
	phrRapBissectrice:P:='#2 Winkelhalbierende von #1';
	phrRapDroiteEquation:P:='#3 Gerade mit der Gleichung #2 (Koordinatensystem #1)';
	phrRapMediatrice:P:='#2 Mittelsenkrechte der Strecke #1';
	phrRapDroiteImage:P:='#3 Bildgerade von #1 bei der Abbildung #2';
	phrRapDroiteEquationUL:P:='#3 Gerade mit Gleichung #2 (Koordinatensystem #1) (Längenmass #4)';
	phrRapDroiteAvecRepereUL:P:='#4 Gerade mit dem Koordinatensystem (#1,#2) Gradierungsschritt #3 (Längenmass #6)';
	phrRapDroiteAvecRepere:P:='#4 Gerade mit dem Koordinatensystem (#1,#2) Gradierungsschritt #3';
	phrRapDroiteNommeeDeuxPoints:P:='#2 Gerade (#1)';
  phrRapDemiDroiteNommee:P:='#3 Halbgerade mit Anfangspunkt #1 durch den Punkt #2';
  phrRapSegmentNomme:P:='#2 Strecke [#1]';

	phrRapCercleCentrePoint:P:='#3 Kreis mit dem Mittelpunkt #1 durch den Punkt #2';
	phrRapCercleCirconscrit:P:='#2 Umkreis des Dreiecks #1';
	phrRapCercleInscrit:P:='#2 Inkreis des Dreiecks #1';
	phrRapCercleCentreTangente:P:='#3 Kreis mit dem Mittelpunkt #1 mit der Tangente #2';
	phrRapCercleDiametre:P:='#2 Kreis mit den Durchmesser #1';
	phrRapCercleCentreRayon:P:='#4 Kreis mit dem Mittelpunkt #2 und dem Radius #3 (Längenmass #1)';
	phrRapCercleImage:P:='#3 Bildkreis von dem Kreis #1 bei der Abbildung #2';

	phrRapArcDemiCercle:P:='#3 Halbkreis mit dem Anfangspunkt #1 und dem Endpunkt #2';
	phrRapArcDefiniParCentre:P:='#4 Kreisbogen mit dem Anfangspunkt #2 und dem Endpunkt #3 auf dem Kreis mit dem Mittelpunkt #1';
	phrRapArcDefiniParCercle:P:='#4 Kreisbogen mit dem Anfangspunkt #2 und dem Endpunkt #3 auf dem Kreis #1';

	phrRapPolygoneDefiniParSommets:P:='#2 Vieleck #1';
	phrRapPolygoneRegulierUL:P:='#4 regelmässiges Vieleck mit #1 Ecken, mit dem Zentrum #2, mit den Eckpunkt #3 (Längenmass #5)';
	phrRapPolygoneRegulier:P:='#4 regelmässiges Vieleck mit #1 Ecken, mit dem Zentrum #2, mit den Eckpunkt #3';

	phrRapRectangleDonneParDiagonale:P:='#2 Rechteck mit der Diagonale #1';
	phrRapRectangleDonneParCoordonneesUL:P:='#6 Rechteck #4 × #5 in (#2,#3) (Koordinatensystem #1) (Längenmass #7)';
	phrRapRectangleDonneParCoordonnees:P:='#6 Rechteck : #4 × #5 in (#2,#3) (Koordinatensystem #1)';

	phrRapLieuUL:P:='#4 Ort des Punktes #2, Steuerobjekt #1 (#3 Punkte) (Längenmass #5)';
	phrRapLieu:P:='#4 Ort des Punktes #2, Steuerobjekt #1 (#3 Punkte)';
	phrRapCourbeGrapheUL:P:='#5 Funktionskurve von #2 auf [#3] (#4 Punkte, Koordinatensystem #1) (Längenmass #6)';
	phrRapCourbeGraphe:P:='#5 Funktionskurve von #2 auf [#3] (#4 Punkte, Koordinatensystem #1)';
  phrRapCourbeGrapheULSansDecoupage:P:='#4 Funktionskurve von #2 auf [#3] (Koordinatensystem #1) (Längenmass #5)';
	phrRapCourbeGrapheSansDecoupage:P:='#4 Funktionskurve von #2 auf [#3] (Koordinatensystem #1)';
	phrRapGrapheExpressionUL:P:='#5 Kurve definiert durch Y=#2, X auf [#3] (#4 Punkte, Koordinatensystem #1) (Längenmass #6)';
	phrRapGrapheExpression:P:='#5 Kurve definiert durch Y=#2, X auf [#3] (#4 Punkte, Koordinatensystem #1)';
	phrRapCourbeParametreeUL:P:='#7 Parametrische Kurve durch X=#3, Y=#4, #2 auf [#5] (#6 Punkte, Koordinatensystem #1) (Längenmass #8)';
	phrRapCourbeParametree:P:='#7 Parametrische Kurve durch X=#3, Y=#4, #2 auf [#5] (#6 Punkte, Koordinatensystem #1)';
	phrRapPolaireUL:P:='#6 Kurve in Polarkoordinaten: rho=#3, #2 auf [#4] (#5 Punkte, Koordinatensystem #1) (Längenmass #7)';
	phrRapPolaire:P:='#6 Kurve in Polarkoordinaten: rho=#3, #2 auf [#4] (#5 Punkte, Koordinatensystem #1)';
	phrRapGrapheSuiteUL:P:='#4 Kurve der Folge #2 auf [#3] (Koordinatensystem #1) (Längenmass #5)';
	phrRapGrapheSuite:P:='#4 Kurve der Folge #2 auf [#3] (Koordinatensystem #1)';

	phrRapTranslationUL:P:='#2 Verschiebung um den Vektor #1 (Längenmass #3)';
	phrRapTranslation:P:='#2 Verschiebung um den Vektor #1';
	phrRapComposee:P:='#3 Verkettung: #1 gefolgt von #2';
	phrRapSymetrieCentrale:P:='#2 Punktspiegelung an dem Zentrum #1';
	phrRapSymetrieAxiale:P:='#2 Geradenspiegelung an der Geraden #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 zentrische Streckung mit Streckzentrum #1 und Streckfaktor #2 (Längenmass #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 zentrische Streckung mit Streckzentrum #1 und Streckfaktor #2';
	phrRapHomothetieDefinieParImage:P:='#4 zentrische Streckung mit Streckzentrum #1 die #2 in #3 überführt';
	phrRapRotAngleNumUL:P:='#4 Drehung um das Zentrum #2 mit dem Winkel #3 (#1) (Längenmass #5)';
	phrRapRotAngleNum:P:='#4 Drehung um das Zentrum #2 mit dem Winkel #3 (#1)';
	phrRapRotAngle3Points:P:='#3 Drehung um das Zentrum #1 mit dem Winkel #2';
	phrRapSimilitudeCentreAngleRapportUL:P:='#5 Drehstreckung um das Zentrum #2, mit dem Winkel #3 (#1) und dem Streckfaktor #4 (Längenmass #6)';
	phrRapSimilitudeCentreAngleRapport:P:='#5 Drehstreckung um das Zentrum #2, mit dem Winkel #3 (#1) und dem Streckfaktor #4';
	phrRapSimilitudeCentrePointImage:P:='#4 Drehstreckung um das Zentrum #1 die #2 in #3 überführt';
	phrRapTranslationPointImage:P:='#3 Verschiebung die #1 in #2 überführt';

	phrRapComDessin:P:='#3 (Taste #2) Zeichnung (im Ganzen) von #1';
	phrRapComDessinParEtapes:P:='#3 (Taste #2) Zeichnung (schrittweise) von #1';
	phrRapComAleatoire:P:='#3 (Taste #2) zufällige Zuweisung(en) von #1';
	phrRapComPosition:P:='#3 (Taste #2) gespeicherte Position(en) von #1';
	phrRapComTrace:P:='#3 (Taste #2) Spur von #1 behalten';
	phrRapComTraceALaDemande:P:='#3 (Taste #2) Spur von #1 nach Wahl behalten';
	phrRapComSelection:P:='#3 (Taste #2) Auswahl von #1 für die Steuerung mit der Tastatur';
	phrRapComAffectation:P:='#4 (Taste #3) Wert(e) von #2 zugewiesen zu #1';
	phrRapComZoomSurPointUL:P:='#4 (Taste #3) Zoom mit dem Zentrum #1, Faktor #2 (Längenmass #5)';
	phrRapComZoomSurPoint:P:='#4 (Taste #3) Zoom mit dem Zentrum #1, Faktor #2 ';
	phrRapComRepetitionUL:P:='#5 (Taste #4) #2 mal wiederholen: #1 (Zeitabstand #3 ms) (Längenmass #6)';
	phrRapComRepetition:P:='#5 (Taste #4) #2 mal wiederholen: #1 (Zeitabstand #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (Taste #1) Spur-Modus verlassen';
	phrRapComCreationIterative:P:='#5 (Taste #4) Iteration: #1 indem #2 durch #3 ersetzt wird';
	phrRapComTableauDeValeurs:P:='#6 (Taste #5) für #1 Wertetabelle, von #2 (Schritt #3) (#4 Linien)';

	phrRapRepereUL:P:='#6 Koordinatensystem (#1,#2,#3) (Gradierungen: #4,#5) (Längenmass #7)';
	phrRapRepere:P:='#6 Koordinatensystem (#1,#2,#3) (Gradierungen: #4,#5)';
	phrRapCadre:P:='#2 Rahmen mit der Diagonale #1';
	phrRapUniteDeLongueurUL:P:='#2 Längenmass (Einheitsvektor #1) (Längenmass #3)';
	phrRapUniteDeLongueur:P:='#2 Längenmass (Einheitsvektor #1)';
	phrRapVecteurRepere:P:='#4 (#2,#3) (Koordinatensystem #1)';
	phrRapFonction3varUL:P:='#5 Funktion:(#1,#2,#3)|->#4 (Längenmass #6)';
	phrRapFonction3var:P:='#5 Funktion: (#1,#2,#3)|->#4';
	phrRapFonction2varUL:P:='#4 Funktion:(#1,#2)|->#3 (Längenmass #5)';
	phrRapFonction2var:P:='#4 Funktion: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 Funktion:#1|->#2 (Längenmass #4)';
	phrRapFonction:P:='#3 Funktion: #1|->#2';
	phrRapFonctionDefinieParValeurs:P:='#2 Funktion durch ihre Werte bestimmt (#1 Interpolation)';

	phrRapDemiPlanDroitePoint:P:='#4 Halbebene #1 begrenzt durch die Gerade #2 und die den Punkt #3 enthalt';
	phrRapDemiPlanInequationUL:P:='#3 Halbebene mit Ungleichung #2 im Koordinatensystem #1 (Längenmass #4)';
	phrRapDemiPlanInequation:P:='#3 Halbebene mit Ungleichung #2 im Koordinatensystem #1';

	phrRapCalCoefficientDirecteur:P:='#3 Steigung der Geraden #2 (Koordinatensystem #1)';
	phrRapCalLongueurSegment:P:='#3 Länge der Strecke #2 (Längenmass #1)';
	phrRapCalDistancePointDroite:P:='#4 Entfernung des Punktes #2 von der Geraden #3 (Längenmass #1)';
	phrRapCalRayonCercle:P:='#3 Radius des Kreises #2 (Längenmass #1)';
	phrRapCalAngleVecteursUL:P:='#4 Grösse des Winkels der Vektoren (#2,#3) Winkelmass #1 (Längenmass #5)';
	phrrapCalAngleVecteurs:P:='#4 Grösse des Winkels der Vektoren (#2,#3) Winkelmass #1';
	phrRapCalAngleGeometrique:P:='#3 Grösse des Winkels #2 (Winkelmass #1)';
	phrRapCalProduitScalaire:P:='#4 skalares Produkt #2.#3 (Längenmass #1)';
	phrRapCalAireTriangle:P:='#3 Flächeninhalt des Dreiecks #2 (Längenmass #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 Abszisse von #1 im Koordinatensystem #2';
	phrRapCalAbscissePointOuVecteurUL:P:='#3 x-Koordinate von #2 (Koordinatensystem #1)(Längenmass #4)';
	phrRapCalAbscissePointOuVecteur:P:='#3 x-Koordinate von #2 (Koordinatensystem #1)';
	phrRapCalOrdonneePointOuVecteurUL:P:='#3 y-Koordinate von #2 (Koordinatensystem #1) (Längenmass #4)';
	phrRapCalOrdonneePointOuVecteur:P:='#3 y-Koordinate von #2 (Koordinatensystem #1)';

	phrRapVariableEntiereUL:P:='#2 freie ganze Zahl in [#1] (Längenmass #3)';
	phrRapVariableEntiere:P:='#2 freie ganze Zahl in [#1]';
	phrRapVariableReelleUL:P:='#2 freie reelle Zahl in [#1] (Längenmass #3)';
	phrRapVariableReelle:P:='#2 freie reelle Zahl in [#1]';
	phrRapVariableEntiereLibre:P:='#1 freie ganze Zahl';
	phrRapVariableReelleLibre:P:='#1 freie reelle Zahl';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 rekursiv definierte Folge ab #1 mit #4 und den Anfangsgliedern #2 und #3 (Längenmass #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 rekursiv definierte Folge ab #1 mit #4 und den Anfangsgliedern #2 und #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 rekursiv definierte Folge ab #1 mit #3 und dem Anfangsglied #2 (Längenmass #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 rekursiv definierte Folge ab #1 mit #3 und dem Anfangsglied #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 Folge ab #1 mit #2 definiert (Längenmass #4)';
	phrRapSuiteNonRecurrente:P:='#3 Folge ab #1 mit #2 definiert';
	phrRapIndicePremierNul:P:='#2 Index des ersten nullwertigen Gliedes der Folge #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 Anzeige des Werts von #1 (Stellenzahl #2)';
	phrRapAffichageCoordonneesPoint:P:='#4 Anzeige der Koordinaten des Punktes #2 (Koordinatensystem #1) (Stellenzahl #3)';
	phrRapAffichageEquationDeDroite:P:='#4 Anzeige einer Gleichung der Geraden #2 (Koordinatensystem #1) (Stellenzahl #3)';
	phrRapAffichageEquationDeDroiteReduite:P:='#4 Anzeige der Gleichung (Hauptform) der Geraden #2 (Koordinatensystem #1) (Stellenzahl #3)';
	phrRapAffichageLongueurSegment:P:='#4 Anzeige der Länge der Strecke #2 (Längenmass #1) (Stellenzahl #3)';
	phrRapAffichageAireTriangle :P:='#4 Anzeige des Flächeninhaltes des Dreiecks #2 (Längenmass #1) (Stellenzahl #3)';
	phrRapAffichageAngleGeometrique:P:='#4 Anzeige einer Grösse (Einheit #1) des Winkels #2 (Stellenzahl #3)';
	phrRapAffichageTexte:P:='#2 Anzeige des Textes: #1';

	phrRapVecteurRepereUL:P:='#4 (#2,#3) (Koordinatensystem #1) (Längenmass #5)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (Längenmass #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 Ursprung des Koordinatensystems #2';
	phrRapDroiteox:P:='#1 Gerade der x-Achse von #2';
	phrRapDroiteoy:P:='#1 Gerade der y-Achse von #2';
  phrRapRepereoxy:P:='#1 rechtwinkliges Koordinatensystem';
	phrRapVecteuri:P:='#1 erster Basisvektor von #2';
	phrRapVecteurj:P:='#1 zweiter Basisvektor von #2';
	phrRapUnite:P:='#1 Einheitsstrecke des Koordinatensystems #2';
	phrRapTime:P:='#1 steht für die Uhrzeit (in Sekunden)';
	phrRapIndisponible:P:='(*) kann (momentan) nicht gesteuert werden';
	phrRapNonValide:P:='xx Objekt jetzt ungültig';
	phrRapTitre:P:=' : Liste der Objekte';

	phrRapPointDonne:P:='#1 gegebener Punkt';
	phrRapDroiteDonnee:P:='#1 gegebene Gerade';
	phrRapDemiDroiteDonnee:P:='#1 gegebene Halbgerade';
	phrRapCercleDonne:P:='#1 gegebener Kreis';
	phrRapArcDonne:P:='#1 gegebener Kreisbogen';
	phrRapReelDonne:P:='#1 gegebene reelle Zahl';
	phrRapVecteurDonne:P:='#1 gegebener Vektor';
	phrRapRepereDonne:P:='#1 gegebenes Koordinatensystem';
	phrRapUniteDeLongueurDonnee:P:='#1 gegebenes Längenmass';
	phrRapBisUniteDeLongueurDonnee:P:='#1 gegebenes Längenmass';
	phrRapTransformationDonnee:P:='#1 gegebene Abbildung';
	phrRapFonctionDonnee:P:='#1 gegebene Funktion';
	phrRapSuiteDonnee:P:='#1 gegebene Folge';
	phrRapVariableMuette:P:='#1 lokale Variable';
	phrRapFonction2VariablesDonnee:P:='#1 gegebene Funktion von zwei Variablen';
	phrRapFonction3VariablesDonnee:P:='#1 gegebene Funktion von drei Variablen';
	phrRapSegmentDonne:P:='#1 gegebene Strecke';

	phrObjetLibre1param:P:='freies Objekt #1, mit Parameter: #2';
	phrObjetLibre2param:P:='freies Objekt #1, Parameter: #2, #3';
	phrObjetLibrevaleur:P:='freies Objekt #1, Wert: #2';
	phrObjetDessinable:P:='Zeichnung von #1: #2';

	phrPositionRoxy:P:='Positionsparameter von Roxy: Xmin: #1, Xmax: #2, Ymax: #3';
	phrNumeroVersion:P:='Versionnummer: #1';
	phrLibreActif:P:='freies Objekt aktiv mit der Tastatur: #1';
	phrHauteurZoneAffichage:P:='Höhe der Anzeigezone: #1';
	phrObjetsLibresBloques:P:='Freie Objekte mit verbotener Steuerung: #1';
	phrObjetsAccesInterdit:P:='Objekte mit verbotenem Zugang: #1';
	phrObjetsProteges:P:='Geschützte Objekte: #1';
	phrDessinLimite:P:='Zeichnungen begrenzt zum Rahmen #1: #2';
	phrPilotageEnBoucle:P:='Steuerung mit Iterationsschleife für: #1';
  phrNomDesPointsNonAffiches:P:='Namen der Punkte nicht anzeigen';
	phrPositionDeLAffichage:P:='Position der Anzeige #1: (#2,#3)';
	phrParametresComPosition:P:='Parameter für #1: #2';
  phrSelectionTrace:P:='Auswahl für die Spur: #1';
	phrSuiteSelectionTrace:P:='Auswahl für die Spur (Folge): #1';
	phrCommentaire:P:='Kommentar';
	phrOptionsInterdites:P:='Verbotene Optionen: #1';
	phrPasDePilotage:P:='Schritt der Steuerung von #1: #2 (#3) mit der Tastatur';
	phrDelaiDeMiseAlheure:P:='Uhrzeit erneut jede #1 ms';
	phrRepereParDefaut:P:='Standardes Koordinatensystem: #1';
	phrUniteDeLongueurParDefaut:P:='Standardes Längenmass: #1';
  phrAnglesEnDegresParDefaut:P:='Grad als standardes Winkelmass';
  phrChangementDeCadrageInterdit:P:='Rahmenveränderung verboten';
	phrParametresImpression:P:='Druckparameter: #1, #2 gleich #3 mm, auf #4 begrenzt';
	phrParametresCopieAjustee:P:='Angepasste Kopierparameter : #1, #2 gleich #3 mm, auf #4 begrenzt';
	phrLimiteImage:P:='Doppelte Rahmen für das Bild (Druck oder Kopie) : (#1 , #2) >> (#3 , #4) im Vergleich zum Fenster';
	phrParametresLimiteImage:P:='Parameter des doppelten Rahmens für Bildes Begrenzung : #1, #2 gleich #3 mm';
  phrImportationActive:P:='Import an';
	phrFinDeLaFigure:P:='Ende der Figur';
  phrValeursPour:P:='Werte für #1: #2';
  phrPrefCopieImpression:P:='Druckoptionen oder Optionen zum Anpassen der Kopien :';
	phrLargeurParDefaut:P:='Referenz-Einheit : #1 gleich #2 mm';
	phrCadreParDefaut:P:='Rahmen der das Bild begrenzt : #1';
	phrTypeDeCopieParDefaut:P:='Art der Kopie : #1';

{Phrases liées aux prototypes}
	phrDebutDe:P:='Anfang von #1';
	phrFinDe:P:='Ende von #1';
	phrDescriptionInterface:P:='Beschreibung der Schnittstelle';

{phrases programmeur devant être écrites initialement dans le texte
phrases inaccessibles par menu ou fichier de configuration
écrites la première fois "à la main';
puis mémorisées et intégrées dans l''état de la figure}
	phrProtegerSaufRedefinition:P:='#1 Schützen ausser von neu definieren';
	phrObjetsARappelLimite:P:='Geschützte Objekte mit limitierten Wiederruf: #1';
	phrExportationInterdite:P:='Export verboten';
	phrPointLibreColle:P:='Der Punkt #1 muss an den Punkt #2 geklebt sein';
  phrCouleurDeFond:P:='Grundfarbe: #1';
{cette dernière phrase ne prend effet que si l''affichage
en gros caractères a été mis en service.
l'affichage est alors géant au lieu d''être simplement grand

les deux phrases ci-dessous prennent le pas sur le fichier de
configuration éventuellement utilisé}phrPrefInterdireCreationDesHS,
	phrInterdireCreationDesHS:P:='Die Erzeugung von ungültigen Objekten verbieten';
	phrAutoriserCreationDesHS:P:='Die Erzeugung von ungültigen Objekten erlauben';

{phrase exécutée et mémorisée indépendamment de l'état de la figure au moment de
la sauvegarde et du fichier de configuration éventuellement utilisé}
 phrDemarrerAffichageEnGrosCaracteres:P:='Mit dicken Buchstaben anfangen';
                      {on en est là }
{phrases mémorisées à exécution différée:
soit après le chargement et l'affichage de la figure
soit en sortie de l'éditeur de texte si le texte est pris
comme nouveau texte de la figure}
	phrDemarrerModeTrace:P:='Im Spur-Modus anfangen';
	phrDemarrerModeTraceALaDemande:P:='Im Spur-nach-Wahl-Modus anfangen';
	phrDemarrerExecuterCommande:P:='Anfangen und #1 mal den Befehl assoziiert zur Taste #2 ausführen';
	phrDemarrerExecuterCommandeNom:P:='Anfangen und #1 mal die Befehle #2 ausführen';
	phrDemarrerTempsActif:P:='Anfangen mit der Zeitmessung an';
	phrDemarrerEnAffichantLeCommentaire:P:='Mit angezeigten Kommentare anfangen';
	phrPrototypePriveDeMenu:P:='Prototyp durch das Menü unzugänglich';

{phrases utiles seulement en programmation hors GeoplanW}
	phrSupprimer:P:='#1 löschen';
	phrAutoriserAcces:P:='Erlaubter Zugang zu #1';
	phrDeproteger:P:='#1 nicht mehr schützen';
	phrDebloquer:P:='Steuerung von #1 wieder erlauben';
	phrRenommer:P:='#1 umbenennen: #2';
	phrAffecterVariableNumerique:P:='Die numerische Variable #1 zuweisen, Wert: #2';
	phrAffecterPointSurPoint:P:='Den freien Punkt #1 zuweisen, Wert: #2';
	phrAffecterPointparCoordonnees:P:='Den freien Punkt #1 zuweisen, Koordinaten: (#2,#3) im Koordinatensystem #4';
	phrHistorique:P:='Entwicklungsgeschichte der Figur';
	phrAutoriserPiloter:P:='Steuern erlauben #1';
	phrModeTrace:P:='Spur-Modus';
	phrModeTraceALaDemande:P:='Spur-nach-Wahl-Modus';
	phrSortirModeTrace:P:='Spur-Modus beenden';
	phrAnnulerAnnuler:P:='Rückgängig machen löschen';
	phrAnnuler:P:='Rückgängig machen';
	phrExecuterCommande:P:='#1 mal den(die) Befehl(e) assoziiert zur Taste #2 ausführen';
	phrExecuterCommandeNom:P:='#1 mal die Befehle #2 ausführen';
	phrImportationInactive:P:='Import aus';
	phrChangementDeCadrageAutorise:P:='Rahmenwechsel erlaubt';
	phrDessiner:P:='Zeichnen #1';
	phrGommer:P:='Radieren #1';
	phrAutoriserOptions:P:='Optionen erlauben: #1';
	phrExportationAutorisee:P:='Export erlaubt';
	phrTempsActif:P:='Zeitmessung an';
	phrTempsInactif:P:='Zeitmessung aus';
	phrNomDesPointsAffiches:P:='Namen der Punkte anzeigen';
  phrSupprimerAntecedents:P:='Löschen für #1 die Bilder von: #2';
  phrChangerDessin:P:='Zeichnungwechsel von #1, Besonderheiten: #2';

{phrases pour fourniture de texte}
  phrTexteFigure:P:='Text der Figur';
  phrLigneCreation:P:='Erzeugungssatz von #1';
  phrLigneCreationAuDelaDe:P:='Erzeugungssätze nach #1';
  phrDernierLibreBouge:P:='Name des letzten bewegten freien Objektes';
	phrNomPilotableAuClavier:P:='Name des mit der Tastatur steuerbaren Objektes';
  phrEnsembleReduit:P:='Kurzer Ausdruck für die Menge #1';
  phrLigneRappel:P:='Wiederrufsatz von #1';
  phrLigneRappelAuDelaDe:P:='Wiederrufsätze nach #1';
  phrLigneConditionAppartenance:P:='Bedingung, dass #1 zu #2 gehört';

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
  MotCouleurDuFond:P:='Grundfarbe';
	MotMarqueNonDessinee:P:='nicht gezeichnete Markierung';
	MotNomNonDessine:P:='nicht gezeichneter Name';
	MotTirete:P:='gestrichelt';
	MotTraitEpais:P:='dicke Linie';
	MotNonGradue:P:='nicht graduiert';
	MotChiffre:P:='mit numerischer Beschriftung';
	MotQuadrille:P:='mit Gitterlinien';
  MotPlein:P:='grenzfarbig';
	MothHorizontal:P:='horizontale Schraffur';
	MothVertical:P:='vertikale Schraffur';
	MothDiagonal:P:='diagonale Schraffur';
	MothDiagonalInverse:P:='inverse diagonale Schraffur';
  MotCroise:P:='gekreuzte Schraffur';
  MotCroiseDiagonal:P:='diagonal gekreuzte Schraffur';
  MotNonDessine:P:='nicht gezeichnet';
  MotRempliCouleurFond:P:='Mit der Hintergrundfarbe gefärbt';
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
  MotRelatifRoxy:P:='/ Roxy';
  MotEnBoucle:P:='mit Iterationsschleife';
  MotRelatifRepereDroite:P:='/ Koordinatensystem der Geraden';
  MotOuvert:P:='offen';
  MotFerme:P:='abgeschlossen';
  MotDessine:P:='gezeichnet';
  MotPointsNonLies:P:='nicht verbundene Punkte';
  MotPointsFins:P:='dünne Punkte';
  MotMarqueFine:P:='dünne Marke';
  MotMarqueEpaisse:P:='dicke Marke';
  MotNomAuDessus:P:='Name oben';
  MotNomAuDessous:P:='Name unten';
  MotNomAdroite:P:='Name rechts';
  MotNomAgauche:P:='Name links';
  MotLargeurImage:P:='Breite des Bildes';
  MotUniteUoxy:P:='Einheitsstrecke Uoxy';
  MotNoirEtBlanc:P:='schwarz und weiss';
  MotCouleur:P:='Farbe';
  MotFenetre:P:='Fenster';
  MotPoint:P:='Punkt';
  MotDroite:P:='Gerade';
  MotDemiDroite:P:='Halbgerade';
  MotSegment:P:='Strecke';
  MotCourbe:P:='Kurve';
	MotCercle:P:='Kreis';
  MotArc:P:='Kreisbogen';
  MotRepere:P:='Koordinatensystem';
  MotNombreReel:P:='reelle Zahl';
  Motvecteur:P:='Vektor';
	MotFonction:P:='Funktion';
  MotSuite:P:='Folge';
  MotTransformation:P:='Abbildung';
	MotDemiPlan:P:='Halbebene';
  MotPolygone:P:='Vieleck';
  MotAirede:P:='Flächeninhalt von ';
  MotAngle:P:='Winkel ';
  MotAffichage:P:='Anzeige';
  MotAvec:P:='mit';
  MotSans:P:='ohne';
  MotUniteDeLongueur:P:='Längenmass';
  MotRectangle:P:='Rechteck';
  MotCadre:P:='Rahmen';
  MotCommande:P:='Befehl';
  MotFonctionA2Variables:P:='Funktion von 2 Variablen';
  MotFonctionA3Variables:P:='Funktion von 3 Variablen';
  MotVectoriseCouleur:P:='farbiges Vektorenbild';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='schwarz-weisses Vektorenbild';{type de copie :}
  MotPointParPointCouleur:P:='Punktweise und farbig';{type de copie :}
  MotAucuneSousEntenduTouche:P:='keine';

{*** TABLE DE CHAINES POUR LES MENUS ***
----------------------------------------}
  cm_Creer:P:='&Erzeugen';
  	cm_Point:P:='&Punkt';
  		cm_PointMobile:P:='&Freier Punkt';
  			cm_PointLibre:P:='In der &Ebene';
  			cm_PointACoordonneesEntieres:P:='Mit gan&zzahligen Koordinaten';
  			cm_PointDansCadre:P:='In einem &Rahmen';
  			cm_PointMobileSurSegment:P:='Auf einer &Strecke';
  			cm_PointMobileSurdemiDroite:P:='Auf einer &Halbgeraden';
  			cm_PointMobileSurDroite:P:='Auf einer &Geraden';
  			cm_PointMobileSurCercle:P:='Auf einem &Kreis';
				cm_PointMobileSurArc:P:='Auf einem Kr&eisbogen';
  			cm_PointaAbscisseEntiere:P:='Mit ganzzahliger &Abszisse';
  		cm_pointRepere:P:='Punkt in einem &Koordinatensystem';
  			cm_PointReperedansPlan:P:='In der &Ebene';
  			cm_PointRepereSurDroite:P:='Auf einer &Geraden';
				cm_PointRepereSurDemiDroite:P:='Auf einer &Halbgeraden';
  			cm_PointRepereSurCercle:P:='Auf einem &Kreis';
  		cm_InterDroites:P:='S&chnittpunkt Gerade-Gerade';
  		cm_InterDroiteCercle:P:='Sc&hnittpunkt Gerade-Kreis';
  			cm_InterDC2pts:P:='&Zwei Punkte';
  			cm_InterDC1pt:P:='Z&weiter Punkt';
  		cm_InterCercles:P:='Sch&nittpunkt Kreis-Kreis';
  			cm_InterCC2pts:P:='&Zwei Punkte';
				cm_InterCC1pt:P:='Z&weiter Punkt';
  		cm_Milieu:P:='&Mittelpunkt';
  		cm_Centre:P:='&Besondere Punkte';
				cm_CentreDeGravite:P:='&Schwerpunkt eines Dreiecks';
  			cm_CentreCercleInscrit:P:='&Inkreismittelpunkt';
  			cm_CentreCercleCirconscrit:P:='&Umkreismittelpunkt';
  			cm_Orthocentre:P:='&Höhenschnittpunkt';
  			cm_CentreCerclePredefini:P:='&Mittelpunkt eines Kreises';
			cm_Barycentre:P:='&Schwerpunkt';
  		cm_Transformes:P:='B&ildpunkt bei';
  			cm_ParPredefinie:P:='&Schon erzeugter Abbildung';
  			cm_ParSymetrieAxiale:P:='&Geradenspiegelung';
  			cm_ParSymetrieCentrale:P:='&Punktspiegelung';
  			cm_ParTranslation:P:='&Verschiebung (Vektor)';
  			cm_ParTranslationPointImage:P:='V&erschiebung (Punkt-Bildpunkt)';
  			cm_ParRotAngleNum:P:='&Drehung (Grösse des Winkels)';
  			cm_ParRotAngle3pt:P:='D&rehung (Winkel drei Punkte)';
  			cm_ParHomRapport:P:='&Zentrische Streckung (Zentrum, Streckfaktor)';
				cm_ParHomImage:P:='Ze&ntrische Streckung (Zentrum, Punkt-Bildpunkt)';
  			cm_ParSimilitudeCentreAngleRapport:P:='Dre&hstreckung (Zentrum, Winkel, Faktor)';
  			cm_ParSimilitudeCentrePointImage:P:='Dreh&streckung (Zentrum, Punkt-BildPunkt)';
  			cm_ParProjection:P:='&Orthogonalprojektion';
  			cm_ParProjectionSurDroiteParallelementADroite:P:='Pro&jektion auf eine Gerade, parallel zu einer Geraden';
  	cm_Ligne:P:='&Linie';
			cm_Droite:P:='&Gerade(n)';
  			cm_Droites2pts:P:='&Durch zwei Punkte';
  			cm_Parallele:P:='&Parallel zu';
  			cm_Perpendiculaire:P:='&Senkrecht zu';
  			cm_Mediatrice:P:='&Mittelsenkrechte';
  			cm_Bissectrice:P:='&Winkelhalbierende';
  			cm_DroiteImage:P:='&Bild einer Geraden';
  			cm_DroitePtCoef:P:='P&unkt und Steigung';
				cm_DroiteEquation:P:='Du&rch eine Gleichung';
  			cm_DroiteAvecRepere:P:='Mit &Koordinatensystem';
  			cm_DroiteNommeeDeuxPoints:P:='Dur&ch zwei Punkte, benannt';
  		cm_DemiDroite:P:='&Halbgerade(n)';
  			cm_DemiDroites:P:='&Anfangspunkt, zweiter Punkt';
  			cm_DemiDroiteNommee:P:='Anfangspunkt, zweiter Punkt, &benannt';
  		cm_segment:P:='&Strecke(n)';
  			cm_Segments:P:='&Endpunkte';
  			cm_segmentNomme:P:='Endpunkte, &benannt';
  		cm_Cercle:P:='&Kreis';
  			cm_CerCentreRayon:P:='Durch Mittelpunkt und &Radius';
  			cm_CerCentrePoint:P:='Durch Mittelpunkt und &Kreispunkt';
  			cm_CerCirconscrit:P:='&Umkreis';
  			cm_CerInscrit:P:='&Inkreis';
  			cm_CerCentreTangente:P:='Durch Mittelpunkt und &Tangente';
  			cm_CerDiametre:P:='Durch &Durchmesser';
				cm_CerImage:P:='&Bild eines Kreises';
  		cm_Arc:P:='Kreis&bogen';
  			cm_DemiCercle:P:='&Halbkreis';
  			cm_ArcDefiniParCercle:P:='Kreisbogen (Endpunkte, &Kreis)';
  			cm_ArcDefiniParCentre:P:='Kreisbogen (Endpunkte, &Mittelpunkt)';
  		cm_Courbe:P:='K&urve';
  			cm_CourbeLieu:P:='&Ortskurve eines Punktes';
  			cm_CourbeGraphe:P:='&Graph einer schon erzeugten Funktion';
  			cm_grapheFonction:P:='G&raph einer Funktion';
				cm_courbeParametree:P:='&Parametrische Kurve';
  			cm_polaire:P:='&Kurve in Polarkoordinaten';
  			cm_grapheSuite:P:='Graph einer &Folge';
  		cm_PolygoneGP:P:='&Vieleck';
  			cm_PolygoneParSommets:P:='&Durch seine Eckpunkte';
  			cm_PolygoneRegulier:P:='&Regelmässiges (Mittelpunkt, ein Eck)';
  		cm_Rectangle:P:='&Rechteck';
  			cm_RectDiagonale:P:='Durch eine &Diagonale';
				cm_RectNumerique:P:='Durch &Koordinaten';
  	cm_Transformation:P:='&Abbildung';
  		cm_SymetrieAxiale:P:='&Geradenspiegelung';
  		cm_SymetrieCentrale:P:='&Punktspiegelung';
  		cm_Translation:P:='&Verschiebung (Vektor)';
  		cm_TranslationPointImage:P:='V&erschiebung (Punkt-Bildpunkt)';
  		cm_RotAngleNum:P:='&Drehung (Grösse des Winkels)';
  		cm_RotAngle3pt:P:='D&rehung (Winkel drei Punkte)';
  		cm_HomothetieDefinieParRapport:P:='&Zentrische Streckung (Streckzentrum-Streckfaktor)';
  		cm_HomothetieDefinieParImage:P:='Zentrische &Streckung (Streckzentrum-Punkt-Bildpunkt)';
  		cm_SimilitudeCentreAngleRapport:P:='Dre&hstreckung (Zentrum, Winkel, Faktor)';
  		cm_SimilitudeCentrePointImage:P:='Drehs&treckung (Zentrum, Punkt, Bildpunkt)';
  		cm_Composee:P:='Ver&kettung zweier Abbildungen';
  	cm_Numerique:P:='&Numerisch';
  		cm_VariableEntiere:P:='Fr&eie ganze Variable in einem Intervall';
  		cm_VariableReelle:P:='&Freie reelle Variable in einem Intervall';
  		cm_VariableEntierelibre:P:='Fre&ie ganze Variable';
  		cm_VariableReelleLibre:P:='F&reie reelle Variable';
  		cm_CalculGeometrique:P:='&Geometrische Berechnung';
  			cm_CalLongueurSegment:P:='&Länge einer Strecke';
  			cm_CalRayonCercle:P:='&Radius eines Kreises';
  			cm_CalCoefficientDirecteur:P:='&Steigung einer Geraden';
  			cm_CalAireTriangle:P:='&Flächeninhalt eines Dreiecks';
				cm_CalDistancePointDroite:P:='&Entfernung Punkt-Gerade';
  			cm_CalProduitScalaire:P:='S&kalarprodukt';
  			cm_CalAngleGeometrique:P:='&Grösse eines Winkels';
  			cm_CalAngleVecteurs:P:='Grösse eines &Vektorenwinkels';
  			cm_CalAbscissePointSurDroite:P:='&Abszisse eines Punktes auf einer Geraden';
  			cm_CalAbscissePointDansPlan:P:='&x-Koordinate eines Punktes in der Ebene';
  			cm_CalOrdonneePointDansPlan:P:='&y-Koordinate eines Punktes in der Ebene';
  			cm_CalAbscisseVecteur:P:='x-K&oordinate eines Vektors';
				cm_CalOrdonneeVecteur:P:='y-Koor&dinate eines Vektors';
  		cm_CalculAlgebrique:P:='&Algebraische Berechnung';
  		cm_Fonction:P:='&Numerische Funktion';
  			cm_FonctionNumerique:P:='Funktion von &1 Variable';
				cm_FonctionExpression2var:P:='Funktion von &2 Variablen';
				cm_FonctionExpression3var:P:='Funktion von &3 Variablen';
    		cm_fonctionDefinieParValeurs:P:='Funktion durch ihre &Werte';
			cm_suiteNonRecurrente:P:='F&olge (nicht rekursiv definiert)';
  		cm_suiteRecurrenteDordre1:P:='Fo&lge (rekursiv, 1 Anfangsglied)';
  		cm_suiteRecurrenteDordre2:P:='Folge (re&kursiv, 2 Anfangsglieder)';
  		cm_indicePremierNul:P:='Inde&x des ersten nullwertigen Gliedes einer Folge';
		cm_Repere:P:='&Koordinatensystem';
  	cm_UniteDeLongueur:P:='Län&genmass';
  	cm_Vecteur:P:='&Vektor';
  		cm_Calculvectoriel:P:='&Vektorieller Ausdruck';
  		cm_VecteurRepere:P:='&Durch seine Koordinaten';
  	cm_demiPlan:P:='&Halbebene';
  		cm_DemiPlanDroitePoint:P:='&Durch Gerade-Punkt';
  		cm_DemiPlanInequation:P:='D&urch eine Ungleichung';
  	cm_Cadre:P:='&Rahmen';
  	cm_Affichage:P:='An&zeige';
    	cm_F9ScalaireDejaDefini:P:='&Wert einer schon erzeugten numerischen Variablen';
    	cm_F9CoordonneesPoint:P:='&Koordinaten eines Punktes';
    	cm_F9EquationDroite:P:='&Gleichung einer Geraden';
    	cm_F9EquationReduite:P:='Gl&eichung (Hauptform) einer Geraden';
    	cm_AffichageLongueurSegment:P:='&Länge einer Strecke';
    	cm_AffichageAireTriangle:P:='&Flächeninhalt eines Dreiecks';
    	cm_AffichageAngleGeometrique:P:='G&rösse eines Winkels';
    	cm_affichageTexte:P:='&Text';
  	cm_Commande:P:='&Befehl';
  		cm_ComCreationIterative:P:='&Iterative Erzeugung';
  		cm_ComDessin:P:='&Zeichnung im Ganzen';
			cm_ComDessinParEtapes:P:='Z&eichnung in Etappen';
  		cm_ComTrace:P:='&Spur';
  		cm_ComAffectation:P:='&Direkte Zuweisungen';
  		cm_ComPosition:P:='&Gespeicherte Zuweisungen';
  		cm_ComAleatoire:P:='Z&ufällige Zuweisungen';
			cm_ComZoomSurPoint:P:='Z&oom auf einem Punkt';
  		cm_ComTraceALaDemande:P:='S&pur nach Wahl';
  		cm_ComSelection:P:='S&teuerung mit der Tastatur';
  		cm_ComRepetition:P:='für &Befehlewiederholung';
			cm_ComNettoyageTraces:P:='Spur-&Modus beenden';
  		cm_comTableauDeValeurs:P:='&Wertetabelle';
  cm_Piloter:P:='&Steuern';
  	cm_PiloterAuClavier:P:='&Mit der Tastatur steuern';
  	cm_modifierParametresPilotage:P:='&Steuerungsparameter der Tastatur verändern';
  	cm_boucler:P:='M&it Iterationsschleife steuern';
  	cm_deboucler:P:='&Ohne Iterationsschleife steuern';
  	cm_AffecterVariableNumerique:P:='Einer freien numerischen V&ariable Wert zuweisen';
  	cm_AffecterPointSurPoint:P:='&Einen freien Punkt auf einen Punkt legen';
  	cm_AffecterPointParCoordonnees:P:='Einem freien Punkt &Koordinaten zuweisen';
  	cm_tempsActif:P:='&Zeitmessung (an/aus) (Shift T)';
  	cm_delaiDeMiseAlheure:P:='I&ntervalle zwischen Zeitmessungen';
  	cm_import:P:='Im&portieren (an/aus)';
  cm_Afficher:P:='&Anzeigen';
		cm_SelectionTraces:P:='&Objektwahl für Spur';
  	cm_ModeTrace:P:='&Spur-Modus (an/aus)';
  	cm_ModeTraceAlaDemande:P:='S&pur-nach-Wahl-Modus (an/aus)';
  	cm_Rappel:P:='&Erinnerungen (F2)';
  	cm_Texte:P:='&Kommentar (F3)';
  	cm_Lettres:P:='&Namen der Punkte anzeigen (Shift N)';
  	cm_SeparerLettres:P:='N&amen der Punkte trennen (Shift S)';
  	cm_OxyDessine:P:='Koordinatensystem &Roxy angezeigt (Shift R)';
		cm_ModeDeLoin:P:='&Dicke Linien (an/aus)';
  	cm_ZoomIn:P:='&Vergrössern (>)';
  	cm_ZoomOut:P:='Verk&leinern (<)';
  	cm_CadrageInitial:P:='&Ursprünglicher Rahmen';
	cm_Divers:P:='&Verschiedenes';
  	cm_Style:P:='&Stilkasten';
		cm_LimiteCadre:P:='&Zeichnungen einrahmen';
  	cm_Decadrer:P:='Z&eichnungen nicht mehr einrahmen';
  	cm_ModifierDupliquer:P:='&Verändern/Verdoppeln (Ctrl M)';
  	cm_RepeteCommandeEnCours:P:='&Wiederholen (Ctrl B)';
  	cm_RetraitObjet:P:='&Löschen';
  	cm_Renommer:P:='&Umbenennen';
  	cm_Historique:P:='Entwicklungs&geschichte der Figur';
  	cm_Filtrer:P:='&Filtrieren';
  		cm_Bloquer:P:='&Steuerung verbieten';
  		cm_DeBloquer:P:='S&teuerung wieder erlauben';
  		cm_InterdireAcces:P:='&Zugang verbieten';
  		cm_AutoriserAcces:P:='Z&ugang wieder erlauben';
  	cm_Proteger:P:='S&chützen';
  	cm_DeProteger:P:='Sc&hutz aufheben';
  	cm_ModifierMenus:P:='&Menüs verändern';
  	cm_creerPrototype:P:='&Prototyp erzeugen';
  cm_Editer:P:='&Bearbeiten';
		cm_Copier:P:='&Bild kopieren (automatisch)';
  	cm_CopierAjuster:P:='B&ild kopieren (angepasst)';
  	cm_CopierRappels:P:='&Ausgewählte Erinnerungen kopieren';
  	cm_EditerTexteFigure:P:='&Text der Figur bearbeiten';
  	cm_EditerCommentaire:P:='&Kommentar bearbeiten';
  	cm_Annuler:P:='&Rückgängig machen';
  	cm_AnnulerAnnuler:P:='Rü&ckgängig machen annullieren';
  	cm_LimiterImage:P:='Bi&ld einschränken';
{-----------------------------------------------------------}
  cm_Prototype:P:='&Objekt nach Prototyp';
(*************************************************************************
 ***  TABLE DE CHAINES POUR LES Menus de GoEdite ***
 ************************************************************************)
	cm_ExecuterTexte:P:='&Ausführen';
  cm_AideEditeur:P:='&Hilfe';
  cm_ActualiserCommentaire:P:='A&ktualisieren';
  cm_HelpTexteEditeur:P:='&?';
	cm_PrintTexteEditeur:P:='D&rucken';
	PhrOuvreListePhrasesCreationPourTreeview:P:='Erzeugung Sätze';
	PhrOuvreListeAutresPhrasesPourTreeview:P:='Sätze die im Text der Figur direkt geschrieben müssen';
	PhrOuvreListePhrasesParametresPourTreeview:P:='Parameter für die Objekte oder für die Figur';
	PhrOuvreListeElementsDePhrasePourTreeview:P:='Satzstücke';
  PhrOuvreListePhrasesEditerImprimerPourTreeview:P:='Bearbeiten-Drucken';
	PhrFigureGeoplanPourTreeview:P:='Geoplan Figur (Deutsch)';
	PhrFigureGeospacePourTreeview:P:='Geospace Figur (Deutsch)';

(************************************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''INVITE **
 ************************************************************************)
  phrInvAbscisse:P:='x-Koordinate:';
	phrInvOrdonnee:P:='y-Koordinate:';
  phrInvNomDuPoint:P:='Name des Punktes:';
  phrInvNomDuSegment:P:='Name der Strecke:';
  phrInvNomDuMilieu:P:='Name des Mittelpunktes:';
  phrInvNomDuTriangle:P:='Name des Dreiecks:';
  phrInvNomDuCentre:P:='Name des Mittelpunktes oder Zentrums:';
  phrInvNomDuCercle:P:='Name des Kreises:';
  phrInvPointDuCercle:P:='Punkt des Kreises:';
	phrInvCercleAntecedent:P:='Urbild des Kreises:';
  phrInvNomTransformation:P:='Name der Abbildung:';
  phrInvCercleImage:P:='Bildkreis:';
  phrInvRayon:P:='Radius:';
  phrInvNomTangente:P:='Name der Tangente:';
	phrInvNomDiametre:P:='Name des Durchmessers:';
  phrInvAngleAvecOx:P:='Winkel/ox:';
  phrInvPointsPonderes:P:='Liste der Masspunkte:';
  phrInvBarycentre:P:='Schwerpunkt:';
  phrInvOrigine:P:='Anfangspunkt oder Ursprung:';
  phrInvParametre:P:='Parameter:';
  phrInvDemiDroite:P:='Halbgerade:';
  phrInvDistanceOrigine:P:='Entfernung/Ursprung:';
  phrInvExtremite:P:='Endpunkt:';
  phrInvNomDeLarc:P:='Name des Kreisbogens:';
  phrInvDiagonaleDuCadre:P:='Diagonale des Rahmens:';
  phrInvNomDuCadreNouveau:P:='Name des Rahmens:';
  phrInvPasDeGraduation:P:='Schritt der Gradierung';
  phrInvHorizontal:P:='Schritt der Gradierung (1° Achse):';
  phrInvVertical:P:='Schritt der Gradierung (2° Achse):';
  phrInvNomDuRepere:P:='Name des Koordinatensystems:';
  phrInvNomDesPoints:P:='Namen der Punkte:';
  phrInvNomDuCadre:P:='Name des Rahmens:';
  phrInvNomDeLaDroite:P:='Name der Geraden:';
  phrInvNomDeLaVariable:P:='Name der Variablen:';
	phrInvVecteur:P:='Vektor:';
  phrInvNomDeLaTranslation:P:='Name der Verschiebung:';
  phrInvNomDeLaSymetrie:P:='Name der Spiegelung:';
  phrInvNomDeLaxe:P:='Name der Achse:';
  phrInvInfoAngle3pt:P:='z.B.: BAC für den Winkel von [AB) nach [AC)';
  phrInvAngle:P:='Winkel:';
  phrInvNomDeLaRotation:P:='Name der Drehung:';
  phrInvAngle3pt:P:='Winkel (3 Punkte):';
	phrInvRapport:P:='Streckfaktor:';
  phrInvAntecedent:P:='Urbild:';
  phrInvImage:P:='Bild:';
  phrInvNomDeLhomothetie:P:='Name der zentrischen Streckung:';
  phrInvPremiereTransformation:P:='Erste Abbildung:';
	phrInvSuivieDe:P:='    gefolgt von:';
  phrInvNomDeLaComposee:P:='Name der Verkettung:';
  phrInvDiagonaleDuRectangle:P:='Diagonale des Rechtecks:';
  phrInvNomDuRectangle:P:='Name des Rechtecks:';
  phrInvAbscisseGauche:P:='Link-x-Koordinate:';
  phrInvOrdonneeBas:P:='Unten-y-Koordinate:';
  phrInvLargeur:P:='Breite:';
  phrInvHauteur:P:='Höhe:';
  phrInvDroitePassantPar:P:='Gerade durch:';
  phrInvEtParalleleALaDroite:P:='und parallel zu der Geraden:';
  phrInvEtPerpendiculaireALaDroite:P:='und senkrecht zu der Geraden:';
  phrInvNomDeLaBissectrice:P:='Name der Winkelhalbierende:';
  phrInvNomDeLaMediatrice:P:='Name der Mittelsenkrechte:';
  phrInvDroiteAntecedent:P:='Ursprüngliche Gerade:';
  phrInvDroiteImage:P:='Bild dieser Geraden:';
  phrInvCoefficientDirecteur:P:='Steigung:';
  phrInvEquation:P:='Gleichung:';
  phrInfoSensArc:P:='Entgegen dem Uhrzeigersinn gezeichneter Kreisbogen';
  phrInvAntecedents:P:='Ursprüngliche Punkte:';
  phrInvImagesRespectives:P:='Bilder dieser Punkte:';
	phrInvTranslationDeVecteur:P:='Verschiebungsvektor:';
  phrInvSymetrieDaxe:P:='Spiegelachse:';
  phrInvSymetrieDeCentre:P:='Symmetriezentrum:';
  phrInvSurLaDroite:P:='auf die Gerade:';
  phrInvTransformation:P:='Abbildung:';
  phrInvPremiereDroite:P:='Erste Gerade:';
	phrInvDeuxiemeDroite:P:='Zweite Gerade:';
  phrInvPointDintersection:P:='Schnittpunkt:';
  phrInvPointsDintersection:P:='Schnittpunkte:';
  phrInvPointDintersection2:P:='Zweiter Schnittpunkt:';
  phrInvPointDejaConnu:P:='Schon bekannter Punkt:';
	phrInvPremierCercle:P:='Erster Kreis:';
  phrInvDeuxiemeCercle:P:='Zweiter Kreis:';
  phrInvNomDeLaLongueur:P:='Name der Länge:';
  phrInvNomDuRayon:P:='Name des Radius:';
  phrInvNomDuCoefficientDirecteur:P:='Name der Steigung:';
  phrInvNomDeLaire:P:='Name des Flächeninhaltes:';
  phrInvNomDeLaDistance:P:='Name der Entfernung:';
  phrInvPremierVecteur:P:='Erster Vektor:';
  phrInvDeuxiemeVecteur:P:='Zweiter Vektor:';
  phrInvNomDuProduitScalaire:P:='Name des Skalarprodukts:';
  phrInvRepereDeLaDroite:P:='Gerade mit Koordinatensystem oder 2 Punkte:';
  phrInvNomDeLabscisse:P:='Name der Koordinate:';
  phrInvNomDeLaMesure:P:='Name der Grösse:';
  phrInvNomDeLaMesureDeLangle:P:='Name der Grösse:';
  phrInvNomDeLordonnee:P:='Name der Koordinate:';
  phrInvListeDesSommets:P:='Liste der Eckpunkte (3 bis 40):';
  phrInvNomDuPolygone:P:='Name des Vielecks:';
  phrInvNomDunSommet:P:='Name eines Eckpunktes:';
  phrInvNombreDeCotes:P:='Anzahl der Seiten (3 bis 40):';
  phrInvNomDeLaFonction:P:='Name der Funktion:';
	phrInvDecoupage:P:='Anzahl der Punkte (20 bis 1000):';
  phrInvPilote:P:='Steuerobjekt:';
  phrInvNomDuPointQuiDecritLeLieu:P:='Name des Punktes der den Ort beschreibt:';
  phrInvNomsDesSegments:P:='Namen der Strecken:';
  phrInvNomsDesDemiDroites:P:='Namen der Halbgeraden:';
  phrInvValeur:P:='Wert:';
	phrInvNomDeLaVariableMuette:P:='Name der lokalen Variablen:';
  phrInvExpressionDeLaFonction:P:='Ausdruck der Funktion:';
  phrInvNomDuCalcul:P:='Name der Berechnung:';
  phrInvExpressionDuCalcul:P:='Ausdruck der Berechnung:';
  phrInvCentreDeGravite:P:='Schwerpunkt:';
	phrInvCentreDuCercleInscrit:P:='Inkreismittelpunkt:';
  phrInvCentreDuCercleCirconscrit:P:='Umkreismittelpunkt:';
  phrInvOrthoCentre:P:='Höhenschnittpunkt:';
  phrInvNomDeLaDemiDroite:P:='Name der Halbgeraden:';
  phrInvNomDesDroites:P:='Namen der Geraden:';
  phrInvChoixDuRepere:P:='Koordinatensystem:';
  phrInvChoixUniteAngle:P:='Winkelmass:';
  phrInvChoixUniteLongueur:P:='Längenmass:';
  phrInvVecteurUnitaire:P:='Vektor:';
  phrInvNomDeLunite:P:='Name des Längenmasses:';
  phrInvExpressionvectorielle:P:='Vektorieller Ausdruck:';
  phrInvNomDuVecteur:P:='Name des Vektors';
  phrInvNomDeLaSimilitude:P:='Name der Drehstreckung:';
  phrInvNomDuScalaire:P:='Name der numerischen Variablen:';
  phrInvNomDeLAffichage:P:='Name der Anzeige:';
  phrInvNombreDeDecimales:P:='Anzahl der Nachkommastellen (0 bis 6):';
  phrInvObjetsAReproduire:P:='Objekte zu reproduzieren:';
  phrInvAntecedentsARemplacer:P:='Ursprüngliche Objekte zu ersetzen:';
  phrInvRespectivementPar:P:='beziehungsweise bei:';
  phrInvParLaTouche:P:='beim Tastendruck:';
	phrInvTouchePourRestituerPosition:P:='Zuweisung beim Tastendruck:';
  phrInvObjetsAChangerDEtat:P:='Objekte deren Zustand verändert sein soll:';
  phrInvObjetsAAffecterAleatoirement:P:='Objekte für eine zufällige Zuweisung:';
  phrInvAnciensNoms:P:='Alte Namen:';
  phrInvNouveauxNoms:P:='Neue Namen:';
  phrInvListeDesObjetsACadrer:P:='Objekte deren Zeichnungen eingerahmt werden:';
  phrInvListeDesObjetsAPositionner:P:='Objekte deren aktuellen Werten gespeichert werden:';
  phrInvListeDesObjetsGarderTrace:P:='Objekte deren Spur behalten wird:';
	phrInvListeDesObjetsAAffecter:P:='Freie Objekte:';
  phrInvValeurAttribuee:P:='gegebener Wert:';
  phrInvAPlacerSur:P:='legen auf die aktuelle Position von:';
  phrInvChoixParametrePilotage:P:='Steuerung mit der Tastatur:';  {ne sert pas ?}
  phrInvPasDePilotage:P:='Schritt:';
	phrInvNomDeLaDroiteAvecRepere:P:='Gerade (2 Punkte oder mit Koordinatensystem):';
  phrInvNomDeLObjet:P:='Name des Objektes:';
  phrInvNomDeLObjetLibre:P:='Name des freien Objektes zu steuern';
  phrInvNomDeLaCommande:P:='Name des Befehls:';
  phrInvValeursAPrendre:P:='Zugewiesene Positionen oder Werte:';
  phrInvPasModifiable:P:='Veränderbar mit den Tasten + oder -';
  phrInvDimensionReference:P:='Einheit:';
  phrInvNomDuDemiPlan:P:='Name der Halbebene:';
  phrInvInequation:P:='Ungleichung:';
  phrInvChoixOuvertFerme:P:='Halbebene:';
  phrInvCommandesArepeter:P:='Befehle zu wiederholen:';
  phrInvNombreDeFois:P:='Maximale Wiederholunganzahl:';
  phrInvBornes:P:='Schranken des Intervalls (z.B.: -5 2/3):';
  phrInvNomDuParametre:P:='Name des Parameters:';
  phrInvNomDuParametreAngulaire:P:='Name des Winkelparameters:';
  phrInvRayonVecteur:P:='Ausdruck fur den Radiusvektor \~r;s:~r\:';
  phrInvNomDeLaCourbe:P:='Name der Kurve:';
  phrInvExpressionDeLaFonctionVariableX:P:='Ausdruck der Funktion (Variable X):';
  phrInvExpressionDeLabscisseX:P:='Ausdruck der x-Koordinate X:';
  phrInvExpressionDeLordonneeY:P:='Ausdruck der y-Koordinate Y:';
	phrInvPeriodeMinimum:P:='Zeitlicher Mindestabstand (50 bis 60000 ms):';
  phrInvTouchePourEntrerSortir:P:='Taste für Spur-Modus:';
  phrInvDelaiDeMiseAlheure:P:='In millisekunden (50 bis 60000):';
  phrInvImpressionCouleur:P:='Farbdruck';
  phrInvCopieCouleur:P:='Farbkopie';
  phrInvUniteDeReference:P:='Einheitsstrecke:';
  phrInvNombreDeMillimetresUniteDeReference:P:='Länge der Einheitsstrecke in mm:';
  phrInvDefinieApartirDe:P:='Anfangsindex:';
	phrInvDefinitionDuTermeDindiceN:P:='Ausdruck des Gliedes mit Index n:';
  phrInvValeurDuPremierTerme:P:='Wert des ersten Gliedes:';
  phrInvValeurDuDeuxiemeTerme:P:='Wert des zweiten Gliedes:';
  phrInvNomDeLaSuite:P:='Name der Folge:';
  phrInvNomDuGraphe:P:='Name des Graphen:';
	phrInvBornesGrapheSuite:P:='Schranken des Intervalls (z.B.: n1 n2):';
  phrInvQuiTransformeLePoint:P:='Urbild:';
  phrInvEnLePoint:P:='Bild:';
  phrInvImageLimiteeAuCadre:P:='Rahmen für Begrenzung des Bildes:';
  phrInvObjetsAntecedents:P:='Startobjekte:';
  phrInvObjetResultant:P:='Zielobjekt:';
	phrInvPhraseModele:P:='Mustersatz:';
	phrInvTitreDuPrototype:P:='Titel des Prototyps:';
	phrInvDroiteDeuxPoints:P:='Gerade (2 Punkte):';
	phrInvProjectionSurLaDroite:P:='Projektion auf die Gerade:';
	phrInvParallelementALaDroite:P:='parallel zu der Geraden:';
	phrInvTexteAafficher:P:='Text anzuzeigen:';
	phrInvVariablesEtDecimales:P:='Variablen (Steuer zuerst) und Stellenzahl (0 bis 6):';
	phrInvValeurInitiale:P:='Startwert für das Steuer:';
	phrInvPasDeCalcul:P:='Schritt für das Steuer:';
	phrInvNombreDeLignes:P:='Anzahl der Linien:';
	phrInvNomDeLindice:P:='Name des Indexes:';
	phrInvDecoupageAsterisque:P:='Anzahl der Punkte ** :';
	phrInvPointDeLaDemiDroite:P:='Punkt auf der Halbgeraden:';
	phrInvNomDesExtremites:P:='Namen der Endpunkte:';
	phrInvVariableMuette1:P:='Lokale Variable 1:';
	phrInvVariableMuette2:P:='Lokale Variable 2:';
	phrInvVariableMuette3:P:='Lokale Variable 3:';
  phrInvNomDuMaillage:P:='Name des Maschennetzes :';
	phrInvTypeDeCopie:P:='Art der Kopie :';
	phrComboBitmapCouleur:P:='Punktweise und farbig';
	phrComboVectoriseCouleur:P:='farbiges Vektorenbilb';
	phrComboVectoriseNoirEtBlanc:P:='schwarz-weisses Vektorenbild';
(******************************************
 ***  TABLE DE CHAINES POUR LES TITRES  ***
 ******************************************)

{PHRASES TITRES POUR LES POINTS}

	BasePhrTit+cm_PointLibre:P:='Freie Punkte';
	BasePhrTit+cm_PointACoordonneesEntieres:P:='Freier Punkt mit ganzzahligen Koordinaten';
	BasePhrTit+cm_PointDansCadre:P:='Freier Punkt in einem Rahmen';
	BasePhrTit+cm_PointMobileSurDroite:P:='Freier Punkt auf einer Geraden';
	BasePhrTit+cm_PointMobileSurSegment:P:='Freier Punkt auf einer Strecke';
	BasePhrTit+cm_PointMobileSurCercle:P:='Freier Punkt auf einem Kreis';
	BasePhrTit+cm_PointMobileSurdemiDroite:P:='Freier Punkt auf einer Halbgeraden';
	BasePhrTit+cm_PointMobileSurArc:P:='Freier Punkt auf einem Kreisbogen';
	BasePhrTit+cm_PointaAbscisseEntiere:P:='Freier Punkt auf einer Geraden mit ganzzahliger Abszisse';

	BasePhrTit+cm_PointReperedansPlan:P:='Punkt mit Koordinaten in der Ebene';
	BasePhrTit+cm_PointRepereSurDroite:P:='Punkt mit Koordinate auf einer Geraden';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Punkt mit Koordinate auf einer Halbgeraden';
	BasePhrTit+cm_PointRepereSurCercle:P:='Punkt auf einem Kreis (Winkel/ox)';

	BasePhrTit+cm_InterDroites:P:='Schnittpunkt von zwei Geraden';
	BasePhrTit+cm_InterDC2pts:P:='Schnittpunkte Gerade-Kreis (2 Punkte)';
	BasePhrTit+cm_InterDC1pt:P:='Schnittpunkt Gerade-Kreis  (2° Punkt)';
	BasePhrTit+cm_InterCC2pts:P:='Schnittpunkte 2 Kreise (2 Punkte)';
	BasePhrTit+cm_InterCC1pt:P:='Schnittpunkt 2 Kreise (2° Punkt)';

	BasePhrTit+cm_Milieu:P:='Mittelpunkt';
	BasePhrTit+cm_CentreDeGravite:P:='Schwerpunkt eines Dreiecks';
	BasePhrTit+cm_CentreCercleInscrit:P:='Inkreismittelpunkt';
	BasePhrTit+cm_CentreCercleCirconscrit:P:='Umkreismittelpunkt';
	BasePhrTit+cm_Orthocentre:P:='Höhenschnittpunkt';
	BasePhrTit+cm_CentreCerclePredefini:P:='Mittelpunkt eines Kreises';
	BasePhrTit+cm_Barycentre:P:='Schwerpunkt von Masspunkten';

	BasePhrTit+cm_ParPredefinie:P:='Bilder bei einer schon erzeugten Abbildung';
	BasePhrTit+cm_ParSymetrieAxiale:P:='Bilder bei einer Geradenspiegelung';
	BasePhrTit+cm_ParSymetrieCentrale:P:='Bilder bei einer Punktspiegelung';
	BasePhrTit+cm_ParTranslation:P:='Bilder bei einer Verschiebung (Schiebungsvektor)';
	BasePhrTit+cm_ParTranslationPointImage:P:='Bilder bei einer Verschiebung (Punkt-Bildpunkt)';
	BasePhrTit+cm_ParRotAngleNum:P:='Bilder bei einer Drehung (Grösse des Winkels)';
	BasePhrTit+cm_ParRotAngle3pt:P:='Bilder bei einer Drehung (Winkel bei 3 Punkten)';
	BasePhrTit+cm_ParHomRapport:P:='Bilder bei einer zentrischen Streckung (Streckzentrum, Streckfaktor)';
	BasePhrTit+cm_ParHomImage:P:='Bilder bei einer zentrischen Streckung (Streckzentrum, Punkt-Bildpunkt)';
	BasePhrTit+cm_ParSimilitudeCentreAngleRapport:P:='Bilder bei einer Drehstreckung (Zentrum, Winkel, Faktor)';
	BasePhrTit+cm_ParSimilitudeCentrePointImage:P:='Bilder bei einer Drehstreckung (Zentrum, Punkt-BildPunkt)';
	BasePhrTit+cm_ParProjection:P:='Bilder bei einer Orthogonalprojektion';
	BasePhrTit+cm_ParProjectionSurDroiteParallelementADroite:P:='Bilder bei einer Projektion auf eine Gerade, parallel zu einer Geraden';

	{PHRASES TITRES POUR LES LIGNES}

	BasePhrTit+cm_Segments:P:='Strecken';
	BasePhrTit+cm_DemiDroites:P:='Halbgeraden';

	BasePhrTit+cm_Droites2pts:P:='Geraden durch zwei Punkte';
	BasePhrTit+cm_Parallele:P:='Gerade parallel zu einer Geraden';
	BasePhrTit+cm_Perpendiculaire:P:='Gerade senkrecht zu einer Geraden';
	BasePhrTit+cm_Mediatrice:P:='Mittelsenkrechte';
	BasePhrTit+cm_Bissectrice:P:='Winkelhalbierende';
	BasePhrTit+cm_DroitePtCoef:P:='Gerade durch Punkt und Steigung';
	BasePhrTit+cm_DroiteEquation:P:='Gerade durch eine Gleichung';
	BasePhrTit+cm_DroiteNommeeDeuxPoints:P:='Benannte Gerade durch 2 Punkte';
	BasePhrTit+cm_DroiteAvecRepere:P:='Gerade mit Koordinatensystem';
	BasePhrTit+cm_DroiteImage:P:='Gerade als Bild einer Geraden';
	BasePhrTit+cm_DemiDroiteNommee:P:='Benannte Halbgerade durch Anfangspunkt-Punkt';
	BasePhrTit+cm_segmentNomme:P:='Benannte Strecke durch Endpunkte';

	BasePhrTit+cm_CerCentreRayon:P:='Kreis durch Mittelpunkt und Radius';
	BasePhrTit+cm_CerCentrePoint:P:='Kreis durch Mittelpunkt und Punkt';
	BasePhrTit+cm_CerCirconscrit:P:='Umkreis';
	BasePhrTit+cm_CerInscrit:P:='Inkreis';
	BasePhrTit+cm_CerCentreTangente:P:='Kreis durch Mittelpunkt und Tangente';
	BasePhrTit+cm_CerDiametre:P:='Kreis durch Durchmesser';
	BasePhrTit+cm_CerImage:P:='Kreis Bild eines Kreises';

	BasePhrTit+cm_DemiCercle:P:='Halbkreis';
	BasePhrTit+cm_ArcDefiniParCercle:P:='Kreisbogen (Endpunkte-Kreis)';
	BasePhrTit+cm_ArcDefiniParCentre:P:='Kreisbogen (Endpunkte-Mittelpunkt)';
	BasePhrTit+cm_RectDiagonale:P:='Rechteck (Diagonale)';
	BasePhrTit+cm_RectNumerique:P:='Rechteck (Koordinaten)';
	BasePhrTit+cm_PolygoneParSommets:P:='Vieleck';
	BasePhrTit+cm_PolygoneRegulier:P:='Regelmässiges Vieleck';

	BasePhrTit+cm_CourbeGraphe:P:='Graph einer schon erzeugten Funktion';
	BasePhrTit+cm_grapheFonction:P:='Graph einer Funktion';
	BasePhrTit+cm_CourbeLieu:P:='Ortskurve eines Punktes';
	BasePhrTit+cm_CourbeParametree:P:='Parametrische Kurve';
	BasePhrTit+cm_Polaire:P:='Kurve in Polarkoordinaten';
	BasePhrTit+cm_GrapheSuite:P:='Graph einer Folge';

  {PHRASES TITRES DU MENU TRANSFORMATIONS}

	BasePhrTit+cm_Translation:P:='Verschiebung (Vektor)';
	BasePhrTit+cm_TranslationPointImage:P:='Verschiebung (Punkt-Bildpunkt)';
	BasePhrTit+cm_SymetrieAxiale:P:='Geradenspiegelung';
	BasePhrTit+cm_SymetrieCentrale:P:='Punktspiegelung';
	BasePhrTit+cm_RotAngleNum:P:='Drehung (Grösse des Winkels)';
	BasePhrTit+cm_RotAngle3pt:P:='Drehung (Winkel drei Punkte)';
	BasePhrTit+cm_HomothetieDefinieParRapport:P:='Zentrische Streckung (Zentrum-Streckfaktor)';
	BasePhrTit+cm_HomothetieDefinieParImage:P:='Zentrische Streckung (Zentrum, Punkt-Bildpunkt)';
	BasePhrTit+cm_SimilitudeCentreAngleRapport:P:='Drehstreckung (Zentrum-Winkel-Faktor)';
	BasePhrTit+cm_SimilitudeCentrePointImage:P:='Drehstreckung (Zentrum, Punkt-Bildpunkt)';
	BasePhrTit+cm_Composee:P:='Verkettung zweier Abbildungen';

{PHRASES TITRES DU MENU NUMERIQUE}

	BasePhrTit+cm_VariableEntiere:P:='Freie ganze Variable in einem Intervall';
	BasePhrTit+cm_VariableReelle:P:='Freie reelle Variable in einem Intervall';
	BasePhrTit+cm_VariableEntiereLibre:P:='Freie ganze Variable';
	BasePhrTit+cm_VariableReelleLibre:P:='Freie reelle Variable';
	BasePhrTit+cm_CalculAlgebrique:P:='Algebraische Berechnung';
	BasePhrTit+cm_FonctionNumerique:P:='Funktion von 1 Variable';
	BasePhrTit+cm_FonctionExpression2var:P:='Funktion von 2 Variablen';
	BasePhrTit+cm_FonctionExpression3var:P:='Funktion von 3 Variablen';
	BasePhrTit+cm_SuiteNonRecurrente:P:='Folge (nicht rekursiv definiert)';
	BasePhrTit+cm_SuiteRecurrenteDordre1:P:='Folge (rekursiv, 1 Anfangsglied)';
	BasePhrTit+cm_SuiteRecurrenteDordre2:P:='Folge (rekursiv, 2 Anfangsglieder)';
	BasePhrTit+cm_FonctionDefinieParValeurs:P:='Funktion durch ihre Werte bestimmt';
	BasePhrTit+cm_IndicePremierNul:P:='Index des ersten nullwertigen Gliedes einer Folge';

	BasePhrTit+cm_CalLongueurSegment:P:='Länge einer Strecke';
	BasePhrTit+cm_CalRayonCercle:P:='Radius eines Kreises';
	BasePhrTit+cm_CalCoefficientDirecteur:P:='Steigung einer Geraden';
	BasePhrTit+cm_CalAireTriangle:P:='Flächeninhalt eines Dreiecks';
	BasePhrTit+cm_CalDistancePointDroite:P:='Entfernung Punkt-Gerade';
	BasePhrTit+cm_CalAbscissePointSurDroite:P:='Abszisse eines Punktes auf einer Geraden';
	BasePhrTit+cm_CalAngleGeometrique:P:='Grösse eines Winkels';
	BasePhrTit+cm_CalAngleVecteurs:P:='Grösse eines Winkels von zwei Vektoren';
	BasePhrTit+cm_CalProduitScalaire:P:='Skalarprodukt';
	BasePhrTit+cm_CalAbscissePointDansPlan:P:='x-Koordinate eines Punktes in der Ebene';
	BasePhrTit+cm_CalOrdonneePointDansPlan:P:='y-Koordinate eines Punktes in der Ebene';
	BasePhrTit+cm_CalAbscisseVecteur:P:='x-Koordinate eines Vektors';
	BasePhrTit+cm_CalOrdonneeVecteur:P:='y-Koordinate eines Vektors';

{PHRASES TITRES DIVERS CREATIONS}

	BasePhrTit+cm_Cadre:P:='Rahmen';
	BasePhrTit+cm_Repere:P:='Koordinatensystem';
	BasePhrTit+cm_UniteDeLongueur:P:='Längenmass';
	BasePhrTit+cm_Calculvectoriel:P:='Vektor durch einen Ausdruck bestimmt';
	BasePhrTit+cm_VecteurRepere:P:='Vektor durch seine Koordinaten bestimmt';
	BasePhrTit+cm_DemiPlanDroitePoint:P:='Halbebene (Gerade-Punkt)';
	BasePhrTit+cm_DemiPlanInequation:P:='Halbebene (Ungleichung)';

{PHRASES TITRES DU MENU AFFICHAGES}

	BasePhrTit+cm_F9ScalaireDejaDefini:P:='Anzeige des Werts einer numerischen Variablen';
	BasePhrTit+cm_F9CoordonneesPoint:P:='Anzeige der Koordinaten eines Punktes';
	BasePhrTit+cm_F9EquationDroite:P:='Anzeige einer Gleichung einer Geraden (Form AX+BY=C)';
	BasePhrTit+cm_F9EquationReduite:P:='Anzeige der Gleichung (Hauptform) einer Geraden (Y=AX+B oder X=A)';
	BasePhrTit+cm_AffichageLongueurSegment:P:='Anzeige der Länge einer Strecke';
	BasePhrTit+cm_AffichageAireTriangle:P:='Anzeige des Flächeninhaltes eines Dreiecks';
	BasePhrTit+cm_AffichageAngleGeometrique:P:='Anzeige einer Grösse von einem Winkel';
	BasePhrTit+cm_AffichageTexte:P:='Anzeige eines Textes';

{PHRASES TITRES DU MENU COMMANDES}

	BasePhrTit+cm_ComCreationIterative:P:='Befehl für iterative Erzeugung';
	BasePhrTit+cm_ComDessin:P:='Befehl für Zeichnung (im Ganzen)';
	BasePhrTit+cm_ComDessinParEtapes:P:='Befehl für Zeichnung (in Etappen)';
	BasePhrTit+cm_ComAleatoire:P:='Befehl für zufällige Zuweisungen';
	BasePhrTit+cm_ComPosition:P:='Befehl für Gespeicherte Zuweisungen';
	BasePhrTit+cm_ComTrace:P:='Befehl für Spur-Modus an';
	BasePhrTit+cm_ComAffectation:P:='Befehl für direkte Zuweisungen';
	BasePhrTit+cm_ComZoomSurPoint:P:='Befehl für Zoom an einem Punkt';
	BasePhrTit+cm_ComTraceALaDemande:P:='Befehl für Spur-Modus (nach Wahl) an';
	BasePhrTit+cm_ComSelection:P:='Befehl für die Steuerung mit der Tastatur';
	BasePhrTit+cm_ComRepetition:P:='Befehl für Befehlewiederholung';
	BasePhrTit+cm_ComNettoyageTraces:P:='Befehl für Spur-Modus aus';
	BasePhrTit+cm_ComTableauDeValeurs:P:='Befehl für Wertetabelle';

{PHRASES TITRES HORS MENU CRÉER}

	BasePhrTit+cm_Renommer:P:='Umbenennen';
	BasePhrTit+cm_limiteCadre:P:='Zeichnungen einrahmen';
	BasePhrTit+cm_AffecterVariableNumerique:P:='Einer freien numerischen Variable Wert zuweisen';
	BasePhrTit+cm_AffecterPointSurPoint:P:='Einen freien Punkt auf einen Punkt legen';
	BasePhrTit+cm_AffecterPointParCoordonnees:P:='Einem freien Punkt Koordinaten zuweisen';
	BasePhrTit+cm_modifierParametresPilotage:P:='Steuerungsparameter der Tastatur verändern';
	BasePhrTit+cm_ModifierDupliquer:P:='Ein Objekt Verändern/Verdoppeln';
	BasePhrTit+cm_DelaiDeMiseAlheure:P:='Intervalle zwischen Zeitmessungen';
	BasePhrTit+cm_Imprimer:P:='Drucken';
	BasePhrTit+cm_CopierAjuster:P:='Angepasste Kopie des Bildes';
	BasePhrTit+cm_CreerPrototype:P:='Prototyp erzeugen';
 
{ PHRASES DE COMMENTAIRES}
  phrComVariableConcernee:P:='Betroffene Variable: #1';
  phrComDroiteEquation:P:='X und Y benutzen. Beispiel: 2X-3Y+5=0';
  phrComSeparateurs:P:='Die Namen mit Leerzeichen trennen';
  phrComDroiteAvecRepere:P:='Um das Koordinatensystem zu definieren geben sie:';
  phrComInequation:P:='X und Y benutzen. Beispiel: 2X-3Y+5<0';
  phrComBarycentre:P:='Beispiel: (A,-2) (B,3)';
  phrComComTracesAlaDemande:P:='Man wird ENTER benutzen, um jede Spur zu behalten';
  phrComPolaire:P:='Der Parameter wirdt \~q;s:~q\ im Text geschrieben';
  phrComImageLimitee:P:='Bild vom doppelten Rahmen begrenzt';
  phrComComTableauDeValeurs:P:='Beispiel: (n,0) (x,6)';
  phrComDecoupageAsterisque:P:='Für eine Funktion durch ihre Werte bestimmt'
  	+chr(13)+'hat die Anzahl der Punkte (20 bis 1000) keine Bedeutung.';
	phrComComVueMemorisee:P:='Die aktuelle Ansicht wird gespeichert';
	phrComPlanEquation:P:='X,Y und Z benutzen. Beispiel: 2X-3Y+Z+5=0';
	phrComRotationPointImage:P:='Der Winkel ist durch einen Flächenwinkel bestimmt';
	phrComComRotationAbsolue:P:='Koordinaten des Achsenvektors:';
	phrComParametresProjection:P:='Für einen Einheitsvektor senkrecht zum Bildschirm:';
	phrComPointsMaillage:P:='Maximal 10000 Punkte (Beispiel: 100x100)';

  MotBoutonOk:P:='Ok';
  MotBoutonAide:P:='Hilfe';
  MotBoutonAnnuler:P:='Zurück';
  MotBoutonCopier:P:='Kopieren';
  MessGoFenetrNomFigure:P:='Figur #1';
  MessGoFenetrFigureChangee:P:='Die Figur wurde verändert.';
  MessGoFenetrSauvegarde:P:='Wollen Sie die Figur speichern ?';
  MessGoFenetrFermerEditeurTexte:P:='Das Fenster vom Texteditor muss geschlossen werden.';
  MessGoFenetrAvantdeFermer:P:='Bevor sie diese Figur schliessen,'+chr(13)+'schliessen sie alle ihre Dialogkästen';
  MessGoFenetrChoisirSelectionTrace:P:='Kein Objekt wurde ausgewählt.'+chr(13)+'(Objektwahl-für-Spur Menü benutzen.)';
  MessGoFenetrTrace:P:='Spur-Modus unmöglich !';
  MessGoFenetrTraceALaDemande:P:='Spur-nach-Wahl-Modus unmöglich !';
  MessGoFenetrPasDeLibreActif:P:='Sie müssen zuerst das Objekt zu steuern auswählen.'+chr(13)+'(Mit-der-Tastatur-Steuern Menü benutzen.)';
  MessGoFenetrModifParamPilotage:P:='Veränderung unmöglich !';
  MessGoFenetrImpressionInutile:P:='Druck aufgegeben';
  MessGoFenetrFenetreAImprimerVide:P:='Kein Objekt der Figur '+chr(13)+'#1 ist gezeichnet.';
  MessGoFenetrImpression:P:='Druck von #1';
  MessGoFenetrAffichagesTropSerres:P:='Die Anzeigen sind zu eng zueinander.'+chr(13)+'Wollen sie trotzdem drucken ?';
  MessGOFenetrZoneAffichagesTropPetite:P:='Die Anzeigezone ist nicht hoch genug.'+chr(13)+'Wollen sie trotzdem drucken ?';
  MessGOFenetrObjetsHorsZone:P:='Manche Objekte werden überlaufen.'+chr(13)+'Wollen sie trotzdem drucken ?';
  MessGOFenetrNomFichierIncorrect:P:='Der Name #1 ist nicht richtig.';
  MessGOFenetrNomDunFichierDejaOuvert:P:='Eine genannte Figur #1'+chr(13)+'ist schon an.';
  MessGOFenetrFichierExisteDeja:P:='Die Datei #1 '+chr(13)+'existiert schon, wollen sie sie ersetzen ?';
  MessGOFenetrFichierExisteEtProtege:P:='Die Datei #1 '+chr(13)+'existiert schon und ist beschützt.';
  MessGOFenetrVerifiezLeLecteur:P:='Prüfen sie den Laufwerk nach.';
  MessGOFenetrLecteurNonPret:P:='Der Laufwerk ist nicht bereit.';
  MessGOFenetrPasAssezDePlace:P:='Es gibt nicht genug Platz auf dem Speicherplatz.';
  MessGOFenetrEditionImpossible:P:='Bearbeiten unmöglich';
  MotGoFenetrOptionsMenu:P:='Optionen der Menü von #1';
  MotGOFenetrErreurEnregistrement:P:='Fehler bei der Speicherung';
  MotGOFenetrEnregistrement:P:='Speicherung';
  MotGOFenetrEnregistrementDe:P:='Speicherung von #1';
  MotGoDlgsLecteurNonPret:P:='Vorsicht ! Laufwerk nicht bereit.';
  MotGoDlgsErreur:P:='Fehler !';
  MotGoDlgsAucunLecteurPret:P:='Vorsicht ! Kein Laufwerk ist bereit.';
  {A reprendre en 2002}
  MotGoStyleTitre:P:='Arten ';
  MotGoStyleFermer:P:='  Zu  '; {inutilisé?}
  MotGoStylePoint:P:='Punkt';   {longueur maxi: 15}
  MotGoStyleLigne:P:='Linie';    {longueur maxi: 15}
  MotGoStyleRepere:P:='Koord.';     {longueur maxi: 15}
  MotGoStyleMotif:P:='Muster';        {longueur maxi: 15}
  MotGoStyleMaillage:P:='Maschennetz';       {longueur maxi: 15}
  MotGoStyleSelection:P:='Auswahl'; {longueur maxi: 15}
  MotGoStyleNon:P:='nicht';   {longueur exacte: 7}
  MotGoStyleDessine:P:='gezeich.';   {longueur exacte: 7 il sera donc tronqué}
  MotGoStyleCouleurCourante:P:=' aktuelle Farbe ';   {longueur exacte: 16}
  MessGoSaisieSaisieIncomplete:P:='Eingabe nicht komplett';
  MessGoSaisieAttention:P:='Vorsicht !';
  MotGoSaisieExpression:P:='Ausdruck';
  MotGoInfObjHistorique:P:='Entwicklungsgechichte der Konstruktion';
  MotGoInfobjHistoInterdit:P:='verboten';
  MotGoInfobjAccesInterdit:P:='Objekt mit verbotenem Zugang.';
  MotGoInfobjBloque:P:='Unsteuerbares Objekt';
  MotGoInfobjProtege:P:='Geschütztes Objekt';
  MotGoInfobjBloqueEtProtege:P:='Unsteuerbares und geschütztes Objekt';
  MotGoInfobjProtegeRappelLimite:P:='Geschütztes Objekt mit limitierten Wiederruf';
  MotGoInfobjProtegeSaufRedefinition:P:='Geschütztes Objekt ausser von neu definieren';
  MotGoInfobjTitreFenInfo:P:='Informationen über ein Objekt';
  MotGoRappelPasDObjetConcerne:P:='----- Kein betroffenes Objekt -----';
  MotGoRappelObjetsPredefinis:P:='----- VORDEFINIERTE OBJEKTE -----';
  MotGoRappelObjetsConstruits:P:='----- ERZEUGTE OBJEKTE -----';
  MotGoRappelAffichages:P:='----- ANZEIGE -----';
  MotGoRappelCommandes:P:='----- BEFEHLE -----';
  MotGoRappelRappelsUtiles:P:='Nützliche Erinnerungen';
  MotEditWndsPasTrouve:P:='nicht gefunden.';
  MotEditWndsChercherRemplacer:P:='Suchen/Ersetzen';
  MotEditWndsRemplacerCetteOccurrence:P:='Diesen Fall ersetzen ?';
  MotEditWndsSansNom:P:='(ohne Name)';
  MotEditWndsEnregistrer:P:='Speichern ?';
  MotEditWndsAChangeEnregistrer:P:='wurde verändert.'+chr(13)+'um die Veränderungen nicht zu verlieren,'+chr(13)+'führen sie den Text aus (Taste Rückgängig machen)'+chr(13)+'oder speichern sie ihn (Taste Ja).'+chr(13)+'Speichern ?';
  MotEditWndsTexteModifie:P:='Modifizierte Text';
  MotEditWndsRemplacerSelection:P:='Ausgewählte Text ersetzen?';
  MotEditWndsInsertion:P:='Einfügen';
  MotEditWndsTexteAInsererTropLong:P:='Text zum einfügen zu lang.';
  MotEditWndsErreurdInsertion:P:='Fehler bei der Einfügung';
  MotEditWndsFichierTropLong:P:='Datei zu gross.';
  MotEditWndsChargementImpossible:P:='Aufladen unmöglich';
  MotEditWndsFaireSelection:P:='Sie müssen ein Teil des Textes auswählen.';
  MotEditWndsErreur:P:='Fehler';
  MotEditWndsProblemeMemoire:P:='Nicht genug Arbeitspeicher zu verfügung.';
  MotEditWndsFermerCommentaire:P:='Kommentar Bearbeitungsmenü schliessen';
  MotEditWndsCommentaireModifie:P:='Wenn sie schliessen ohne Auffrischung,'+chr(13)+'die Veränderungen werden verloren.'+chr(13)+'Trotzdem schliessen?';

(************************************************************
***  POUR LES BOUTONS OU COMBO-BOX  (utiles dans GPinterf)***
************************************************************)
	phrQuestionAcreerQuandMeme:P:='Bestätigen Sie die Erzeugung? (J/N):';
  phrVoulezVousRedefinir:P:='Wollen Sie #1 umdefinieren? (J/N):';
  phrOUI:P:='Ja';
  phrNON:P:='Nein';
  phrLargeurFenetre:P:='Breite des Bildes';
  phrLongueurCercle:P:='Länge des Kreises #1';
  phrLongueurArc:P:='Länge des Kreisbogens #1';
  phrLongueurSegment:P:='Länge der Strecke #1';
  phrUniteUoxy:P:='Längenmass Uoxy';
  phrUniteRepereDroite:P:='Längenmass von #1';
  phrPilotageBoucle:P:='mit Iterationsschleife';
  phrPilotageNonBoucle:P:='ohne Iterationsschleife';
  phrToucheCommandeDejaUtilisee:P:='Die ausgewählte Taste ist'+chr(13)+'schon für einen anderen Befehl benutzt.'+chr(13)+'Wollen Sie wirklich die Befehle zusammenstellen?';
  phrAucunSousEntenduObjetApiloter,phrAucun:P:='kein';

(***************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''ERREUR  **
****************************************************)
{phrases pour objets invalides mais pouvant être créés quand même}
  er_demiDroiteInvalide:P:='Die benutzte Punkte liegen aufeinander.';
  er_MotifNonPrecise:P:='Ungültigkeitsgrund nicht gegeben.';
  er_PointsConfondus:P:='Die Punkte liegen aufeinander.';
  er_PointsAlignes:P:='Die Punkte liegen auf der gleichen Geraden.';
  er_PointsNonAlignes:P:='Die Punkte liegen nicht auf der gleichen Geraden.';
  er_AntecedentInvalide:P:='Mindestens ein der Urbilder ist ungültig.';
  er_ActCalculImpossible:P:='Eine Berechnung ist unmöglich.';
  er_AucunPointSurCourbe:P:='Die Kurve hat keinen Punkt.';
  er_BarycentreInexistant:P:='Die Summe der Koeffizienten ist gleich Null.';
  er_RapportHomothetieNonNul:P:='Der Streckfaktor darf nicht Null sein.';
  er_ActDistanceNegative:P:='Eine Entfernung darf nicht negativ sein.';
  er_ActAngleNonDefini:P:='Winkel nicht bestimmt: die Punkte liegen aufeinander.';
  er_ActAetBtousDeuxNuls:P:='Die Koeffiziente von X und Y dürfen nicht'+chr(13)+'gleichzeitig null sein.';
  er_ActDroitesNonSecantes:P:='Die zwei Gerade schneiden sich nicht.';
  er_ActDroiteCercleNonSecants:P:='Die Gerade und der Kreis schneiden sich nicht.';
  er_ActCerclesNonSecants:P:='Die zwei Kreise schneiden sich nicht.';
  er_PointNonSurDroite:P:='Der Punkt liegt nicht auf der Geraden.';
  er_PointNonSurCercle:P:='Der Punkt liegt nicht auf dem Kreis.';
  er_ActNombreDeSommetsIncorrect:P:='Die Anzahl der Ecken stimmt nicht.';
  er_ActDecoupageIncorrect:P:='Die Anzahl der gewünschten Punkte stimmt nicht.';
  er_PointActuellementSurDroite:P:='Der Punkt liegt auf der Geraden.';
  er_CentresConfondus:P:='Die Kreise sind konzentrisch.';
  er_droiteInvalide:P:='Die Gerade ist ungültig: die Punkte liegen aufeinander.';
  er_vecteurNul:P:='Beide Vektoren dürfen nicht Null sein.';
  er_cercleDeRayonNul:P:='Der Radius eines Kreisbogens darf nicht Null sein.';
  er_droiteVerticale:P:='Die Gerade ist parallel zu y-Achse.';
  er_premierPoint:P:='Der erste Punkt ist kein SchnittPunkt.';
  er_RapportSimilitudeNonNul:P:='Der Streckfaktor darf nicht Null sein.';
  er_AngleSimilitudeNonDefini:P:='Der Winkel kann nicht bestimmt sein.';
  er_VecteurDuRepereNul:P:='Ein Basisvektor darf nicht Null sein.';
  er_AxesRepereNonConforme:P:='Die Achsen des Koordinatensystems müssen'+chr(13)+'zu den Achsen von Roxy parallel sein';
  er_HauteurLargeurPositives:P:='Die Höhe und die Breite müssen positiv sein.';
  er_VecteursColineaires:P:='Die Basisvektoren sind entweder kolinear oder zu klein.';
  er_BornesIncorrectes:P:='Die Schranken des Intervalls stimmen nicht.';
  er_RayonPositif:P:='Der Radius muss positiv sein.';
  er_UniteDeLongueurNonNul:P:='Der gegebene Vektor ist Null.';
  er_ValeurHorsLimites:P:='Ein gegebener Wert liegt ausserhalb der Grenzwerte.';
  er_IndicePremierTermeIncorrect:P:='Der Index des ersten Gliedes stimmt nicht.';
  er_AngleRotationNonDefini:P:='Der Drehungwinkel ist nicht definiert.';
  er_piloteInvalide:P:='Das Steuerungsobjekt ist ungültig.';
  er_piloteIndependant:P:='Das Objekt das die Ortskurve folgt ist unabhängig'+chr(13)+'von dem Steuerungsobjekt.';
  er_RapportHomothetieNonDefini:P:='Berechnung des Streckfaktors unmöglich:'+chr(13)+'die Punkte liegen aufeinander.';
  er_RapportHomothetieHorsLimites:P:='Der Wert des Streckfaktors ist ausser Grenzen.';
  er_BornesHorsFenetre:P:='Die Werte der Schranken des Intervalls stellen den Graph ausser dem Fenster.';
  er_indicePremierNulInvalide:P:='Index des ersten nullwertigen Gliedes nicht gefunden.';
  er_ActABCtousTroisNuls:P:='Die Koeffiziente von X, Y und Z dürfen nicht'+chr(13)+'gleichzeitig Null sein.';
  er_pourPolygoneEnveloppe:P:='#1 ist weder ein Punkt noch ein Vieleck.';
  er_pourPolyedreEnveloppe:P:='#1 ist weder ein Punkt noch ein Vieleck, noch ein Polyeder.';
  er_cerclesSecantsEnUnSeulPoint:P:='Die Kreise schneiden sich in einem einzigen Punkt.';
  er_droiteCercleSecantsEnUnSeulPoint:P:='Die Gerade und der Kreis schneiden sich in einem einzigen Punkt.';
  er_tropDaretes:P:='Die Anzahl von Kanten eines Netzes (bzw eines Polyeders) muss kleiner als 160 sein.';
  er_tropDeCotes:P:='Die Anzahl von Seiten einer Fläche (bzw eines Vielecks) muss kleiner als 40 sein.';
  er_sommetsCoplanaires:P:='Die Ecken liegen in der gleichen Ebene.';
  er_tropDeFaces:P:='Die Anzahl von Flächen eines Polyeders muss kleiner als 50 sein.';
  er_VecteursCoplanaires:P:='Die drei Basisvektoren sind entweder zu klein oder in der gleichen Ebene.';
  er_ActDroiteSphereNonSecantes:P:='Die Gerade und die Kugeloberfläche schneiden sich nicht.';
  er_tropDeSommets:P:='Die Anzahl von Ecken eines Polyeders (bzw eines Vielecks) muss kleiner als 80 sein.';
  er_RayonPositifouNul:P:='Der Radius muss positiv sein.';
  er_PlanInvalide:P:='Die Ebene ist ungültig (Die Punkte liegen auf der gleichen Geraden).';
  er_DroitesParalleles:P:='Die zwei Geraden sind parallel.';
  er_VecteurAxial:P:='Der Achsenvektor darf nicht Null sein.';
  er_DroitesNonCoplanaires:P:='Die Geraden liegen nicht in der gleichen Ebene.';
	er_PlanDroiteNonSecants:P:='Die Ebene und die Gerade schneiden sich nicht.';
  er_DroiteParalleleAuPlan:P:='Die Gerade ist parallel zu der Ebene.';
  er_PlanNonSecants:P:='Die Ebenen schneiden sich nicht.';
  er_BissectriceNonDefinie:P:='Die Winkelhalbierende ist nicht bestimmt, weil die Punkte auf der gleichen Geraden liegen.';
  er_CentreNonDansPlan:P:='Der MittelPunkt liegt nicht in der Ebene.';
  er_PointNonDansPlan:P:='Der Punkt liegt nicht in der Ebene.';
  er_PointCentreConfondus:P:='Der MittelPunkt und der Punkt liegen aufeinander.';
  er_PointSurAxe:P:='Der Punkt gehört zu der Achse.';
  er_PlanSphereNonSecants:P:='Die Ebene und die Kugeloberfläche schneiden sich nicht.';
  er_PointsNonEquidistantsAxe:P:='Die Anfangspunkt und der Endpunkt müssen gleich weit entfernt zu der Achse sein.';
  er_PointNonDansPlanPerpendiculaireAxe:P:='Die Anfangspunkt und der Endpunkt müssen in der gleichen Ebene, senkrecht zu der Achse liegen.';
  er_planPolyedreNonSecants:P:='Die Ebene und das Polyeder schneiden sich nicht.';
  er_polyedreDemiEspaceNonSecants:P:='Der Halbraum und das Polyeder schneiden sich nicht.';
  er_polyedresNonSecants:P:='Die Polyeder schneiden sich nicht.';
  er_hauteurPositive:P:='Die Höhe muss positiv sein.';
  er_patronTropDeSommets:P:='Die Eckenanzahl eines PolyerderNetzes muss kleiner als 160 sein.';
  er_droitesConfondues:P:='Die Geraden liegen übereinander.';
  er_demiEspaceNonDefini:P:='Der Halbraum ist nicht definiert.';
  er_intersectionVide:P:='Der Schnitt ist leer.';
  er_intersectionReduiteAunPoint:P:='Der Schnitt enthalt nur einen Punkt.';
  er_spheresNonSecantes:P:= 'Die Kugeloberflächen schneiden sich nicht.';
  er_sommetSurArete:P:='#1 würde auf der Kanten [#2] liegen.';
  er_sommetsConfondus:P:='Die Ecken #1 und #2 würden übereinander liegen.';
  er_sommetInterieurPolyedre:P:='#1 würde im Inneren des Polyeders'+chr(13)+'#2 liegen.';
  er_sommetInterieurPolygone:P:='#1 würde im Inneren des Polygons'+chr(13)+'#2 liegen.';
  er_sommetInterieurFace:P:='#1 würde im Inneren der Seitenfläche'+chr(13)+'#2 liegen.';
  er_OptionImpossibleDeCreer:P:='Erzeugung von ungültigen Objekten verboten in dieser Figur';

{phrases pour objets ne pouvant pas être créés}
  er_NomIncorrect:P:='Ungültige Eingabe:'+chr(13)+' #1.';
  er_StructureSaturee:P:='Struktur übersättigt.';
  er_objetDefiniApartirDeLuiMeme:P:='Das Objekt #1 kann nicht aus sich selbst definiert werden.';
  er_DefinitionCirculaire:P:='Die Objekte #1 und #2 können nicht sich gegenseitig definieren.';
  er_NomInconnu:P:='Der Name #1 ist unbekannt.';
  er_NomDejaUtilise:P:='Ein Objekt #1 existiert schon.';
  er_DonneeManquante:P:='Eine Eingabe fehlt.';
  er_RedefinitionImpossible:P:='#1 umdefinieren verboten.';
  er_PointsDifferentsExiges:P:='Die Punkte müssen verschieden sein.';
  er_SommeCoefNulle:P:='Die Summe der Koeffizienten darf nicht Null sein.';
  er_RapportHomothetieNonValable:P:='Der Streckfaktor darf nicht Null sein.';
  er_RapportSimilitudeNonValable:P:='Der Streckfaktor darf nicht Null sein.';
  er_doitResterLibrePourCommande:P:='#1 muss frei bleiben, weil es'+chr(13)+'in einem Befehl als frei benutzt ist.';
  er_NombreIncorrect:P:='Ungültige Anzahl.';
  er_DistanceNegative:P:='Eine Entfernung darf nicht negativ sein.';
  er_EchelleNonPositive:P:='Ein Massstab muss positiv sein.';   {inutilisé?}
  er_AngleNonDefini:P:='Winkel nicht definiert.';
  er_RepereNonOrthonorme:P:='Koordinatensystem nicht orthonormal.';
  er_IncompatibleAvecUnLieu:P:='#1 ist zum Steueren benutzt und'+chr(13)+'muss dann in einem Intervall variieren.';
  er_NombreDeSommetsIncorrect:P:='Ungültige Anzahl von Ecken.';
  er_SommetsConsecutifsIdentiques:P:='Zwei nacheinander gegebene Ecken sind gleich.';
  er_DecoupageIncorrect:P:='Die Anzahl der gewünschten Punkte stimmt nicht.';
  er_NombreImpairDePoints:P:='Es gibt eine ungerade Anzahl von Punkte in der Liste.';
  er_LigneDejaCreee:P:='#1 kann nicht zwei mal erzeugt werden.';
  er_ExtremitesDistinctesExigees:P:='Die Extremitäten müssen verschieden sein.';  {inutilisé?}
  er_TropDeVariables:P:='Ein Ausdruck enthält zuviele Variablen.';
  er_SyntaxeIncorrecte:P:='Die Syntax eines Ausdrucks stimmt nicht.';
  er_TropDeConstantes:P:='Ein Ausdruck enthält mehr als  28 Konstanten.';
  er_CalculImpossible:P:='Eine Berechnung ist nicht möglich.';
  er_AucuneVariableAutorisee:P:='Keine Variable ist erlaubt.';
  er_TropDeCreations:P:='Zuviele Erzeugungen.';
  er_BorneManquante:P:='Es fehlt eine Schranke des Intervalls.';
  er_MaxObjets:P:='Die Anzahl von Objekten muss kleiner als 250 sein.';
  er_UtiliserVecPourUnVecteur:P:='Schreiben Sie vec(#1) für den Vektor #1.';
  er_operationNonDefinieSurPoints:P:='Eine Rechnungsart ist nicht definiert.';    {inutilisé?}
  er_typesIncompatiblesDansUneOperation:P:='Inkompatibele Typen in einer Rechnungsart.';
  er_AmbiguAsurBfoisC:P:='Ein unklarer Ausdruck so wie A/B*C'+chr(13)+'muss mit Klammern präziser geschrieben werden.';
  er_AmbiguAsurBsurC:P:='Ein unklarer Ausdruck so wie A/B/C'+chr(13)+'muss mit Klammern präziser geschrieben werden.';
  er_AmbiguApuissanceBpuissanceC:P:='Ein unklarer Audruck so wie A^B^C'+chr(13)+'muss mit Klammern präziser geschrieben werden.';
  er_UtiliserMuPourUneRelation:P:='Die Funktion µ is die einzige'+chr(13)+'die kann eine Relation als Argument kriegen.';
  er_ArgumentDeMuDoitEtreRelation:P:='Das Argument der Funktion µ muss eine Relation sein.';
  er_ArgumentDeVecNonValable:P:='Ein Vektor wurde schlecht geschrieben.';
  er_virguleManquanteDansFonctionAdeuxVariables:P:='Es fehlt warscheinlich ein Komma'+chr(13)+'(Function von 2 Variablen?).';
  er_virguleManquanteDansFonctionAtroisVariables:P:='Es fehlt warscheinlich ein Komma'+chr(13)+'(Function von 3 Variablen?).';
  er_virguleHorsFonctionAdeuxVariables:P:='Ein Komma ist ungültig.';
  er_nomDunObjetExistantNeConvenantPas:P:='Das Objekt #1 passt hier nicht.';
  er_ToucheNonValable:P:='Der Name der Taste stimmt nicht.';
  er_toucheReservee:P:='Die Taste ist reserviert.';
  er_objetNonAccessible:P:='Es gibt schon ein Objekt #1,'+chr(13)+'aber mit verbotenem Zugang.';
  er_objetNePouvantEtrePilote:P:='Dieses Objekt kann nicht ein Steuerungsobjekt werden.';
  er_listesIncompatibles:P:='Die zwei Listen müssen gleich viele Elementen haben.';
  er_ManqueVariableMuette:P:='Sie müssen den Namen der lokalen Variablen wählen.';
  er_ObjetNonLibre:P:='Das Objekt #1 ist nicht frei.';
  er_AffectationImpossible:P:='Die Zuweisung ist nicht möglich.';
  er_ObjetNonModifiable:P:='Das Objekt #1 ist nicht veränderbar.';
  er_RedefinitionImpossibleDroiteGraduee:P:='Umbestimmung nicht möglich,'+chr(13)+'diese Gerade muss ein Koordinatensystem tragen.';    {inutilisé?}
  er_PasDePilotagePositif:P:='Der Schritt muss positiv sein.';
  er_PasDePilotageEntier:P:='Der Schritt muss ganz sein.';
  er_EquationDeDroiteIncorrecte:P:='Gleichung ungültig als Geradengleichung.';
  er_EquationDePlanIncorrecte:P:='Gleichung ungültig als Gleichung einer Ebene.';
  er_CreationInvalide:P:='#1 würde ungültig sein.';
  er_ULAPreciser:P:='Sie müssen nachdem was sie geschrieben haben,'+chr(13)+'den Längenmass eingeben.';
  er_PressePapierNonDisponible:P:='Der Speicherplatz ist besetzt.';
  er_PhraseIncorrecte:P:='Ungültiger Satz.';
  er_Erreur:P:='FEHLER';
  er_LigneNonExecutable:P:='Satz nicht ausführbar.';
  er_ObjetNonDessinable:P:='Das Objekt #1 ist nicht zeichenbar.';
  er_MotNonReconnu:P:='Wort nicht anerkannt: #1';
  er_ObjetBloque:P:='Die Steuerung des freien Objekt #1 ist verboten.';
  er_DroiteNonReperee:P:='Sie müssen zwei Punkte eingeben'+chr(13)+'oder eine Gerade mit Koordinatensystem,'+chr(13)+'das ist nicht der Fall in #1.';
  er_ValeurIncorrecte:P:='Ungültiger Wert: #1.';
  er_UniteDAngleIncorrecte:P:='Der Bogenmass stimmt nicht.';
  er_ListeIncorrecte:P:='Eine Liste stimmt nicht.';
  er_ChoixPas:P:='Der Schritt kann nicht gleichzeitig parametrisiert'+chr(13)+'und veränderbar mit + oder -.';
  er_RenommerProtege:P:='Es ist unmöglich #1 zu umbenennen, wegen Schutz.';
  er_PointSurDroite:P:='Der Punkt gehört zu der Geraden.';
  er_MajusculeOublieePourX:P:='Sie haben vielleicht die Grossbuchstabe für X vergessen.';
  er_MajusculeOublieePourY:P:='Sie haben vielleicht die Grossbuchstabe für Y vergessen.';
  er_MajusculeOublieePourZ:P:='Sie haben vielleicht die Grossbuchstabe für Z vergessen.';
  er_InequationIncorrecte:P:='Die Ungleichung stimmt nicht.';
  er_RelationAttendue:P:='Der Ausdruck #1'+chr(13)+'ist keine Relation.';
  er_EquationAttendue:P:='Der Ausdruck #1'+chr(13)+'ist keine Gleichung.';
  er_InequationAttendue:P:='Der Ausdruck #1'+chr(13)+'ist keine Ungleichung.';
  er_VecteurAttendu:P:='Der Ausdruck #1'+chr(13)+'ist kein vektorieller Ausdruck.';
  er_NombreAttendu:P:='Der Term #1'+chr(13)+'ist kein numerischer Ausdruck.';
  er_AetBtousdeuxnuls:P:='Die Koeffizienten von X und Y dürfen nicht beide null sein.';
	er_ABCtousTroisnuls:P:='Die Koeffizienten von X, Y  und Z dürfen nicht alle null sein.';
  er_TropDExpressions:P:='Zuviele Ausdrücke.';
  er_fermeOuvert:P:='Eine Halbebene ist offen oder zu.';
  er_tailleNom:P:='Der Name eines Objektes '+chr(13)+'darf nicht mehr als vier Schritzeichen haben.';
  er_premierCaractere:P:='Der Name eines Objektes'+chr(13)+'muss mit einer Buchstaben anfangen.';
  er_deuxiemeCaractere:P:='Das zweite Schritzeichen von #1'+chr(13)+'stimmt nicht.';
  er_troisiemeCaractere:P:='Das dritte Schritzeichen von #1'+chr(13)+'stimmt nicht.';
  er_quatriemeCaractere:P:='Das vierte Schritzeichen von #1'+chr(13)+'stimmt nicht.';
  er_pointOuDroitexouy:P:='Ein Punkt oder eine Gerade'+chr(13)+'dürfen nicht x oder y genannt werden.';
  er_contientNomDeFonction:P:='Der Name #1 enthält den Namen'+chr(13)+'der Funktion oder Rechnungsart #2.';
  er_objetNePouvantLaisserDeTraces:P:='#1 kann keinen Spur haben.';
  er_donneesIncompatibles:P:='Die Eingaben sind inkompatibel.';
  er_bornesIdentiques:P:='Die Endpunkte sind gleich.'; {inutilisé?}
  er_nomGenantPourLobjet:P:='Der Name #1 würde 2 mal benutzt,'+chr(13)+'in verschiedenen Sinnen,'+chr(13)+'in der Definition des Objektes #2.';
  er_retraitAffectantProtege:P:='Die Abschaffung von #1'+chr(13)+'würde zu der Abschaffung eines beschützten Objektes führen.';
  er_numeroMenuIncorrect:P:='#1 ist eine Option/Menüanzahl ungültig.';
  er_selectionTraceNonFaite:P:='Kein Objekt wurde ausgewählt.'+chr(13)+'Benutzen Sie zuerst das Objektwahl-für-Spur Menü.';
  er_selectionPilotageNonFaite:P:='Kein Objekt wurde ausgewählt.'+chr(13)+'Benutzen Sie zuerst das mit-der-Tastatur-steuern Menü.';
  er_droiteDoitResterGraduee:P:='Die Gerade #1 muss eine Gerade'+chr(13)+'mit Koordinatensystem bleiben, wegen des Objektes #2.';
  er_libreNonAleatoire:P:='Die Variable #1 ist nicht acceptiert'+chr(13)+'für eine zufällige Zuweisung.';
  er_antecedentDifferentDuCentre:P:='Das Urbild muss verschieden'+chr(13)+'als das Zentrum sein.';
  er_nomDuneSuiteIncorrect:P:='Der Name einer Folge'+chr(13)+'darf nur ein Schriftzeichen haben.'+chr(13)+'(Das Schriftzeichen n ist verboten)';
  er_entierNaturelAttendu:P:='Die Indexen müssen ganze Zahlen von 0 bis 30000 sein.';
  er_definitionDuTermedindiceN:P:='Für eine Definition by einem Text,'+chr(13)+'der Ausdruck muss mit #1(n)=  anfangen.';
  er_confusionAvecNomDuneSuite:P:='Der Name des Objektes #2 stört'+chr(13)+'wegen der Folge genannt #1.';
  er_parenthesageFonctionSuite:P:='Das Argument einer Funktion oder einer Folge'+chr(13)+'muss zwischen Klammern sein.';
  er_suiteRecurrenteDordre1MalDefinie:P:='Um das Glied mit Index n zu definieren,'+chr(13)+'benutzen Sie nur #1(n-1).';
  er_suiteRecurrenteDordre2MalDefinie:P:='Um das Glied mit Index n zu definieren,'+chr(13)+'benutzen Sie nur #1(n-1) oder #1(n-2).';
  er_Impression:P:='Drucken unmöglich.';
  er_ProblemeLargeurImpression:P:='Die gesammte Breite ist grösser'+chr(13)+'als die benutzbare Breite (#1 mm).';
  er_ProblemeHauteurImpression:P:='Die gesammte Höhe ist grösser'+chr(13)+'als die benutzbare Höhe (#1 mm).';
  er_manqueNomdeLasuite:P:='Geben Sie bitte zuerst'+chr(13)+'den Namen der Folge.';
  er_listeRemplacantsDansCommandeIterative:P:='Sodass der Befehl gut funktionniert,'+chr(13)+' die Liste der Ersetzer muss'+chr(13)+'in der Liste der Objekten zu reproduzieren enthält sein.';
  er_dependanceDirecteDansCommandeIterative:P:='Die Definition des Objektes #1 benutzt'+chr(13)+'kein Objekt zu reproduzieren oder zu ersetzen.';
  er_RedefinitionIncompatibleAvecUneCommande:P:='#1 umbestimmen ist'+chr(13)+'unverträglich mit dem Befehl #2.';
  er_listesNonDisjointesDansCommandeIterative:P:='Das Objekt #1 kann nicht gleichzeitig'+chr(13)+'reproduziert und ersetzt werden.';
  er_objetsIncompatiblesDansCommandeIterative:P:='Das Objekt #1 kann nicht'+chr(13)+'das Objekt #2 ersetzen.';
  er_dependanceDirecteBisDansCommandeIterative:P:='Das Objekt #1 ist benutzt in keiner'+chr(13)+'der Definitionen der Objekten zu reproduzieren.';
  er_repetitionDansUneListe:P:='Das Objekt #1 steht zwei mal in einer Liste.';
  er_objetNonReproductible:P:='Die Anzeige und Befehle sind keine'+chr(13)+'reproduzierbare Objekte.';
  er_cadrerAffichage:P:='Die Zeichnung einer Anzeige kann nicht begrenzt sein.';
  er_cadreHS:P:='Der Rahmen #1 ist jetzt ungültig.';
  er_cadreHorsEcran:P:='Der Rahmen #1 ist ausser dem Fenster.';
  er_objetRappelLimite:P:='Es gibt schon ein Objekt #1,'+chr(13)+'aber es kann nicht verändert werden.';
  er_pointAuLieuDeDroite:P:='#1 ist ein Punkt und keine Gerade.';
  er_premierPilote:P:='Die erste Variable muss frei sein.';
  er_fonctionNonParValeurs:P:='#1 ist nicht durch Werte bestimmt.';
  er_avecSans:P:='#1 nicht verstanden, Wort ''mit'' oder Wort ''ohne'' erwartert.';
  er_separerAvecEspace:P:='Die Eingabe mit Leeraum trennen.';
	er_couleurRVB:P:='Farbe RGB ungültig.';
	er_variablesMuettesDeMemeNom:P:='Es gibt zwei lokalen Variablen mit dem selben Name.';
	er_sommetsNonTousDifferents:P:='Das Eck #1 wurde zwei mal vorgeschlagen.';
	er_planDoitResterRepere:P:='Die Ebene #1 muss ihre Koordinatensystem'+chr(13)+'behalten, wegen des Objektes #2.';
	er_planNonRepere:P:='Sie müssen drei Punkte eingeben'+chr(13)+'oder eine Ebene mit Koordinatensystem;'+chr(13)+'das ist nicht der Fall mit #1.';
	er_ObjetNonConvexe:P:='Sie müssen den Namen eines konvexen Objektes geben.';
	er_NonSolide:P:='Sie müssen den Namen eines Körpers geben.';
	er_sommetsAlignes:P:='Die Ecken liegen auf der gleichen Geraden.';
	er_sommetsNonCoplanaires:P:='Die Ecken liegen nicht auf der gleichen Ebene.';
	er_planInexistant:P:='#1 gilt nicht für eine Ebene.';
	er_pasVraimentOblique:P:='In diesem Fall würde die Parallelprojektion senkrecht sein.';
	er_pilotesDifferents:P:='Die Steuerobjekte müssen verschieden sein.';    
  er_parenthesage:P:='Fehler in den Klammern.';
  er_objetNonRenommable:P:='Man darf nicht das Objekt #1 umbenennen.';
  er_ProtoTitreEntreCrochets:P:='Der Titel eines Prototyps muss zwischen'+chr(13)+'eckigen Klammern geschrieben werden.';
  er_protoPasDeLigneDeFin:P:='Die Linie die die Definition des Prototyps beendet fehlt.';
  er_protoTexteTropLong:P:='Der Text, der das Prototyp erzeugt, ist zu lang.';
  er_protoNeFabriqueRien:P:='Das Prototyp erzeugt kein Objekt.';
  er_protoObjetsDonnesEnTete:P:='Alle gegebenen Objekte müssen am Anfang'+chr(13)+'der Definition des Prototyps stehen.';
  er_protoObjetPasDuBonCode:P:='Ein Prototyp kann nicht #1 erzeugen.';
  er_protoPhraseModeleAbsente:P:='Es fehlt den Mustersatz des Prototyps.';
  er_protoErreurDansVec:P:='Fehler in der Benutzung von vec.';
  er_protoNomInconnu:P:='Ubekannte Name: #1.';
  er_protoPasDeNomEnTetePhraseModele:P:='Der Name des Objektes by dem Protoyp erzeugt'+chr(13)+'muss am Anfang des Mustersatzes stehen.';
  er_protoDeuxNomsCollesIncompatibles:P:='Die Namen von Objekten die keine Punkte'+chr(13)+'sind müssen getrennt sein.';
  er_protoManqueObjetsDonnesDansPhraseModele:P:='Der Mustersatz muss den Namen'+chr(13)+'von allen gegebenen Objekten enthalten.';
  er_protoAntecedentMauvaisGenre:P:='Das Objekt #1 kann nicht als Urbild'+chr(13)+'in einem Prototyp benutzt werden.';
  er_protoTitreIncorrect:P:='Die Schriftzeichen ] [ % sind im Titel verboten.';
  er_protoObjetDonneInutilise:P:='Das Objekt #1 ist nicht in der Konstruktion von #2 benutzt.';
  er_protoObjetResultatDonne:P:='Das Ergebnis darf kein gegebenes Objekt sein.';
  er_protoTropDeVariablesMuettes:P:='Die Anzahl von lokalen Variablen muss kleiner als drei sein.';
  er_protoInviteManquante:P:='Ein Einladungsatz fehlt.';


  phrInfoAccesInterdit:P:='Objekt mit verbotenem Zugang';
  phrInfoBloque:P:='Objekt mit verbotener Steuerung';
  phrInfoProtege:P:='Beschütztes Objekt';
  phrInfoBloqueProtege:P:='Beschütztes Objekt mit verbotener Steuerung';
  phrInfoTit:P:='Informationen über ein Objekt';
  phrInfoPoint:P:='Punkt';
  phrInfoCercle:P:='Kreis';
  phrInfoArc:P:='Kreisbogen';
  phrInfoRepere:P:='Koordinatensystem';
  phrInfoNombre:P:='Reelle Zahl';
  phrInfoFonction:P:='Funktion';
  phrInfoFonction2variables:P:='Funktion von 2 Variablen';
  phrInfoFonction3variables:P:='Funktion von 3 Variablen';
  phrInfoUniteDeLongueur:P:='Längenmass';
  phrInfoRectangle:P:='Rechteck';
  phrInfoPolygone:P:='Vieleck';
  phrInfoVecteur:P:='Vektor';
  phrInfoTransformation:P:='Abbildung';
  phrInfoCourbe:P:='Kurve';
  phrInfoAffichage:P:='Anzeige';
  phrInfoCadre:P:='Rahmen';
  phrInfoCommande:P:='Befehl';
  phrInfoDemiPlan:P:='Halbebene';
  phrInfoDroite:P:='Gerade';
  phrInfoDemiDroite:P:='Halbgerade';
  phrInfoSegment:P:='Strecke';
  phrInfoProtegeArappelLimite:P:='Beschütztes Objekt mit limitierten Wiederruf';
  phrInfoSuite:P:='Folge';
	phrInfoMaillage:P:='Maschennetz';
	phrInfoPlan:P:='Ebene';
	phrInfoPolygoneConvexe:P:='konvexes Vieleck';
	phrInfoPolyedreConvexe:P:='konvexes Polyeder';
	phrInfoSphere:P:='Kugeloberfläche';
	phrInfoPatronPolyedre:P:='Netz eines Polyeders';
	phrInfoCylindre:P:='Zylinder';
	phrInfoCone:P:='Kegel';
	phrInfoTroncDeCone:P:='Kegelstumpf';
	phrInfoCalottespherique:P:='Kugelstumpf';  
  phrInviteDefaut:P:='Urbild';
  phrInviteResultatDefaut:P:='Ergebnis';
  phrAideDefaut:P:='Besondere Hilfe nicht geschrieben.';

{Phrases supplémentaires oubliées et rajoutées pour version multilingue}
  PhrSuppAide:P:='&Hilfe';
  PhrSuppFichiers:P:='Dateien';
  PhrSuppFichierEnLectureSeule:P:='Ist eine Datei, die man nur lesen kann.';
  PhrSuppDessinNonCopiable:P:='Nicht kopierbare Zeichnung.';
  PhrSuppEditeurExpression:P:='Ausdruck Editor';
  PhrSuppEditeurTexteMath:P:='Editor für mathematischen Text';
  PhrSuppEditeurTexteFigure:P:='Text bearbeiten';
  PhrSuppEditeurCeTexteEstExecutable:P:='Dieser Text ist ausführbar.'+chr(13)+'Die aktuelle Figur ersetzen?';
  PhrSuppEditeurTexteIncorrect:P:='Ungültiger Text nicht ausgeführt.';
  PhrSuppEditeurFichierIncorrect:P:='Der Text der in diesem Datei enthalten ist, '+chr(13)+'ist ungültig. Trotzdem laden?';
  PhrSuppEditeurEnregistrerTexteIncorrect:P:='Der Text des Editors ist ungültig. Trotzdem speichern?';
  PhrSuppEditeurEnregistrerTexteModifie:P:='Der Text des Editors wurde verändert.'+chr(13)+'Trotzdem schliessen?';
	MotSuppCouleurRVB:P:='Farbe RGB(';
  PhrSuppObjetsDeLaFigure:P:='Objekte der Figur';
  PhrSuppAucunObjet:P:='Kein verfügbares Objekt';
  PhrSuppUneCouleurStandard:P:='Eine nicht standarde Farbe'+chr(13)+'wird durch eine standarde Farbe ersetzt.'+chr(13)+'Acceptieren Sie das?';
  PhrSuppTableauDeValeurs:P:='Wertetabelle';
  PhrSuppCopierLeTableau:P:='Tabelle kopieren';
  PhrSuppOption:P:='Option';
  PhrSuppVirguleDecimale:P:='Das Dezimalkomma benutzen';
  PhrSuppMenusAutorises:P:='Erlaubte Menüs';
  PhrSuppMenusInterdits:P:='Verbotene Menüs';
  PhrSuppFiltrerLesMenus:P:='Menüs filtrieren';
  PhrSuppInviteNomFonction:P:='Name der Funktion';
  PhrSuppAntecedentImage:P:='Urbild   Bild';
  PhrSuppAjouter:P:='Hinzufügen';
  PhrSuppAntecedents:P:='   Urbilder';
  PhrSuppImages:P:='    Bilder';
  PhrSuppAvecInterpolation:P:='mit linearischer Interpolation';
 {Pour FenEditTM et FenEditExpr}
	cm_EditeurTexteMathAppliquer:P:='&Ausführen';
	cm_EditeurTexteMathCopierLeDessin:P:='Die &Zeichnung kopieren';
	MotLabelExpressionEnLigne:P:='Nicht gezeichneter Ausdruck';
	MotLabelExpressionDessinee:P:='Gezeichneter Ausdruck';
	MotLabelTexteEnLigne:P:='kodierter Text';
	MotLabelTexteDessine:P:='leesbarer Text';
	PhraseExpressionIncorrecte:P:='Die Syntax stimmt nicht ; Bestätigen Sie?';
	{pour InfoEtBoutons}
	PhrSuppAlerteEnHaut:P:=',oben';
	PhrSuppAlerteEnBas:P:=',unten';
	PhrSuppAlerteAGauche:P:=',links';
	PhrSuppAlerteADroite:P:=',rechts';

	PhrSuppEditionCommentaire:P:='Bearbeitung des Kommentars';

{Pour Geoplace}
  itemNouvelleFigureDuPlan:P:='&Neue Geoplan Figur';
  itemNouvelleFigureDeLespace:P:='N&eue Geospace Figur';
  itemOuvrir:P:='Ö&ffnen';
  itemQuitterGeoplace:P:='&Verlassen';
  itemOptionsGeoplace:P:='&Optionen';
  itemLangueGeoplace:P:='&Sprache';
  itemFrancaisGeoplace:P:='&Französisch';
  itemAnglaisGeoplace:P:='&Englisch';
  itemAllemandGeoplace:P:='&Deutsch';
  itemItalienGeoplace:P:='&Italien';
	itemEspagnolGeoplace:P:='&Spanisch';
	itemAideGE32PourGeoplace:P:='H&ilfe für Geospace';
  itemAideGP32PourGeoplace:P:='&Hilfe für Geoplan';
  itemAideGeoplace:P:='Hi&lfe für Geoplan-Geospace';
  itemAproposGeoplace:P:='Ü&ber Geoplan-Geospace';
  itemFenetreGeoplace:P:='&Fenster';
  itemCascadeGeoplace:P:='&Staffeln';
  itemMosaiqueHGeoplace:P:='&Waagrechte Anordnung ';
  itemMosaiqueVGeoplace:P:='&Vertikale Anordnung';
	itemBarreDoutilsGeoplace:P:='Symbol&leiste';
  itemFermerFigureActiveGeoplace:P:='&Die aktive Figur schliessen';
  survolBoutonChargerGeoplace:P:='Eine Geoplan- oder Geospace-Figur öffnen';
	survolBoutonSauverGeoplace:P:='Die aktive Figur speichern';
	survolBoutonRappelsGeoplace:P:='Liste der Objekte';
	survolBoutonStyleGeoplace:P:='Stilfenster öffnen';
	survolBoutonInferieurGeoplace:P:='Vergrössern (näher)';
	survolBoutonSuperieurGeoplace:P:='Verkleinern (ferner)';
	survolBoutonLoupeGeoplace:P:='Die Zeichnung der Namen Vergrössern';
	survolBoutonRepereOxyGeoplace:P:='Den standarden Koordinatensystem anzeigen (Shift R)';
	survolBoutonLimiteImageGeoplace:P:='Den doppelten Rahmen für das Bild anzeigen';
	survolBoutonBisGeoplace:P:='Die letzte Menüaktion wiederholen (Ctrl B)';
	survolBoutonModifierDupliquerGeoplace:P:='Verändern/verdoppeln (Ctrl M)';
	survolBoutonTraceGeoplace:P:='Spur-Modus';
	survolBoutonTraceAlaDemandeGeoplace:P:='Spur-nach-Wahl-Modus';
	survolBoutonFilDeFerGeoplace:P:='Kantenmodell';
	survolBoutonPointillesGeoplace:P:='Versteckte Teile punktiert';
	survolBoutonVuePrecedenteGeoplace:P:='Vorhausgehende Ansicht (F11)';
	survolBoutonVueSuivanteGeoplace:P:='Nachfolgende Ansicht (F12)';
	survolBoutonProjectionObliqueGeoplace:P:='Parallelprojektion';
	survolBoutonPlanDeFaceMaintenuGeoplace:P:='Vorne Ebene von Vorne behalten';
	survolBoutonPlanIsoleGeoplace:P:='Isolierte Ebene';
  survolBoutonAvanceHistorique:P:='Avancer dans l''historique';
  survolBoutonReculeHistorique:P:='Reculer dans l''historique';
  survolBoutonAideHistorique:P:='Aide de l''historique';
  survolBoutonArretHistorique:P:='Arrêter l''historique';
  figureGeoplanOuGeospace:P:='Geoplan oder Geospace Figur';
  texteErroneAcorriger:P:='Vorsicht: leere Figur jetzt...'
  +chr(13)+'Korrigieren Sie den Text und dann ausführen Sie ihn.';
  itemFermer:P:='S&chliessen'; {utilisé dans GPedit et GEedit}
  itemAutreTexte:P:='&Hilfstext';{utilisé dans GPedit et GEedit}
  phrTexteAuxiliaireModifie:P:='Der Hilfstext wurde verändert.'+chr(13)
  	+'Wollen Sie ihn speichern?';
  phrTitAidePourPrototype:P:='Hilfe für den Prototyp';
	phrBtnAideGenerale:P:='Allgemeine Hilfe';
  phrConfiguereImprimante:P:='Den Dr&ucker einstellen';
  fermerDialogueAvantChangementDeLangue:P:='Schliessen Sie die Dialogfenster'
  	+chr(13)+'bevor Sie die Sprache wechseln.';
  itemAssocierGeoplace:P:='&Verknüpfen';
  phrVoulezVousAssocier:P:='die Dateien Geoplan (.g2w)'
  	               +#13#10+'und Geospace (.g3w) automatisch mit dieser'
                   +#13#10+' Fassung von Geoplan-Geospace öffnen ?';
  phrTitAssocierFichiers:P:='Verknüpfen die Dateien';
  phrPreferences:P:='V&oreinstellungen';
	phrFichierDInitialisations:P:='Initialisierungsdatei';
	phrOptionsDesMenus:P:='Menüs-Optionen';
	phrAutresChoix:P:='Andere Auswahlen :';
	phrDossierTravailInitial:P:='Standardordner :';
	motBoutonParcourir:P:='durchsuchen';
	phrVoirAideNouvelleFigure:P:='Siehe Hilfe für Anpassung der "Neuen Figuren".';
  phrOuvrirUneFigureDuPlan:P:='Öffnen (Geo&plan Figur)';
  phrOuvrirUneFigureDeLespace:P:='Öffnen (Geo&space Figur)';
  phrFigureGeoplanPourOuvrir:P:='Geoplan Figur';
	phrFigureGeospacePourOuvrir:P:='Geospace Figur';
  phrFiguresSurFondNoir:P:='Schwarzer &Hintergrund';
  phrPrefOuvrirFiguresSurFondNoir:P:='Öffnen mit schwarzem Hintergrund';
  phrPrefOuvrirUneSeuleFigureAlaFois:P:='nur eine Figur zugleich öffnen';
  phrPrefOuvrirSansBarreDoutils:P:='ohne Symbolleiste öffnen';
  phrPrefSansMessageSauvegarde:P:='Verlassen ohne Speicherungswarnen';
  phrPrefSansFichierRecent:P:='Die letzten geöffneten Dateien nicht vorschlagen';
  phrPrefInterdireMultiLancement:P:='Mehrere Instanzen des Programms Geoplan-Geospace verbieten';
  phrOptionsDesMenusAretirer:P:='Herausziehen die Optionen :';
  phrInfoMonoFenetre:P:='Geoplan-Geospace ist konfiguriert um'+
  	#13#10+'nur eine Figur zugleich zu öffnen.';
	phrFichierNonValide:P:='Ungültige Datei :';
	phrCopieNonEffectuee:P:='Kopie des Textes nicht gemacht';
	phrHauteurDessinTropGrande:P:='Die Höhe des Textes ist zu gross.';
  phrEnregistrerUneImage:P:='Als &Bild Speichern';
	phrFiltreEnregistrerImage:
  P:='Punktweise und ziped (*.jpg)|*.jpg|vektorisierte Metadatei (*.emf)|*.emf';

{Pour GP0}
  PhrGP0DessinPassif:P:='GEOPLAN'+chr(13)+'PASSIVE'+chr(13)+'ZEICHNUNG';

{GPEdit}
  cm_EditCut:P:='&Ausschneiden';
  cm_EditCopy:P:='&Kopieren';
  cm_EditPaste:P:='&Einfügen';
  cm_EditClear:P:='&Löschen';
  cm_EditUndo:P:='&Rückgängig machen';
  cm_EditFind:P:='';
  cm_EditReplace:;
  cm_EditFindNext:;

  cm_FileNew:;
  cm_FileOpen:P:='Laden';
  cm_FileSave:P:='&Speichern';
  cm_FileSaveAs:P:='S&peichern unter';
  cm_Exit:P:='';

  cm_ToutSelectionner:P:='Alle&s auswählen';
  cm_Fichier:P:='&Datei';
  cm_ListeDesPhrases:P:='&Liste der Sätze';
  cm_Redo:P:='Rü&ckgängig löschen'; 

{------------(Phrases de test et de code)------}
{anciennes phrases de test à ne pas traduire}
	phrExistence:P:='Existence d''un objet #1';
	phrExistenceDeGenre:P:='Existence de #1 de genre #2';
	phrEgaliteDesValeursDesFonctions:P:='Egalité des valeurs des fonctions #1 et #2 sur #3,#4';
	phrEgaliteDesValeursDesFonctionsPrecision:P:='Egalité des valeurs des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
	phrEgaliteDesFonctions:P:='Egalité des fonctions #1 et #2 sur #3,#4';
	phrEgaliteDesFonctionsPrecision:P:='Egalité des fonctions #1 et #2 sur #3,#4 (tolérance: #5)';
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
	phrExistenceAvecAntecedents:P:='Existence d''un objet #1 ayant #2 parmi ses antécédents';
	phrExistenceAveccode:P:='Existence d''un objet #1, #2';
  phrExistenceAveccode2:P:='Existence d''un objet #1, #2';
{celle-ci sera prioritaire
nouvelles phrases de test}
  phrTestExistence:P:='Test: Existenz eines Objektes #1';
  phrTestMemesAntecedentsDirects:P:='Test: #1 und #2 haben die selben direkten Urbilder';
  phrTestExistenceValeurEgaleA:P:='Test: Existenz eines Objektes dessen Wert gleich zu dem Wert von #1 ist';
  phrTestExistenceValeurEgaleAPrecision:P:='Test: Existenz eines Objektes dessen Wert gleich zu dem Wert von #1 ist (Toleranz: #2)';
  phrTestExistenceEgaleA:P:='Test: Existenz eines Objektes gleich zu #1';
  phrTestExistenceEgaleAPrecision:P:='Test: Existenz eines Objektes gleich zu #1 (Toleranz: #2)';
	phrTestExistenceDeGenre:P:='Test: Existenz eines Objektes #1 mit der Sorte #2';
	phrTestEgaliteDesValeursDesFonctions:P:='Test: Gleichheit der Werten der Funktionen #1 und #2 auf #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Test: Gleichheit der Werten der Funktionen #1 und #2 auf #3,#4 (Toleranz: #5)';
	phrTestEgaliteDesFonctions:P:='Test: Gleichheit der Funktionen #1 und #2 auf #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Test: Gleichheit der Funktionen #1 und #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Test: Gleichheit der Werten der Folgen #1 et #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Test: Gleichheit der Werten der Folgen #1 et #2 auf #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Test: Gleichheit der Folgen #1 et #2 auf #3,#4 (Toleranz: #5)';
  phrTestEgaliteDesSuites:P:='Test: Gleichheit der Folgen #1 et #2 auf #3,#4';
  phrTestEgaliteDesEnsemblesPrecision:P:='Test: Gleichheit der Mengen #1 und #2 (Toleranz: #3)';
  phrTestEgaliteDesEnsembles:P:='Test: Gleichheit der Mengen #1 und #2';
	phrTestEgaliteDesValeursPrecision:P:='Test: Gleichheit der Werten von #1 und #2 (Toleranz: #3)';
	phrTestEgaliteDesValeurs:P:='Test: Gleichheit der Werten von #1 und #2';
	phrTestEgaliteDesObjetsPrecision:P:='Test: Gleichheit von #1 und #2 (Toleranz: #3)';
	phrTestEgaliteDesObjets:P:='Test: Gleichheit von #1 und #2';
  phrTestPartieR:P:='Test: #1 ist eine Teilmenge von R';
  phrTestExpressionAlgebrique:P:='Test: #1 ist ein algebraischer Ausdruck';
  phrTestExpressionVectorielle:P:='Test: #1 ist ein vektorieller Ausdruck';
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
	phrTestExistenceAvecAntecedents:P:='Test: Existenz eines Objektes #1 mit #2 in seinen Urbildern';
	phrTestExistenceAveccode:P:='Test: Existenz eines Objektes #1, #2';
  phrTestExistenceAveccode2:P:='Test: Existenz eines Objektes #1, #2';

{celle-ci sera prioritaire}
  phrTestObjetAAntecedentsVariables:P:='Test: #1 hat gewisse variable Urbilder';
  phrTestObjetVariable:P:='Test: #1 variable';


(*END

STRINGTABLE
BEGIN

#pragma PHRASES CODE POUR LES POINTS
*)
BasePhrCode+cm_PointLibre:P:='freier Punkt';
BasePhrCode+cm_PointACoordonneesEntieres:P:='freier Punkt mit ganzzahligen Koordinaten';
BasePhrCode+cm_PointDansCadre:P:='freier Punkt in einem Rahmen';
BasePhrCode+cm_PointMobileSurDroite:P:='freier Punkt auf einer Geraden';
BasePhrCode+cm_PointMobileSurSegment:P:='freier Punkt auf einer Strecke';
BasePhrCode+cm_PointMobileSurCercle:P:='freier Punkt auf einem Kreis';
BasePhrCode+cm_PointMobileSurdemiDroite:P:='freier Punkt auf einer Halbgeraden';
BasePhrCode+cm_PointMobileSurArc:P:='freier Punkt auf einem Kreisbogen';
BasePhrCode+cm_PointaAbscisseEntiere:P:='freier Punkt auf einer Geraden mit ganzzahliger Abszisse';

BasePhrCode+cm_PointReperedansPlan:P:='Punkt mit Koordinaten in der Ebene';
BasePhrCode+cm_PointRepereSurDroite:P:='Punkt mit Koordinate auf einer Geraden';
BasePhrCode+cm_PointRepereSurDemiDroite:P:='Punkt mit Koordinate auf einer Halbgeraden';
BasePhrCode+cm_PointRepereSurCercle:P:='Punkt auf einem Kreis (Winkel/ox)';

BasePhrCode+cm_InterDroites:P:='Schnittpunkt von zwei Geraden';
BasePhrCode+cm_InterDC2pts:P:='Schnittpunkt Gerade-Kreis (2 Punkte)';
BasePhrCode+cm_InterDC1pt:P:='Schnittpunkt Gerade-Kreis  (2° Punkt)';
BasePhrCode+cm_InterCC2pts:P:='Schnittpunkt 2 Kreise (2 Punkte)';
BasePhrCode+cm_InterCC1pt:P:='Schnittpunkt 2 Kreise (2° Punkt)';

BasePhrCode+cm_Milieu:P:='Mittelpunkt';
BasePhrCode+cm_CentreDeGravite:P:='Schwerpunkt eines Dreiecks';
BasePhrCode+cm_CentreCercleInscrit:P:='Inkreismittelpunkt';
BasePhrCode+cm_CentreCercleCirconscrit:P:='Umkreismittelpunkt';
BasePhrCode+cm_Orthocentre:P:='Höhenschnittpunkt';
BasePhrCode+cm_CentreCerclePredefini:P:='Mittelpunkt eines Kreises';
BasePhrCode+cm_Barycentre:P:='Schwerpunkt von Masspunkten';

BasePhrCode+cm_ParPredefinie:P:='Bild bei einer schon erzeugten Abbildung';
BasePhrCode+cm_ParSymetrieAxiale:P:='Bild bei einer Geradenspiegelung';
BasePhrCode+cm_ParSymetrieCentrale:P:='Bild bei einer Punktspiegelung';
BasePhrCode+cm_ParTranslation:P:='Bild bei einer Verschiebung (Schiebungsvektor)';
BasePhrCode+cm_ParTranslationPointImage:P:='Bild bei einer Verschiebung (Punkt-Bildpunkt)';
BasePhrCode+cm_ParRotAngleNum:P:='Bild bei einer Drehung (Grösse des Winkels)';
BasePhrCode+cm_ParRotAngle3pt:P:='Bild bei einer Drehung (Winkel bei 3 Punkten)';
BasePhrCode+cm_ParHomRapport:P:='Bild bei einer zentrischen Streckung (Streckzentrum, Streckfaktor)';
BasePhrCode+cm_ParHomImage:P:='Bild bei einer zentrischen Streckung (Streckzentrum, Punkt-Bildpunkt)';
BasePhrCode+cm_ParSimilitudeCentreAngleRapport:P:='Bild bei einer Drehstreckung (Zentrum, Winkel, Faktor)';
BasePhrCode+cm_ParSimilitudeCentrePointImage:P:='Bild bei einer Drehstreckung (Zentrum, Punkt-BildPunkt)';
BasePhrCode+cm_ParProjection:P:='Bild bei einer Orthogonalprojektion';
BasePhrCode+cm_ParProjectionSurDroiteParallelementADroite:P:='Bild bei einer Projektion auf eine Gerade, parallel zu einer Geraden';
(*    
#pragma PHRASES CODE POUR LES LIGNES
*)
BasePhrCode+cm_Segments:P:='Strecke';
BasePhrCode+cm_DemiDroites:P:='Halbgerade';

BasePhrCode+cm_Droites2pts:P:='Gerade durch zwei Punkte';
BasePhrCode+cm_Parallele:P:='Gerade parallel zu einer Geraden';
BasePhrCode+cm_Perpendiculaire:P:='Gerade senkrecht zu einer Geraden';
BasePhrCode+cm_Mediatrice:P:='Mittelsenkrechte';
BasePhrCode+cm_Bissectrice:P:='Winkelhalbierende';
BasePhrCode+cm_DroitePtCoef:P:='Gerade durch Punkt und Steigung';
BasePhrCode+cm_DroiteEquation:P:='Gerade durch eine Gleichung';
BasePhrCode+cm_DroiteNommeeDeuxPoints:P:='Benannte Gerade durch 2 Punkte';
BasePhrCode+cm_DroiteAvecRepere:P:='Gerade mit Koordinatensystem';
BasePhrCode+cm_DroiteImage:P:='Gerade als Bild einer Geraden';
BasePhrCode+cm_DemiDroiteNommee:P:='Benannte Halbgerade durch Anfangspunkt-Punkt';
BasePhrCode+cm_segmentNomme:P:='Benannte Strecke durch Endpunkte';

BasePhrCode+cm_CerCentreRayon:P:='Kreis durch Mittelpunkt und Radius';
BasePhrCode+cm_CerCentrePoint:P:='Kreis durch Mittelpunkt und Punkt';
BasePhrCode+cm_CerCirconscrit:P:='Umkreis';
BasePhrCode+cm_CerInscrit:P:='Inkreis';
BasePhrCode+cm_CerCentreTangente:P:='Kreis durch Mittelpunkt und Tangente';
BasePhrCode+cm_CerDiametre:P:='Kreis durch Durchmesser';
BasePhrCode+cm_CerImage:P:='Kreis Bild eines Kreises';

BasePhrCode+cm_DemiCercle:P:='Halbkreis';
BasePhrCode+cm_ArcDefiniParCercle:P:='Kreisbogen (Endpunkte-Kreis)';
BasePhrCode+cm_ArcDefiniParCentre:P:='Kreisbogen (Endpunkte-Mittelpunkt)';
BasePhrCode+cm_RectDiagonale:P:='Rechteck (Diagonale)';
BasePhrCode+cm_RectNumerique:P:='Rechteck (Koordinaten)';
BasePhrCode+cm_PolygoneParSommets:P:='Vieleck';
BasePhrCode+cm_PolygoneRegulier:P:='Regelmässiges Vieleck';

BasePhrCode+cm_CourbeGraphe:P:='Graph einer schon erzeugten Funktion (1 Variable)';
BasePhrCode+cm_grapheFonction:P:='Graph einer Funktion (1 Variable)';

BasePhrCode+cm_CourbeLieu:P:='Ortskurve eines Punktes';
BasePhrCode+cm_CourbeParametree:P:='Parametrische Kurve';
BasePhrCode+cm_Polaire:P:='Kurve in Polarkoordinaten';
BasePhrCode+cm_GrapheSuite:P:='Graph einer Folge';
(*#pragma PHRASES CODE DU MENU TRANSFORMATIONS*)
BasePhrCode+cm_Translation:P:='Verschiebung (Vektor)';
BasePhrCode+cm_TranslationPointImage:P:='Verschiebung (Punkt-Bildpunkt)';
BasePhrCode+cm_SymetrieAxiale:P:='Geradenspiegelung';
BasePhrCode+cm_SymetrieCentrale:P:='Punktspiegelung';
BasePhrCode+cm_RotAngleNum:P:='Drehung (Grösse des Winkels)';
BasePhrCode+cm_RotAngle3pt:P:='Drehung (Winkel drei Punkte)';
BasePhrCode+cm_HomothetieDefinieParRapport:P:='zentrische Streckung (Zentrum-Streckfaktor)';
BasePhrCode+cm_HomothetieDefinieParImage:P:='zentrische Streckung (Zentrum, Punkt-Bildpunkt)';
BasePhrCode+cm_SimilitudeCentreAngleRapport:P:='Drehstreckung (Zentrum-Winkel-Faktor)';
BasePhrCode+cm_SimilitudeCentrePointImage:P:='Drehstreckung (Zentrum, Punkt-Bildpunkt)';
BasePhrCode+cm_Composee:P:='Verkettung zweier Abbildungen';
(*#pragma PHRASES CODE DU MENU NUMERIQUE*)
BasePhrCode+cm_VariableEntiere:P:='freie ganze Variable in einem Intervall';
BasePhrCode+cm_VariableReelle:P:='freie reelle Variable in einem Intervall';
BasePhrCode+cm_VariableEntiereLibre:P:='freie ganze Variable';
BasePhrCode+cm_VariableReelleLibre:P:='freie reelle Variable';
BasePhrCode+cm_CalculAlgebrique:P:='algebraische Berechnung';
BasePhrCode+cm_FonctionNumerique:P:='Funktion von 1 Variable';
BasePhrCode+cm_FonctionDefinieParValeurs:P:='Funktion durch ihre Werte bestimmt';
BasePhrCode+cm_FonctionExpression2var:P:='Funktion von 2 Variablen';
BasePhrCode+cm_FonctionExpression3var:P:='Funktion von 3 Variablen';
BasePhrCode+cm_SuiteNonRecurrente:P:='Folge (nicht rekursiv definiert)';
BasePhrCode+cm_SuiteRecurrenteDordre1:P:='Folge (rekursiv, 1 Anfangsglied)';
BasePhrCode+cm_SuiteRecurrenteDordre2:P:='Folge (rekursiv, 2 Anfangsglieder)';
BasePhrCode+cm_CalLongueurSegment:P:='Länge einer Strecke';
BasePhrCode+cm_CalRayonCercle:P:='Radius eines Kreises';
BasePhrCode+cm_CalCoefficientDirecteur:P:='Steigung einer Geraden';
BasePhrCode+cm_CalAireTriangle:P:='Flächeninhalt eines Dreiecks';
BasePhrCode+cm_CalDistancePointDroite:P:='Entfernung Punkt-Gerade';
BasePhrCode+cm_CalAbscissePointSurDroite:P:='Abszisse eines Punktes auf einer Geraden';
BasePhrCode+cm_CalAngleGeometrique:P:='Grösse eines Winkels';
BasePhrCode+cm_CalAngleVecteurs:P:='Grösse eines Winkels von zwei Vektoren';
BasePhrCode+cm_CalProduitScalaire:P:='Skalarprodukt';
BasePhrCode+cm_CalAbscissePointDansPlan:P:='x-Koordinate eines Punktes in der Ebene';
BasePhrCode+cm_CalOrdonneePointDansPlan:P:='y-Koordinate eines Punktes in der Ebene';
BasePhrCode+cm_CalAbscisseVecteur:P:='x-Koordinate eines Vektors';
BasePhrCode+cm_CalOrdonneeVecteur:P:='y-Koordinate eines Vektors';
(*
#pragma PHRASES CODE DIVERS CREATIONS
*)
BasePhrCode+cm_Cadre:P:='Rahmen';
BasePhrCode+cm_Repere:P:='Koordinatensystem';
BasePhrCode+cm_UniteDeLongueur:P:='Längenmass';
BasePhrCode+cm_Calculvectoriel:P:='Vektor durch einen Ausdruck bestimmt';
BasePhrCode+cm_VecteurRepere:P:='Vektor durch seine Koordinaten bestimmt';
BasePhrCode+cm_DemiPlanDroitePoint:P:='Halbebene (Gerade-Punkt)';
BasePhrCode+cm_DemiPlanInequation:P:='Halbebene (Ungleichung)';
(*#pragma PHRASES CODE DU MENU AFFICHAGES*)
BasePhrCode+cm_F9ScalaireDejaDefini:P:='Anzeige des Werts einer numerischen Variablen';
BasePhrCode+cm_F9CoordonneesPoint:P:='Anzeige der Koordinaten eines Punktes';
BasePhrCode+cm_F9EquationDroite:P:='Anzeige einer Gleichung einer Geraden (Form AX+BY=C)';
BasePhrCode+cm_F9EquationReduite:P:='Anzeige der Gleichung (Hauptform) einer Geraden (Y=AX+B oder X=A)';
BasePhrCode+cm_AffichageLongueurSegment:P:='Anzeige der Länge einer Strecke';
BasePhrCode+cm_AffichageAireTriangle:P:='Anzeige des Flächeninhaltes eines Dreiecks';
BasePhrCode+cm_AffichageAngleGeometrique:P:='Anzeige einer Grösse von einem Winkel';
BasePhrCode+cm_affichageTexte:P:='Anzeige eines Textes';
(*#pragma PHRASES CODE DU MENU COMMANDES*)
BasePhrCode+cm_ComCreationIterative:P:='Befehl für iterative Erzeugung';
BasePhrCode+cm_ComDessin:P:='Befehl für Zeichnung (im Ganzen)';
BasePhrCode+cm_ComDessinParEtapes:P:='Befehl für Zeichnung (in Etappen)';
BasePhrCode+cm_ComAleatoire:P:='Befehl für zufällige Zuweisungen';
BasePhrCode+cm_ComPosition:P:='Befehl für Gespeicherte Zuweisungen';
BasePhrCode+cm_ComTrace:P:='Befehl für Spur-Modus an';
BasePhrCode+cm_ComAffectation:P:='Befehl für direkte Zuweisungen';
BasePhrCode+cm_ComZoomSurPoint:P:='Befehl für Zoom an einem Punkt';
BasePhrCode+cm_ComTraceALaDemande:P:='Befehl für Spur-Modus (nach Wahl) an';
BasePhrCode+cm_ComSelection:P:='Befehl für die Steuerung mit der Tastatur';
BasePhrCode+cm_ComRepetition:P:='Befehl für Befehlewiederholung';
BasePhrCode+cm_ComNettoyageTraces:P:='Befehl für Spur-Modus aus';
BasePhrCode+cm_ComTableauDeValeurs:P:='Befehl für Wertetabelle';

{Phrases concernant les complexes}
  {items de menus}
  cm_dansPlanComplexe:P:='&Avec les complexes';
    cm_pointRepereAffixe:P:='&Point d''affixe donnée dans le plan complexe';
    cm_vecteurRepereAffixe:P:='&Vecteur d''affixe donnée dans le plan complexe';
    cm_affixePoint:P:='&Affixe d''un point dans le plan complexe';
    cm_affixeVecteur:P:='A&ffixe d''un vecteur dans le plan complexe';
    cm_expressionComplexe:P:='&Complexe défini par une expression';
    cm_fonctionDeCdansC:P:='&Fonction de C dans C';
  {phrases d'invite}
  phrInvAffixe:P:='Expression de l''affixe:';
  phrInvNomDeLaffixe:P:='Nom de l''affixe:';
  phrInvExpressionAlgebriqueComplexe:P:='Expression algébrique complexe:';
  phrInvNomDuComplexe:P:='Nom du complexe:';
  {phrases d'erreur}

  {titres de boites de dialogue}
  BasePhrTit+cm_pointRepereAffixe:P:='Point d''affixe donnée dans le plan complexe';
  BasePhrTit+cm_vecteurRepereAffixe:P:='Vecteur d''affixe donnée dans le plan complexe';
  BasePhrTit+cm_affixePoint:P:='Affixe d''un point dans le plan complexe';
  BasePhrTit+cm_affixeVecteur:P:='Affixe d''un vecteur dans le plan complexe';
  BasePhrTit+cm_expressionComplexe:P:='Complexe défini par une expression';
  BasePhrTit+cm_fonctionDeCdansC:P:='Fonction de C dans C';
  {phrases de définition des objets}
  phrRapExpressionComplexe:P:='#2 complexe égal à #1';
  phrRapPointRepereParAffixe:P:='#2 point d''affixe #1';
  phrRapVecteurDaffixeDonnee:P:='#2 vecteur d''affixe #1';
  phrRapAffixeDunPoint:P:='#2 affixe du point #1';
  phrRapAffixeDunVecteur:P:='#2 affixe du vecteur #1';
  phrRapFonctionDeCdansC:P:='#3 fonction de C dans C: #1|->#2';
  phrRapComplexeDonne:P:='#1 complexe donné';
  phrRapFonctionDeCdansCdonnee:P:='#1 fonction de C dans C donnée';
  phrRapVariableComplexeMuette:P:='#1 variable complexe muette';
  {autres phrases}
  phrInfoNombreComplexe:P:='nombre complexe';
  phrInfoFonctionDeCdansC:P:='fonction de C dans C';

else P:='Satznummer nicht in der Liste';
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.





