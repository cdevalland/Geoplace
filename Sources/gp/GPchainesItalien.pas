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
{version du 13-12-2002 MLH, PS}
{*******************************************
 ***  TABLE DE CHAINES POUR LES RAPPELS  ***
 *******************************************}
Unit GPchainesItalien;
interface
Uses GCconst,GPconst;
Function ChaineSelonNumeroItalien(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroItalien(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
  {Une phrase par langue pour Figure Geoplan}
	phrFigureGeoplanFrancais:P:='Figure Géoplan';
	phrFigureGeoplanAnglais:P:='Geoplan figure (English)';
	phrFigureGeoplanAllemand:P:='Geoplan Figur (Deutsch)';
	phrFigureGeoplanEspagnol:P:='Figura Geoplan (Español)';
	phrFigureGeoplanItalien:P:='Figura Geoplan (Italiano)';
{Ces deux là sont placées au début de la table car elle peuvent contenir un signe =}
	phrGrosAlias:P:='Al posto di #1, visualizzare in grande: #2';
	phralias:P:='Al posto di #1, visualizzare: #2';

	phrRapPointLibre:P:='#1 punto libero';
	phrRapPointMobileSurSegment:P:='#2 punto libero sul segmento #1';
	phrRapPointMobileSurDroite:P:='#2 punto libero sulla retta #1';
	phrRapPointMobileSurCercle:P:='#2 punto libero sul cerchio #1';
	phrRapPointMobileDansCadre:P:='#2 punto libero nell''inquadratura #1';
	phrRapPointACoordEntieres:P:='#2 punto libero con coordinate intere (sistema di coordinate  #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 punto libero sulla semi-retta #1';
	phrRapPointMobileSurArc:P:='#2 punto libero sul arco #1';
	phrRapPointaAbscisseEntiere,
  phrRapBisPointaAbscisseEntiere:P:='#2 punto libero d''ascissa intera nel sistema di coordinate della retta #1';
	phrRapPointRepereSurCercleUL:P:='#4 punto sul cerchio #2, angolo /ox: #3 (#1) (unità di lunghezza)';
	phrRapPointRepereSurCercle:P:='#4 punto sul cerchio #2, angolo /ox: #3 (#1)';
	phrRapPointRepereDroiteUL:P:='#3 punto d''ascissa #2 nel sistema di coordinate #1 (unità di lunghezza #4)';
	phrRapPointRepereDroite:P:='#3 punto d''ascissa #2 nel sistema di coordinate #1';
	phrRapPointReperePlanUL:P:='#4 punto di coordinate (#2,#3) nel sistema di coordinate #1 (unità di lunghezza #5)';
	phrRapPointReperePlan:P:='#4 punto di coordinate (#2,#3) nel sistema di coordinate #1';
	phrRapPointSurDemiDroite:P:='#4 sulla semiretta #2, distanza all''origine #3 (unità di lunghezza #1)';
	phrRapMilieu:P:='#2 punto mezzo del segmento #1';

	phrRapPointInterDroites:P:='#3 punto di intersezione delle rette #1 e #2';
	phrRapUnPointInterDroiteCercle:P:='#4 punto di intersezione #1 della retta #2 e del cerchio #3';
	phrRapUnPointInterDeuxCercles:P:='#4 punto di intersezione #1 dei cerchi #2 e #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 punto di intersezione della retta #1 e del cerchio #2 diverso da #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 punto di intersezione dei cerchi #1 e #2 diverso da #3';

	phrRapCentreDeGravite:P:='#2 centro di gravità del triangolo #1';
	phrRapCentreDuCercleCirconscrit:P:='#2 centro del cerchio circoscritto al triangolo #1';
	phrRapCentreDuCercleInscrit:P:='#2 centro del cerchio iscritto nel triangolo #1';
	phrRapOrthocentre:P:='#2 ortocentro del triangolo #1';
	phrRapCentreCercle:P:='#2 centro del cerchio #1';
	phrRapBarycentreUL:P:='#2 baricentro di #1 (unità di lunghezza #3)';
	phrRapBarycentre:P:='#2 baricentro di #1';

	phrRapPointImageParTransformationPredefinie:P:='#3 immagine del punto #2 per la trasformazione #1';
	phrRapPointImageParTranslationUL:P:='#3 immagine di #2 per la traslazione di vettore #1 (unità di lunghezza #4)';
	phrRapPointImageParTranslation:P:='#3 immagine di #2 per la traslazione di vettore #1';
	phrRapPointImageParSymetrieCentrale:P:='#3 immagine di #2 per la simmetria di centro #1';
	phrRapPointImageParSymetrieAxiale:P:='#3 immagine di #2 per la simmetria di asse #1';
	phrRapPointImageParProjectionOrthogonale:P:='#3 proietato ortogonale di #2 su #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 immagine di #3 per l''omotezia di centro #1 e di rapporto #2 (unità di lunghezza #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 immagine di #3 per l''omotezia di centro #1 e di rapporto #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 immagine di #4 per l''omotezia di centro #1 trasformando #2 in  #3';
	phrRapBisPointImageParHomothetieDonneePar2Points:P:='#5 immagine di #4 per l''omotezia di centro #1 trasformando #2 in  #3';
	phrRapPointImageParRotationAngleMesureUL:P:='#5 immagine di #4 per la rotazione di centro #2 e di angolo #3 (#1) (unità di lunghezza #6)';
	phrRapPointImageParRotationAngleMesure:P:='#5 immagine di #4 per la rotazione di centro #2 e di angolo #3 (#1)';
	phrRapPointImageParRotationAngleTroisPoints:P:='#4 immagine di #3 per la rotazione di centro #1 e di angolo #2';
	phrRapParSimilitudeCentreAngleRapportUL:P:='#6 immagine di #5 per la similitudine di centro #2, di angolo #3 (#1), di rapporto #4 (unità di lunghezza #7)';
	phrRapParSimilitudeCentreAngleRapport:P:='#6 immagine di #5 per la similitudine di centro #2, di angolo #3 (#1), di rapporto #4';
	phrRapParSimilitudeCentrePointImage:P:='#5 immagine di #4 per la similitudine di centro #1 trasformando #2 in  #3';
	phrRapParTranslationPointImage:P:='#4 immagine di #3 per la traslazione trasformando #1 in #2';
	phrRapParProjectionSurDroiteParallelementADroite:P:='#4 proietato di #3 su #1 parallelamente a #2';

	phrRapSegment:P:='Segmento #1';
	phrRapDemiDroite:P:='Semiretta #1';
	phrRapDroite:P:='Retta #1';
	phrRapDroiteParallele:P:='#3 retta parallela a #2 passando per #1';
	phrRapDroitePerpendiculaire:P:='#3 retta perpendicolare alla retta #2 passando per #1';
	phrRapDroiteCoeffDirecteurUL:P:='#4 retta passando per #2 e di coefficiente  #3 (sistema di coordinate #1) (unità di lunghezza #5)';
	phrRapDroiteCoeffDirecteur:P:='#4 retta passando per #2 e di coefficiente  #3 (sistema di coordinate #1)';
	phrRapBissectrice:P:='#2 bisettrice del angolo #1';
	phrRapDroiteEquation:P:='#3 retta di equazione #2 (sistema di coordinate #1)';
	phrRapMediatrice:P:='#2 mediatrice del segmento #1';
	phrRapDroiteImage:P:='#3 immagine della retta #1 per la trasformazione #2';
	phrRapDroiteEquationUL:P:='#3 retta di equazione #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapDroiteAvecRepereUL:P:='#4 retta con sistema di coordinate (#1,#2) graduazione #3  (unità di lunghezza #5)';
	phrRapDroiteAvecRepere:P:='#4 retta con sistema di coordinate (#1,#2) graduazione #3';
	phrRapDroiteNommeeDeuxPoints:P:='#2 retta (#1)';
  phrRapDemiDroiteNommee:P:='#3 semiretta di origine #1 passando per #2';
  phrRapSegmentNomme:P:='#2 segmento [#1]';

	phrRapCercleCentrePoint:P:='#3 cerchio di centro #1 passando per #2';
	phrRapCercleCirconscrit:P:='#2 cerchio circoscritto al triangolo #1';
	phrRapCercleInscrit:P:='#2 cerchio iscritto nel triangolo #1';
	phrRapCercleCentreTangente:P:='#3 cerchio di centro #1 tangente a #2';
	phrRapCercleDiametre:P:='#2 cerchio di diametro #1';
	phrRapCercleCentreRayon:P:='#4 cerchio di centro #2 e di raggio #3 (unità #1)';
	phrRapCercleImage:P:='#3 immagine del cerchio #1 per la trasformazione #2';

	phrRapArcDemiCercle:P:='#3 semi-cerchio di origine #1 e di estremità #2';
	phrRapArcDefiniParCentre:P:='#4 arco di origine #2 e di estremità #3 su un cerchio di centro #1';
	phrRapArcDefiniParCercle:P:='#4 arco di origine #2 e di estremità #3 sul cerchio di centro #1';

	phrRapPolygoneDefiniParSommets:P:='#2 poligono #1';
	phrRapPolygoneRegulierUL:P:='#4 poligono regolare con #1 vertici di centro #2 passando per #3 (unità di lunghezza #5)';
	phrRapPolygoneRegulier:P:='#4 poligono regolare con #1 vertici di centro #2 passando per #3';

	phrRapRectangleDonneParDiagonale:P:='#2 rettangolo di diagonale #1';
	phrRapRectangleDonneParCoordonneesUL:P:='#6 rettangolo di #4 su #5 in (#2, #3) (sistema di coordinate #1) (unità di lunghezza #7)';
	phrRapRectangleDonneParCoordonnees:P:='#6 rettangolo di #4 su #5 in (#2, #3) (sistema di coordinate #1)';

	phrRapLieuUL:P:='#4 luogo del punto #2, guida #1 (#3 punti) (unità di lunghezza #5)';
	phrRapLieu:P:='#4 luogo del punto #2, guida #1 (#3 punti)';
	phrRapCourbeGrapheUL:P:='#5 grafico di #2 su [#3] (#4 punti, sistema di coordinate #1) (unità di lunghezza #6)';
	phrRapCourbeGraphe:P:='#5 grafico di #2 su [#3] (#4 punti, sistema di coordinate #1)';
  phrRapCourbeGrapheULSansDecoupage:P:='#4 grafico di #2 su [#3] (sistema di coordinate #1) (unità di lunghezza #5)';
	phrRapCourbeGrapheSansDecoupage:P:='#4 grafico di #2 su [#3] (sistema di coordinate #1)';
	phrRapGrapheExpressionUL:P:='#5 curve definita da Y=#2, X descrivendo [#3] (#4 punti, sistema di coordinate #1) (unità di lunghezza #6)';
	phrRapGrapheExpression:P:='#5 curve definita da Y=#2, X descrivendo [#3] (#4 punti, sistema di coordinate #1)';
	phrRapCourbeParametreeUL:P:='#7 curva parametrizzata da X=#3, Y=#4, #2 descrivendo [#5] (#6 punti, sistema di coordinate #1) (unità di lunghezza #8)';
	phrRapCourbeParametree:P:='#7 curva parametrizzata da X=#3, Y=#4,  #2 descrivendo [#5] (#6 punti, sistema di coordinate #1)';
	phrRapPolaireUL:P:='#6 curve in coordinate polare: rho=#3, #2 descrivendo [#4] (#5 punti, sistema di coordinate #1) (unità di lunghezza #7)';
	phrRapPolaire:P:='#6 curve in coordinate polare: rho=#3, #2 descrivendo [#4] (#5 punti, sistema di coordinate #1)';
	phrRapGrapheSuiteUL:P:='#4 grafico della successione #2 su [#3] (sistema di coordinate #1) (unità di lunghezza #5)';
	phrRapGrapheSuite:P:='#4 grafico della successione #2 su [#3] (sistema di coordinate #1)';

	phrRapTranslationUL:P:='#2 traslazione di vettore #1 (unità di lunghezza #3)';
	phrRapTranslation:P:='#2 traslazione di vettore #1';
	phrRapComposee:P:='#3 composizione: #1 seguita da #2';
	phrRapSymetrieCentrale:P:='#2 simmetria di centro #1';
	phrRapSymetrieAxiale:P:='#2 simmetria di asse #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 omotezia di centro #1 e di rapporto #2 (unità di lunghezza #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 omotezia di centro #1 e di rapporto #2';
	phrRapHomothetieDefinieParImage:P:='#4 omotezia di centro #1 trasformando #2 en #3';
	phrRapRotAngleNumUL:P:='#4 rotazione di centro #2 e di angolo #3 (#1) (unità di lunghezza #5)';
	phrRapRotAngleNum:P:='#4 rotazione di centro #2 e di angolo #3 (#1)';
	phrRapRotAngle3Points:P:='#3 rotazione di centro #1 e di angolo #2';
	phrRapSimilitudeCentreAngleRapportUL:P:='#5 similitudine di centro #2,di angolo #3 (#1) e di rapporto #4 (unità di lunghezza #6)';
	phrRapSimilitudeCentreAngleRapport:P:='#5 similitudine di centro #2,di angolo #3 (#1) e di rapporto #4';
	phrRapSimilitudeCentrePointImage:P:='#4 similitudine di centro #1 e trasformando #2 in #3';
	phrRapTranslationPointImage:P:='#3 traslazione trasformando #1 en #2';

	phrRapComDessin:P:='#3 (tasto #2) disegno intero di #1';
	phrRapComDessinParEtapes:P:='#3 (tasto #2) disegno a tappe di #1';
	phrRapComAleatoire:P:='#3 (tasto #2) assegnazione aleatoria di #1';
	phrRapComPosition:P:='#3 (tasto #2) posizione memorizzata di #1';
	phrRapComTrace:P:='#3 (tasto #2) tenere traccia di #1';
	phrRapComTraceALaDemande:P:='#3 (tasto #2) tenere traccia su richiesta di #1';
	phrRapComSelection:P:='#3 (tasto #2) selezione di #1 per guida alla tastiera';
	phrRapComAffectation:P:='#4 (tasto #3) valore(i) di #2 assegnato(i) a #1';
	phrRapComZoomSurPointUL:P:='#4 (tasto #3) zoom sul punto #1, rapporto #2 (unità di lunghezza #5)';
	phrRapComZoomSurPoint:P:='#4 (tasto #3) zoom sul punto #1, rapporto #2';
	phrRapComRepetitionUL:P:='#5 (tasto #4) ripetere #2 volte: #1 (intervallo #3 ms) (unità di lunghezza #6)';
	phrRapComRepetition:P:='#5 (tasto #4) ripetere #2 volte: #1 (intervallo #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (tasto #1) lasciare il modo traccia';
	phrRapComCreationIterative:P:='#5 (tasto #4) iterazione: #1 cambiando #2 rispettivamente con #3';
  phrRapComTableauDeValeurs:P:='#6 (tasto #5) tabella dei valori di #1 in funzione di #2 (passo #3) (#4 righe)';

	phrRapRepereUL:P:='#6 sistema di coordinate (#1,#2,#3) (graduazioni: #4, #5) (unità di lunghezza #7)';
	phrRapRepere:P:='#6 sistema di coordinate (#1,#2,#3) (graduazioni: #4, #5)';
	phrRapCadre:P:='#2 inquadratura di diagonale #1';
	phrRapUniteDeLongueurUL:P:='#2 unità di lunghezza (vettore unitario #1) (unità di lunghezza #3)';
	phrRapUniteDeLongueur:P:='#2 unità di lunghezza (vettore unitario #1)';
	phrRapVecteurRepere:P:='#4 (#2,#3) (sistema di coordinate #1)';
	phrRapFonction3varUL:P:='#5 funzione:(#1,#2,#3)|->#4 (unità di lunghezza #6)';
	phrRapFonction3var:P:='#5 funzione: (#1,#2,#3)|->#4';
	phrRapFonction2varUL:P:='#4 funzione:(#1,#2)|->#3 (unità di lunghezza #5)';
	phrRapFonction2var:P:='#4 funzione: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 funzione:#1|->#2 (unità di lunghezza #4)';
	phrRapFonction:P:='#3 funzione: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 funzione definita per valori (#1 interpolazione)';

	phrRapDemiPlanDroitePoint:P:='#4 semi-piano #1 limitato dalla retta #2 e contenendo #3';
	phrRapDemiPlanInequationUL:P:='#3 semi-piano d''inequazione #2 nel sistema di coordinate #1 (unità di lunghezza #4)';
	phrRapDemiPlanInequation:P:='#3 semi-piano d''inequazione #2 nel sistema di coordinate #1';

	phrRapCalCoefficientDirecteur:P:='#3 coefficiente direttore della retta #2 (sistema di coordinate #1)';
	phrRapCalLongueurSegment:P:='#3 lunghezza del segmento #2 (unità di lunghezzar #1)';
	phrRapCalDistancePointDroite:P:='#4 distanza del punto #2 alla retta #3 (unità di lunghezza #1)';
	phrRapCalRayonCercle:P:='#3 raggio di #2 (unità di lunghezza #1)';
	phrRapCalAngleVecteursUL:P:='#4 misura del''angolo dei vettori (#2,#3) in #1 (unità di lunghezza #5)';
	phrrapCalAngleVecteurs:P:='#4 misura del''angolo dei vettori (#2,#3) in #1';
	phrRapCalAngleGeometrique:P:='#3 misura del angolo geometrico #2 in #1';
	phrRapCalProduitScalaire:P:='#4 prodotto scalare #2.#3 (unità di lunghezza #1)';
	phrRapCalAireTriangle:P:='#3 area del triangolo #2 (unità di lunghezza #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 ascissa di #1 nel sistema di coordinate #2';
	phrRapCalAbscissePointOuVecteurUL:P:='#3 ascissa di #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapCalAbscissePointOuVecteur:P:='#3 ascissa di #2 (sistema di coordinate #1)';
	phrRapCalOrdonneePointOuVecteurUL:P:='#3 ordinata di #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapCalOrdonneePointOuVecteur:P:='#3 ordinata di #2 (sistema di coordinate #1)';

	phrRapVariableEntiereUL:P:='#2 intero libero di [#1] (unità di lunghezza #3)';
	phrRapVariableEntiere:P:='#2 intero libero di [#1]';
	phrRapVariableReelleUL:P:='#2 reale libero di [#1] (unità di lunghezza #3)';
	phrRapVariableReelle:P:='#2 reale libero di [#1]';
	phrRapVariableEntiereLibre:P:='#1 intero libero';
	phrRapVariableReelleLibre:P:='#1 reale libero';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 successione  definita a partire di #1 da #4 e i primi termini #2 et #3 (unità di lunghezza #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 successione  definita a partire di #1 da #4 e i primi termini #2 et #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 successione  definita a partire di #1 da #3 e il primo termine #2 (unità di lunghezza #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 successione  definita a partire di #1 da #3 e il primo termine #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 successione  definita a partire di #1 da #2 (unità di lunghezza #4)';
	phrRapSuiteNonRecurrente:P:='#3 successione  definita a partire di #1 da #2';
  phrRapIndicePremierNul:P:='#2 indice del primo termine nullo della successione  #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 visualizzazione del scalare #1 (#2 decimali)';
	phrRapAffichageCoordonneesPoint:P:='#4 visualizzazione delle coordinate del punto #2 (sistema di coordinate #1) (#3 decimali)';
	phrRapAffichageEquationDeDroite:P:='#4 visualizzazione di una equazione della retta #2 (sistema di coordinate #1) (#3 decimali)';
	phrRapAffichageEquationDeDroiteReduite:P:='#4 visualizzazione dell''equazione ridotta della retta #2 (sistema di coordinate #1) (#3 decimali)';
  phrRapAffichageLongueurSegment:P:='#4 visualizzazione della lunghezza del segmento #2 (unità #1) (#3 decimali)';
  phrRapAffichageAireTriangle:P:='#4 visualizzazione dell''area del triangolo #2 (unità di lunghezza #1) (#3 decimali)';
  phrRapAffichageAngleGeometrique:P:='#4 visualizzazione di una misura (in #1) dell''angolo #2 (#3 decimali)';
  phrRapAffichageTexte:P:='#2 visualizzazione del testo: #1';

	phrRapVecteurRepereUL:P:='#5 (#2,#3,#4) (sistema di coordinate #1) (unità di lunghezza #6)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (unità di lunghezza #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origine del sistema di coordinate #2';
	phrRapDroiteox:P:='#1 asse delle ascisse di #2';
	phrRapDroiteoy:P:='#1 asse delle ordinate di #2';
	phrRapRepereoxy:P:='#1 sistema di coordinate ortonormale';
	phrRapVecteuri:P:='#1 primo vettore della base di #2';
	phrRapVecteurj:P:='#1 secondo vettore della base di #2';
	phrRapUnite:P:='#1 unità di lunghezza legata al sistema di coordinate #2';
	phrRapTime:P:='#1 rappresenta l''ora (in secondi)';
	phrRapIndisponible:P:='(*) guida vietata';
	phrRapNonValide:P:='xx oggetto attualmente non valido';
	phrRapTitre:P:=' : Riassunto degi oggetti'; {inutilisé?}

	phrRapPointDonne:P:='#1 punto dato';
	phrRapDroiteDonnee:P:='#1 retta data';
  phrRapDemiDroiteDonnee:P:='#1 semiretta data';
	phrRapCercleDonne:P:='#1 cerchio dato';
  phrRapArcDonne:P:='#1 arco dato';
	phrRapReelDonne:P:='#1 reale dato';
	phrRapVecteurDonne:P:='#1 vettore dato';
	phrRapRepereDonne:P:='#1 sistema di coordinate dato';
	phrRapUniteDeLongueurDonnee:P:='#1 unità di lunghezza data';
  phrRapBisUniteDeLongueurDonnee:P:='#1 unità di lunghezza data';
	phrRapTransformationDonnee:P:='#1 trasformazione data';
  phrRapFonctionDonnee:P:='#1 funzione data';
  phrRapSuiteDonnee:P:='#1 successione  data';
  phrRapVariableMuette:P:='#1 variabile muta';
  phrRapFonction2VariablesDonnee:P:='#1 funzione di 2 variabili data';
  phrRapFonction3VariablesDonnee:P:='#1 funzione di 3 variabili data';
  phrRapSegmentDonne:P:='#1 segmento dato';

	phrObjetLibre1param:P:='Oggetto libero #1, parametro: #2';
	phrObjetLibre2param:P:='Oggetto libero #1, parametri: #2, #3';
	phrObjetLibrevaleur:P:='Oggetto libero #1, valore: #2';
  phrObjetDessinable:P:='Oggetto disegnabile #1: caratteristiche: #2';

  phrPositionRoxy:P:='Posizione di Roxy: Xmin: #1, Xmax: #2, Ymax: #3';
	phrNumeroVersion:P:='Numero di versione: #1';
	phrLibreActif:P:='Oggetto libero attivo alla tastiera: #1';
	phrHauteurZoneAffichage:P:='Altezza della zona di visualizzazione: #1';
	phrObjetsLibresBloques:P:='Oggetti liberi bloccati: #1';
	phrObjetsAccesInterdit:P:='Oggetti di accesso vietato: #1';
	phrObjetsProteges:P:='Oggetti protetti: #1';
	phrDessinLimite:P:='Disegni limitati all''inquadratura #1: #2';
	phrPilotageEnBoucle:P:='Guida ripetuta per: #1';
	phrNomDesPointsNonAffiches:P:='Nomi dei punti non visualizzati';
	phrPositionDeLAffichage:P:='Posizione della visualizzazione #1: (#2,#3)';
	phrParametresComPosition:P:='Parametri per #1: #2';
  phrSelectionTrace:P:='Selezione per traccia: #1';
	phrSuiteSelectionTrace:P:='Selezione per traccia (continua): #1';
	phrCommentaire:P:='Commenti';
	phrOptionsInterdites:P:='Opzioni vietate: #1';
	phrPasDePilotage:P:='Passo di guida alla tastiera di #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Ora aggiornata ogni #1 ms';
	phrRepereParDefaut:P:='Sistema di coordinate predefinito: #1';
	phrUniteDeLongueurParDefaut:P:='Unità di lunghezza predefinita: #1';
	phrAnglesEnDegresParDefaut:P:='Misura degli angoli in gradi predefinita';
	phrChangementDeCadrageInterdit:P:='Cambio di inquadratura vietato';
	phrParametresImpression:P:='Parametri di stampa : #1, #2 uguale a #3 mm, limitata a #4';
	phrParametresCopieAjustee:P:='Parametri di copia aggiustata : #1, #2 uguale a #3 mm, limitata a #4';
	phrLimiteImage:P:='Doppio quadro delimitando l''immagine (stampa o copia) : (#1 , #2) >> (#3 , #4) rispetto alla finestra';
	phrParametresLimiteImage:P:='Parametri del doppio quadro delimitando  l''immagine : #1, #2 uguale  a #3 mm';
  phrImportationActive:P:='Importazione attiva';
	phrFinDeLaFigure:P:='Fine della figura';
  phrValeursPour:P:='Valori per #1: #2';
  phrPrefCopieImpression:P:='Preferenze per la stampa o la copia aggiustata :';
	phrLargeurParDefaut:P:='Unità di referenza : #1 uguale a #2 mm';
	phrCadreParDefaut:P:='Inquadratura limitando l''immagine: #1';
	phrTypeDeCopieParDefaut:P:='Tipo di copia : #1';

{Phrases liées aux prototypes}
	phrDebutDe:P:='Inizio di #1';
	phrFinDe:P:='Fine di #1';
	phrDescriptionInterface:P:='Descrizione dell''interfaccia';

{phrases programmeur devant être écrites initialement dans le texte
phrases inaccessibles par menu ou fichier de configuration
écrites la première fois "à la main';
puis mémorisées et intégrées dans l''état de la figure}
	phrProtegerSaufRedefinition:P:='Proteggere #1 eccetto una ri-definizione';
	phrObjetsARappelLimite:P:='Oggetti protetti con riassunto limitato: #1';
	phrExportationInterdite:P:='Esportazione vietata';
	phrPointLibreColle:P:='Il punto #1 deve coincidere con il punto #2';
  phrCouleurDeFond:P:='Colore del fondo: #1';
{cette dernière phrase ne prend effet que si l''affichage
en gros caractères a été mis en service.
l'affichage est alors géant au lieu d''être simplement grand

les deux phrases ci-dessous prennent le pas sur le fichier de
configuration éventuellement utilisé}phrPrefInterdireCreationDesHS,
	phrInterdireCreationDesHS:P:='Proibire la creazione di oggetti non validi';
	phrAutoriserCreationDesHS:P:='Autorizzare la creazione di oggetti non validi';

{phrase exécutée et mémorisée indépendamment de l'état de la figure au moment de
la sauvegarde et du fichier de configuration éventuellement utilisé}
 phrDemarrerAffichageEnGrosCaracteres:P:='Avviare con il display in caratteri grandi';

{phrases mémorisées à exécution différée:
soit après le chargement et l'affichage de la figure
soit en sortie de l'éditeur de texte si le texte est pris
comme nouveau texte de la figure}
	phrDemarrerModeTrace:P:='Avviare en modo traccia';
	phrDemarrerModeTraceALaDemande:P:='Avviare en modo traccia su richiesta';
	phrDemarrerExecuterCommande:P:='Avviare eseguendo #1 volte il (o i ) comando(i) associato(i) al tasto #2';
	phrDemarrerExecuterCommandeNom:P:='Avviare eseguendo #1 volte i  comandi #2';
	phrDemarrerTempsActif:P:='Avviare col tempo attivo';
	phrDemarrerEnAffichantLeCommentaire:P:='Avviare con i commenti visibili';
  phrPrototypePriveDeMenu:P:='Prototipo non accessibile via il menu';

{phrases utiles seulement en programmation hors GeoplanW}
	phrSupprimer:P:='Sopprimere #1';
	phrAutoriserAcces:P:='Autorizzare accesso a #1';
	phrDeproteger:P:='Togliere la protezione a #1';
	phrDebloquer:P:='Togliere il blocco a #1';
	phrRenommer:P:='Rinominare #1: #2';
	phrAffecterVariableNumerique:P:='Assegnare la variabile numerica #1, valore: #2';
	phrAffecterPointSurPoint:P:='Assegnare il punto libero #1, valore: #2';
	phrAffecterPointparCoordonnees:P:='Assegnare il punto libero #1, coordinate: (#2,#3) nel sistema di coordinate #4';
	phrHistorique:P:='Storico';
	phrAutoriserPiloter:P:='Autorizzare guida #1';
	phrModeTrace:P:='Modo traccia';
	phrModeTraceALaDemande:P:='Modo traccia su richiesta';
	phrSortirModeTrace:P:='Uscire del modo traccia';
	phrAnnulerAnnuler:P:='Annulare Annulare';
	phrAnnuler:P:='Annulare';
	phrExecuterCommande:P:='Eseguire #1 volte il (o i ) comando(i) associato(i) al tasto #2';
	phrExecuterCommandeNom:P:='Eseguire #1 volte i comandi  #2';
	phrImportationInactive:P:='Importazione inattiva';
	phrChangementDeCadrageAutorise:P:='Cambiamento d''inquadatratura autorizzato';
	phrDessiner:P:='Disegnare #1';
	phrGommer:P:='Cancellare #1';
	phrAutoriserOptions:P:='Autorizzare le opzioni : #1';
	phrExportationAutorisee:P:='Esportazione autorizzata';
	phrTempsActif:P:='Tempo attivo';
	phrTempsInactif:P:='Tempo inattivo';
	phrNomDesPointsAffiches:P:='Nomi dei punti visualizzati';
  phrSupprimerAntecedents:P:='Sopprimere per #1 le immagini di: #2';
  phrChangerDessin:P:='Cambiare il disegno di #1, caratteristiche: #2';

{phrases pour fourniture de texte}
  phrTexteFigure:P:='Testo della figura';
  phrLigneCreation:P:='Frase di creazione di #1';
  phrLigneCreationAuDelaDe:P:='Frasi di creazione al di là di #1';
  phrDernierLibreBouge:P:='Nome del ultimo oggetto libero spostato';
	phrNomPilotableAuClavier:P:='Nome del oggetto guidabile alla tastiera';
  phrEnsembleReduit:P:='Scrittura simplificata del''insieme #1';
	phrLigneRappel:P:='Frase di riassunto di #1';
  phrLigneRappelAuDelaDe:P:='Frasi di riassunto al di là di #1';
  phrLigneConditionAppartenance:P:='Condizione affinché #1 appartenga a  #2';

  MotBlanc:P:='bianco';
  MotNoir:P:='nero';
  MotGris:P:='griggio';
  MotGrisFonce:P:='griggio scuro';
  MotRose:P:='rosa';
  MotRoseFonce:P:='rosa scuro';
  MotRouge:P:='rosso';
  MotRougeFonce:P:='rosso scuro';
  MotCiel:P:='azzuro';
  MotCielFonce:P:='azzuro scuro';
  MotBleu:P:='blu';
  MotBleuFonce:P:='blu scuro';
  MotJaune:P:='giallo';
  MotJauneFonce:P:='giallo scuro';
  MotVert:P:='verde';
  MotVertFonce:P:='verde scuro';
  MotCouleurDuFond:P:='colore di fondo';
  MotMarqueNonDessinee:P:='contrassegno non disegnato';
  MotNomNonDessine:P:='Nome non disegnato';
  MotTirete:P:='trattegiato';
  MotTraitEpais:P:='tratto spesso';
  MotNonGradue:P:='non graduato';
  MotChiffre:P:='con contrassegni numerici';
  MotQuadrille:P:='con quadrettatura';
  MotPlein:P:='riempito col colore di fondo';
  MothHorizontal:P:='tratteggi orizzontali';
  MothVertical:P:='tratteggi verticali';
  MothDiagonal:P:='tratteggi diagonali';
	MothDiagonalInverse:P:='tratteggi diagonali inversi';
  MotCroise:P:='tratteggi incrociati';
  MotCroiseDiagonal:P:='tratteggi incrociati in diagonale';
  MotNonDessine:P:='non disegnati';
  MotRempliCouleurFond:P:='riempito col colore di fondo';
  MotPointsLies:P:='punti legati';
  MotEspace:P:='SPAZIO';
  MotDegre:P:='grado';
  MotRadian:P:='radiante';
  MotModifiable:P:='modificabile';
  MotNonModifiable:P:='non modificabile';
  MotRelatifFenetre:P:='/ finestra';
  MotRelatifArc:P:='/ arco';
  MotRelatifCercle:P:='/ cerchio';
  MotRelatifSegment:P:='/ segmento';
  MotRelatifRepereDemiDroite:P:='/ sistema di coordinate della semiretta';
  MotRelatifRoxy:P:='/ Roxy';
  MotEnBoucle:P:='con riavvolgimento';
  MotRelatifRepereDroite:P:='/ sistema di coordinate della retta';
  MotOuvert:P:='aperto';
  MotFerme:P:='chiuso';
  MotDessine:P:='disegnato';
  MotPointsNonLies:P:='punti non legati';
  MotPointsFins:P:='punti fini';
  MotMarqueFine:P:='contrassegno fine';
  MotMarqueEpaisse:P:='contrassegno spesso';
  MotNomAuDessus:P:='Nome al di sopra';
  MotNomAuDessous:P:='Nome al di sotto';
  MotNomAdroite:P:='Nome a destra';
  MotNomAgauche:P:='Nome a sinistra';
  MotLargeurImage:P:='larghezza dell'' immagine';
  MotUniteUoxy:P:='unità di lunghezza Uoxy';
  MotNoirEtBlanc:P:='nero e bianco';
	MotCouleur:P:='colore';
  MotFenetre:P:='la finestra';
  MotPoint:P:='punto';
  MotDroite:P:='retta';
  MotDemiDroite:P:='semiretta';
  MotSegment:P:='segmento';
  MotCourbe:P:='curva';
  MotCercle:P:='cerchio';
  MotArc:P:='arco di cerchio';
  MotRepere:P:='sistema di coordinate';
  MotNombreReel:P:='numero reale';
  Motvecteur:P:='vettore';
  MotFonction:P:='funzione';
  MotSuite:P:='successione';
  MotTransformation:P:='trasformazione';
  MotDemiPlan:P:='semi-piano';
  MotPolygone:P:='poligono';
  MotAirede:P:='Area di';
  MotAngle:P:='Angolo';
  MotAffichage:P:='visualizzazione';
  MotAvec:P:='con';
  MotSans:P:='senza';
  MotUniteDeLongueur:P:='unità di lunghezza';
  MotRectangle:P:='rettangolo';
  MotCadre:P:='quadro';
  MotCommande:P:='comando';
  MotFonctionA2Variables:P:='funzione di 2 variabili';
  MotFonctionA3Variables:P:='funzione di 3 variabili';
  MotVectoriseCouleur:P:='vettorizzata a colore';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vettorizzata in bianco e nero';{type de copie :}
  MotPointParPointCouleur:P:='punto per punto a coloro';{type de copie :}
  MotAucuneSousEntenduTouche:P:='nessuna';

{*** TABLE DE CHAINES POUR LES MENUS ***
----------------------------------------}
  cm_Creer:P:='&Creare';
  	cm_Point:P:='&Punto';
  		cm_PointMobile:P:='&Punto libero';
  			cm_PointLibre:P:='Nello spazio';
  			cm_PointACoordonneesEntieres:P:='Con coordinate  &intere';
  			cm_PointDansCadre:P:='In un &quadro';
  			cm_PointMobileSurSegment:P:='Su un &segmento';
  			cm_PointMobileSurdemiDroite:P:='Su una se&miretta';
				cm_PointMobileSurDroite:P:='Su una &retta';
  			cm_PointMobileSurCercle:P:='Su un ce&rchio';
  			cm_PointMobileSurArc:P:='Su un &arco';
  			cm_PointaAbscisseEntiere:P:='Con a&scissa intera';
  		cm_PointRepere:P:='Punto con &coordinate';
  			cm_PointReperedansPlan:P:='Nel &piano';
  			cm_PointRepereSurDroite:P:='Su una &retta';
  			cm_PointRepereSurDemiDroite:P:='Su una s&emiretta';
  			cm_PointRepereSurCercle:P:='Su un &cerchio';
  		cm_InterDroites:P:='&Intersezione 2 rette';
  		cm_InterDroiteCercle:P:='I&ntersezione retta-cerchio';
  			cm_InterDC2pts:P:='&2 punti';
  			cm_InterDC1pt:P:='&Secondo punto';
  		cm_InterCercles:P:='In&tersezione 2 cerchi';
  			cm_InterCC2pts:P:='&2 punti';
  			cm_InterCC1pt:P:='&Secondo punto';
  		cm_Milieu:P:='Punto &medio';
  		cm_Centre:P:='&Centro (varii)';
  			cm_CentreDeGravite:P:='Centro di &gravità';
  			cm_CentreCercleInscrit:P:='Cerchio &iscritto';
				cm_CentreCercleCirconscrit:P:='Cerchio &circoscritto';
  			cm_Orthocentre:P:='&Ortocentro';
  			cm_CentreCerclePredefini:P:='Cerchio &già creato';
  		cm_Barycentre:P:='&Baricentro';
  		cm_Transformes:P:='P&unto immagine per';
  			cm_ParPredefinie:P:='&Trasformazione già creata';
  			cm_ParSymetrieAxiale:P:='Simmetria rispetto ad un &asse';
  			cm_ParSymetrieCentrale:P:='Simmetria &centrale';
  			cm_ParTranslation:P:='Traslazione (&vettore)';
  			cm_ParTranslationPointImage:P:='Tra&slazione (punto-immagine)';
  			cm_ParRotAngleNum:P:='&Rotazione (angolo misurato)';
  			cm_ParRotAngle3pt:P:='Rotazione (angolo &3 punti)';
  			cm_ParHomRapport:P:='&Omotezia (centro-rapporto)';
				cm_ParHomImage:P:='Omotezia (centro-punto-immagine)';
  			cm_ParSimilitudeCentreAngleRapport:P:='&Similitudine (centro, angolo, rapporto)';
  			cm_ParSimilitudeCentrePointImage:P:='S&imilitudine (centro, punto, immagine)';
  			cm_ParProjection:P:='&Proiezione ortogonale';
  			cm_ParProjectionSurDroiteParallelementADroite:P:='Proie&zione su una retta parallelamente ad una retta';
  	cm_Ligne:P:='L&inea';
  		cm_Droite:P:='&Retta(e)';
  			cm_Droites2pts:P:='Definite da &2 punti';
  			cm_Parallele:P:='&Parallela';
  			cm_Perpendiculaire:P:='P&erpendicolare';
  			cm_Mediatrice:P:='&Mediatrice';
  			cm_Bissectrice:P:='&Bissettrice';
  			cm_DroiteImage:P:='&Immagine di una retta';
  			cm_DroitePtCoef:P:='P&unto-coefficiente direttore';
  			cm_DroiteEquation:P:='&Definita da un equazione';
  			cm_DroiteAvecRepere:P:='Con un &sistema di coordinate';
  			cm_DroiteNommeeDeuxPoints:P:='Con &nome, definita da 2 punti';
  		cm_DemiDroite:P:='Se&miretta(s)';
  			cm_DemiDroites:P:='Definite da &2 punti';
				cm_DemiDroiteNommee:P:='Con &nome, definita da 2 punti';
  		cm_segment:P:='&Segmento(i)';
  			cm_Segments:P:='Definiti da &2 punti';
  			cm_segmentNomme:P:='Con &nome, definito da 2 punti';
  		cm_Cercle:P:='&Cerchio';
  			cm_CerCentreRayon:P:='Definito da centro e &raggio';
  			cm_CerCentrePoint:P:='Definito da centro e &punto';
  			cm_CerCirconscrit:P:='&Circoscritto';
  			cm_CerInscrit:P:='&Iscritto';
  			cm_CerCentreTangente:P:='Definito da centro e una &tangente';
  			cm_CerDiametre:P:='Definito da un diametro';
  			cm_CerImage:P:='I&mmagine di un cerchio';
  		cm_Arc:P:='&Arco di cerchio';
				cm_DemiCercle:P:='&Semi-cerchio';
  			cm_ArcDefiniParCercle:P:='&Arco definito da estremità e cerchio';
  			cm_ArcDefiniParCentre:P:='A&rco definito da estremità e centro';
  		cm_Courbe:P:='C&urva';
  			cm_CourbeLieu:P:='&Luogo di un punto';
  			cm_CourbeGraphe:P:='Grafico di una &funzione già creata';
  			cm_grapheFonction:P:='&Grafico di una funzione';
  			cm_courbeParametree:P:='&Curva parametrata';
  			cm_polaire:P:='Curva in coordinate &polare';
  			cm_grapheSuite:P:='&Grafico di una succesione';
  		cm_PolygoneGP:P:='&Poligono';
  			cm_PolygoneParSommets:P:='&Poligono definito da i sui vertici';
  			cm_PolygoneRegulier:P:='Poligono &regolare';
  		cm_Rectangle:P:='&Rettangolo';
  			cm_RectDiagonale:P:='Definito da una &diagonale';
  			cm_RectNumerique:P:='Definito da coordinate';
  	cm_Transformation:P:='&Trasformazione';
  		cm_SymetrieAxiale:P:='Simmetria &assiale';
  		cm_SymetrieCentrale:P:='Simmetria &centrale';
			cm_Translation:P:='&Traslazione (vettore)';
  		cm_TranslationPointImage:P:='Tra&slazione (punto-immagine)';
  		cm_RotAngleNum:P:='&Rotazione (Angolo misurato)';
  		cm_RotAngle3pt:P:='Rotazione (angolo &3 punti)';
  		cm_HomothetieDefinieParRapport:P:='&Omotezia (centro-rapporto)';
  		cm_HomothetieDefinieParImage:P:='O&motezia (centro-punto-immagine)';
  		cm_SimilitudeCentreAngleRapport:P:='&Similitudine (centro, angolo, rapporto)';
  		cm_SimilitudeCentrePointImage:P:='S&imilitudine (centro, punto, immagine)';
  		cm_Composee:P:='Com&posta da 2 trasformazioni';
  	cm_Numerique:P:='&Numerico';
  		cm_VariableEntiere:P:='Variabile &intera libera in un intervallo';
  		cm_VariableReelle:P:='Variabile &reale libera in un intervallo';
			cm_VariableEntierelibre:P:='Variabile i&ntera libera';
  		cm_VariableReelleLibre:P:='Variabile r&eale libera';
  		cm_CalculGeometrique:P:='Calcolo &geometrico';
  			cm_CalLongueurSegment:P:='&Lunghezza di un segmento';
  			cm_CalRayonCercle:P:='&Raggio di un cerchio';
  			cm_CalCoefficientDirecteur:P:='&Coefficiente direttore';
  			cm_CalAireTriangle:P:='Area di un &triangolo';
  			cm_CalDistancePointDroite:P:='Distanza di un punto ad una &retta';
  			cm_CalProduitScalaire:P:='&Prodotto scalare';
  			cm_CalAngleGeometrique:P:='Angolo &geometrico';
  			cm_CalAngleVecteurs:P:='Angolo di &vettori';
  			cm_CalAbscissePointSurDroite:P:='&Ascissa di un punto su una retta';
  			cm_CalAbscissePointDansPlan:P:='&Ascissa di un punto nel piano';
  			cm_CalOrdonneePointDansPlan:P:='&Ordinata di un punto nel piano';
  			cm_CalAbscisseVecteur:P:='Ab&scissa di un vettore';
  			cm_CalOrdonneeVecteur:P:='Ordi&nata di un vettore';
  		cm_CalculAlgebrique:P:='Calcolo &algebrico';
  		cm_fonction:P:='&Funzione numerica';
  			cm_FonctionNumerique:P:='Di &1 variabile';
  			cm_FonctionExpression2var:P:='Di &2 variabili';
  			cm_FonctionExpression3var:P:='Di &3 variabili';
    		cm_fonctionDefinieParValeurs:P:='Definita per &valori';
			cm_suiteNonRecurrente:P:='&Successione non ricorrente';
			cm_suiteRecurrenteDordre1:P:='Successione ricorrente del &1mo ordine';
			cm_suiteRecurrenteDordre2:P:='Successione ricorrente del &2ndo ordine';
			cm_indicePremierNul:P:='&Indice del primo termine nullo di una successione';
		cm_Repere:P:='&Sistema di coordinate';
		cm_UniteDeLongueur:P:='&Unità  di lunghezza';
		cm_Vecteur:P:='&Vettore';
			cm_Calculvectoriel:P:='&Espressione vettoriale';
			cm_VecteurRepere:P:='Dato da le sue &coordinate';
		cm_demiPlan:P:='&Semi-piano';
			cm_DemiPlanDroitePoint:P:='Definito da &retta-punto';
			cm_DemiPlanInequation:P:='Definito da un inequazione';
		cm_Cadre:P:='&Quadro';
		cm_Affichage:P:='&Visualizzazione';
			cm_F9ScalaireDejaDefini:P:='&Variabile numerico esistente';
			cm_F9CoordonneesPoint:P:='&Coordinate di un punto';
			cm_F9EquationDroite:P:='&Equazione di una retta';
			cm_F9EquationReduite:P:='Equazione &ridotta di una retta';
			cm_AffichageLongueurSegment:P:='&Lunghezza di un segmento';
			cm_AffichageAireTriangle:P:='&Area di un triangolo';
			cm_AffichageAngleGeometrique:P:='&Misura di un angolo geometrico';
			cm_affichageTexte:P:='&Testo';
		cm_Commande:P:='C&omando';
			cm_ComCreationIterative:P:='Creazione &iterativa';
			cm_ComDessin:P:='&Disegno in una volta';
			cm_ComDessinParEtapes:P:='Disegno a &tappe';
			cm_ComTrace:P:='&Traccia';
			cm_ComAffectation:P:='Assegnazioni &dirette';
  		cm_ComPosition:P:='Assegnazioni &memorizzate';
  		cm_ComAleatoire:P:='Assegnazioni &aleatorie';
			cm_ComZoomSurPoint:P:='&Zoom su un punto';
  		cm_ComTraceALaDemande:P:='Traccia su &richiesta';
  		cm_ComSelection:P:='Selezione per &guida alla tastiera';
  		cm_ComRepetition:P:='&Repetizione di comandi';
  		cm_ComNettoyageTraces:P:='&Uscita del modo Traccia';
  		cm_comTableauDeValeurs:P:='Tabella di &valori';
  cm_Piloter:P:='&Guidare';
  	cm_PiloterAuClavier:P:='&Guidare alla tastiera';
  	cm_modifierParametresPilotage:P:='&Modificare parametri di guida alla tastiera';
  	cm_boucler:P:='&Riavvolgere la guida';
  	cm_deboucler:P:='&Non riavvolgere la guida';
  	cm_AffecterVariableNumerique:P:='Assegnare una &variabile numerica libera';
  	cm_AffecterPointSurPoint:P:='Collocare un punto &libero su un punto';
  	cm_AffecterPointParCoordonnees:P:='Collocare un punto libero con le &coordinate';
  	cm_tempsActif:P:='&Tempo attivo (maj T)';
  	cm_delaiDeMiseAlheure:P:='&Rimo di lettura del Tempo';
  	cm_import:P:='&Importare';
  cm_Afficher:P:='&Visualizzare';
  	cm_SelectionTraces:P:='&Selezione traccia';
  	cm_ModeTrace:P:='Modo &traccia (si/no)';
  	cm_ModeTraceAlaDemande:P:='Modo traccia su &richiesta (si/no)';
  	cm_Rappel:P:='&Riassunti (F2)';
  	cm_Texte:P:='&Commenti (F3)';
  	cm_Lettres:P:='&Nomi dei punti visualizzati (maiusc. N)';
  	cm_SeparerLettres:P:='Separare &i nomi dei punti (maiusc. S)';
  	cm_OxyDessine:P:='Sistema di coordinate R&xyz visualizzato (maiusc. R)';
  	cm_ModeDeLoin:P:='Tra&tti spessi (si/no)';
  	cm_ZoomIn:P:='&Ingrandire(>)';
		cm_ZoomOut:P:='Rid&urre (<)';
  	cm_CadrageInitial:P:='Tornare all''inquadratura iniziale';
	cm_Divers:P:='&Varie';
  	cm_Style:P:='&Stile mattita';
  	cm_LimiteCadre:P:='&Limitare i disegni';
  	cm_Decadrer:P:='&Non Limitare i disegni';
  	cm_ModifierDupliquer:P:='&Modificare/Duplicare (Ctrl M)';
  	cm_RepeteCommandeEnCours:P:='Ripe&tere(Ctrl B)';
  	cm_RetraitObjet:P:='S&opprimere';
  	cm_Renommer:P:='&Rinomare';
  	cm_Historique:P:='&Storico';
  	cm_Filtrer:P:='&Filtrare';
  		cm_Bloquer:P:='&Proibire la guida';
  		cm_DeBloquer:P:='&Autorizzare la guida';
  		cm_InterdireAcces:P:='P&rohibire l''accesso';
  		cm_AutoriserAcces:P:='A&utorizzare accesso';
  	cm_Proteger:P:='&Proteggere';
  	cm_DeProteger:P:='Disprote&ggere';
  	cm_ModifierMenus:P:='M&odificare i menu';
  	cm_creerPrototype:P:='Creare un protot&ipo';
  cm_Editer:P:='&Edizione';
  	cm_Copier:P:='Copiare &immagine (automatica)';
  	cm_CopierAjuster:P:='Copiare i&mmagine (copia aggiustata)';
  	cm_CopierRappels:P:='Copiare &riassunti selezionati';
  	cm_EditerTexteFigure:P:='&Edizione testo figura';
  	cm_EditerCommentaire:P:='Edizione &commenti';
  	cm_Annuler:P:='&Annulare';
  	cm_AnnulerAnnuler:P:='A&nnulare annulare';
  	cm_LimiterImage:P:='Limitare l''immagine';
{-----------------------------------------------------------}
  cm_Prototype:P:='&Oggetto a secondo del prototipo';
(*************************************************************************
 ***  TABLE DE CHAINES POUR LES Menus de GoEdite ***
 ************************************************************************)
  cm_ExecuterTexte:P:='E&seguire';
  cm_AideEditeur:P:='&Aiuto';
  cm_ActualiserCommentaire:P:='A&ggiornare';
  cm_HelpTexteEditeur:P:='&?';
	cm_PrintTexteEditeur:P:='&Stampare';
	PhrOuvreListePhrasesCreationPourTreeview:P:='Frasi di creazione';
	PhrOuvreListeAutresPhrasesPourTreeview:P:='Frasi da scrivere direttamente nel testo della figura';
	PhrOuvreListePhrasesParametresPourTreeview:P:='Parametri degli oggetti o della figura';
  PhrOuvreListePhrasesEditerImprimerPourTreeview:P:='Editare - Stampare';
	PhrOuvreListeElementsDePhrasePourTreeview:P:='Elementi di frasi';
  PhrFigureGeoplanPourTreeview:P:='Figura Géoplan';
	PhrFigureGeospacePourTreeview:P:='Figura Géospace';

(************************************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''INVITE **
 ************************************************************************)
  phrInvAbscisse:P:='Ascissa:';
  phrInvOrdonnee:P:='Ordinata:';
  phrInvNomDuPoint:P:='Nome del punto:';
  phrInvNomDuSegment:P:='Nome del segmento:';
  phrInvNomDuMilieu:P:='Nome del punto mezzo:';
  phrInvNomDuTriangle:P:='Nome del triangolo:';
  phrInvNomDuCentre:P:='Nome del centro:';
  phrInvNomDuCercle:P:='Nome del cerchio:';
  phrInvPointDuCercle:P:='Punto del cerchio:';
  phrInvCercleAntecedent:P:='Cerchio (di partenza):';
  phrInvNomTransformation:P:='Nome della trasformazione:';
	phrInvCercleImage:P:='Cerchio immagine:';
  phrInvRayon:P:='Raggio:';
  phrInvNomTangente:P:='Nome della tangente:';
  phrInvNomDiametre:P:='Nome del diametro:';
  phrInvAngleAvecOx:P:='Angolo con ox:';
  phrInvPointsPonderes:P:='Lista dei punti ponderati:';
  phrInvBarycentre:P:='Baricentro:';
  phrInvOrigine:P:='Origine:';
  phrInvParametre:P:='Parametro:';
  phrInvDemiDroite:P:='Semiretta:';
  phrInvDistanceOrigine:P:='Distanza/origine:';
  phrInvExtremite:P:='Estremità:';
  phrInvNomDeLarc:P:='Nome dell''arco:';
  phrInvDiagonaleDuCadre:P:='Diagonale del quadro:';
  phrInvNomDuCadreNouveau:P:='Nome del quadro:';
  phrInvPasDeGraduation:P:='Passo di graduazione:';
  phrInvHorizontal:P:='Passo di graduazione (1mo asse):';
  phrInvVertical:P:='Passo di graduazione (2ndo asse):';
  phrInvNomDuRepere:P:='Nome del sistema di coordinate:';
  phrInvNomDesPoints:P:='Nome dei punti:';
  phrInvNomDuCadre:P:='Nome del quadro:';
  phrInvNomDeLaDroite:P:='Nome della retta:';
  phrInvNomDeLaVariable:P:='Nome della variabile:';
  phrInvVecteur:P:='Vettore:';
  phrInvNomDeLaTranslation:P:='Nome della traslazione:';
  phrInvNomDeLaSymetrie:P:='Nome della simmetria:';
  phrInvNomDeLaxe:P:='Nome dell''asse:';
  phrInvInfoAngle3pt:P:='es: BAC per l''angolo di [AB) verso [AC)';
  phrInvAngle:P:='Angolo:';
  phrInvNomDeLaRotation:P:='Nome della rotazione:';
  phrInvAngle3pt:P:='Angolo (3 punti):';
  phrInvRapport:P:='Ratio:';
  phrInvAntecedent:P:='Antecedente:';
	phrInvImage:P:='Immagine:';
  phrInvNomDeLhomothetie:P:='Nome dell''omotezia:';
  phrInvPremiereTransformation:P:='Prima trasformazione:';
  phrInvSuivieDe:P:='              seguita da:';
  phrInvNomDeLaComposee:P:='Nome della composizione';
  phrInvDiagonaleDuRectangle:P:='Diagonale del rettangolo';
  phrInvNomDuRectangle:P:='Nome del rettangolo';
  phrInvAbscisseGauche:P:='Ascissa sinistra:';
  phrInvOrdonneeBas:P:='Ordinata basso:';
  phrInvLargeur:P:='Larghezza:';
  phrInvHauteur:P:='Altezza:';
  phrInvDroitePassantPar:P:='Retta passando per:';
	phrInvEtParalleleALaDroite:P:='e parallelo alla retta:';
	phrInvEtPerpendiculaireALaDroite:P:='e perpendicolare alla retta:';
	phrInvNomDeLaBissectrice:P:='Nome della bissettrice:';
  phrInvNomDeLaMediatrice:P:='Nome della mediatrice:';
  phrInvDroiteAntecedent:P:='Retta (di partenza):';
  phrInvDroiteImage:P:='Retta immagine:';
  phrInvCoefficientDirecteur:P:='Coefficiente direttore:';
  phrInvEquation:P:='Equazione:';
  phrInfoSensArc:P:='Arco tracciato nel senso diretto';
  phrInvAntecedents:P:='Punti (di partenza):';
  phrInvImagesRespectives:P:='immagini di questi punti:';
  phrInvTranslationDeVecteur:P:='Traslazione di vettore:';
  phrInvSymetrieDaxe:P:='Simmetria di asse:';
  phrInvSymetrieDeCentre:P:='Simmetria di centro:';
  phrInvSurLaDroite:P:='  sulla retta:';
  phrInvTransformation:P:='Trasformazione:';
  phrInvPremiereDroite:P:='Prima retta:';
  phrInvDeuxiemeDroite:P:='Seconda retta:';
  phrInvPointDintersection:P:='Punto di intersezione:';
	phrInvPointsDintersection:P:='Punti di intersezione:';
  phrInvPointDintersection2:P:='2° punto di intersezione:';
  phrInvPointDejaConnu:P:='Punto esistente:';
  phrInvPremierCercle:P:='Primo cerchio:';
  phrInvDeuxiemeCercle:P:='Secondo cerchio:';
  phrInvNomDeLaLongueur:P:='Nome della lunghezza:';
  phrInvNomDuRayon:P:='Nome del raggio:';
  phrInvNomDuCoefficientDirecteur:P:='Nome del coefficiente direttore';
  phrInvNomDeLaire:P:='Nome dell''area:';
  phrInvNomDeLaDistance:P:='Nome della distanza:';
  phrInvPremierVecteur:P:='Primo vettore:';
  phrInvDeuxiemeVecteur:P:='Secondo vettore:';
  phrInvNomDuProduitScalaire:P:='Nome del prodotto scalare:';
  phrInvRepereDeLaDroite:P:='Retta con un sistema di coordinate o 2 punti:';
  phrInvNomDeLabscisse:P:='Nome del''ascissa:';
  phrInvNomDeLaMesure:P:='Nome della misura:';
  phrInvNomDeLaMesureDeLangle:P:='Nome della misura del''angolo:';
  phrInvNomDeLordonnee:P:='Nome del''ordinata:';
  phrInvListeDesSommets:P:='Lista dei vertici (max 40):';
  phrInvNomDuPolygone:P:='Nome del poligono:';
  phrInvNomDunSommet:P:='Nome di un vertice:';
  phrInvNombreDeCotes:P:='Numero di lati (3 à 40):';
  phrInvNomDeLaFonction:P:='Nome della funzione:';
  phrInvDecoupage:P:='Numero di punti (20 à 1000):';
  phrInvPilote:P:='Guida:';
  phrInvNomDuPointQuiDecritLeLieu:P:='Nome del punto che descrive il luogo:';
  phrInvNomsDesSegments:P:='Nomi dei segmenti:';
  phrInvNomsDesDemiDroites:P:='Nomi delle semirette:';
  phrInvValeur:P:='Valore:';
  phrInvNomDeLaVariableMuette:P:='Nome della variabile muta:';
  phrInvExpressionDeLaFonction:P:='Espressione della funzione:';
	phrInvNomDuCalcul:P:='Nome del calcolo:';
  phrInvExpressionDuCalcul:P:='Espressione del calcolo:';
  phrInvCentreDeGravite:P:='Centro di gravità:';
  phrInvCentreDuCercleInscrit:P:='Centro del cerchio iscritto:';
  phrInvCentreDuCercleCirconscrit:P:='Centro del cerchio circoscritto:';
  phrInvOrthoCentre:P:='Ortocentro:';
  phrInvNomDeLaDemiDroite:P:='Nome della semiretta:';
  phrInvNomDesDroites:P:='Nomi delle rette:';
  phrInvChoixDuRepere:P:='Sistema di coordinate:';
  phrInvChoixUniteAngle:P:='Unità  di angolo:';
  phrInvChoixUniteLongueur:P:='Unità  di lunghezza:';
  phrInvVecteurUnitaire:P:='Vettore:';
  phrInvNomDeLunite:P:='Nome dell''unità:';
  phrInvExpressionvectorielle:P:='Espressione vettoriale:';
  phrInvNomDuVecteur:P:='Nome del vettore:';
  phrInvNomDeLaSimilitude:P:='Nome della similitudine:';
  phrInvNomDuScalaire:P:='Nome della variabile numerica:';
  phrInvNomDeLAffichage:P:='Nome della visualizzazione:';
  phrInvNombreDeDecimales:P:='Numero di decimali (0 à 6):';
  phrInvObjetsAReproduire:P:='Oggetti da riprodurre:';
  phrInvAntecedentsARemplacer:P:='Antecedenti da rimpiazzare:';
  phrInvRespectivementPar:P:='respettivamente per:';
  phrInvParLaTouche:P:='col tasto:';
  phrInvTouchePourRestituerPosition:P:='poi restituita col tasto:';
  phrInvObjetsAChangerDEtat:P:='Oggetti da cambiare di stato:';
  phrInvObjetsAAffecterAleatoirement:P:='Oggetti da assegnare in modo aleatorio:';
  phrInvAnciensNoms:P:='Vecchi nomi:';
  phrInvNouveauxNoms:P:='Nuovi Nomi:';
  phrInvListeDesObjetsACadrer:P:='Oggetti da inquadrare:';
  phrInvListeDesObjetsAPositionner:P:='Oggetti dei quali il valore attuale sara memorizzato:';
  phrInvListeDesObjetsGarderTrace:P:='Oggetti dei quali si conservera la traccia:';
  phrInvListeDesObjetsAAffecter:P:='Oggetti liberi:';
  phrInvValeurAttribuee:P:='valore attribuito:';
	phrInvAPlacerSur:P:='da spostare sulla posizione attuale di:';
  phrInvChoixParametrePilotage:P:='Guida:';
  phrInvPasDePilotage:P:='Passo della guida:';
  phrInvNomDeLaDroiteAvecRepere:P:='retta (2 punti o con un sistema di coordinate):';
  phrInvNomDeLObjet:P:='Nome del oggetto';
  phrInvNomDeLObjetLibre:P:='Nome del oggetto libero da guidare';
  phrInvNomDeLaCommande:P:='Nome del comando:';
  phrInvValeursAPrendre:P:='posizioni o valori attribuiti:';
  phrInvPasModifiable:P:='Modificabile con i tasti + e -';
  phrInvDimensionReference:P:='unità:';
  phrInvNomDuDemiPlan:P:='Nome del semi-piano:';
  phrInvInequation:P:='Inequazione:';
  phrInvChoixOuvertFerme:P:='Semi-piano:';
  phrInvCommandesArepeter:P:='comandi da ripetere:';
  phrInvNombreDeFois:P:='Numero massimo di volte:';
  phrInvBornes:P:='Limiti (es: -5 2/3):';
  phrInvNomDuParametre:P:='Nome del parametro:';
  phrInvNomDuParametreAngulaire:P:='Nome del parametro angulare:';
  phrInvRayonVecteur:P:='Expression du "rayon-vecteur" \~r;s:~r\:';
  phrInvNomDeLaCourbe:P:='Nome della curva:';
  phrInvExpressionDeLaFonctionVariableX:P:='Espressione della funzione (variabile X):';
  phrInvExpressionDeLabscisseX:P:='Espressione dell''ascissa X:';
  phrInvExpressionDeLordonneeY:P:='Espressione dell''ordinata Y:';
  phrInvPeriodeMinimum:P:='Tempo di attesa minimo (50 à 60000 ms):';
  phrInvTouchePourEntrerSortir:P:='Tasto per entrare nel modo:';
  phrInvDelaiDeMiseAlheure:P:='In millisecondi (50 a 60000):';
  phrInvImpressionCouleur:P:='Stampa a colori';
  phrInvCopieCouleur:P:='Copia a colori';
  phrInvUniteDeReference:P:='Unità  di riferimento:';
  phrInvNombreDeMillimetresUniteDeReference:P:='Numero di millimetri de l''unità :';
  phrInvDefinieApartirDe:P:='Definita a partire di:';
  phrInvDefinitionDuTermeDindiceN:P:='Espressione del termine d''indice n:';
  phrInvValeurDuPremierTerme:P:='Valore del primo termine:';
	phrInvValeurDuDeuxiemeTerme:P:='Valore del secondo termine:';
  phrInvNomDeLaSuite:P:='Nome della successione :';
  phrInvNomDuGraphe:P:='Nome del grafico:';
  phrInvBornesGrapheSuite:P:='Limiti (es: n1 n2)';
  phrInvQuiTransformeLePoint:P:='che trasforma il punto:';
  phrInvEnLePoint:P:='            nel punto:';
  phrInvImageLimiteeAuCadre:P:='Quadro limitando l''immagine';
  phrInvObjetsAntecedents:P:='Oggetti antecedenti:';
  phrInvObjetResultant:P:='Oggetto risultante:';
  phrInvPhraseModele:P:='Frase modello:';
  phrInvTitreDuPrototype:P:='Titolo del prototipo:';
  phrInvDroiteDeuxPoints:P:='Retta (2 punti):';
  phrInvProjectionSurLaDroite:P:='Proiezione sulla retta';
  phrInvParallelementALaDroite:P:='parallelamente alla retta:';
  phrInvTexteAafficher:P:='Testo da visualizzare:';
  phrInvVariablesEtDecimales:P:='Variabili (guida per primo) e decimali (0 à 6):';
  phrInvValeurInitiale:P:='Valore iniziale della guida:';
  phrInvPasDeCalcul:P:='Passo di variazione della guida:';
  phrInvNombreDeLignes:P:='Numero di curve:';
  phrInvNomDeLindice:P:='Nome del indice:';
  phrInvDecoupageAsterisque:P:='Numero di punti**:';
  phrInvPointDeLaDemiDroite:P:='Punto della semiretta:';
  phrInvNomDesExtremites:P:='Nomi dei punti estremi:';
  phrInvVariableMuette1:P:='Variabile muta 1:';
  phrInvVariableMuette2:P:='Variabile muta 2:';
  phrInvVariableMuette3:P:='Variabile muta 3:';
  phrInvNomDuMaillage:P:='Nome della maglia:';
	phrInvTypeDeCopie:P:='Tipo di copia:';
	phrComboBitmapCouleur:P:='Punto a punto (a colore)';
	phrComboVectoriseCouleur:P:='Vettorizzata a colore';
	phrComboVectoriseNoirEtBlanc:P:='Vettorizzata in bianco e nero';
(******************************************
 ***  TABLE DE CHAINES POUR LES TITRES  ***
 ******************************************)

{PHRASES TITRES POUR LES POINTS}

	BasePhrTit+cm_PointLibre:P:='Punti liberi';
	BasePhrTit+cm_PointACoordonneesEntieres:P:='Punto libero con coordinate intere';
	BasePhrTit+cm_PointDansCadre:P:='Punti liberi in un quadro';
	BasePhrTit+cm_PointMobileSurDroite:P:='Punto libero su una retta';
	BasePhrTit+cm_PointMobileSurSegment:P:='Punto libero su un segmento';
	BasePhrTit+cm_PointMobileSurCercle:P:='Punto libero su un cerchio';
	BasePhrTit+cm_PointMobileSurdemiDroite:P:='Punto libero su una semiretta';
	BasePhrTit+cm_PointMobileSurArc:P:='Punto libero su un arco';
	BasePhrTit+cm_PointaAbscisseEntiere:P:='Punto su retta con ascissa intera';

	BasePhrTit+cm_PointReperedansPlan:P:='Punto con coordinate nel piano';
	BasePhrTit+cm_PointRepereSurDroite:P:='Punto con coordinate su una retta';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Punto con coordinate su una semiretta';
	BasePhrTit+cm_PointRepereSurCercle:P:='Punto con ascissa angolare su un cerchio';

	BasePhrTit+cm_InterDroites:P:='Intersezione di due rette';
	BasePhrTit+cm_InterDC2pts:P:='Intersezione retta-cerchio (2 punti)';
	BasePhrTit+cm_InterDC1pt:P:='Intersezione retta-cerchio (2° punto)';
	BasePhrTit+cm_InterCC2pts:P:='Intersezione 2 cerchi (2 punti)';
	BasePhrTit+cm_InterCC1pt:P:='Intersezione 2 cerchi (2° punto)';

	BasePhrTit+cm_Milieu:P:='Punto medio';
	BasePhrTit+cm_CentreDeGravite:P:='Centro di gravità';
	BasePhrTit+cm_CentreCercleInscrit:P:='Centro del cerchio iscritto';
	BasePhrTit+cm_CentreCercleCirconscrit:P:='Centro del cerchio circoscritto';
	BasePhrTit+cm_Orthocentre:P:='Ortocentro';
	BasePhrTit+cm_CentreCerclePredefini:P:='Centro di un cerchio';
	BasePhrTit+cm_Barycentre:P:='Baricentro di punti ponderati';

	BasePhrTit+cm_ParPredefinie:P:='Immagini per trasformazione già definita';
	BasePhrTit+cm_ParSymetrieAxiale:P:='Immagini per simmetria assiale';
	BasePhrTit+cm_ParSymetrieCentrale:P:='Immagini per simmetria centrale';
	BasePhrTit+cm_ParTranslation:P:='Immagini per traslazione vettoriale';
	BasePhrTit+cm_ParTranslationPointImage:P:='Immagini per traslazione punto-immagine';
	BasePhrTit+cm_ParRotAngleNum:P:='Immagini per rotazione angolo misurato';
	BasePhrTit+cm_ParRotAngle3pt:P:='Immagini per rotazione angolo 3 punti';
	BasePhrTit+cm_ParHomRapport:P:='Immagini per omotezia centro-rapporto';
	BasePhrTit+cm_ParHomImage:P:='Immagini per omotezia centro-punto-immagine';
	BasePhrTit+cm_ParSimilitudeCentreAngleRapport:P:='Immagini per similitudine centro-angolo-rapporto';
	BasePhrTit+cm_ParSimilitudeCentrePointImage:P:='Immagini per similitudine centro-punto-immagine';
	BasePhrTit+cm_ParProjection:P:='Immagini per proiezione ortogonale';
	BasePhrTit+cm_ParProjectionSurDroiteParallelementADroite:P:='Immagini per proiezione su una retta parallelamente ad una retta';

	{PHRASES TITRES POUR LES LIGNES}

	BasePhrTit+cm_Segments:P:='Segmenti';
	BasePhrTit+cm_DemiDroites:P:='Semirette';

	BasePhrTit+cm_Droites2pts:P:='Rette definite da 2 punti';
	BasePhrTit+cm_Parallele:P:='Retta parallela ad una retta';
	BasePhrTit+cm_Perpendiculaire:P:='Perpendicolare';
	BasePhrTit+cm_Mediatrice:P:='Mediatrice';
	BasePhrTit+cm_Bissectrice:P:='Bissettrice';
	BasePhrTit+cm_DroitePtCoef:P:='Retta defina';
	BasePhrTit+cm_DroiteEquation:P:='Retta definita da un equazione';
	BasePhrTit+cm_DroiteNommeeDeuxPoints:P:='Retta con nome definita da 2 punti';
	BasePhrTit+cm_DroiteAvecRepere:P:='Retta con un sistema di coordinate';
	BasePhrTit+cm_DroiteImage:P:='Retta immagine di una retta';
	BasePhrTit+cm_DemiDroiteNommee:P:='Semiretta con nome definita da 2 punti';
  BasePhrTit+cm_segmentNomme:P:='Segmento con nome definito da 2 punti';

	BasePhrTit+cm_CerCentreRayon:P:='Cerchio definito da centro e raggio';
	BasePhrTit+cm_CerCentrePoint:P:='Cerchio definito da centro e punto';
	BasePhrTit+cm_CerCirconscrit:P:='Cerchio circoscritto';
	BasePhrTit+cm_CerInscrit:P:='Cerchio iscritto';
	BasePhrTit+cm_CerCentreTangente:P:='Cerchio definito da centro e tangente';
	BasePhrTit+cm_CerDiametre:P:='Cerchio definito da un diametro';
	BasePhrTit+cm_CerImage:P:='Cerchio immagine di un cerchio';

	BasePhrTit+cm_DemiCercle:P:='Semi-cerchio';
	BasePhrTit+cm_ArcDefiniParCercle:P:='Arco (2 punti su un cerchio)';
	BasePhrTit+cm_ArcDefiniParCentre:P:='Arco (centro e 2 punti)';
	BasePhrTit+cm_RectDiagonale:P:='Rettangolo (diagonale)';
	BasePhrTit+cm_RectNumerique:P:='Rettangolo (coordinate)';
	BasePhrTit+cm_PolygoneParSommets:P:='Poligono';
	BasePhrTit+cm_PolygoneRegulier:P:='Poligono regolare';

	BasePhrTit+cm_CourbeGraphe:P:='Grafico di una funzione già creata';
	BasePhrTit+cm_grapheFonction:P:='Grafico di una funzione di una variabile';
	BasePhrTit+cm_CourbeLieu:P:='Luogo di un punto';
	BasePhrTit+cm_CourbeParametree:P:='Curva parametrizzata';
	BasePhrTit+cm_Polaire:P:='Curva in coordinate polare';
	BasePhrTit+cm_GrapheSuite:P:='Grafico di una successione';

{PHRASES TITRES DU MENU TRANSFORMATIONS}

	BasePhrTit+cm_Translation:P:='Traslazione (vettore)';
	BasePhrTit+cm_TranslationPointImage:P:='Traslazione (punto-immagine)';
	BasePhrTit+cm_SymetrieAxiale:P:='Simmetria assiale';
	BasePhrTit+cm_SymetrieCentrale:P:='Simmetria centrale';
	BasePhrTit+cm_RotAngleNum:P:='Rotazione (angolo numerico)';
	BasePhrTit+cm_RotAngle3pt:P:='Rotazione (angolo 3 punti)';
	BasePhrTit+cm_HomothetieDefinieParRapport:P:='Omotezia (centro-rapporto)';
	BasePhrTit+cm_HomothetieDefinieParImage:P:='Omotezia (centro, punto-immagine)';
	BasePhrTit+cm_SimilitudeCentreAngleRapport:P:='Similitudine (centro, angolo, rapporto)';
	BasePhrTit+cm_SimilitudeCentrePointImage:P:='Similitudine (centro, punto-immagine)';
	BasePhrTit+cm_Composee:P:='Trasformazione composta';

{PHRASES TITRES DU MENU NUMERIQUE}

	BasePhrTit+cm_VariableEntiere:P:='Variabile intera libera in un intervallo';
	BasePhrTit+cm_VariableReelle:P:='Variabile reale libero in un intervallo';
	BasePhrTit+cm_VariableEntiereLibre:P:='Variabile intera libera';
	BasePhrTit+cm_VariableReelleLibre:P:='Variabile reale libera';
	BasePhrTit+cm_CalculAlgebrique:P:='Calcolo algebrico';
	BasePhrTit+cm_FonctionNumerique:P:='Funzione (espressione con 1 variabile)';
	BasePhrTit+cm_FonctionExpression2var:P:='Funzione (espressione con 2 variabili)';
  BasePhrTit+cm_FonctionExpression3var:P:='Funzione (espressione con 3 variabili)';
	BasePhrTit+cm_SuiteNonRecurrente:P:='Successione definita senza ricorrenza';
	BasePhrTit+cm_SuiteRecurrenteDordre1:P:='Successione ricorrente di ordine 1';
	BasePhrTit+cm_SuiteRecurrenteDordre2:P:='Successione ricorrente di ordine 2';
	BasePhrTit+cm_FonctionDefinieParValeurs:P:='Funzione definita per valori';
	BasePhrTit+cm_IndicePremierNul:P:='Indice del primo termine nullo di una successione';

	BasePhrTit+cm_CalLongueurSegment:P:='Lunghezza di un segmento';
	BasePhrTit+cm_CalRayonCercle:P:='Raggio di un cerchio';
	BasePhrTit+cm_CalCoefficientDirecteur:P:='Coefficiente direttore';
	BasePhrTit+cm_CalAireTriangle:P:='Area di un triangolo';
	BasePhrTit+cm_CalDistancePointDroite:P:='Distanza di un punto ad una retta';
	BasePhrTit+cm_CalAbscissePointSurDroite:P:='Ascissa di un punto su una retta';
	BasePhrTit+cm_CalAngleGeometrique:P:='Angolo geometrico';
	BasePhrTit+cm_CalAngleVecteurs:P:='Angolo di vettori';
	BasePhrTit+cm_CalProduitScalaire:P:='Prodotto scalare';
	BasePhrTit+cm_CalAbscissePointDansPlan:P:='Ascissa di un punto';
	BasePhrTit+cm_CalOrdonneePointDansPlan:P:='Ordinata di un punto';
	BasePhrTit+cm_CalAbscisseVecteur:P:='Ascissa di un vettore';
	BasePhrTit+cm_CalOrdonneeVecteur:P:='Ordinata di un vettore';

{PHRASES TITRES DIVERS CREATIONS}

	BasePhrTit+cm_Cadre:P:='Quadro';
	BasePhrTit+cm_Repere:P:='Sistema di coordinate';
	BasePhrTit+cm_UniteDeLongueur:P:='Unità  di lunghezza';
	BasePhrTit+cm_Calculvectoriel:P:='Vettore dato da una espressione';
	BasePhrTit+cm_VecteurRepere:P:='Vettore dato da le sue coordinate';
	BasePhrTit+cm_DemiPlanDroitePoint:P:='Semi-piano definito da retta e punto';
	BasePhrTit+cm_DemiPlanInequation:P:='Semi-piano definito da un inequazione';

{PHRASES TITRES DU MENU AFFICHAGES}

	BasePhrTit+cm_F9ScalaireDejaDefini:P:='Visualizzazione della valore di una variabile numerica';
	BasePhrTit+cm_F9CoordonneesPoint:P:='Visualizzazione delle coordinate di un punto';
	BasePhrTit+cm_F9EquationDroite:P:='Visualizzazione di un equazione di retta (tipo AX + BY = C)';
	BasePhrTit+cm_F9EquationReduite:P:='Visualizzazione di un equazione di retta (tipo Y = AX + B o X = A)';
	BasePhrTit+cm_AffichageLongueurSegment:P:='Visualizzazione della lunghezza di un segmento';
	BasePhrTit+cm_AffichageAireTriangle:P:='Visualizzazione del''area di un triangolo';
	BasePhrTit+cm_AffichageAngleGeometrique:P:='Visualizzazione della misura di un angolo geometrico';
	BasePhrTit+cm_AffichageTexte:P:='Visualizzazione di un testo';

{PHRASES TITRES DU MENU COMMANDES}

	BasePhrTit+cm_ComCreationIterative:P:='Comando di creazione iterativa';
	BasePhrTit+cm_ComDessin:P:='Comando di disegno intero';
	BasePhrTit+cm_ComDessinParEtapes:P:='Comando di disegno a tappe';
	BasePhrTit+cm_ComAleatoire:P:='Comando di assegnazioni aleatorie';
	BasePhrTit+cm_ComPosition:P:='Comando di assegnazioni memorizzate';
	BasePhrTit+cm_ComTrace:P:='Comando di entrata in modo traccia';
	BasePhrTit+cm_ComAffectation:P:='Comando di assegnazioni dirette';
	BasePhrTit+cm_ComZoomSurPoint:P:='Comando di zoom su un punto';
	BasePhrTit+cm_ComTraceALaDemande:P:='Comando di entrata in modo traccia su richiesta';
	BasePhrTit+cm_ComSelection:P:='Comando di selezione per guida alla tastiera';
	BasePhrTit+cm_ComRepetition:P:='Comando di ripetizione di comandi';
	BasePhrTit+cm_ComNettoyageTraces:P:='Comando di uscita di un modo Traccia';
	BasePhrTit+cm_ComTableauDeValeurs:P:='Comando di tabella dei valori';

{PHRASES TITRES HORS MENU CRÉER}

	BasePhrTit+cm_Renommer:P:='Rinominare';
	BasePhrTit+cm_limiteCadre:P:='Inquadrare';
	BasePhrTit+cm_AffecterVariableNumerique:P:='Assegnare una variabile numerica libera';
	BasePhrTit+cm_AffecterPointSurPoint:P:='Collocare un punto libero su un punto';
	BasePhrTit+cm_AffecterPointParCoordonnees:P:='Collocare un punto libero per coordinate';
	BasePhrTit+cm_modifierParametresPilotage:P:='Modificare i parametri di guida';
	BasePhrTit+cm_ModifierDupliquer:P:='Modificare/Duplicare un oggetto';
	BasePhrTit+cm_DelaiDeMiseAlheure:P:='Ritmo di lettura del Tempo';
	BasePhrTit+cm_Imprimer:P:='Stampare';
	BasePhrTit+cm_CopierAjuster:P:='Copia aggiustata dell''immagine';
	BasePhrTit+cm_CreerPrototype:P:='Creare un prototipo';

{ PHRASES DE COMMENTAIRES}
  phrComVariableConcernee:P:='Variabile interessata : #1';
  phrComDroiteEquation:P:='Usare X e Y. Esempio: 2X-3Y+5=0';
  phrComSeparateurs:P:='Separare i nomi con uno spazio';
  phrComDroiteAvecRepere:P:='Per definire il sistema di coordinate precisare:';
  phrComInequation:P:='Usare X e Y. Esempio: 2X-3Y+5<0';
  phrComBarycentre:P:='Esempio: (A,-2) (B,3)';
  phrComComTracesAlaDemande:P:='Si utilizzera INVIO per lasciare ciascuna traccia';
  phrComPolaire:P:='Le paramètre sera écrit \~q;s:~q\ dans les rappels';
  phrComImageLimitee:P:=' Immagine limitata al doppio quadro';
  phrComComTableauDeValeurs:P:=' Esempio: (n,0) (x,6)';
  phrComDecoupageAsterisque:P:='Il numero di punti (20 a 1000) non sara utilizzato'
  	+chr(13)+'per una funzione definita per valori.';
	phrComComVueMemorisee:P:='La vista attuale sara memorizzata';
	phrComPlanEquation:P:='Utilizzare X,Y e Z. Esempio: 2X-3Y+Z+5=0';
	phrComRotationPointImage:P:='L''angolo è definito da un diedro';
	phrComComRotationAbsolue:P:='Coordinate del vettore assiale:';
	phrComParametresProjection:P:='Per un vettore unitario normale a lo schermo:';
  phrComPointsMaillage:P:='Massimo 10000 punti (esempio: 100x100)';

  MotBoutonOk:P:='Ok';
  MotBoutonAide:P:='Aiuto';
  MotBoutonAnnuler:P:='Annulare';
  MotBoutonCopier:P:='Copiare';
  MessGoFenetrNomFigure:P:='Figura #1';
  MessGoFenetrFigureChangee:P:='La figura #1 ha cambiato.';
  MessGoFenetrSauvegarde:P:='Volete salvare la figura ?';
  MessGoFenetrFermerEditeurTexte:P:='Dovete chiudere la finestra '+chr(13)+'del editore di testo.';
  MessGoFenetrAvantdeFermer:P:='Prima di chiudere una figura, chiudere ogni finestra'+chr(13)+' di dialogo che la riguardano, per favore.';
  MessGoFenetrChoisirSelectionTrace:P:='Nessuno oggetto selezionato'+chr(13)+'(Utilizzare il Menu Selezione traccia.)';
  MessGoFenetrTrace:P:='Modo TRACCIA impossibile !';
  MessGoFenetrTraceALaDemande:P:='Modo TRACCIA SU RICHIESTA impossibile !';
	MessGoFenetrPasDeLibreActif:P:='Dovete prima scegliere l''oggetto'+chr(13)+'guidabile alla tastiera.'+chr(13)+'(Utilizzare il menu Guida alla tastiera.)';
  MessGoFenetrModifParamPilotage:P:='Modificazione impossibile !';
  MessGoFenetrImpressionInutile:P:='Stampa interrota';
  MessGoFenetrFenetreAImprimerVide:P:='Nessun oggetto della figura'+chr(13)+'#1 disegnati.';
  MessGoFenetrImpression:P:='Stampa di #1';
  MessGoFenetrAffichagesTropSerres:P:='  Le visualizzazioni sono troppo vicine.'+chr(13)+'Volete stamparle lo stesso?';
  MessGOFenetrZoneAffichagesTropPetite:P:='La zona di visualizzazione non è abbastanza alta'+chr(13)+'   Volete stampare lo stesso?';
  MessGOFenetrObjetsHorsZone:P:='Alcuni oggetti oltrepassono.'+chr(13)+'Volete stampare lo stesso?';
  MessGOFenetrNomFichierIncorrect:P:='Il nome  #1  è scorretto.';
  MessGOFenetrNomDunFichierDejaOuvert:P:=' Una figura chiamata #1'+chr(13)+'è già aperta.';
  MessGOFenetrFichierExisteDeja:P:='Il file #1'+chr(13)+'esiste già, sostituirlo?';
  MessGOFenetrFichierExisteEtProtege:P:='Il file #1'+chr(13)+'esiste già e è protetto.';
  MessGOFenetrVerifiezLeLecteur:P:='Verificare il lettore.';
  MessGOFenetrLecteurNonPret:P:='Il lettore non è pronto.';
  MessGOFenetrPasAssezDePlace:P:='Non c''è abbastanza posto sul disco.';
  MessGOFenetrEditionImpossible:P:='Edizione impossibile';
  MotGoFenetrOptionsMenu:P:='Opzioni del menu di #1';
  MotGOFenetrErreurEnregistrement:P:='Errore di scrittura';
  MotGOFenetrEnregistrement:P:='Salvataggio';
  MotGOFenetrEnregistrementDe:P:='Salvataggio di #1';
  MotGoDlgsLecteurNonPret:P:='Attenzione ! Lettore non pronto.';
  MotGoDlgsErreur:P:='Errore!';
  MotGoDlgsAucunLecteurPret:P:='Attenzione! Nessun lettore pronto.';
    {A reprendre en 2002}
  MotGoStyleTitre:P:='Stile';
  MotGoStyleFermer:P:='Chiudere';
  MotGoStylePoint:P:='Punto';    {longueur maxi: 15}
  MotGoStyleLigne:P:='Curva';    {longueur maxi: 15}
  MotGoStyleRepere:P:='Sistema di coordinate';    {longueur maxi: 15}
  MotGoStyleMotif:P:='Pennello';       {longueur maxi: 15}
  MotGoStyleMaillage:P:='Maglia';       {longueur maxi: 15}
  MotGoStyleSelection:P:='Selezione';   {longueur maxi: 15}
	MotGoStyleNon:P:=' no';      {longueur exacte: 7}
	MotGoStyleDessine:P:='disegnato';    {longueur exacte: 7}
	MotGoStyleCouleurCourante:P:='colore corrente';  {longueur exacte: 16}
	MessGoSaisieSaisieIncomplete:P:='Immisione dati incompleta';
	MessGoSaisieAttention:P:='Attenzione !';
	MotGoSaisieExpression:P:='Espressione';
	MotGoInfObjHistorique:P:='Storico';
	MotGoInfobjHistoInterdit:P:='proibito';
	MotGoInfobjAccesInterdit:P:='Oggetto di accesso proibito.';
	MotGoInfobjBloque:P:='Oggetto con guida proibita.';
	MotGoInfobjProtege:P:='Oggetto protetto';
	MotGoInfobjBloqueEtProtege:P:='Oggetto con guida proibita e protetto.';
	MotGoInfobjProtegeRappelLimite:P:='Oggetto protetto con riassunto limitato';
	MotGoInfobjProtegeSaufRedefinition:P:='Oggetto protetto eccetto se ridefinito';
	MotGoInfobjTitreFenInfo:P:='Informazioni su un oggetto';
	MotGoRappelPasDObjetConcerne:P:='----- Nessun oggetto interessato -----';
	MotGoRappelObjetsPredefinis:P:='----- OGGETTI PREDEFINITI -----';
	MotGoRappelObjetsConstruits:P:='----- OGGETTI CREATI -----';
	MotGoRappelAffichages:P:='----- VISUALIZZAZIONI -----';
	MotGoRappelCommandes:P:='----- COMANDI -----';
	MotGoRappelRappelsUtiles:P:='Riassunti utili';
	MotEditWndsPasTrouve:P:='Non trovato.';{inutilisé?}
	MotEditWndsChercherRemplacer:P:='Cercare/Sostituire';   {inutilisé?}
	MotEditWndsRemplacerCetteOccurrence:P:='Sostituire questa occorenza ?';   {inutilisé?}
	MotEditWndsSansNom:P:='(senza nome)'; {inutilisé?}
	MotEditWndsEnregistrer:P:='Salvare ?';  {inutilisé?}
	MotEditWndsAChangeEnregistrer:P:='ha cambiato.'+chr(13)+'   Per non perdere le modificazioni,'+chr(13)+'eseguire il testo (tasto Annulare)'+chr(13)+'o salvarelo (Tasto Si).'+chr(13)+'       Salvare?';  {inutilisé?}
  MotEditWndsTexteModifie:P:='Testo modificato'; {inutilisé?}
  MotEditWndsRemplacerSelection:P:='Sostituire il testo selezionato?';  {inutilisé?}
  MotEditWndsInsertion:P:='Inserzione'; {inutilisé?}
  MotEditWndsTexteAInsererTropLong:P:='Testo da inserire troppo lungo.';  {inutilisé?}
  MotEditWndsErreurdInsertion:P:='Errore di inserzione';  {inutilisé?}
  MotEditWndsFichierTropLong:P:='File troppo lungo.';  {inutilisé?}
  MotEditWndsChargementImpossible:P:='Caricamento impossibile'; {inutilisé?}
  MotEditWndsFaireSelection:P:='Bisogna selezionare una parte del testo.'; {inutilisé?}
  MotEditWndsErreur:P:='Errore';  {inutilisé?}
  MotEditWndsProblemeMemoire:P:='Memoria insufficiente.'; {inutilisé? PS oui}
  MotEditWndsFermerCommentaire:P:='Chiudere l''editore dei commenti'; {inutilisé?}
  MotEditWndsCommentaireModifie:P:='Se chiudete senza ''Aggiornare'','+chr(13)+'le modificazioni verrano perse.'+chr(13)+'     Chiudere lo stesso ?';  {inutilisé?}

(************************************************************
***  POUR LES BOUTONS OU COMBO-BOX  (utiles dans GPinterf)***
************************************************************)
  phrQuestionAcreerQuandMeme:P:='Confermate la creazione? (S/N):';
  phrVoulezVousRedefinir:P:='Voulez-vous redéfinir #1? (S/N):';
  phrOUI:P:='Si';
  phrNON:P:='No';
  phrLargeurFenetre:P:='larghezza dell''immagine';
  phrLongueurCercle:P:='lunghezza del cerchio #1';
  phrLongueurArc:P:='lunghezza del arco #1';
  phrLongueurSegment:P:='lunghezza del segmento #1';
  phrUniteUoxy:P:='unità di lunghezza Uoxy';
  phrUniteRepereDroite:P:='unità di lunghezza di #1';
  phrPilotageBoucle:P:='con riavvolgimentò';
  phrPilotageNonBoucle:P:='senza riavvolgimentò';
  phrToucheCommandeDejaUtilisee:P:='Il tasto scelto è'+chr(13)+'già utilizzato per un altro comando.'+chr(13)+'Volete  raggruppare dei comandi?';
  phrAucunSousEntenduObjetApiloter,phrAucun:P:='nessuno';

(***************************************************
 ***  TABLE DE CHAINES POUR LES PHRASES D''ERREUR  **
****************************************************)
{phrases pour objets invalides mais pouvant être créés quand même}
  er_demiDroiteInvalide:P:='Semi-retta non valida: punti  non distinti.';
  er_MotifNonPrecise:P:='Motivo di invalidità non precisato.';
  er_PointsConfondus:P:='I punti non sono distinti.';
  er_PointsAlignes:P:='I punti sono alineati.';
  er_PointsNonAlignes:P:='I punti non sono alineati.';
  er_AntecedentInvalide:P:='Almeno uno degli antecedenti'+chr(13)+'non è valido.';
  er_ActCalculImpossible:P:='Un calcolo è impossibile.';
  er_AucunPointSurCourbe:P:='La curva non ha nessun punto.';
  er_BarycentreInexistant:P:='La somma dei coefficienti è nulla.';
  er_RapportHomothetieNonNul:P:='Il rapporto di omotezia non può essere nullo.';
  er_ActDistanceNegative:P:='Una distanza non può essere negativa.';
  er_ActAngleNonDefini:P:='L''angolo non è definito'+chr(13)+'(i punti non sono distinti).';
  er_ActAetBtousDeuxNuls:P:='I coefficienti di X e Y non devono'+chr(13)+'essere ambedue nulli';
  er_ActDroitesNonSecantes:P:='Le due rette non sono secante.';
  er_ActDroiteCercleNonSecants:P:='La retta e il cerchio'+chr(13)+'non sono secanti.';
  er_ActCerclesNonSecants:P:='I due cerchi non sono secanti.';
  er_PointNonSurDroite:P:='Il punto non è sulla retta.';
  er_PointNonSurCercle:P:='Il punto non è sul cerchio.';
  er_ActNombreDeSommetsIncorrect:P:='Il numero di vertici è scorretto.';
  er_ActDecoupageIncorrect:P:='Il numero dei punti'+chr(13)+'richiesto è scorretto.';
  er_PointActuellementSurDroite:P:='Il punto è sulla retta.';
  er_CentresConfondus:P:='I cerchi sono concentrici.';
  er_droiteInvalide:P:='Retta non valida: punti  non distinti.';
  er_vecteurNul:P:='Il vettore direttore è nullo.';
  er_cercleDeRayonNul:P:='Un arco di cerchio non può avere un raggio nullo.';
  er_droiteVerticale:P:='La retta è parallela a l''asse delle ordinate.';
  er_premierPoint:P:='Il primo punto non fa'+chr(13)+'parte dell''intersezione.';
  er_RapportSimilitudeNonNul:P:='Il rapporto di similitudine non può essere nullo.';
  er_AngleSimilitudeNonDefini:P:='Impossibile definire l''angolo'+chr(13)+'della similitudine..';
	er_VecteurDuRepereNul:P:='Uno dei vettori di base è nullo.';
  er_AxesRepereNonConforme:P:='Gli assi del sistema di coordinate devono essere'+chr(13)+'paralleli a quelli di Roxy.';
  er_HauteurLargeurPositives:P:='Altezza e larghezza devono essere'+chr(13)+'dei numeri positivi.';
  er_VecteursColineaires:P:='I due vettori del sistema di coordinate sono'+chr(13)+'colineari o troppo piccoli.';
  er_BornesIncorrectes:P:='I limiti non sono corretti.';
  er_RayonPositif:P:='Il raggio deve essere un numero positivo.';
  er_UniteDeLongueurNonNul:P:='Il vettore dato è nullo.';
  er_ValeurHorsLimites:P:='Une valore data supera i limiti.';
  er_IndicePremierTermeIncorrect:P:='L''indice del primo termine è scorretto.';
  er_AngleRotationNonDefini:P:='L''angolo della rotazione'+chr(13)+'non è definito.';
  er_piloteInvalide:P:='La guida non è valida.';
  er_piloteIndependant:P:='L''oggetto che descrive il luogo'+chr(13)+'è independante della guida.';
  er_RapportHomothetieNonDefini:P:='Non è possibile calcolare il rapporto'+chr(13)+'dell''omotezia (punti non distinti).';
  er_RapportHomothetieHorsLimites:P:='Il valore del rapporto d''omotezia'+chr(13)+'supera i limiti.';
  er_BornesHorsFenetre:P:='I valori dei limiti collocano il grafico'+chr(13)+'al di fuori della finestra della figura..';
  er_indicePremierNulInvalide:P:='Primo termine nullo non trovato';
  er_ActABCtousTroisNuls:P:='I coefficienti di X, Y e Z non devono '+chr(13)+'essere tutti tre nulli.';
  er_pourPolygoneEnveloppe:P:='#1 non è ne un punto, ne un poligono.';
  er_pourPolyedreEnveloppe:P:='#1 non è ne un punto, ne un poligono,'+chr(13)+'ne un poliedro.';
  er_cerclesSecantsEnUnSeulPoint:P:='I cerchi sono secanti'+chr(13)+'in un solo punto.';
  er_droiteCercleSecantsEnUnSeulPoint:P:='La retta e il cerchio sono'+chr(13)+'secanti in un solo punto.';
  er_tropDaretes:P:='Il numero dei vertici di un poliedro'+chr(13)+'ou di un sagoma è limitato a 160.';
  er_tropDeCotes:P:='Il numero dei lati di una faccia o di un'+chr(13)+'poligono è limitato a 40.';
  er_sommetsCoplanaires:P:='I vertici sono coplanari.';
  er_tropDeFaces:P:='Il numero di faccie di un poliedro'+chr(13)+'è limitato a  50.';
  er_VecteursCoplanaires:P:='I tre vettori del sistema di coordinate'+chr(13)+'sono coplanari o troppo piccoli.';
  er_ActDroiteSphereNonSecantes:P:='La retta e la sfera'+chr(13)+'non sono secante.';
  er_tropDeSommets:P:='Il numero di vertici di un poliedro'+chr(13)+'ou di un poligono è limitato a 80.';
  er_RayonPositifouNul:P:='Il raggio deve essere strettamento positivo.';
  er_PlanInvalide:P:='Il piano non è valido (punti alineati).';
  er_DroitesParalleles:P:='Le due rette sono parallele.';
  er_VecteurAxial:P:='Il vettore assiale non deve essere nullo.';
  er_DroitesNonCoplanaires:P:='Le rette non sono coplanare.';
  er_PlanDroiteNonSecants:P:='Il piano e la retta non sono secanti.';
  er_DroiteParalleleAuPlan:P:='La retta è parallela al piano.';
  er_PlanNonSecants:P:='I piani non sono secanti.';
  er_BissectriceNonDefinie:P:='La bissettrice non è definita'+chr(13)+'(punti alineati).';
  er_CentreNonDansPlan:P:='Il centro non appartiene al piano.';
  er_PointNonDansPlan:P:='Il punto non appartiene al piano.';
  er_PointCentreConfondus:P:='Il centro e il punto non sono distinti.';
  er_PointSurAxe:P:='Il punto appartiene a l''asse.';
  er_PlanSphereNonSecants:P:='Il piano e la sfera non sono secanti.';
  er_PointsNonEquidistantsAxe:P:='L''origine e l''estremità devono'+chr(13)+'essere equidistanti del asse.';
  er_PointNonDansPlanPerpendiculaireAxe:P:='L''origine e l''estremità devono essere nello'+chr(13)+'stesso piano perpendicolare a l''asse.';
  er_planPolyedreNonSecants:P:='Il poliedro e il piano'+chr(13)+'non sono secanti.';
  er_polyedreDemiEspaceNonSecants:P:='Il poliedro e lo semispazio'+chr(13)+'non sono secanti.';
  er_polyedresNonSecants:P:='I poliedri non sono secanti.';
  er_hauteurPositive:P:='L''altezza deve essere positiva.';
  er_patronTropDeSommets:P:='Il numero di vertici di un sagoma'+chr(13)+'è limitato a 160.';
  er_droitesConfondues:P:='Le rette non sono  distinte.';
  er_demiEspaceNonDefini:P:='Il semispazio non è definito.';
  er_intersectionVide:P:='L''intersezione è vuota.';
  er_intersectionReduiteAunPoint:P:='L''intersezione è ridotta ad un punto.';
  er_spheresNonSecantes:P:='Le sfere non sono secante.';
  er_sommetSurArete:P:='#1 sarebbe sul vertice [#2].';
  er_sommetsConfondus:P:='I vertici #1 e #2 sarebbero identici.';
  er_sommetInterieurPolyedre:P:='#1 sarebbe all''interno del poliedro'+chr(13)+'#2.';
  er_sommetInterieurPolygone:P:='#1 sarebbe all''interno del poligono'+chr(13)+'#2.';
  er_sommetInterieurFace:P:='#1 sarebbe all''interno della faccia'+chr(13)+'#2.';
  er_OptionImpossibleDeCreer:P:='Creazione di oggetti non validi proibita in questa figura.';

{phrases pour objets ne pouvant pas être créés}
  er_NomIncorrect:P:='Oggetto scorretto: #1';
  er_StructureSaturee:P:='Memoria esaurita';
  er_objetDefiniApartirDeLuiMeme:P:='L''oggetto #1 non può essere'+chr(13)+'definito a partire di se stesso.';
  er_DefinitionCirculaire:P:='Gli oggetti #1 e #2 non possono ambedue'+chr(13)+'essere definiti a partire del''altro';
  er_NomInconnu:P:='Il nome #1 è sconosciuto';
  er_NomDejaUtilise:P:='Esiste già un oggetto #1.';
  er_DonneeManquante:P:='Manca un dato.';
  er_RedefinitionImpossible:P:='La ri-definizione di #1 è proibita';
  er_PointsDifferentsExiges:P:='Dei punti diversi sono richiesti.';
  er_SommeCoefNulle:P:='La somma dei coefficienti dei punti'+chr(13)+'ponderati non deve essere nulla.';
  er_RapportHomothetieNonValable:P:='Il rapporto del''omotezia'+chr(13)+'non deve essere nullo.';
  er_RapportSimilitudeNonValable:P:='Il rapporto della similitudine'+chr(13)+'non deve essere nullo.';
  er_doitResterLibrePourCommande:P:='#1 deve rimanere libero, perche è'+chr(13)+'utilizzato cosi in un comando.';
	er_NombreIncorrect:P:='Numero scorretto';
  er_DistanceNegative:P:='Una distanza non deve essere negativa.';
  er_EchelleNonPositive:P:='Scala non positiva';  {inutilisé?}
  er_AngleNonDefini:P:='Angolo non definito';
  er_RepereNonOrthonorme:P:='Sistema di coordinate non ortonormale';
  er_IncompatibleAvecUnLieu:P:='#1 è utilizzato comme guida e deve'+chr(13)+'dunque rimanere variabile su un intervallo.';
  er_NombreDeSommetsIncorrect:P:='Numero di vertici scorretto';
  er_SommetsConsecutifsIdentiques:P:='Vertici successivi identici';
  er_DecoupageIncorrect:P:='Numero di punti scorretto';
  er_NombreImpairDePoints:P:='La lista comporta un numero dispari di punti.';
  er_LigneDejaCreee:P:='#1 non può essere creata 2 volte.';
  er_ExtremitesDistinctesExigees:P:='Delle estremità distinte sono richieste.';
  er_TropDeVariables:P:='Un espressione contiene troppe variabili.';
  er_SyntaxeIncorrecte:P:='La sintassi di un espressione'+chr(13)+'è scorretta.';
  er_TropDeConstantes:P:='un espressione contiene'+chr(13)+'più di 28 costante.';
  er_CalculImpossible:P:='Un calcolo risulta impossibile.';
  er_AucuneVariableAutorisee:P:='Nessuna variabile autorizzata.';
  er_TropDeCreations:P:='Ci sono troppe creazioni.';
  er_BorneManquante:P:='Manca un limite.';
  er_MaxObjets:P:='Il numero degli oggetti è limitato a 250.';
  er_UtiliserVecPourUnVecteur:P:='Scrivere vec(#1) per il vettore #1.';
  er_operationNonDefinieSurPoints:P:='Un operazione non è definita.'; {inutilisé?}
  er_typesIncompatiblesDansUneOperation:P:='Tipi incompatibili in un operazione.';
  er_AmbiguAsurBfoisC:P:='un espressione ambigua del tipo A/B*C'+chr(13)+'deve essere precisata con delle parentesi.';
  er_AmbiguAsurBsurC:P:='un espressione ambigua del tipo A/B/C'+chr(13)+'deve essere precisata con delle parentesi.';
  er_AmbiguApuissanceBpuissanceC:P:='Une expression ambiguë du type A^B^C'+chr(13)+'doit être précisée avec des parenthèses.';
  er_UtiliserMuPourUneRelation:P:='Soltanto la funzione µ può'+chr(13)+'avere una relazione come argomento.';
  er_ArgumentDeMuDoitEtreRelation:P:='L''argomento della funzione µ'+chr(13)+'deve essere una relazione.';
  er_ArgumentDeVecNonValable:P:='Un vettore è scritto male.';
  er_virguleManquanteDansFonctionAdeuxVariables:P:='Sembra che manca una virgola'+chr(13)+'(funzione di 2 variabili?).';
  er_virguleManquanteDansFonctionAtroisVariables:P:='Sembra che manca una virgola'+chr(13)+'(funzione di 3 variabili?)';
  er_virguleHorsFonctionAdeuxVariables:P:='Una virgola è scoretta.';
  er_nomDunObjetExistantNeConvenantPas:P:='L''oggetto #1 non conviene qui.';
	er_ToucheNonValable:P:='Il nome del tasto è scorretto.';
  er_toucheReservee:P:='Il tasto è riservato.';
  er_objetNonAccessible:P:='Esiste effetivamente un oggetto #1,'+chr(13)+'ma l''accesso ne è proibito.';
  er_objetNePouvantEtrePilote:P:='Quest''oggetto non può essere una guida.';
  er_listesIncompatibles:P:='Le 2 liste devono avere'+chr(13)+'lo stesso numero di elementi.';
  er_ManqueVariableMuette:P:='Si deve scegliere un nome'+chr(13)+'per la variabile muta.';
  er_ObjetNonLibre:P:='L''oggetto #1 non è libero.';
  er_AffectationImpossible:P:='L''assegnazione è impossible.';
  er_ObjetNonModifiable:P:='L''oggetto #1 non è modificabile.';
  er_RedefinitionImpossibleDroiteGraduee:P:='La ri-definizione è impossibile,'+chr(13)+'perche questa retta deve mantenere un sistema di coordinate.'; {inutilisé?}
  er_PasDePilotagePositif:P:='Il passo deve essere posivo.';
  er_PasDePilotageEntier:P:='Il passo deve essere intero.';
  er_EquationDeDroiteIncorrecte:P:='Equazione non valida'+chr(13)+'come equazione di retta.';
  er_EquationDePlanIncorrecte:P:='Equazione non valida'+chr(13)+'come equazione di piano.';
  er_CreationInvalide:P:='#1 sarebbe non valido.';
  er_ULAPreciser:P:='Precisare l''unità di lunghezza.';
  er_PressePapierNonDisponible:P:='Copia-Incolla non disponibile.';
  er_PhraseIncorrecte:P:='Frase scorretta.';
  er_Erreur:P:='ERRORE';
  er_LigneNonExecutable:P:='Riga non eseguibile';
  er_ObjetNonDessinable:P:='L''oggetto #1 non è disegnabile';
  er_MotNonReconnu:P:='Parola non riconosciuta: #1';
  er_ObjetBloque:P:='La guida del''oggetto libero #1 è proibita.';
  er_DroiteNonReperee:P:='Dovete dare 2 punti'+chr(13)+'o una retta con un sistema di coordinate,'+chr(13)+',e non è il caso di #1.';
  er_ValeurIncorrecte:P:='Valore scorretto: #1';
  er_UniteDAngleIncorrecte:P:='L''unità di angolo è scorretta.';
  er_ListeIncorrecte:P:='Una lista è scorretta.';
  er_ChoixPas:P:='Il passo non può essere nello stesso tempo parametrizzato'+chr(13)+'e modificabile con + ou -.';
  er_RenommerProtege:P:='E impossible rinominare #1,'+chr(13)+'perche è protetto.';
  er_PointSurDroite:P:='Il punto appartiene alla retta.';
  er_MajusculeOublieePourX:P:='Avete forse dimenticato'+chr(13)+'la maiuscola per X.';
  er_MajusculeOublieePourY:P:='Avete forse dimenticato'+chr(13)+'la maiuscola per Y.';
  er_MajusculeOublieePourZ:P:='Avete forse dimenticato'+chr(13)+'la maiuscola per Z.';
  er_InequationIncorrecte:P:='L''inequazione è scorretta.';
  er_RelationAttendue:P:='L''espressione #1'+chr(13)+'non è una relazione.';
	er_EquationAttendue:P:='L''espressione #1'+chr(13)+'non è un equazione.';
  er_InequationAttendue:P:='L''espressione #1'+chr(13)+'non è un inequazione.';
  er_VecteurAttendu:P:='L''espressione #1'+chr(13)+'non è un espressione vettoriale.';
  er_NombreAttendu:P:='L''espressione #1'+chr(13)+'non è un espressione numerica.';
  er_AetBtousdeuxnuls:P:='I coefficienti di X e Y non devono'+chr(13)+'essere tutti due nulli.';
	er_ABCtousTroisnuls:P:='i coefficienti di X,Y e Z non devono'+chr(13)+'essere tutti tre nulli.';
  er_TropDExpressions:P:='Ci sono troppe espressioni.';
  er_fermeOuvert:P:='Un semi-piano è chiuso o aperto';
  er_tailleNom:P:='Il nome di un oggetto non deve'+chr(13)+'superare 4 caratteri.';
  er_premierCaractere:P:='Il nome di un oggetto deve'+chr(13)+'cominciare con una lettera.';
  er_deuxiemeCaractere:P:='Il secondo carattere di #1'+chr(13)+'è scorretto.';
  er_troisiemeCaractere:P:='Il terzo carattere di #1'+chr(13)+'è scorretto.';
  er_quatriemeCaractere:P:='Il quarto carattere di #1'+chr(13)+'è scorretto.';
  er_pointOuDroitexouy:P:='Un punto ou una retta non'+chr(13)+'possono essere nominati x ou y.';
  er_contientNomDeFonction:P:='Il nome #1 contiene il nome della'+chr(13)+'funzione o dell''operazione #2.';
  er_objetNePouvantLaisserDeTraces:P:='#1 non può lasciare una traccia.';
  er_donneesIncompatibles:P:='Alcuni dati sono incompatibili.';
  er_bornesIdentiques:P:='I limiti sont identici.';      {inutilisé?}
  er_nomGenantPourLobjet:P:='Il nome #1 sarebbe utilizzato 2 volte,'+chr(13)+'con dei significati diversi,'+chr(13)+'nella definizione del''oggetto #2.';
  er_retraitAffectantProtege:P:='L''eliminazione di #1 implicherebbe'+chr(13)+'quella di un oggetto protetto.';
  er_numeroMenuIncorrect:P:='#1 è un numero d''opzione'+chr(13)+'di menu scorretto.';
  er_selectionTraceNonFaite:P:='Nessuno oggetto selezionato.'+chr(13)+'Utilizzare prima Selezione Traccia.';
  er_selectionPilotageNonFaite:P:='Nessuno oggetto selezionato.'+chr(13)+'Utilizzare prima Guidare alla tastiera.';
  er_droiteDoitResterGraduee:P:='La retta #1 deve rimanere una retta'+chr(13)+'con sistema di coordinate, per via del''oggetto #2.';
  er_libreNonAleatoire:P:='La variabile #, non essendo limitata,  non è accetata'+chr(13)+'per una assegnazione aleatoria';
  er_antecedentDifferentDuCentre:P:='L''antecedente deve essere'+chr(13)+'diverso del centro.';
  er_nomDuneSuiteIncorrect:P:='Il nome di una successione  è limitata ad un carattere'+chr(13)+'(il carattere n essendo, per di più, proibito).';
  er_entierNaturelAttendu:P:='Gli indici devono essere'+chr(13)+'degli interi da 0 a 30000.';
  er_definitionDuTermedindiceN:P:='In una definizione per testo,'+chr(13)+'l''espressione deve cominciare con #1(n)= .';
  er_confusionAvecNomDuneSuite:P:='Il nome del''oggetto #2 è furviante'+chr(13)+'per via della successione  chiamata #1.';
  er_parenthesageFonctionSuite:P:='L''argomento di una funzione o di una successione '+chr(13)+'deve essere messo fra parentesi.';
  er_suiteRecurrenteDordre1MalDefinie:P:='Per definire il termine di indice n,'+chr(13)+'utilizzare soltanto #1(n-1).';
  er_suiteRecurrenteDordre2MalDefinie:P:='Per definire il termine di indice n,'+chr(13)+'utilizzare soltanto #1(n-1) ou #1(n-2).';
  er_Impression:P:='Stampa impossibile.';
	er_ProblemeLargeurImpression:P:='La larghezza totale è maggiore'+chr(13)+'della larghezza disponibile (#1 mm).';
  er_ProblemeHauteurImpression:P:='L''altezza totale è maggiore'+chr(13)+'del''altezza disponibile (#1 mm).';
  er_manqueNomdeLasuite:P:='Indicare prima'+chr(13)+'il nome della successione .';
  er_listeRemplacantsDansCommandeIterative:P:='Per un funzionamento corretto del comando,'+chr(13)+'la lista sostituti deve essere inclusa'+chr(13)+'in quella degli oggetti da riprodurre.';
  er_dependanceDirecteDansCommandeIterative:P:='La definizione del''oggetto #1 non utilizza'+chr(13)+'nessuno degli oggetti'+chr(13)+'da riprodurre o da rimpiazzare';
  er_RedefinitionIncompatibleAvecUneCommande:P:='La ri-definizione di #1 è incompatibile'+chr(13)+' con il comando #2.';
  er_listesNonDisjointesDansCommandeIterative:P:='L''oggetto #1 non può essere nello stesso tempo'+chr(13)+' riprodotto e sostituito.';
  er_objetsIncompatiblesDansCommandeIterative:P:='L''oggetto #1 non può'+chr(13)+'rimpiazzare l''oggetto #2.';
  er_dependanceDirecteBisDansCommandeIterative:P:='L''oggetto #1 non è utilizzato nella'+chr(13)+'definizione degli oggetti da'+chr(13)+'riprodurre';
  er_repetitionDansUneListe:P:='L''oggetto #1 è presente'+chr(13)+'2 volte in una lista.';
  er_objetNonReproductible:P:='Le visualizzazioni e i comandi non sono'+chr(13)+'degli oggetti riproducibili.';
  er_cadrerAffichage:P:='I disegni delle visualizzazioni non possono essere limitati.';
  er_cadreHS:P:='Il quadro #1 è attualmente non valido';
  er_cadreHorsEcran:P:='Il quadro #1 non ha nessuna parte in comune con la finestra.';
  er_objetRappelLimite:P:='Esiste effetivamente un oggetto #1,'+chr(13)+'ma non può essere modificato';
  er_pointAuLieuDeDroite:P:='#1 è un punto e non una retta.';
  er_premierPilote:P:='La prima variabile deve essere libera.';
  er_fonctionNonParValeurs:P:='#1 non è definita per valori.';
  er_avecSans:P:='#1 non capito, parola ''con'' o ''senza'' aspettata.';
  er_separerAvecEspace:P:='Separare i dati con uno spazio.';
  er_couleurRVB:P:='Colore RVB scorretta.';
  er_variablesMuettesDeMemeNom:P:='Delle variabili mute hanno lo stesso nome.';
	er_sommetsNonTousDifferents:P:='Il vertice #1 è proposto 2 volte.';
	er_planDoitResterRepere:P:='Il piano #1 deve rimanere un piano'+chr(13)+'con sistema di coordinate, per via del''oggetto #2.';
	er_planNonRepere:P:='Dovete dare tre punti'+chr(13)+'o un piano con un sistema di coordinate,'+chr(13)+'e non è il caso di #1.';
	er_objetNonConvexe:P:='Dovete dare il nome'+chr(13)+' di un oggetto convesso.';
	er_NonSolide:P:='Dovete dare il nome di un solido.';
	er_sommetsAlignes:P:='I vertici sono alineati.';
	er_sommetsNonCoplanaires:P:='I vertici non sono coplanari.';
	er_planInexistant:P:='#1 non conviene per un piano.';
	er_pasVraimentOblique:P:='In questo caso la proiezione'+chr(13)+'sarebbe di fatto ortogonale.';
  er_pilotesDifferents:P:='Le due guide devono essere diverse.';   
  er_parenthesage:P:='C''è un errore di parentesi.';
  er_objetNonRenommable:P:='L''oggetto #1 non può essere rinominato.';
  er_ProtoTitreEntreCrochets:P:='Il titolo di un prototipo deve'+chr(13)+'essere scritto frà parentesi quadre.';
  er_protoPasDeLigneDeFin:P:='Manca la riga di fine'+chr(13)+'della definizione del prototipo.';
  er_protoTexteTropLong:P:='Il testo definendo il prototipo è troppo lungo.';
  er_protoNeFabriqueRien:P:='Il prototipo non crea nessun oggetto.';
  er_protoObjetsDonnesEnTete:P:='Tutti gli oggetti dati devono essere'+chr(13)+'all'' inizio della definizione del prototipo.';
  er_protoObjetPasDuBonCode:P:='Un prototipo non può creare #1.';
  er_protoPhraseModeleAbsente:P:='Manca la frase modello del prototipo.';
  er_protoErreurDansVec:P:='Errore nel uso di vec.';
  er_protoNomInconnu:P:='Nome sconosciuto : #1.';
  er_protoPasDeNomEnTetePhraseModele:P:='Il nome del oggetto creato dal prototipo deve '+chr(13)+'essere scritto all''inizio dela ''frase modello''.';
  er_protoDeuxNomsCollesIncompatibles:P:='I nomi degli oggetti che non sono '+chr(13)+'dei punti devono essere separati.';
	er_protoManqueObjetsDonnesDansPhraseModele:P:='La frase modello deve comportare'+chr(13)+'i nomi di tutti gli oggetti dati.';
  er_protoAntecedentMauvaisGenre:P:='L''oggetto #1 non può essere utilizzato'+chr(13)+'come antecedente in un prototipo.';
  er_protoTitreIncorrect:P:='I caratteri ] [ % sono vietati nel titolo.';
  er_protoObjetDonneInutilise:P:='L''oggetto #1 non è utilizzato'+chr(13)+' nella costruzione di #2.';
  er_protoObjetResultatDonne:P:='Il risultato non deve essere un oggetto dato.';
  er_protoTropDeVariablesMuettes:P:='Il numero di variabili mute è limitato a  3';
  er_protoInviteManquante:P:='Invito mancante in un prototipo.';


  phrInfoAccesInterdit:P:='Oggetto di accesso vietato';
  phrInfoBloque:P:='Oggetto prohibito per la guida';
  phrInfoProtege:P:='Oggetto protetto';
  phrInfoBloqueProtege:P:='Oggetto prohibito per la guida e protetto';
  phrInfoTit:P:='Informazioni  su un oggetto';
  phrInfoPoint:P:='punto';
  phrInfoCercle:P:='cerchio';
  phrInfoArc:P:='arco di cerchio';
  phrInfoRepere:P:='sistema di coordinate';
  phrInfoNombre:P:='numero reale';
  phrInfoFonction:P:='funzione';
  phrInfoFonction2variables:P:='funzione di 2 variabili';
  phrInfoFonction3variables:P:='funzione di 3 variabili';
  phrInfoUniteDeLongueur:P:='unità di lunghezza';
  phrInfoRectangle:P:='rettangolo';
  phrInfoPolygone:P:='poligono';
  phrInfoVecteur:P:='vettore';
  phrInfoTransformation:P:='trasformazione';
  phrInfoCourbe:P:='curva';
  phrInfoAffichage:P:='visualizzazione';
  phrInfoCadre:P:='quadro';
  phrInfoCommande:P:='comando';
  phrInfoDemiPlan:P:='semi-piano';
  phrInfoDroite:P:='retta';
  phrInfoDemiDroite:P:='semiretta';
  phrInfoSegment:P:='segmento';
  phrInfoProtegeArappelLimite:P:='Oggetto protetto con richiamo limitato';
  phrInfoSuite:P:='successione';
  phrInfoMaillage:P:='maglia';
	phrInfoPlan:P:='piano';
	phrInfoPolygoneConvexe:P:='poligono convesso';
	phrInfoPolyedreConvexe:P:='poliedro convesso';
	phrInfoSphere:P:='sfera';
	phrInfoPatronPolyedre:P:='sagoma di poliedro';
	phrInfoCylindre:P:='cilindro';
	phrInfoCone:P:='cono';
	phrInfoTroncDeCone:P:='tronco di cono';
	phrInfoCalottespherique:P:='calotta sferica';  
  phrInviteDefaut:P:='Antecedente';
  phrInviteResultatDefaut:P:='Risultato';
  phrAideDefaut:P:='Aiuto particolare non scritto.';

{Phrases supplémentaires oubliées et rajoutées pour version multilingue}
  PhrSuppAide:P:='Aiuto';
  PhrSuppFichiers:P:='File';
  PhrSuppFichierEnLectureSeule:P:='è un file in sola lettura';
  PhrSuppDessinNonCopiable:P:='disegno non copiabile';
  PhrSuppEditeurExpression:P:='Editore di espressione';
  PhrSuppEditeurTexteMath:P:='Editore di testo matematico';
  PhrSuppEditeurTexteFigure:P:='Edizione del testo';
  PhrSuppEditeurCeTexteEstExecutable:P:='Questo testo è eseguibile.'+chr(13)+'Sostituire la figura attuale?';
  PhrSuppEditeurTexteIncorrect:P:='testo scorretto non applicato.';
  PhrSuppEditeurFichierIncorrect:P:='Il testo contenu nel file'+chr(13)+'è scorretto. Caricarlo lo stesso?';
  PhrSuppEditeurEnregistrerTexteIncorrect:P:='Il testo del editore è scorretto.'+chr(13)+'Salvarlo lo stesso?';
  PhrSuppEditeurEnregistrerTexteModifie:P:='Il testo del editore è stato modificato.'+chr(13)+'Chiuderlo lo stesso?';
	MotSuppCouleurRVB:P:='colore RVB(';
  PhrSuppObjetsDeLaFigure:P:='Oggetti della figura';
  PhrSuppAucunObjet:P:='Nessun oggetto disponibile';
  PhrSuppUneCouleurStandard:P:='Un colore non standard sta'+chr(13)+'sta per essere sostituito da un colore standard.'+chr(13)+'Effetuare la sostituzione ?';
  PhrSuppTableauDeValeurs:P:='Tabella di valori';
  PhrSuppCopierLeTableau:P:='Copiare le tabella';
  PhrSuppOption:P:='Opzione';
  PhrSuppVirguleDecimale:P:='Utilizzare la virgola decimale';
  PhrSuppMenusAutorises:P:='Menu autorizzati';
  PhrSuppMenusInterdits:P:='Menu proibiti';
  PhrSuppFiltrerLesMenus:P:='Filtrare i menu';
  PhrSuppInviteNomFonction:P:='Nome della funzione';
  PhrSuppAntecedentImage:P:='Antecedente';
  PhrSuppAjouter:P:='Aggiungere';
  PhrSuppAntecedents:P:='   Antecedenti';
  PhrSuppImages:P:='    Immagini';
  PhrSuppAvecInterpolation:P:='Con interpolazione';
  {Pour FenEditTM et FenEditExpr}
	cm_EditeurTexteMathAppliquer:P:='&Applicare';
	cm_EditeurTexteMathCopierLeDessin:P:='Copiare il &disegno';
	MotLabelExpressionEnLigne:P:='Espressione su una riga';
	MotLabelExpressionDessinee:P:='Espressione disegnata';
	MotLabelTexteEnLigne:P:='Testo con espressioni non disegnate.';
	MotLabelTexteDessine:P:='Testo con espressioni disegnate.';
	PhraseExpressionIncorrecte:P:='Scrittura scoretta; conferma?';
	{pour InfoEtBoutons}
	PhrSuppAlerteEnHaut:P:=', in alto';
	PhrSuppAlerteEnBas:P:=', in basso';
	PhrSuppAlerteAGauche:P:=', a sinistra';
	PhrSuppAlerteADroite:P:=', a destra';

  PhrSuppEditionCommentaire:P:='Edizione del commento';

{Pour Geoplace}
  itemNouvelleFigureDuPlan:P:='Nuova  figura del &piano';
	itemNouvelleFigureDeLespace:P:='Nuova  figura dello &spazio';
	itemOuvrir:P:='&Aprire';
  itemQuitterGeoplace:P:='&Lasciare';
  itemOptionsGeoplace:P:='&Opzioni';
  itemLangueGeoplace:P:='&Lingua';
  itemFrancaisGeoplace:P:='&Francese';
  itemAnglaisGeoplace:P:='&Inglese';
  itemAllemandGeoplace:P:='&Tedesco';
  itemItalienGeoplace:P:='It&aliano';
	itemEspagnolGeoplace:P:='&Spagnolo';
	itemAideGE32PourGeoplace:P:='Aiuto per lo &spazio';
  itemAideGP32PourGeoplace:P:='Aiuto per il &piano';
  itemAideGeoplace:P:='Aiuto per &Geoplan-Geospace';
  itemAproposGeoplace:P:='&A proposito';
  itemFenetreGeoplace:P:='Fi&nestra';
  itemCascadeGeoplace:P:='&Sovrapponi';
  itemMosaiqueHGeoplace:P:='&Affianca orizzontalmente';
  itemMosaiqueVGeoplace:P:='&Affianca verticalmente';
	itemBarreDoutilsGeoplace:P:='&Strumenti';
  itemFermerFigureActiveGeoplace:P:='&Chiudere la figura attiva';
  survolBoutonChargerGeoplace:P:='Aprire una figura del piano o dello spazio';
	survolBoutonSauverGeoplace:P:='&Salvare la figura attiva';
	survolBoutonRappelsGeoplace:P:='Riassunto degli oggetti della figura';
	survolBoutonStyleGeoplace:P:='Stili di disegno';
	survolBoutonInferieurGeoplace:P:='Ingrandire il disegno (più vicino)';
	survolBoutonSuperieurGeoplace:P:='Ridurre il disegno (più lontano)';
	survolBoutonLoupeGeoplace:P:='Ingrandire la visualizzazione dei nomi';
	survolBoutonRepereOxyGeoplace:P:='Visualizzare il sistema di coordinate predefinito';
	survolBoutonLimiteImageGeoplace:P:='Visualizzare il quadro limitando l''immagine';
	survolBoutonBisGeoplace:P:='Ripetere l''ultima opzione del menu';
	survolBoutonModifierDupliquerGeoplace:P:='Modificare / Duplicare';
	survolBoutonTraceGeoplace:P:='Modo Traccia';
	survolBoutonTraceAlaDemandeGeoplace:P:='Modo Traccia su richiesta';
	survolBoutonFilDeFerGeoplace:P:='Vista in ''filo di ferro''';
	survolBoutonPointillesGeoplace:P:='Parte nascoste trattegiate';
	survolBoutonVuePrecedenteGeoplace:P:='Vista precedente';
	survolBoutonVueSuivanteGeoplace:P:='Vista successiva';
	survolBoutonProjectionObliqueGeoplace:P:='Proiezione obliqua';
	survolBoutonPlanDeFaceMaintenuGeoplace:P:='Piano frontale tenuto';
	survolBoutonPlanIsoleGeoplace:P:='Vista di un paino isolato';
  survolBoutonAvanceHistorique:P:='Avanti nello storico';
  survolBoutonReculeHistorique:P:='Indietro nello storico';
  survolBoutonAideHistorique:P:='Aiuto nello storico';
  survolBoutonArretHistorique:P:='Interrompere lo storico';
  figureGeoplanOuGeospace:P:='Figura Géoplan ou Géospace';
  texteErroneAcorriger:P:='Attention figure vide pour l''instant...'
  +chr(13)+'Texte à corriger puis à exécuter dans l''éditeur.';
  itemFermer:P:='&Chiudi';
  itemAutreTexte:P:='&Testo ausiliario';
  phrTexteAuxiliaireModifie:P:='Le texte auxiliaire a été modifié.'+chr(13)
  	+'Voulez-vous enregistrer ses modifications?';
  phrTitAidePourPrototype:P:='Aiuto per prototipo';
	phrBtnAideGenerale:P:='Aiuto generale';
  phrConfiguereImprimante:P:='&Configurare la stampante';
  fermerDialogueAvantChangementDeLangue:P:='Fermer les dialogues ouverts'
  	+chr(13)+'avant un changement de langue.';
  itemAssocierGeoplace:P:='&Associa';
  phrVoulezVousAssocier:P:='Voulez-vous associer les fichiers figures'
  	               +#13#10+'Geoplan (.g2w) et Geospace (.g3w)'
                   +#13#10+'à cette version de Geoplan-Geospace ?';
  phrTitAssocierFichiers:P:='Associare i files';
  phrPreferences:P:='&Preferenze';
	phrFichierDInitialisations:P:='File di configurazione';
	phrOptionsDesMenus:P:='Opzioni dei menu';
	phrAutresChoix:P:='Altre scelte:';
	phrDossierTravailInitial:P:='Cartella di lavoro iniziale:';
	motBoutonParcourir:P:='Trova file';
	phrVoirAideNouvelleFigure:P:='Consultare l''aiuto per personalizzare le ''Nuove figure''.';
  phrOuvrirUneFigureDuPlan:P:='&Apri una figura del piano';
  phrOuvrirUneFigureDeLespace:P:='A&pri una figura dello spazio';
  phrFigureGeoplanPourOuvrir:P:='Figura Géoplan';
	phrFigureGeospacePourOuvrir:P:='Figura Géospace';
  phrFiguresSurFondNoir:P:='&Figura su fondo nero';
  phrPrefOuvrirFiguresSurFondNoir:P:='Apri le figure su fondo nero';
  phrPrefOuvrirUneSeuleFigureAlaFois:P:='Apri una figura alla volta';
  phrPrefOuvrirSansBarreDoutils:P:='Apri senza la barra dei strumenti';
  phrPrefSansMessageSauvegarde:P:='Lascia senza proporre il salvataggio';
  phrPrefSansFichierRecent:P:='Non proporre i files più recenti';
  phrPrefInterdireMultiLancement:P:='Impedire l''apertura di più istanze di Geoplan-Geospace';
  phrOptionsDesMenusAretirer:P:='Opzioni da togliere del menu:';
  phrInfoMonoFenetre:P:='Geoplan-Geospace est configuré pour'+
  	#13#10+'n''autoriser qu''une seule figure ouverte.';
	phrFichierNonValide:P:='File non valido:';
	phrCopieNonEffectuee:P:='Copia del testo non effetuata';
	phrHauteurDessinTropGrande:P:='L''altezza del testo è troppo grande';
  phrEnregistrerUneImage:P:='Sa&lvare un immagine';
	phrFiltreEnregistrerImage:
  P:='Image point par point compressée (*.jpg)|*.jpg|Métafichier vectorisé (*.emf)|*.emf';

{Pour GP0}
	PhrGP0DessinPassif:P:='GEOPLAN'+chr(13)+'DISEGNO'+chr(13)+'PASSIVO';

{GPEdit}
  cm_EditCut:P:='&Taglia';
  cm_EditCopy:P:='&Copia';
  cm_EditPaste:P:='&Incolla';
  cm_EditClear:P:='C&ancela';
  cm_EditUndo:P:='&Annula';
  cm_EditFind:P:='T&rova';
  cm_EditReplace:;
  cm_EditFindNext:;

  cm_FileNew:;
  cm_FileOpen:P:='C&arica';
  cm_FileSave:P:='&Salva';
  cm_FileSaveAs:P:='Salva con &nome';
  cm_Exit:P:='&Esci';

	cm_ToutSelectionner:P:='Seleziona tutto (ctrl-A)';
  cm_Fichier:P:='&File';
  cm_ListeDesPhrases:P:='&Liste delle frasi';
  cm_Redo:P:='Ri&peti';

{------------FIN TRADUCTION (Phrases de test et de code------}
{anciennes phrases de test à ne pas traduire}
	phrExistence:P:='Esistenza di un oggetto #1';
	phrExistenceDeGenre:P:='Esistenza di un oggetto #1 di genere #2';
	phrEgaliteDesValeursDesFonctions:P:='Uguaglianza dei valori delle funzioni #1 e #2 su #3, #4';
	phrEgaliteDesValeursDesFonctionsPrecision:P:='Uguaglianza dei valori delle funzioni #1 e #2 su #3, #4 (toleranza: #5)';
	phrEgaliteDesFonctions:P:='Uguaglianza delle funzioni #1 e #2 su #3, #4';
	phrEgaliteDesFonctionsPrecision:P:='Uguaglianza delle funzioni #1 e #2 su #3, #4 (toleranza: #5)';
	phrEgaliteDesValeursPrecision:P:='Uguaglianza dei valori di #1 e #2 (toleranza: #3)';
	phrEgaliteDesValeurs:P:='Uguaglianza dei valori di #1 e #2';
	phrEgaliteDesObjetsPrecision:P:='Uguaglianza di #1 e #2 (Uguaglianza: #3)';
	phrEgaliteDesObjets:P:='Uguaglianza di #1 e #2';
	phrValeurDuPointSurValeurDe:P:='Valore del punto #1 su valore di #2';
	phrValeurDuPointSurValeurDePrecision:P:='Valore del punto #1 su valore di #2 (toleranza: #3)';
	phrPointSur:P:='Punto #1 su #2';
	phrPointSurPrecision:P:='Punto #1 su #2 (toleranza: #3)';
	phrParallelismeDesValeursDesDroites:P:='Parallelismo dei valori delle rette #1 e #2';
	phrParallelismeDesValeursDesDroitesPrecision:P:='Parallelismo dei valori delle rette #1 e #2 (toleranza: #3)';
	phrParallelismeDesDroites:P:='Parallelismo delle rette #1 e #2';
	phrParallelismeDesDroitesPrecision:P:='Parallelismo delle rette #1 e #2 (toleranza: #3)';
	phrOrthogonaliteDesValeursDesDroites:P:='Ortogonalità dei valori delle rette #1 e #2';
	phrOrthogonaliteDesValeursDesDroitesPrecision:P:='Ortogonalità dei valori delle rette #1 e #2 (toleranza: #3)';
	phrOrthogonaliteDesDroites:P:='Ortogonalità delle rette #1 e #2';
	phrOrthogonaliteDesDroitesPrecision:P:='Ortogonalità delle rette #1 e #2 (toleranza: #3)';
	phrExistenceAvecAntecedents:P:='Esistenza di un oggetto #1 che ha  #2 frà i suoi antecedenti';
	phrExistenceAveccode:P:='Esistenza di un oggetto #1, #2';
  phrExistenceAveccode2:P:='Esistenza di un oggetto #1, #2';
{celle-ci sera prioritaire
nouvelles phrases de test}
  phrTestExistence:P:='Testa esistenza di un oggetto #1';
  phrTestMemesAntecedentsDirects:P:='Testa #1 e #2 hanno i stessi antecedenti diretti';
  phrTestExistenceValeurEgaleA:P:='Testa esistenza di un oggetto di valore uguale al valore di #1';
  phrTestExistenceValeurEgaleAPrecision:P:='Testa esistenza di un oggetto di valore uguale al valore di #1 (toleranza: #2)';
  phrTestExistenceEgaleA:P:='Testa esistenza di un oggetto uguale a #1';
  phrTestExistenceEgaleAPrecision:P:='Testa esistenza di un oggetto uguale a #1 (toleranza: #2)';
	phrTestExistenceDeGenre:P:='Testa esistenza di un oggetto #1 di genere #2';
	phrTestEgaliteDesValeursDesFonctions:P:='Testa uguaglianza dei valori delle funzioni #1 e #2 su #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Testa uguaglianza dei valori delle funzioni #1 e #2 su #3,#4 (toleranza: #5)';
	phrTestEgaliteDesFonctions:P:='Testa uguaglianza delle funzione #1 e #2 su #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Testa uguaglianza delle funzione #1 e #2 su #3,#4 (toleranza: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Testa uguaglianza dei valori delle successioni  #1 e #2 su #3,#4 (toleranza: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Testa uguaglianza dei valori delle successioni  #1 e #2 su #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Testa uguaglianza delle successione  #1 e #2 su #3,#4 (toleranza: #5)';
  phrTestEgaliteDesSuites:P:='Testa uguaglianza delle successioni  #1 e #2 su #3,#4';
  phrTestEgaliteDesEnsemblesPrecision:P:='Testa uguaglianza degli insiemi di #1 e #2 (toleranza: #3)';
  phrTestEgaliteDesEnsembles:P:='Testa uguaglianza degli insiemi di #1 e #2';
	phrTestEgaliteDesValeursPrecision:P:='Testa uguaglianza dei valori di #1 e #2 (toleranza: #3)';
	phrTestEgaliteDesValeurs:P:='Testa uguaglianza dei valori di #1 e #2';
	phrTestEgaliteDesObjetsPrecision:P:='Testa uguaglianza di #1 e #2 (toleranza: #3)';
	phrTestEgaliteDesObjets:P:='Testa uguaglianza di #1 e #2';
  phrTestPartieR:P:='Testa #1 è un sotto-insieme di R';
  phrTestExpressionAlgebrique:P:='Testa #1 è un espressione algebrica';
  phrTestExpressionVectorielle:P:='Testa #1 è un espressione vettoriale';
  phrTestOrdreCroissantDesValeursDesNombres:P:='Testa valore di #1 inferiore a valore di #2';
  phrTestOrdreCroissantDesNombres:P:='Testa #1 inferiore a #2';
	phrTestValeurDuPointSurValeurDe:P:='Testa valore del punto #1 su valore di #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Testa valore del punto #1 su valore di #2 (toleranza: #3)';
	phrTestPointSur:P:='Testa punto #1 su #2';
	phrTestPointSurPrecision:P:='Testa punto #1 su #2 (toleranza: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Testa parallelismo dei valori delle rette #1 e #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Testa parallelismo dei valori delle rette #1 e #2 (toleranza: #3)';
	phrTestParallelismeDesDroites:P:='Testa parallelismo delle rette #1 e #2';
	phrTestParallelismeDesDroitesPrecision:P:='Testa parallelismo delle rette #1 e #2 (toleranza: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Testa orthogonalità dei valori delle rette #1 e #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Testa orthogonalità dei valori delle rette #1 e #2 (toleranza: #3)';
	phrTestOrthogonaliteDesDroites:P:='Testa orthogonalità delle rette #1 e #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Testa orthogonalitàdelle rette #1 e #2 (toleranza: #3)';
	phrTestExistenceAvecAntecedents:P:='Testa esistenza di un oggetto #1 che ha #2 frà i suoi antecedenti';
	phrTestExistenceAveccode:P:='Testa esistenza di un oggetto #1, #2';
  phrTestExistenceAveccode2:P:='Testa esistenza di un oggetto #1, #2';

{celle-ci sera prioritaire}
  phrTestObjetAAntecedentsVariables:P:='Testa #1 ha degli antecedenti variabili';
  phrTestObjetVariable:P:='Testa #1 variabile';


(*END

STRINGTABLE
BEGIN

#pragma PHRASES CODE POUR LES POINTS
*)
BasePhrCode+cm_PointLibre:P:='punto libero';
BasePhrCode+cm_PointACoordonneesEntieres:P:='punto libero con coordinate intere';
BasePhrCode+cm_PointDansCadre:P:='punto libero in un quadro';
BasePhrCode+cm_PointMobileSurDroite:P:='punto libero su una retta';
BasePhrCode+cm_PointMobileSurSegment:P:='punto libero su un segmento';
BasePhrCode+cm_PointMobileSurCercle:P:='punto libero su un cerchio';
BasePhrCode+cm_PointMobileSurdemiDroite:P:='punto libero su una semiretta';
BasePhrCode+cm_PointMobileSurArc:P:='punto libero su un arco';
BasePhrCode+cm_PointaAbscisseEntiere:P:='punto su retta con ascissa intera';

BasePhrCode+cm_PointReperedansPlan:P:='punto con coordinate in un piano';
BasePhrCode+cm_PointRepereSurDroite:P:='punto con coordinate su una retta';
BasePhrCode+cm_PointRepereSurDemiDroite:P:='punto con coordinate su una semiretta';
BasePhrCode+cm_PointRepereSurCercle:P:='punto con coordinate su cerchio';

BasePhrCode+cm_InterDroites:P:='intersezione di due rette';
BasePhrCode+cm_InterDC2pts:P:='intersezione retta-cerchio (2 punti)';
BasePhrCode+cm_InterDC1pt:P:='intersezione retta-cerchio (2° punto)';
BasePhrCode+cm_InterCC2pts:P:='intersezione 2 cerchi (2 punti)';
BasePhrCode+cm_InterCC1pt:P:='intersezione 2 cerchi (2° punto)';

BasePhrCode+cm_Milieu:P:='punto mezzo';
BasePhrCode+cm_CentreDeGravite:P:='centro di gravità';
BasePhrCode+cm_CentreCercleInscrit:P:='centro del cerchio iscritto';
BasePhrCode+cm_CentreCercleCirconscrit:P:='centro del cerchio circoscritto';
BasePhrCode+cm_Orthocentre:P:='ortocentro';
BasePhrCode+cm_CentreCerclePredefini:P:='centro di un cerchio';
BasePhrCode+cm_Barycentre:P:='baricentro di punti ponderati';

BasePhrCode+cm_ParPredefinie:P:='immagine per trasformazione già creata';
BasePhrCode+cm_ParSymetrieAxiale:P:='immagine per simmetria assiale';
BasePhrCode+cm_ParSymetrieCentrale:P:='immagine per simmetria centrale';
BasePhrCode+cm_ParTranslation:P:='immagine per traslazione vettoriale';
BasePhrCode+cm_ParTranslationPointImage:P:='immagine per traslazione punto-immagine';
BasePhrCode+cm_ParRotAngleNum:P:='immagine per rotazione angolo misurato';
BasePhrCode+cm_ParRotAngle3pt:P:='immagine per rotazione angolo 3 punti';
BasePhrCode+cm_ParHomRapport:P:='immagine per omotezia centro-rapporto';
BasePhrCode+cm_ParHomImage:P:='immagine per omotezia centro-punto-immagine';
BasePhrCode+cm_ParSimilitudeCentreAngleRapport:P:='immagine per similitudine centro-rapporto';
BasePhrCode+cm_ParSimilitudeCentrePointImage:P:='immagine per similitudine centro-punto-immagine';
BasePhrCode+cm_ParProjection:P:='immagine per proiezione ortogonale';
BasePhrCode+cm_ParProjectionSurDroiteParallelementADroite:P:='immagine per proiezione su retta parallelamente ad una retta';
(*    
#pragma PHRASES CODE POUR LES LIGNES
*)
BasePhrCode+cm_Segments:P:='segmento';
BasePhrCode+cm_DemiDroites:P:='semiretta';

BasePhrCode+cm_Droites2pts:P:='retta definita da 2 punti';
BasePhrCode+cm_Parallele:P:='retta parallelo ad una retta';
BasePhrCode+cm_Perpendiculaire:P:='retta perpendicolare ad una retta';
BasePhrCode+cm_Mediatrice:P:='mediatrice';
BasePhrCode+cm_Bissectrice:P:='bissettrice';
BasePhrCode+cm_DroitePtCoef:P:='retta definita da punto e coefficiente direttore';
BasePhrCode+cm_DroiteEquation:P:='retta data da un equazione';
BasePhrCode+cm_DroiteNommeeDeuxPoints:P:='retta con nome definita da 2 punti';
BasePhrCode+cm_DroiteAvecRepere:P:='retta con un sistema di coordinate';
BasePhrCode+cm_DroiteImage:P:='retta immagine di una retta';
BasePhrCode+cm_DemiDroiteNommee:P:='semiretta con nome definita per 2 punti';
BasePhrCode+cm_segmentNomme:P:='segmento con nome definito da 2 punti';

BasePhrCode+cm_CerCentreRayon:P:='cerchio definito da centro e raggio';
BasePhrCode+cm_CerCentrePoint:P:='cerchio definito da centro e punto';
BasePhrCode+cm_CerCirconscrit:P:='cerchio circoscritto';
BasePhrCode+cm_CerInscrit:P:='cerchio iscritto';
BasePhrCode+cm_CerCentreTangente:P:='cerchio definito da centro e tangente';
BasePhrCode+cm_CerDiametre:P:='cerchio definito da un diametro';
BasePhrCode+cm_CerImage:P:='cerchio immagine di un cerchio';

BasePhrCode+cm_DemiCercle:P:='semi-cerchio';
BasePhrCode+cm_ArcDefiniParCercle:P:='arco (2 punti su un cerchio)';
BasePhrCode+cm_ArcDefiniParCentre:P:='arco (centro e 2 punti)';
BasePhrCode+cm_RectDiagonale:P:='rettangolo (diagonale)';
BasePhrCode+cm_RectNumerique:P:='rettangolo (coordinate)';
BasePhrCode+cm_PolygoneParSommets:P:='poligono';
BasePhrCode+cm_PolygoneRegulier:P:='poligono regolare';

BasePhrCode+cm_CourbeGraphe:P:='grafico di una funzione già creata';
BasePhrCode+cm_grapheFonction:P:='grafico di una funzione di una variabile';
BasePhrCode+cm_CourbeLieu:P:='luogo di un punto';
BasePhrCode+cm_CourbeParametree:P:='curva parametrizzata';
BasePhrCode+cm_Polaire:P:='curva in coordinate polari';
BasePhrCode+cm_GrapheSuite:P:='grafico di una successione';
(*#pragma PHRASES CODE DU MENU TRANSFORMATIONS*)
BasePhrCode+cm_Translation:P:='traslazione definita da un vettore';
BasePhrCode+cm_TranslationPointImage:P:='traslazione punto-immagine';
BasePhrCode+cm_SymetrieAxiale:P:='simmetria assiale';
BasePhrCode+cm_SymetrieCentrale:P:='simmetria centrale';
BasePhrCode+cm_RotAngleNum:P:='rotazione (angolo numerico)';
BasePhrCode+cm_RotAngle3pt:P:='rotazione (angolo 3 punti)';
BasePhrCode+cm_HomothetieDefinieParRapport:P:='omotezia centro-rapporto';
BasePhrCode+cm_HomothetieDefinieParImage:P:='omotezia centro-punto-immagine';
BasePhrCode+cm_SimilitudeCentreAngleRapport:P:='similitudine centro-rapporto';
BasePhrCode+cm_SimilitudeCentrePointImage:P:='similitudine centro-punto-immagine';
BasePhrCode+cm_Composee:P:='trasformazione composta';
(*#pragma PHRASES CODE DU MENU NUMERIQUE*)
BasePhrCode+cm_VariableEntiere:P:='variabile intera libera in un intervallo';
BasePhrCode+cm_VariableReelle:P:='variabile reale libera in un intervallo';
BasePhrCode+cm_VariableEntiereLibre:P:='variabile intera libera';
BasePhrCode+cm_VariableReelleLibre:P:='variabile reale libera';
BasePhrCode+cm_CalculAlgebrique:P:='calcolo algebrico';
BasePhrCode+cm_FonctionNumerique:P:='funzione (espressione con 1 variabile)';
BasePhrCode+cm_fonctionExpression2var:P:='funzione (espressione con 2 variabili)';
BasePhrCode+cm_fonctionExpression3var:P:='funzione (espressione con 3 variabili)';
BasePhrCode+cm_fonctionDefinieParValeurs:P:='funzione definita per valori';
BasePhrCode+cm_SuiteNonRecurrente:P:='successione definita senza riccorenza';
BasePhrCode+cm_SuiteRecurrenteDordre1:P:='successione ricorrente del primo ordine';
BasePhrCode+cm_SuiteRecurrenteDordre2:P:='successione ricorrente del secondo ordine';
BasePhrCode+cm_CalLongueurSegment:P:='lunghezza di un segmento';
BasePhrCode+cm_CalRayonCercle:P:='raggio di un cerchio';
BasePhrCode+cm_CalCoefficientDirecteur:P:='coefficiente direttore';
BasePhrCode+cm_CalAireTriangle:P:='area di un triangolo';
BasePhrCode+cm_CalDistancePointDroite:P:='distanza di un punto ad una retta';
BasePhrCode+cm_CalAbscissePointSurDroite:P:='ascissa di un punto su una retta';
BasePhrCode+cm_CalAngleGeometrique:P:='angolo geometrico';
BasePhrCode+cm_CalAngleVecteurs:P:='angolo di vettori';
BasePhrCode+cm_CalProduitScalaire:P:='prodotto scalare';
BasePhrCode+cm_CalAbscissePointDansPlan:P:='ascissa di un punto nel piano';
BasePhrCode+cm_CalOrdonneePointDansPlan:P:='ordinata di un punto';
BasePhrCode+cm_CalAbscisseVecteur:P:='ascissa di un vettore';
BasePhrCode+cm_CalOrdonneeVecteur:P:='ordinata di un vettore';
(*
#pragma PHRASES CODE DIVERS CREATIONS
*)
BasePhrCode+cm_Cadre:P:='quadro';
BasePhrCode+cm_Repere:P:='sistema di coordinate';
BasePhrCode+cm_UniteDeLongueur:P:='unità di lunghezza';
BasePhrCode+cm_Calculvectoriel:P:='vettore dato da un espressione';
BasePhrCode+cm_VecteurRepere:P:='vettore dato da les sue coordinate';
BasePhrCode+cm_DemiPlanDroitePoint:P:='semi-piano definito da una retta ed un punto';
BasePhrCode+cm_DemiPlanInequation:P:='semi-piano definito da un inequazione';
(*#pragma PHRASES CODE DU MENU AFFICHAGES*)
BasePhrCode+cm_F9ScalaireDejaDefini:P:='visualizzazione della valore di una variabile numerica';
BasePhrCode+cm_F9CoordonneesPoint:P:='visualizzazione delle coordinate di un punto';
BasePhrCode+cm_F9EquationDroite:P:='visualizzazione di una equazione di una retta (AX+BY=C)';
BasePhrCode+cm_F9EquationReduite:P:='visualizzazione dell''equazione di una retta (tipo Y=AX+B o X=)';
BasePhrCode+cm_AffichageLongueurSegment:P:='visualizzazione della lunghezza di un segmento';
BasePhrCode+cm_AffichageAireTriangle:P:='visualizzazione dell''area di un triangolo';
BasePhrCode+cm_AffichageAngleGeometrique:P:='visualizzazione della misura di un angolo geometrico';
BasePhrCode+cm_affichageTexte:P:='visualizzazione di un testo';
(*#pragma PHRASES CODE DU MENU COMMANDES*)
BasePhrCode+cm_ComCreationIterative:P:='comando di creazione iterativa';
BasePhrCode+cm_ComDessin:P:='comando di disegno intero';
BasePhrCode+cm_ComDessinParEtapes:P:='comando di disegno a tappe';
BasePhrCode+cm_ComAleatoire:P:='comando d''assegnazioni aleatorie';
BasePhrCode+cm_ComPosition:P:='comando d''assegnazioni memorizzate';
BasePhrCode+cm_ComTrace:P:='comando di entrata in modo  traccia';
BasePhrCode+cm_ComAffectation:P:='comando d''assegnazioni dirette';
BasePhrCode+cm_ComZoomSurPoint:P:='comando di zoom su un punto';
BasePhrCode+cm_ComTraceALaDemande:P:='comando di entrata in modo  traccia su richiesta';
BasePhrCode+cm_ComSelection:P:='comando di selezione per guida alla tastiera';
BasePhrCode+cm_ComRepetition:P:='comando di répétition de comandi';
BasePhrCode+cm_ComNettoyageTraces:P:='comando di sortie di un mode Trace';
BasePhrCode+cm_comTableauDeValeurs:P:='comando di tabella de valori';

BasePhrCodeBis+cm_CourbeGraphe:P:='grafico di una funzione predefinita';
BasePhrCodeBis+cm_grapheFonction:P:='grafico di una funzione';
BasePhrCodeBis+cm_FonctionNumerique:P:='funzione';
BasePhrCodeBis+cm_InterDroites:P:='intersezione di rette';
BasePhrCodeBis+cm_InterDC2pts:P:='intersezione retta-cerchio 2 punti';
BasePhrCodeBis+cm_InterCC2pts:P:='intersezione 2 cerchi 2 punti';
BasePhrCodeBis+cm_PointDansCadre:P:='punto libero in un quadro';
BasePhrCodeBis+cm_PointMobileSurDroite:P:='punto libero su una retta';
BasePhrCodeBis+cm_PointMobileSurSegment:P:='punto libero su un segmento';
BasePhrCodeBis+cm_PointMobileSurCercle:P:='punto libero su un cerchio';
BasePhrCodeBis+cm_PointMobileSurdemiDroite:P:='punto libero su una semi-retta';
BasePhrCodeBis+cm_PointMobileSurArc:P:='punto libero su un arco';
BasePhrCodeBis+cm_ParPredefinie:P:='immagine per trasformazione predefinita';
BasePhrCodeBis+cm_Parallele:P:='parallela';
BasePhrCodeBis+cm_Perpendiculaire:P:='perpendicolare';
BasePhrCodeBis+cm_Composee:P:='composta';
BasePhrCodeBis+cm_F9ScalaireDejaDefini:P:='visualizzazione della valore di una variabile numerica già definita';
BasePhrCodeBis+cm_F9EquationDroite:P:='equazione di una retta (AX+BY=C)';
BasePhrCodeBis+cm_F9EquationReduite:P:='equazione di una retta (tipo Y=AX+B o X=)';
BasePhrCodeBis+cm_CalAbscissePointDansPlan:P:='ascissa di un punto';
BasePhrCodeBis+cm_CalOrdonneePointDansPlan:P:='ordinata di un punto';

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

else P:='numero de phrase non présent sur la liste';
 END {du case NumeroPhrase of};
 Result:=P;
end;
end.





