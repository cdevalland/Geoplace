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
{version du 16-11-2002 MLH}
Unit GEchainesItalien;
interface
Uses GCconst,GEconst,GPGEimpor;
Function ChaineSelonNumeroItalien(NumeroPhrase:word):string;

implementation
Function ChaineSelonNumeroItalien(NumeroPhrase:word):string;
var P:string;
BEGIN
Case NumeroPhrase of
	{Une phrase par langue pour Figure Geospace}
	phrFigureGeospaceFrancais:P:='Figure Géospace';
  phrFigureGeospaceAnglais:P:='Geospace figura (English)';
  phrFigureGeospaceAllemand:P:='Geospace Figur (Deutsch)';
  phrFigureGeospaceItalien:P:='Figura Geospace (Italiano)';
  
  phrGrosAlias:P:='Al posto di #1, vizualizzare in grande: #2';
	phralias:P:='Al posto di #1, vizualizzare: #2';

	phrRapPointLibre:P:='#1 punto libero nello spazio';
	phrRapPointMobileDansPlan:P:='#2 punto libero nel piano #1';
	phrRapPointMobileSurSegment:P:='#2 punto libero sul segmento #1';
	phrRapPointMobileSurDroite:P:='#2 punto libero sulla retta #1';
	phrRapPointMobileSurCercle:P:='#2 punto libero sul cerchio #1';
	phrRapPointACoordEntieres:P:='#2 punto libero con coordinate intere (sistema di coordinate  #1)';
	phrRapPointMobileSurDemiDroite:P:='#2 punto libero sulla semi-retta #1';
	phrRapPointMobileSurArc:P:='#2 punto libero sul arco #1';
	phrRapPointaAbscisseEntiere:P:='#2 punto libero d''ascissa intera nel sistema di coordinate #1';
	phrRapPointLibreDansPolygone:P:='#2 punto libero nel poligono #1';
	phrRapPointLibreSurSphere:P:='#2 punto libero sulla sfera #1';

	phrRapPointRepereDroiteUL:P:='#3 punto di ascissa #2 nel sistema di coordinate #1 (unità di lunghezza #4)';
	phrRapPointRepereDroite:P:='#3 punto di ascissa #2 nel sistema di coordinate #1';
	phrRapPointReperePlanUL:P:='#4 punto di coordinate (#2,#3) nel sistema di coordinate #1 (unità di lunghezza #5)';
	phrRapPointReperePlan:P:='#4 punto di coordinate (#2,#3) nel sistema di coordinate #1';
	phrRapPointRepereEspaceUL:P:='#5 punto di coordinate (#2,#3,#4) nel sistema di coordinate #1 (unità di lunghezza #6)';
	phrRapPointRepereEspace:P:='#5 punto di coordinate (#2,#3,#4) nel sistema di coordinate #1';
	phrRapPointSurDemiDroite:P:='#4 punto sulla semiretta #2, distanza all''origine #3 (unità di lunghezza #1)';
	phrRapMilieu:P:='#2 punto mezzo del segmento #1';

	phrRapInterDroitePlan:P:='#3 punto di intersezione della retta #1 e del piano #2';
	phrRapPointInterDroites:P:='#3 punto di intersezione delle rette #1 e #2';
	phrRapUnPointInterDroiteCercle:P:='#4 punto di intersezione #1 della retta #2 e del cerchio #3';
	phrRapUnPointInterDeuxCercles:P:='#4 punto di intersezione #1 dei cerchi #2 e #3';
	phrRapPointInterDroiteCercleAutre:P:='#4 punto di intersezione della retta #1 e del cerchio #2 diverso da #3';
	phrRapPointInterDeuxCerclesAutre:P:='#4 punto di intersezione dei cerchi #1 e #2 diverso da #3';
	phrRapInterDroiteSphere2pts:P:='#4 punto di intersezione #1 della retta #2 e della sfera #3';
	phrRapInterDroiteSphere1pt:P:='#4 punto di intersezione della retta #1 e della sfera #2 diverso da #3';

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
	phrRapPointImageParProjectionOrthogonaleSurDroite:P:='#3 proiezione ortogonale di #2 sulla retta #1';
	phrRapPointImageParHomothetieDeRapportDonneUL:P:='#4 immagine di #3 per l''omotezia di centro #1 e di rapporto #2 (unità di lunghezza #5)';
	phrRapPointImageParHomothetieDeRapportDonne:P:='#4 immagine di #3 per l''omotezia di centro #1 e di rapporto #2';
	phrRapPointImageParHomothetieDonneePar2Points:P:='#5 immagine di #4 per l''omotezia di centro #1 transformando #2 in  #3';
	phrRapPointImageParRotationAxeAngleUL:P:='#5 immagine di #4 per la rotazione di asse #2 e di angolo #3 (#1) (unità di lunghezza #6)';
	phrRapPointImageParRotationAxeAngle:P:='#5 immagine di #4 per la rotazione di asse #2 e di angolo #3 (#1)';
	phrRapPointImageParSymetriePlane:P:='#3 immagine di #2 nella simmetria rispetto al piano #1';
	phrRapPointImageParProjectionOrthogonaleSurPlan:P:='#3 proiezione ortogonale di #2 sul piano #1';
	phrRapParTranslationPointImage:P:='#4 immagine di #3 per la traslazione transformando #1 in #2';
	phrRapPointImageParProjectionSurPlanParallelementADroite:P:='#4 proiezione di #3 sul piano #1 parallelamente alla retta #2';

	phrRapSegment:P:='Segmento #1';
	phrRapDemiDroite:P:='Semiretta #1';
	phrRapDroite:P:='Retta #1';
	phrRapDroiteParallele:P:='#3 retta parallelo a #2 passando per #1';
	phrRapDroitePerpendiculaireAplan:P:='#3 retta perpendicolare al piano #2 passando per #1';
	phrRapDroitePerpendiculaire:P:='#3 retta perpendicolare alla retta #2 passando per #1';
	phrRapDroiteInterPlans:P:='#3 retta di intersezione dei piani #1 e #2';
	phrRapDroitevecteurDirecteurUL:P:='#3 retta passando per #1 e di vettore direttore #2 (unità di lunghezza #4)';
	phrRapDroiteVecteurDirecteur:P:='#3 retta passando per #1 e di vettore direttore #2';
	phrRapBissectrice:P:='#2 bisettrice del angolo #1';
	phrRapDroiteImage:P:='#3 immagine della retta #1 per la trasformazione #2';
	phrRapDroiteAvecRepereUL:P:='#5 retta con sistema di coordinate (#1,#2) graduazione #3 su [#4] (unità di lunghezza #6)';
	phrRapDroiteAvecRepere:P:='#5 retta con sistema di coordinate (#1,#2) graduazione #3 su [#4]';
  phrRapDroiteNommeeDeuxPoints:P:='#2 retta (#1)';
  phrRapDemiDroiteNommee:P:='#3 semiretta di origine #1 passando per #2';
  phrRapSegmentNomme:P:='#2 segmento [#1]';

	phrRapCerclePlanCentrePoint:P:='#4 cerchio di centro #2 passando per #3 nel piano #1';
	phrRapCercleAxePoint:P:='#3 cerchio di asse #1 passando per #2';
	phrRapCercleCirconscrit:P:='#2 cerchio circoscritto al triangolo #1';
	phrRapCercleInscrit:P:='#2 cerchio iscritto nel triangolo #1';
	phrRapCerclePlanCentreRayon:P:='#5 cerchio di centro #3 e di raggio #4 nel piano #2 (unità #1)';
	phrRapInterPlanSphere:P:='#3 sezione della sfera #1 col piano #2';
	phrRapCercleInterSpheres:P:='#3 cerchio di intersezione delle sfere #1 e #2';

	phrRapArcAxeOrigineExtremite:P:='#4 arco di cerchio di asse #1, di origine #2 e di estremità #3';

	phrRapPlanParallele:P:='#3 piano passando per #1 e parallelo al piano #2';
	phrRapPlanPerpendiculaire:P:='#3 piano passando per #1 e perpendicolare alla retta #2';
	phrRapPlanEquationUL:P:='#3 piano di equazione #2 nel sistema di coordinate #1 (unità di lunghezza #4)';
	phrRapPlanEquation:P:='#3 piano di equazione #2 nel sistema di coordinate #1';
	phrRapPlanMediateur:P:='#2 piano mediatore del segmento #1';
	phrRapPlanRepereUL:P:='#4 piano con sistema di coordinate (#1,#2,#3) (unità di lunghezza #5)';
	phrRapPlanRepere:P:='#4 piano con sistema di coordinate (#1,#2,#3)';
	phrRapPlanParalleleA2droites:P:='#4 piano passando per #1 e parallelo alle rette #2 et #3';
	phrRapPlanNommeTroisPoints:P:='#2 piano (#1)';
	phrRapPlanPointDroite:P:='#3 piano definito dal punto #1 e la retta #2';
	phrRapPlanDeuxDroites:P:='#3 piano definito dalle rette #1 e #2';

	phrRapLieuUL:P:='#4 luogo del punto #2, guida #1 (#3 punti) (unità di lunghezza #5)';
	phrRapLieu:P:='#4 luogo del punto #2, guida #1 (#3 punti)';
	phrRapCourbeParametreeUL:P:='#8 curva parametrizzata da X=#3, Y=#4, Z=#5, #2 descrivendo [#6] (#7 punti, sistema di coordinate #1) (unità di lunghezza #9)';
	phrRapCourbeParametree:P:='#8 curva parametrizzata da X=#3, Y=#4, Z=#5, #2 descrivendo [#6] (#7 punti, sistema di coordinate #1)';
	phrRapGrapheFonctionUL:P:='#5 curva definita da Y=#2, X descrivendo [#3] (#4 punti, sistema di coordinate #1) (unità di lunghezza #6)';
	phrRapGrapheFonction:P:='#5 curva definita da Y=#2, X descrivendo [#3] (#4 punti, sistema di coordinate #1)';

  phrRapGrapheFonctionA2variablesUL:P:='#7 grafico di #2 su [#3] x [#5] (#4 x #6 punti, sistema di coordinate #1) (unità di lunghezza #8)';
  phrRapGrapheFonctionA2variables:P:='#7 grafico di #2 su [#3] x [#5] (#4 x #6 punti, sistema di coordinate #1)';
  phrRapLieuA2pilotesUL:P:='#6 luogo del punto #5, guide #1 e #3 (#2 x #4 punti) (unità di lunghezza #7)';
  phrRapLieuA2pilotes:P:='#6 luogo del punto #5, guide #1 e #3 (#2 x #4 punti)';

	phrRapTranslationUL:P:='#2 traslazione di vettore #1 (unità di lunghezza #3)';
	phrRapTranslation:P:='#2 traslazione di vettore #1';
	phrRapComposee:P:='#3 composizione #1 seguita da #2';
	phrRapSymetrieCentrale:P:='#2 simmetria di centro #1';
	phrRapSymetrieAxiale:P:='#2 simmetria di asse #1';
	phrRapSymetriePlane:P:='#2 simmetria rispetto al piano #1';
	phrRapHomothetieDefinieParRapportUL:P:='#3 omotezia di centro #1 e di rapporto #2 (unità di lunghezza #4)';
	phrRapHomothetieDefinieParRapport:P:='#3 omotezia di centro #1 e di rapporto #2';
	phrRapHomothetieDefinieParImage:P:='#4 omotezia di centro #1 trasformando #2 en #3';
	phrRapRotAngleNumUL:P:='#4 rotazione di asse #2 e di angolo #3 (#1) (unità di lunghezza #5)';
	phrRapRotAngleNum:P:='#4 rotazione di asse #2 e di angolo #3 (#1)';
	phrRapRotAxePointImage:P:='#4 rotazione di asse #1 e i punti #2 et #3';
	phrRapTranslationPointImage:P:='#3 traslazione trasformando #1 en #2';

	phrRapComDessin:P:='#3 (tasto #2) disegno intero di #1';
	phrRapComDessinParEtapes:P:='#3 (tasto #2) disegno a tappe di #1';
	phrRapComAleatoire:P:='#3 (tasto #2) assegnazione aleatoria di #1';
	phrRapComPosition:P:='#3 (tasto #2) posizione memorizzata di #1';
	phrRapComVueMemorisee:P:='#2 (tasto #1) vista memorizzata';
	phrRapComPlanDeFace:P:='#4 (tasto #3) vista frontale del piano #1 in #2 tappa(e)';
	phrRapComRotationRelativeUL:P:='#5 (tasto #4) rotazione relativa di angolo #3 (#1) diretta da #2 (unità di lunghezza #6)';
	phrRapComRotationRelative:P:='#5 (tasto #4) rotazione relativa di angolo #3 (#1) diretta da #2';
	phrRapComRotationAbsolueUL:P:='#7 (tasto #6) rotazione assoluta di angolo #5 (#1) diretta da (#2,#3,#4) (unità di lunghezza #8)';
	phrRapComRotationAbsolue:P:='#7 (tasto #6) rotazione assoluta di angolo #5 (#1) diretta da (#2,#3,#4)';
	phrRapComTrace:P:='#3 (tasto #2) tenere traccia di #1';
	phrRapComTraceALaDemande:P:='#3 (tasto #2) tenere traccia a richiesta di #1';
	phrRapComSelection:P:='#3 (tasto #2) selezione di #1 per guida alla tastiera';
	phrRapComAffectation:P:='#4 (tasto #3) valore(i) di #2 assegnato(i) a #1';
	phrRapComRepetitionUL:P:='#5 (tasto #4) ripetere #2 volte: #1 (intervallo #3 ms) (unità di lunghezza #6)';
	phrRapComRepetition:P:='#5 (tasto #4) ripetere #2 volte: #1 (intervallo #3 ms)';
	phrRapComNettoyageTraces:P:='#2 (tasto #1) lasciare il modo traccia';
	phrRapComCreationIterative:P:='#5 (tasto #4) iterazione: #1 cambiando #2 rispettivamente con #3';
	phrRapComProjectionOblique:P:='#4 (tasto #3) proiezione obliqua di parametri #1, #2';
	phrRapComProjectionObliqueUL:P:='#4 (tasto #3) proiezione obliqua di parametri #1, #2 (unità di lunghezza #5)';
  phrRapComTableauDeValeurs:P:='#6 (tasto #5) tabella dei valori di #1 in funzione di #2 (passo #3) (#4 righe)';

	phrRapCalDistancePointPlan:P:='#4 distanza del punto #2 al piano #3 (unità di lunghezza #1)';
	phrRapCalDistancePointDroite:P:='#4 distanza del punto #2 alla retta #3 (unità di lunghezza #1)';
	phrRapCalRayonCercle:P:='#3 raggio di #2 (unità di lunghezza #1)';
	phrrapCalVolumeSolide:P:='#3 volume del solido #2 (unità di lunghezza #1)';
	phrRapCalAngleGeometrique:P:='#3 misura del angolo geometrico #2 in #1';
	phrRapCalAireConvexe:P:='#3 area del convesso #2 (unità di lunghezza #1)';
	phrRapCalAireTriangle:P:='#3 area del triangolo #2 (unità di lunghezza #1)';
	phrRapCalAbscissePointSurDroite:P:='#3 ascissa di #1 nel sistema di coordinate #2';
	phrRapCalAbscissePoint:P:='#3 ascissa del punto #2 (sistema di coordinate #1)';
	phrRapCalOrdonneePoint:P:='#3 ordinata del punto #2 (sistema di coordinate #1)';
	phrRapCalCotePoint:P:='#3 quota del punto #2 (sistema di coordinate #1)';
	phrRapCalAbscisseVecteurUL:P:='#3 ascissa del vettore #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapCalAbscisseVecteur:P:='#3 ascissa del vettore #2 (sistema di coordinate #1)';
	phrRapCalOrdonneeVecteurUL:P:='#3 ordinata del vettore #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapCalOrdonneeVecteur:P:='#3 ordinata del vettore #2 (sistema di coordinate #1)';
	phrRapCalCoteVecteurUL:P:='#3 quota del vettore #2 (sistema di coordinate #1) (unità di lunghezza #4)';
	phrRapCalCoteVecteur:P:='#3 quota del vettore #2 (sistema di coordinate #1)';
	phrRapPerimetrePolygone:P:='#3 perimetro del poligono #2 (unità di lunghezza #1)';

	phrRapRepereUL:P:='#5 sistema di coordinate (#1,#2,#3,#4) (unità di lunghezza #6)';
	phrRapRepere:P:='#5 sistema di coordinate (#1,#2,#3,#4)';
	phrRapUniteDeLongueurUL:P:='#2 unità di lunghezza (vettore unitario #1) (unità di lunghezzar #3)';
	phrRapUniteDeLongueur:P:='#2 unità di lunghezza (vettore unitario #1)';
	phrRapVecteurRepere:P:='#5 (#2,#3,#4) (sistema di coordinate #1)';
  phrRapFonction3varUL:P:='#5 funzione:(#1,#2,#3)|->#4 (unità di lunghezza #6)';
	phrRapFonction3var:P:='#5 funzione: (#1,#2,#3)|->#4';
  phrRapFonction2varUL:P:='#4 funzione:(#1,#2)|->#3 (unità di lunghezza #5)';
	phrRapFonction2var:P:='#4 funzione: (#1,#2)|->#3';
	phrRapFonctionUL:P:='#3 funzione:#1|->#2 (unità di lunghezza #4)';
	phrRapFonction:P:='#3 funzione: #1|->#2';
  phrRapFonctionDefinieParValeurs:P:='#2 funzione definita per valori (#1 interpolazione)';
	phrRapPolygoneConvexeDefiniParSommets:P:='#2 poligono convesso di vertici #1';
	phrRapPolygoneImage:P:='#3 immagine del poligono #1 per la trasformazione #2';
	phrRapPolygoneRegulierUL:P:='#4 poligono regolare di asse #1, di vertice #2, con #3 lati (unità di lunghezza #5)';
	phrRapPolygoneRegulier:P:='#4 poligono regolare di asse #1, di vertice #2, con #3 lati';
	phrRapPolygoneEnveloppe:P:='#2 poligono involucro convesso di #1';
	phrRapPolyedreConvexe:P:='#2 poliedro convesso di vertici #1';
	phrRapInterPolyedreDemiEspace:P:='#4 intersezione del poliedro #3 e du demi-espace (#1,#2)';
	phrRapInterPolyedres:P:='#3 intersezione dei poliedri #1 e #2';
	phrRapPolyedreImage:P:='#3 immagine del poliedro #1 per la trasformazione #2';
	phrRapSectionPlanPolyedre:P:='#3 sezione del poliedro #1 per il piano #2';
	phrRapPrismeRegulier:P:='#6 prisma regolare di asse #2, altezza #3, base di vertici #4 con #5 lati (unità di lunghezza #1)';
	phrRapPyramideReguliere:P:='#6 piramide regolare di asse #2, altezza #3, base di vertici #4 con #5 lati (unità di lunghezza #1)';
	phrRapPolyedreEnveloppe:P:='#2 poliedro involucro convesso di #1';
	phrRapSphereCentreRayon:P:='#4 sfera di centro #2 e di raggio #3 (unità di lunghezza #1)';
	phrRapPatronPolyedreUL:P:='#3 sagoma del poliedro #1, coefficiento di apertura #2 (unità di lunghezza #4)';
	phrRapPatronPolyedre:P:='#3 sagoma del poliedro #1, coefficiento di apertura #2';
	phrRapCylindreAxeRayon:P:='#4 cilindre di raggio #3 e di asse le segmento #2 (unità di lunghezza #1)';
	phrRapCone:P:='#5 cono di vertice #2 e di base di centro #3 e di raggio #4 (unità di lunghezza #1)';
	phrRapTroncDeCone:P:='#6 cono troncato di basi (#2, #3) e (#4, #5) (unità di lunghezza #1)';
	phrRapCalotteSpherique:P:='#4 intersezione della sfera #3 e del semispazio (#1,#2)';

	phrRapVariableEntiereUL:P:='#2 intero libero di [#1] (unità di lunghezza #3)';
	phrRapVariableEntiere:P:='#2 intero libero di [#1]';
	phrRapVariableReelleUL:P:='#2 reale libero di [#1] (unità di lunghezza #3)';
	phrRapVariableReelle:P:='#2 reale libero di [#1]';
	phrRapVariableEntiereLibre:P:='#1 intero libero';
	phrRapVariableReelleLibre:P:='#1 reale libero';

	phrRapSuiteRecurrenteDordre2UL:P:='#5 successione  definita a partire di #1 per #4 e i primi termini #2 et #3 (unità di lunghezza #6)';
	phrRapSuiteRecurrenteDordre2:P:='#5 successione  definita a partire di #1 per #4 e i primi termini #2 et #3';
	phrRapSuiteRecurrenteDordre1UL:P:='#4 successione  definita a partire di #1 per #3 e il primo termine #2 (unità di lunghezza #5)';
	phrRapSuiteRecurrenteDordre1:P:='#4 successione  definita a partire di #1 per #3 e il primo termine #2';
	phrRapSuiteNonRecurrenteUL:P:='#3 successione  definita a partire di #1 per #2 (unità di lunghezza #4)';
	phrRapSuiteNonRecurrente:P:='#3 successione  definita a partire di #1 per #2';
  phrRapIndicePremierNul:P:='#2 indice del primo termine nullo della successione  #1';

	phrRapAffichageScalaireDejaDefini:P:='#3 visualizzazione del scalare #1 (#2 decimali)';
	phrRapAffichageLongueurSegment:P:='#4 visualizzazione della lunghezza del segmento #2 (unità #1) (#3 decimali)';
	phrRapAffichageCoordonneesPoint:P:='#4 visualizzazione delle coordinate del punto #2 (sistema di coordinate #1) (#3 decimali)';
	phrRapAffichageEquationPlan:P:='#4 visualizzazione di un equazione del piano #2 (sistema di coordinate #1) (#3 decimali)';
  phrRapAffichageTexte:P:='#2 visualizzazione del testo: #1';

	phrRapVecteurRepereUL:P:='#5 (#2,#3,#4) (sistema di coordinate #1) (unità di lunghezza #6)';
	phrRapCalculAlgebriqueUL:P:='#2 = #1 (unità di lunghezza #3)';
	phrRapCalculAlgebrique:P:='#2 = #1';

	phrRapPointo:P:='#1 origine del sistema di coordinate #2';
	phrRapDroiteox:P:='#1 asse delle ascisse di #2';
	phrRapDroiteoy:P:='#1 asse delle ordinate di #2';
	phrRapDroiteoz:P:='#1 asse delle quota #2';
	phrRapRepereRxyz:P:='#1 sistema di coordinate ortonormale diretto';
	phrRapVecteuri:P:='#1 primo vettore della base di #2';
	phrRapVecteurj:P:='#1 secondo vettore della base di #2';
	phrRapVecteurk:P:='#1 terzo vettore della base di #2';
	phrRapUnite:P:='#1 unità di lunghezza legata al sistema di coordinate #2';
	phrRapTime:P:='#1 rappresenta l''ora (in secondi)';
	phrRapIndisponible:P:='(*) guida vietata';
	phrRapNonValide:P:='xx oggetto attualmente non valido';
	phrRapTitre:P:=' : Riassunto degi oggetti';

  phrRapPointDonne:P:='#1 punto dato';
  phrRapDroiteDonnee :P:='#1 retta data';
	phrRapDemiDroiteDonnee:P:='#1 semiretta data';
	phrRapCercleDonne:P:='#1 cerchio dato';
  phrRapArcDonne:P:='#1 arco dato';
	phrRapReelDonne:P:='#1 reale dato';
	phrRapVecteurDonne:P:='#1 vettore dato';
	phrRapRepereDonne:P:='#1 sistema di coordinate dato';
	phrRapUniteDeLongueurDonnee:P:='#1 unità di lunghezza data';
  phrRapBisUniteDeLongueurDonnee:P:='#1 unità di lunghezza data';
	phrRapTransformationDonnee:P:='#1 trasformazione data';
  phrRapFonctionDonnee :P:='#1 funzione data';
  phrRapSuiteDonnee :P:='#1 successione  data';
  phrRapVariableMuette:P:='#1 variabile muta';
  phrRapFonction2VariablesDonnee :P:='#1 funzione di 2 variabili data';
  phrRapFonction3VariablesDonnee :P:='#1 funzione di 3 variabili data';
  phrRapPlanDonne :P:='#1 piano dato';
  phrRapPolyedreDonne :P:='#1 poliedro dato';
  phrRapSphereDonnee :P:='#1 sfera data';
  phrRapConeDonne :P:='#1 cono dato';
  phrRapCylindreDonne :P:='#1 cilindre dato';
  phrRapTroncDeConeDonne :P:='#1 cono troncato dato';
  phrRapPolygoneConvexeDonne :P:='#1 poligono convesso dato';
  phrRapSegmentDonne:P:='#1 segmento dato';

	phrObjetLibre1param:P:='Oggetto libero #1, parametro: #2';
	phrObjetLibre2param:P:='Oggetto libero #1, parametri: #2, #3';
	phrObjetLibre3param:P:='Oggetto libero #1, parametri: #2, #3, #4';
	phrObjetLibrevaleur:P:='Oggetto libero #1, valore: #2';
	phrObjetDessinable:P:='Disegno di #1: #2';
	phrUxyzParRapportAFenetre:P:='Uxyz rispetto alla più piccola dimensione della finestra: #1';
	phrOrientationRxyz:P:='Rotazione di Rxyz: verticale: #1 orizzontale: #2 frontale: #3';
	phrPositionRxyz:P:='Parametri di posizione di Rxyz: #1, #2';
	phrNumeroVersion:P:='Numero di versione: #1';
	phrTitre:P:='Titolo: #1';
	phrLibreActif:P:='Oggetto libero attivo alla tastiera: #1';
	phrHauteurZoneAffichage:P:='Altezza della zona di vizualizzazione: #1';
	phrObjetsLibresBloques:P:='Oggetti liberi bloccati: #1';
	phrObjetsAccesInterdit:P:='Oggetti di accesso vietato: #1';
	phrObjetsProteges:P:='Oggetti protetti: #1';
	phrDessinLimite:P:='Disegni limitati al convesso #1: #2';
	phrPilotageEnBoucle:P:='Guida ripetuta per: #1';
	phrAffichageEnGrosCaracteres:P:='Visualizzazione in caratteri grossi';
	phrNomDesPointsNonAffiches:P:='Nomi dei punti visibili';
	phrPositionDeLAffichage:P:='Posizione della vizualizzazione #1: (#2,#3)';
	phrParametresComPosition:P:='Parametri per #1: #2';
	phrCommentaire:P:='Commenti';
	phrOptionsInterdites:P:='Opzioni vietate: #1';
	phrPasDePilotage:P:='Passo di guida alla tastiera di #1: #2 (#3)';
	phrDelaiDeMiseAlheure:P:='Ora aggiornata ogni #1 ms';
	phrRepereParDefaut:P:='Sistema di coordinate predefinito: #1';
	phrUniteDeLongueurParDefaut:P:='Unità di lunghezza predefinita: #1';
	phrAnglesEnDegresParDefaut:P:='Misura degli angoli in gradi predefinita';
	phrChangementDeCadrageInterdit:P:='Cambio di quadri vietato';
	phrFilDeFer:P:='Figura in filo di ferro';
	phrPartiesCacheesEnPointille:P:='Parte nascoste trattegiate';
	phrRepereRxyzAffiche:P:='Sistema di coordinate Rxyz visibile';
	phrLimiteImage:P:='Doppio quadro delimitando l''immagine (stampa o copia) : (#1 , #2) >> (#3 , #4) rispetto alla finestra';
	phrParametresImpression:P:='Parametri di stampa : #1, #2 uguale a #3 mm';
	phrParametresCopieAjustee:P:='Parametri di copia aggiustata : #1, #2 uguale a #3 mm';
	phrProjectionOblique:P:='Proiezione obliqua';
	phrParametresProjection:P:='Parametri di proiezione: #1, #2';
	phrPlanDeFaceParDefaut:P:='Piano frontale predefinito: #1 in #2 tappe';
	phrPlanIsoleParDefaut:P:='Piano #1 isolato predefinito';
	phrPlanIsole:P:='Piano #1 isolato';
	phrPlanDeFaceMaintenu:P:='Piano frontale tenuto di fronte';
	phrFinDeLaFigure:P:='Fine della figura';
	phrChangementDeVueInterdit:P:='Cambio di vista vietato';
  phrParametresLimiteImage:P:='Parametri del doppio quadro delimitando  l''immagine : #1, #2 uguale  a #3 mm';
  phrSelectionTrace:P:='Selezione per traccia: #1';
  phrSuiteSelectionTrace:P:='Selezione per traccia (continua): #1';
  phrValeursPour:P:='Valori per #1: #2';
  phrPrefCopieImpression:P:='Preferenze per la stampa o la copia aggiustata :';
	phrLargeurParDefaut:P:='Unità di referenza : #1 uguale a #2 mm';
	phrTypeDeCopieParDefaut:P:='Tipo di copia : #1';

{#pragma Phrases liées aux prototypes}
	phrDebutDe:P:='Inizio di #1';
	phrFinDe:P:='Fine di #1';
	phrDescriptionInterface:P:='Descrizione dell''interfaccia';

{phrases programmeur devant être écrites initialement dans le texte}
  phrProtegerSaufRedefinition:P:='Proteggere #1 eccetto una ri-definizione';
  phrObjetsARappelLimite:P:='Oggetti protetti con riassunto limitato: #1';
  phrExportationInterdite:P:='Esportazione vietata';
  phrPointLibreColle:P:='Il punto #1 deve coincidere con il punto #2';
  phrCouleurDeFond:P:='Colore del fondo: #1';
	phrInterdireCreationDesHS:P:='proibire la creazione di oggetti non validi';
	phrAutoriserCreationDesHS:P:='Autorizzare la creazione di oggetti non validi';
	phrDemarrerAffichageEnGrosCaracteres:P:='Avviare con il display in caratteri grandi';
	phrDemarrerModeTrace:P:='Avviare en modo traccia';
	phrDemarrerModeTraceALaDemande:P:='Avviare en modo traccia su richiesta';
	phrDemarrerExecuterCommande:P:='Avviare eseguendo #1 volte il (o i ) comando(i) associato(i) al tasto #2';
	phrDemarrerExecuterCommandeNom:P:='Avviare eseguendo #1 volte i  comandi';
	phrDemarrerTempsActif:P:='Avviare col tempo attivo';
	phrDemarrerEnAffichantLeCommentaire:P:='Avviare con i commenti visibili';
  phrPrototypePriveDeMenu:P:='Prototipo non accessibile via il menu';

{phrases utiles seulement en programmation extérieure}
	phrSupprimer:P:='Sopprimere #1';
	phrAutoriserAcces:P:='Autorizzare accesso a #1';
	phrDeproteger:P:='Togliere la protezione a #1';
	phrDebloquer:P:='Togliere il blocco a #1';
	phrRenommer:P:='Rinominare #1: #2';
	phrAffecterVariableNumerique:P:='Assegnare la variabile numerica #1, valore: #2';
	phrAffecterPointSurPoint:P:='Assegnare il punto libero #1, valore: #2';
	phrAffecterPointparCoordonnees:P:='Assegnare il punto libero #1, coordinate: (#2,#3,#4) nel sistema di coordinate #5';
	phrHistorique:P:='Storico';
	phrAutoriserPiloter:P:='Autorizzare guida #1';
	phrModeTrace:P:='Modo traccia';
	phrModeTraceALaDemande:P:='Modo traccia su richiesta';
	phrSortirModeTrace:P:='Uscire del modo traccia';
	phrAnnulerAnnuler:P:='Annulare Annulare';
	phrAnnuler:P:='Annulare';
	phrExecuterCommande:P:='Eseguire #1 volte il (o i ) comando(i) associato(i) al tasto #2';
 	phrExecuterCommandeNom :P:='Eseguire #1 volte  i  comandi  #2';
	phrImportationActive:P:='Importazione attiva';
	phrImportationInactive:P:='Importazione inattiva';
	phrChangementDeCadrageAutorise:P:='Cambiamento d''inquadatratura autorizzato';
	phrDessiner:P:='Disegnare #1';
	phrGommer:P:='Cancellare #1';
	phrAutoriserOptions:P:='Autorizzare le opzioni : #1';
	phrMettrePlanDeFace:P:='Vista frontale del piano #1 in  #2 tappe';
	phrNePlusIsolerUnPlan:P:='Non isolare più un piano';
	phrProjectionOrthogonale:P:='Proiezione ortogonale';
	phrModeOpaque:P:='Modo opaco';
	phrRepereRxyzNonAffiche:P:='Sistema di coordinate Rxyz non affiché';
	phrPasDeRotationClavier:P:='Passo della rotazione alla tastiera in gradi: #1';
	phrPlanDeFaceNonMaintenuDeFace:P:='Piano frontale non più tenuto frontalmente';
	phrModeOpaqueAvecPointille:P:='Modo trattegiato';
	phrNomDesPointsAffiches:P:='Nome dei punti visibili';
	phrExportationAutorisee:P:='Esportazione autorizzata';
	phrTempsActif:P:='Tempo attivo';
	phrTempsInactif:P:='Tempo inattivo';
	phrChangementDeVueAutorise:P:='Cambiamento di vista autorizzato';
	phrImportationRotationsActive:P:='Importazione delle rotazioni di Rxyz attiva';
	phrImportationRotationsInactive:P:='Importazione delle rotazioni di Rxyz inattiva';
	phrExportationRotationsActive:P:='Esportazione delle rotazioni di Rxyz attiva';
	phrExportationRotationsInactive:P:='Esportazione delle rotazioni di Rxyz inattiva';
  phrSupprimerAntecedents:P:='Sopprimere per #1 le immagini di: #2';
  phrChangerDessin:P:='Cambiare il disegno di #1,';

{#pragma phrases pour fourniture de texte}
  phrTexteFigure:P:='Testo della figura';
  phrLigneCreation:P:='Frase di creazione di #1';
  phrLigneCreationAuDelaDe:P:='Frasi di creazione al di là di #1';
  phrDernierLibreBouge:P:='Nome del ultimo oggetto libero spostato';
	phrNomPilotableAuClavier:P:='Nome del oggetto guidabile alla tastiera';

  phrBisObjetDessinable:P:='Oggetto disegnabile #1, particolarità: #2';
	phrBisSphere:P:='#4 sfera di centro #2 e di raggio #3 (unità #1)';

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
	MotMarqueNonDessinee:P:='contrassegno non disegnato';
	MotNomNonDessine:P:='Nome non disegnato';
	MotTirete:P:='trattegiato';
	MotTraitEpais:P:='tratto spesso';
	MotNonGradue:P:='non graduato';
	MotChiffre:P:='con contrassegni numerici';
	MotQuadrille:P:='con quadrettatura';
	MotOpaque:P:='opaco';
	MothHorizontal:P:='tratteggi orizzontali';
	MothVertical:P:='tratteggi verticali';
	MothDiagonal:P:='tratteggi diagonali';
	MothDiagonalInverse:P:='tratteggi diagonali inversi';
	MotNonDessine:P:='non disegnati';
	MotPointsLies:P:='punti legati';
	MotEspace:P:='Spazio';
	MotDegre:P:='grado';
	MotRadian:P:='radiante';
	MotModifiable:P:='modificabile';
	MotNonModifiable:P:='non modificabile';
	MotRelatifFenetre:P:='/ finestra';
	MotRelatifArc:P:='/ arco';
	MotRelatifCercle:P:='/ cerchio';
	MotRelatifSegment:P:='/ segmento';
	MotRelatifRepereDemiDroite:P:='/ sistema di coordinate della semiretta';
	MotRelatifUxyz:P:='/ Uxyz';
	MotEnBoucle:P:='con riavvolgimento';
	MotRelatifRepereDroite:P:='/ sistema di coordinate della retta';
	MotOuvert:P:='aperto';
	MotFerme:P:='chiuso';
	MotDessine:P:='disegnato';
	MotPointsNonLies:P:='punti non legati';
	MotPointsFins:P:='punti fini';
	MotMarqueFine:P:='contrassegno fine';
	MotMarqueEpaisse:P:='contrassegno spesso';
	motNomAuDessus:P:='Nome al di sopra';
	motNomAuDessous:P:='Nome al di sotto';
	motNomAdroite:P:='Nome a destra';
	motNomAgauche:P:='Nome a sinistra';
	motLargeurImage:P:='larghezza del immagine';
	motUniteUxyz:P:='unità di lunghezza Uxyz';
	MotNoirEtBlanc:P:='nero e bianco';
	MotCouleur:P:='colore';
	MotPoint:P:='punto';
	MotDemiDroite:P:='semiretta';
	MotDroite:P:='retta';
	MotSegment:P:='segmento';
	MotCourbe:P:='curva';
	MotCercle:P:='cerchio';
	MotArc:P:='arco di cerchio';
	MotRepere:P:='sistema di coordinate';
	MotNombreReel:P:='numero reale';
	Motvecteur:P:='vettore';
	MotFonction:P:='funzione';
	MotTransformation:P:='trasformazione';
	MotPlan:P:='piano';
	MotPolygoneConvexe:P:='poligono convesso';
  MotAffichage:P:='visualizzazione';
  MotSphere:P:='sfera';
  MotCone:P:='cono';
  MotAvec:P:='con';
  MotSans:P:='senza';
  MotTroncDeCone:P:='tronco di cono';
  MotCylindre:P:='cilindro';
  MotPolyedreConvexe:P:='poliedro convesso';
  MotSuite:P:='successione';
  MotMain:P:='mano';
  MotUniteDeLongueur:P:='unità di lunghezza';
  MotCommande:P:='comando';
  MotFonctionA2Variables:P:='funzione di 2 variabili';
  MotFonctionA3Variables:P:='funzione di 3 variabili';
  MotPatronPolyedre:P:='sagoma di poliedro';
  MotCalotteSpherique:P:='calotta sferica';{PS actuellement inutilisé}
  MotVectoriseCouleur:P:='vettorizzata a colore';{type de copie :}
  MotVectoriseNoirEtBlanc:P:='vettorizzata in bianco e nero';{type de copie :}
  MotPointParPointCouleur:P:='punto per punto a coloro';{type de copie :}
  MotPointLiePilote1:P:='curve di livello del primo parametro';
  MotPointLiePilote2:P:='curve di livello del secondo parametro';
{
#pragma  *****************************************
#pragma  ***  TABLE DE CHAINES POUR LES MENUS  ***
#pragma  *****************************************
}
	cm_Creer:P:='&Creare';
		cm_Point:P:='&Punto';
			cm_PointMobile:P:='&Punto libero';
				cm_PointLibre:P:='Nello spazio';
				cm_PointACoordonneesEntieres:P:='Con coordinate  &intere';
				cm_PointMobileSurSegment:P:='In un &segmento';
				cm_PointMobileSurdemiDroite:P:='In una se&miretta';
				cm_PointMobileSurDroite:P:='In una &retta';
				cm_PointMobileSurCercle:P:='In un ce&rchio';
				cm_PointMobileSurArc:P:='In un &arco';
				cm_PointaAbscisseEntiere:P:='Con a&scissa intera';
				cm_PointMobileDansPlan:P:='In un &piano';
				cm_pointLibreDansPolygone:P:='In un pol&igono';
				cm_pointLibreSurSphere:P:='In un sf&era';
			cm_pointRepere:P:='Punto con &coordinate';
				cm_pointRepereEspace:P:='Nello &spazio';
				cm_PointReperedansPlan:P:='In un &piano';
				cm_PointRepereSurDroite:P:='In una &retta';
				cm_PointRepereSurDemiDroite:P:='In una s&emiretta';
			cm_InterDroites:P:='&Intersezione 2 rette';
			cm_interDroitePlan:P:='Intersezione retta-piano';
			cm_InterDroiteCercle:P:='I&ntersezione retta-cerchio';{sous-menu dans les GPchaines}
			cm_InterCercles:P:='In&tersezione 2 cerchi';{sous-menu dans les GPchaines}
			cm_InterDroiteSphere:P:='Intersezione retta-&sfera';
				cm_InterDroiteSphere2pts:P:='&2 punti';
				cm_InterDroiteSphere1pt:P:='&Secondo punto';
			cm_Milieu:P:='Punto &medio';
			cm_Centre:P:='&Centro (varii)';{sous-menu dans les GPchaines}
			cm_Barycentre:P:='&Baricentro';
			cm_Transformes:P:='P&unto immagine per';
				cm_ParPredefinie:P:='&Trasformazione già creata';
				cm_ParSymetrieAxiale:P:='Simmetria rispetto ad un &asse';
				cm_ParSymetrieCentrale:P:='Simmetria &centrale';
				cm_ParTranslation:P:='Traslazione (&vettore)';
				cm_ParTranslationPointImage:P:='Tra&slazione (punto-immagine)';
				cm_parRotationAxeAngle:P:='&Rotazione (asse-angolo)';
				cm_ParHomRapport:P:='&Omotezia (centro-rapporto)';
				cm_ParHomImage:P:='Omotezia (centro-punto-immagine)';
				cm_ParSymetriePlane:P:='Simmetria rispetto ad un piano';
				cm_ParProjectionOrthogonaleSurPlan:P:='Pro&iezione ortogonale su un piano';
				cm_ParProjectionOrthogonaleSurDroite:P:='Proiezione ortogonale su una &retta';
        cm_parProjectionSurPlanParallelementADroite:P:='Proiezione su piano parallelamente ad una retta';
{#pragma -----------------------------------------------------------}
		cm_Ligne:P:='L&inea';
			cm_Droite:P:='&Retta(e)';
				cm_Droites2pts:P:='Definite da &2 punti';
				cm_Parallele:P:='&Parallela';
				cm_droitePerpendiculaireAplan:P:='Perpe&ndicolare a un piano';
				cm_droitePerpendiculaireAdroite:P:='Perpendicolare a una &retta';
				cm_droiteInterPlans:P:='I&ntersezione di 2 piani';
				cm_Bissectrice:P:='&Bissettrice';
				cm_DroiteImage:P:='&Immagine di una retta';
				cm_DroiteVecteurDirecteur:P:='Punto e &vettore direttore';
				cm_DroiteAvecRepere:P:='Con un &sistema di coordinate';
        cm_droiteNommeeDeuxPoints:P:='Con &nome, definita per 2 punti';
      cm_DemiDroite:P:='Se&miretta(s)';{sous-menu dans les GPchaines}
      cm_segment:P:='&Segmento(i)';{sous-menu dans les GPchaines}
			cm_polygoneGE:P:='&Poligono convesso';
				cm_PolygoneConvexeParSommets:P:='&Definito da i vertici';
				cm_sectionPlanPolyedre:P:='&Sezione di un poliedro con un piano';
				cm_polygoneImage:P:='&Immagine di un poligono';
				cm_polygoneRegulier:P:='Poligono &regolare';
				cm_polygoneEnveloppe:P:='&Involucro convesso';
			cm_Cercle:P:='&Cerchio';
				cm_CerPlanCentreRayon:P:='Definito con piano, centro e &raggio';
				cm_cerAxePoint:P:='Definito con asse e punto';
				cm_CerPlancentrePoint:P:='Definito con piano, centro e &punto';
				cm_CerCirconscrit:P:='&Circoscritto';
				cm_CerInscrit:P:='&Iscritto';
				cm_interPlanSphere:P:='&Sezione di une sfera con un piano';
				cm_cercleInterSpheres:P:='I&ntersezione di 2 sfere';
			cm_ArcAxeOrigineExtremite:P:='&Arco di cerchio';
			cm_Courbe:P:='C&urva';
				cm_courbeParametree:P:='&Curva parametrata';
				cm_CourbeLieu:P:='&Lieu di un punto';
				cm_grapheFonction:P:='&Grafico di une funzione';
      cm_maillage:P:='&Maglia';
      	cm_grapheFonctionA2variables:P:='&Grafico di una funzione con 2 variabili';
        cm_lieuA2pilotes:P:='&Luogo di un punto con 2 guide';
{#pragma -----------------------------------------------------------}
	cm_Plan:P:='P&iano';
		cm_PlanParallele:P:='&Parallela ad un piano';
		cm_PlanPerpendiculaire:P:='P&erpendicolare ad una retta';
		cm_PlanMediateur:P:='&Mediatore';
		cm_planEquation:P:='&Definito da un equazione';
		cm_planRepere:P:='Con un &sistema di coordinate';
		cm_planParalleleA2droites:P:='Para&llela a due rette';
		cm_planNommeTroisPoints:P:='Con &Nome,  definito da tre punti';
		cm_planPointdroite:P:='Definito da &un punto e una retta';
		cm_planDeuxDroites:P:='Definito da &due rette';
{#pragma -----------------------------------------------------------}
	cm_Transformation:P:='&Trasformazione';
		cm_SymetriePlane:P:='Simmetria rispetto ad un &piano';
		cm_SymetrieAxiale:P:='Simmetria &assiale';
		cm_SymetrieCentrale:P:='Simmetria &centrale';
		cm_Translation:P:='&Traslazione (vettore)';
		cm_TranslationPointImage:P:='Tra&slazione (punto-immagine)';
		cm_RotAngleNum:P:='&Rotazione (asse-angolo)';
		cm_RotAxePointImage:P:='Rotazione (asse &e 2 punti)';
		cm_HomothetieDefinieParRapport:P:='&Omotezia (centro-rapporto)';
		cm_HomothetieDefinieParImage:P:='O&motezia (centro-punto-immagine)';
		cm_Composee:P:='Com&posta di 2 trasformazioni';
{#pragma -----------------------------------------------------------}
		cm_Numerique:P:='&Numerico';
			cm_VariableEntiere:P:='Variabile &intera libera in un intervallo';
			cm_VariableReelle:P:='Variabile &reale libera in un intervallo';
			cm_VariableEntierelibre:P:='Variabile i&ntera libera';
			cm_VariableReelleLibre:P:='Variabile r&eale libera';
			cm_CalculGeometrique:P:='Calcolo &geometrico';
				cm_CalRayonCercle:P:='&Raggio di un cerchio';
				cm_CalAireTriangle:P:='Area di un &triangolo';
				cm_CalDistancePointDroite:P:='Distanza di un punto ad une &retta';
				cm_CalDistancePointPlan:P:='D&istanza di un punto ad un piano';
				cm_CalAireConvexe:P:='Area di un conve&sso';
				cm_CalAngleGeometrique:P:='Angolo &geometrico';
				cm_CalVolumeSolide:P:='&Volume di un solido';
				cm_CalAbscissePointSurDroite:P:='&Ascissa di un punto su une retta';
				cm_CalAbscissePointEspace:P:='A&scissa di un punto nello spazio';
				cm_CalOrdonneePointEspace:P:='&Ordinata di un punto nello spazio';
				cm_calCotePointEspace:P:='&quota di un punto nello spazio';
				cm_CalAbscisseVecteur:P:='Ab&scissa di un vettore';
				cm_CalOrdonneeVecteur:P:='Ordi&nata di un vettore';
				cm_CalCoteVecteur:P:='quota di &un vettore';
				cm_perimetrePolygone:P:='&Perimetro di un poligono';
			cm_CalculAlgebrique:P:='Calcolo &algebrico';
      cm_fonction:P:='&Funzione numerica';{sous-menu dans les GPchaines}
			cm_suiteNonRecurrente:P:='&Successione non ricorrente';
			cm_suiteRecurrenteDordre1:P:='Successione ricotrente del &primo ordine';
			cm_suiteRecurrenteDordre2:P:='Successione ricorrente del &secondo ordine';
      cm_indicePremierNul:P:='&Indice del primo termine nullo di una successione';
{#pragma -----------------------------------------------------------}
		cm_Repere:P:='&Sistema di coordinate';
		cm_UniteDeLongueur:P:='&Unità  di lunghezza';
		cm_Vecteur:P:='&Vettore';
			cm_Calculvectoriel:P:='&Espressione vettoriale';
			cm_VecteurRepere:P:='Dato da le sue &coordinate';
{#pragma -----------------------------------------------------------}
		cm_solide:P:='&Solido';
			cm_polyedre:P:='&Poliedro convesso';
				cm_polyedreConvexe:P:='&Definito da i vertici';
				cm_InterPolyedreDemiEspace:P:='Intersezione poliedro/semi&spazio';
				cm_InterPolyedres:P:='Inter&sezione di due poliedri';
				cm_polyedreImage:P:='& di un poliedro';
				cm_prismeRegulier:P:='&Prismo regolare';
				cm_pyramideReguliere:P:='P&iramide regolare';
				cm_polyedreEnveloppe:P:='Invo&lucro convesso';
			cm_sphereCentreRayon:P:='&Sfera';
			cm_cylindreAxeRayon:P:='C&ilindro';
			cm_cone:P:='&Cono';
			cm_troncDeCone:P:='&Tronco di Cono';
			cm_calotteSpherique:P:='Ca&lotta sferica';
			cm_patronPolyedre:P:='S&viluppo di un poliedro';
{#pragma -----------------------------------------------------------}
		cm_Affichage:P:='&Visualizzazione';
			cm_F9ScalaireDejaDefini:P:='&Variabile numerico esistente';
			cm_affichageLongueurSegment:P:='&Lunghezza di un segmento';
			cm_F9CoordonneesPoint:P:='&Coordinate di un punto';
			cm_AffichageEquationPlan:P:='&Equazione di un piano';
      cm_affichageTexte:P:='&Testo';
{#pragma -----------------------------------------------------------}
		cm_Commande:P:='C&ommando';
			cm_ComCreationIterative:P:='Creazione &iterativa';
			cm_ComDessin:P:='Disegno in &una volta';
			cm_ComDessinParEtapes:P:='Disegno a &tappe';
			cm_ComTrace:P:='&Traccia';
			cm_ComAffectation:P:='Assegnazioni &dirette';
			cm_ComPosition:P:='Assegnazioni &memorizzate';
			cm_ComAleatoire:P:='Assegnazioni &aleatorie';
			cm_comChangementDeVue:P:='S&cambio di vista';
				cm_ComVueMemorisee:P:='Per &memorizzazione';
				cm_comPlanDeFace:P:='Per scelta di un piano &frontale';
				cm_comRotationRelative:P:='Per rotazione &relativa';
				cm_comRotationAbsolue:P:='Per rotazione &assoluta';
			cm_ComTraceALaDemande:P:='Traccia su &richiesta';
			cm_ComSelection:P:='Selezione per &guida alla tastiera';
			cm_ComRepetition:P:='&Repetizione di comandi';
			cm_ComNettoyageTraces:P:='&Uscita del modo Traccia';
			cm_comProjectionOblique:P:='Proiezione &obliqua parametrizzata';
      cm_comTableauDeValeurs:P:='Tabella di &valori';
{#pragma -----------------------------------------------------------}
	cm_Piloter:P:='&Guidare';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Afficher:P:='&Visualizzare';
		cm_SelectionTraces:P:='&Selezione traccia';
		cm_ModeTrace:P:='Modo &traccia (si/no)';
		cm_ModeTraceAlaDemande:P:='Modo traccia su &richiesta (si/no)';
		cm_Rappel:P:='&Riassunti (F2)';
		cm_Texte:P:='&Commenti (F3)';
		cm_Lettres:P:='&Nomi dei punti visualizzati (maj N)';
		cm_SeparerLettres:P:='Separare &i nomi dei punti (maj S)';
		cm_OxyDessine:P:='Sistema di coordinate R&xyz visualizzato (maj R)';
		cm_FilDeFer:P:='Figura in &filo di ferro';
		cm_PartiesCacheesEnPointille :P:='&Parte nascoste trattegiate';
		cm_ModeDeLoin:P:='Tra&tti spessi (bascule)';
		cm_ZoomIn:P:='&Ingrandire(>)';
		cm_ZoomOut:P:='Rid&urre (<)';
		cm_vuePlanIsole:P:='&Piano isolato';
{#pragma -----------------------------------------------------------}
	cm_Divers:P:='&Varie';
		cm_Style:P:='&Stile mattita';
		cm_LimiteCadre:P:='&Limitare i disegni';
		cm_Decadrer:P:='&Non Limitare i disegni';
		cm_ModifierDupliquer:P:='&Modificare/Duplicare (Ctrl M)';
		cm_RepeteCommandeEnCours:P:='Ripe&tere(Ctrl B)';
		cm_RetraitObjet:P:='S&opprimere';
		cm_Renommer:P:='&Rinomare';
		cm_Historique:P:='&Storico';
		cm_Filtrer:P:='&Filtrare';{sous-menu dans les GPchaines}
		cm_Proteger:P:='&Proteggere';
		cm_DeProteger:P:='Dis&proteggere';
		cm_ModifierMenus:P:='M&odificare i menu';
    cm_creerPrototype:P:='Creare un protot&ipo';
{#pragma -----------------------------------------------------------}
	cm_Editer:P:='&Edizione';{sous-menu dans les GPchaines}
{#pragma -----------------------------------------------------------}
	cm_Vue:P:='&Viste';
		cm_vueInitiale:P:='vista &iniziale (CTRL-F1)';
		cm_oyzDeFace:P:='vista standard con o&yz frontale (F7)';
		cm_oxyDeFace:P:='vista standard con o&xy frontale (F8)';
		cm_ozxDeFace:P:='vista standard con o&zx frontale (F9)';
		cm_planDeFace:P:='vista con un &altro piano frontale';
		cm_planDeFaceMaintenu:P:='Piano frontale &tenuto frontalmente';
		cm_vuePrecedente:P:='vista &precedente (F11)';
		cm_vueSuivante:P:='vista &seguente (F12)';
		cm_projectionOblique:P:='Proiezione &obliqua';
		cm_parametresProjection:P:='Pa&rametri di proiezione';
{#pragma -----------------------------------------------------------}
  cm_Prototype:P:='&Oggetto a secondo del prototipo';

{************************************************************************
***  TABLE DE CHAINES POUR LES PHRASES D''INVITE ***}
	phrInvCote:P:='Quota:';
	phrInvPolyedreAntecedent:P:='Poliedro (di partenza):';
	phrInvPolyedreImage:P:='Poliedro immagine:';
	phrInvNomDeLaCalotte:P:='Nome della calotta:';
	phrInvNomDuPerimetre:P:='Nome del perimetro:';
	phrInvPremiereSphere:P:='Prima sfera:';
	phrInvDeuxiemeSphere:P:='Seconda sfera:';
	phrInvPremierPlan:P:='Primo piano:';
	phrInvDeuxiemePlan:P:='Secondo piano:';
	phrInvPlanPassantPar:P:='Piano passando per:';
	phrInvNomDuPlan:P:='Nome del piano:';
	phrInvDeuxiemePolyedre:P:='Secondo poliedro:';
	phrInvPolygoneAntecedent:P:='Poligono antecedente:';
	phrInvPolygoneImage:P:='Poligono immagine:';
	phrInvVecteurDirecteur:P:='Vettore diretore:';
	phrInvTroisiemeVecteur:P:='Terzo vettore:';
	phrInvNomDuPlanAvecRepere:P:='piano (3 punti o con un sistema di coordinate):';
	phrInvPlanAmettreDeFace:P:='Mettere anche questo piano frontalmente:';
	phrInvNomIntersection:P:='Nome dell''intersezione:';
	phrInvPremierPolyedre:P:='Primo poliedro:';
	phrInvNomDuPolyedre:P:='Nome del poliedro:';
	phrInvBornesPourLeDessin:P:='Limiti per il disegno:';
	phrInvEtPerpendiculaireAuPlan:P:='e perpendicolare al piano:';
	phrInvEtParalleleAuPlan:P:='e parallelo al piano:';
	phrInvExpressionDeLaCoteZ:P:='Espressione della quota Z:';
	phrInvPointDuPremierDemiPlan:P:='Punto del primo semi-piano:';
	phrInvPointDuDeuxiemeDemiPlan:P:='Punto del secondo semi-piano:';
	phrInvNomDuConvexe:P:='Nome del convesso:';
	phrInvNomDeLaSphere:P:='Nome della sfera:';
	phrInvNomDuVolume:P:='Nome del volume:';
	phrInvNomDuSolide:P:='Nome del solido:';
	phrInvPlanFrontiere:P:='Piano frontiera:';
	phrInvPointDuDemiEspace:P:='Punto del semi-spazio:';
	phrInvNomDeLaCote:P:='Nome della quota:';
	phrInvVecteurAxial:P:='Vettore assiale:';
	phrInvAbscisseVersLavant:P:='Ascissa (+ avanti):';
	phrInvOrdonneeVersLaDroite:P:='Ordinata (+ a destra):';
	phrInvCoteVersLeHaut:P:='quota (+ verso l''alto):';
	phrInvNombreDetapes:P:='Numero di tappe (1 a 50):';
	phrInvCoefficientDouverture:P:='Coefficiente di apertura (0 à 1):';
	phrInvNomDuPatron:P:='Nome della sagoma:';
	phrInvSegmentAxial:P:='Asse (segmento):';
	phrInvNomDuCylindre:P:='Nome del cilindro:';
  phrInvPlanTroisPoints:P:='Piano (3 punti):';
	phrInvAbscisseDuProjete:P:='Ascissa del proietato (-2 à 2):';
	phrInvOrdonneeDuProjete:P:='Ordinata del proietato (-2 à 2):';
	phrInvSommetDuCone:P:='Vertice del cono:';
	phrInvCentreDeLaBase:P:='Centro della base:';
	phrInvRayonDeLaBase:P:='Raggio della base:';
	phrInvNomDuCone:P:='Nome del cono:';
	phrInvCentreDeLaBase1:P:='Centro della base 1:';
	phrInvCentreDeLaBase2:P:='Centro della base 2:';
	phrInvRayonDeLaBase1:P:='Raggio della base 1:';
	phrInvRayonDeLaBase2:P:='Raggio della base 2:';
	phrInvNomDuTroncDeCone:P:='Nome del tronco di cono:';
	phrInvNomDuPrisme:P:='Nome del prismo:';
	phrInvNomDeLaPyramide:P:='Nome della piramide:';
	phrInvUnSommetDeLaBase:P:='Per la base, nome di un vertice:';
	phrInvListePourPolyedreEnveloppe:P:='Liste di punti, poligoni ou poliedri:';
	phrInvListePourPolygoneEnveloppe:P:='Liste di punti ou poligoni:';
  phrInvNombreDeValeurs:P:='Numero di valori:';
	phrInvBornesPourLaVariable1:P:='Limiti per la variabile 1:';
	phrInvBornesPourLaVariable2:P:='Limiti per la variabile 2:';
	phrInvNomDuPremierPilote :P:='Nome della prima guida:';
	phrInvNomDuSecondPilote:P:='Nome della seconda guida:';
  phrInvNomDuLieu:P:='Nome del lugo:';
  phrUniteUxyz:P:='unità di lunghezza Uxyz';

{TABLE DE CHAINES POUR LES TITRES ET COMMENTAIRES}

{PHRASES TITRES POUR LES POINTS}
	BasePhrTit+cm_PointLibre:P:='Punto libero nello spazio';
	BasePhrTit+cm_PointMobileDansPlan:P:='Punto libero su un piano';
	BasePhrTit+cm_PointLibreDansPolygone:P:='Punto libero su un poligono';
	BasePhrTit+cm_PointLibreSurSphere:P:='Punto libero su una sfera';

	BasePhrTit+cm_PointRepereEspace:P:='Punto con coordinate nello spazio';
	BasePhrTit+cm_PointReperedansPlan:P:='Punto con coordinate su un piano';
	BasePhrTit+cm_PointRepereSurDroite:P:='Punto con coordinate su une retta';
	BasePhrTit+cm_PointRepereSurDemiDroite:P:='Punto con coordinate su une semiretta';

	BasePhrTit+cm_InterDroitePlan:P:='Intersezione di une retta e di un piano';
	BasePhrTit+cm_InterDroiteSphere2pts:P:='Intersezione retta-sfera 2 punti';
	BasePhrTit+cm_InterDroiteSphere1pt:P:='Intersezione retta-sfera 1 punto';

	BasePhrTit+cm_ParSymetriePlane:P:='Immagini per simmetria rispetto ad un piano';
	BasePhrTit+cm_ParRotationAxeAngle:P:='Immagini per rotazione asse-angolo';
	BasePhrTit+cm_ParProjectionOrthogonaleSurDroite:P:='Immagini per proiezione ortogonale su une retta';
	BasePhrTit+cm_ParProjectionOrthogonaleSurPlan:P:='Immagini per proiezione ortogonale su un piano';
	BasePhrTit+cm_ParProjectionSurPlanParallelementADroite:P:='Immagini per proiezione su piano parallelamente ad una retta';

{PHRASES TITRES POUR LES LIGNES}
	BasePhrTit+cm_Parallele:P:='Retta parallela ad una retta';
	BasePhrTit+cm_DroitePerpendiculaireAdroite:P:='Retta perpendicolare ad una retta';
	BasePhrTit+cm_DroitePerpendiculaireAplan:P:='Retta perpendicolare ad un piano';
	BasePhrTit+cm_DroiteInterPlans:P:='Retta intersezione di 2 piani';
	BasePhrTit+cm_DroiteVecteurDirecteur:P:='Retta definita per punto e vettore direttore';
	BasePhrTit+cm_CerPlanCentreRayon:P:='Cerchio definito da piano, centro e raggio';
	BasePhrTit+cm_CerAxePoint:P:='Cerchio definito da asse e punto';
	BasePhrTit+cm_CerPlanCentrePoint:P:='Cerchio definito da piano, centro e punto';
	BasePhrTit+cm_InterPlanSphere:P:='Intersezione di une sfera e di un piano';
	BasePhrTit+cm_CercleInterSpheres:P:='Intersezione di due sfere';
	BasePhrTit+cm_ArcAxeOrigineExtremite:P:='Arco di cerchio';
	BasePhrTit+cm_PolygoneConvexeParSommets:P:='Poligono convesso definito da sui vertici';
	BasePhrTit+cm_SectionPlanPolyedre:P:='Sezione di un poliedro con un piano';
	BasePhrTit+cm_PolygoneImage:P:='Poligono immagine';
	BasePhrTit+cm_PolygoneRegulier:P:='Poligono regolare';
	BasePhrTit+cm_PolygoneEnveloppe:P:='Poligono involucro convesso';
  BasePhrTit+cm_grapheFonctionA2variables:P:='Grafico di una funzione di 2 variabili';
  BasePhrTit+cm_lieuA2pilotes:P:='Luogo di un punto con 2 guide';

{PHRASES TITRES POUR LES PLANS}
	BasePhrTit+cm_PlanParallele:P:='Piano parallelo';
	BasePhrTit+cm_PlanPerpendiculaire:P:='Piano perpendicolare';
	BasePhrTit+cm_PlanEquation:P:='Piano definito da une equazione';
	BasePhrTit+cm_PlanRepere:P:='Piano coni un sistema di coordinate';
	BasePhrTit+cm_PlanMediateur:P:='Piano mediatore';
	BasePhrTit+cm_PlanParalleleA2droites:P:='Piano parallelo a 2 rette';
	BasePhrTit+cm_PlanNommeTroisPoints:P:='Piano con nome definito da 3 punti';
	BasePhrTit+cm_PlanPointDroite:P:='Piano definito da un punto e une retta';
	BasePhrTit+cm_PlanDeuxDroites:P:='Piano definito da due rette';

{PHRASES TITRES POUR LES TRANSFORMATIONS}
	BasePhrTit+cm_SymetriePlane:P:='Simmetria rispetto ad un piano';
	BasePhrTit+cm_RotAngleNum:P:='Rotazione (asse-angle)';
	BasePhrTit+cm_RotAxePointImage:P:='Rotazione (asse e 2 punti)';

{PHRASES TITRES POUR LE NUMERIQUE}
	BasePhrTit+cm_CalDistancePointPlan:P:='Distanza di un punto ad un piano';
	BasePhrTit+cm_CalVolumeSolide:P:='Volume di un solido';
	BasePhrTit+cm_CalAireConvexe:P:='Area di un convesso';
	BasePhrTit+cm_CalAbscissePointEspace:P:='Ascissa di un punto nello spazio';
	BasePhrTit+cm_CalOrdonneePointEspace:P:='Ordinata di un punto nello spazio';
	BasePhrTit+cm_calCotePointEspace:P:='Quota di un punto nello spazio';
	BasePhrTit+cm_CalCoteVecteur:P:='Quota di un vettore';
	BasePhrTit+cm_PerimetrePolygone:P:='Perimetro di un poligono';

{PHRASES TITRES POUR LES SOLIDES}
	BasePhrTit+cm_PolyedreConvexe:P:='Poliedro convesso';
	BasePhrTit+cm_InterPolyedreDemiEspace:P:='Intersezione poliedro/semispazio';
	BasePhrTit+cm_PolyedreImage:P:='Poliedro immagine';
	BasePhrTit+cm_InterPolyedres:P:='Intersezione di due poliedri';
	BasePhrTit+cm_SphereCentreRayon:P:='Sfera definita da centro e raggio';
	BasePhrTit+cm_PatronPolyedre:P:='Sagoma di un poliedro';
	BasePhrTit+cm_CylindreAxeRayon:P:='Cilindro definito da asse e raggio';
	BasePhrTit+cm_Cone:P:='Cono definito da vertice e base';
	BasePhrTit+cm_TroncDeCone:P:='Tronco di cono definito da raggi e centri delle basi';
	BasePhrTit+cm_CalotteSpherique:P:='Intersezione sfera/semispazio';
	BasePhrTit+cm_PrismeRegulier:P:='Prismo regolare';
	BasePhrTit+cm_PyramideReguliere:P:='Piramide regolare';
	BasePhrTit+cm_PolyedreEnveloppe:P:='Poliedro involucro convesso';

{PHRASES TITRES POUR LES AFFICHAGES}
	BasePhrTit+cm_AffichageEquationPlan:P:='Visualizzazione di una equazione di un piano';

{PHRASES TITRES POUR LES COMMANDES}
	BasePhrTit+cm_ComVueMemorisee:P:='Comando di memorizzazione di une vista';
	BasePhrTit+cm_ComPlanDeFace:P:='Comando per vedere un piano frontale';
	BasePhrTit+cm_ComRotationRelative:P:='Comando di rotazione (relativa) del disegno';
	BasePhrTit+cm_ComRotationAbsolue:P:='Comando di rotazione (assoluta) del disegno';
	BasePhrTit+cm_ComProjectionOblique:P:='Comando di proiezione obliqua';

{PHRASES TITRES POUR LES AUTRES MENUS}
	BasePhrTit+cm_LimiteCadre:P:='Limitare dei disegni ad un convesso';
	BasePhrTit+cm_ParametresProjection:P:='Parametri per la proiezione obliqua';
	BasePhrTit+cm_PlanDeFace:P:='Vista di un piano frontale';
	BasePhrTit+cm_VuePlanIsole:P:='Vista di un piano isolato';

{FIN DES PHRASES A TRADUIRE^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^}
{PHRASES DE TEST}
 phrTestExistenceDeGenre:P:='Teste existence di un oggetto #1 di genre #2';
	phrTestExistenceAvecAntecedents:P:='Teste existence di un oggetto #1 ayant #2 permi ses antécédents';
  phrTestExistenceValeurEgaleA:P:='Teste existence di un oggetto di valore égale à la valeur de #1';
  phrTestExistenceValeurEgaleAPrecision:P:='Teste existence di un oggetto di valore égale à la valeur de #1 (tolérance: #2)';
  phrTestExistenceEgaleA:P:='Teste existence di un oggetto égal à #1';
  phrTestExistenceEgaleAPrecision:P:='Teste existence di un oggetto égal à #1 (tolérance: #2)';
	phrTestExistenceAvecCode:P:='Teste existence di un oggetto #1, #2';
	phrTestExistence:P:='Teste existence di un oggetto #1';
  phrTestMemesAntecedentsDirects:P:='Teste #1 e #2 ont les mêmes antécédents direttos';
  phrTestEgaliteDesValeursDesFonctions:P:='Teste égalité des valori des funziones #1 e #2 su #3,#4';
	phrTestEgaliteDesValeursDesFonctionsPrecision:P:='Teste égalité des valori des funziones #1 e #2 su #3,#4 (tolérance: #5)';
	phrTestEgaliteDesFonctions:P:='Teste égalité des funziones #1 e #2 su #3,#4';
	phrTestEgaliteDesFonctionsPrecision:P:='Teste égalité des funziones #1 e #2 su #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuitesPrecision:P:='Teste égalité des valori des successione s #1 e #2 su #3,#4 (tolérance: #5)';
  phrTestEgaliteDesValeursDesSuites:P:='Teste égalité des valori des successione s #1 e #2 su #3,#4';
  phrTestEgaliteDesSuitesPrecision:P:='Teste égalité des successione s #1 e #2 su #3,#4 (tolérance: #5)';
  phrTestEgaliteDesSuites:P:='Teste égalité des successione s #1 e #2 su #3,#4';
	phrTestEgaliteDesValeursPrecision:P:='Teste égalité des valori di #1 e #2 (tolérance: #3)';
	phrTestEgaliteDesValeurs:P:='Teste égalité des valori di #1 e #2';
	phrTestEgaliteDesObjetsPrecision:P:='Teste égalité di #1 e #2 (tolérance: #3)';
	phrTestEgaliteDesObjets:P:='Teste égalité di #1 e #2';
  phrTestOrdreCroissantDesValeursDesNombres:P:='Teste valore di #1 inférieure à valeur de #2';
  phrTestOrdreCroissantDesNombres:P:='Teste #1 inférieur à #2';
	phrTestValeurDuPointSurValeurDe:P:='Teste valore del punto #1 su valeur di #2';
	phrTestValeurDuPointSurValeurDePrecision:P:='Teste valore del punto #1 su valeur di #2 (tolérance: #3)';
	phrTestPointSur:P:='Teste punto #1 su #2';
	phrTestPointSurPrecision:P:='Teste punto #1 su #2 (tolérance: #3)';
	phrTestParallelismeDesValeursDesDroites:P:='Teste perallélisme des valori delle rette #1 e #2';
	phrTestParallelismeDesValeursDesDroitesPrecision:P:='Teste perallélisme des valori delle rette #1 e #2 (tolérance: #3)';
	phrTestParallelismeDesDroites:P:='Teste perallélisme delle rette #1 e #2';
	phrTestParallelismeDesDroitesPrecision:P:='Teste perallélisme delle rette #1 e #2 (tolérance: #3)';
	phrTestOrthogonaliteDesValeursDesDroites:P:='Teste orthogonalité des valori delle rette #1 e #2';
	phrTestOrthogonaliteDesValeursDesDroitesPrecision:P:='Teste orthogonalité des valori delle rette #1 e #2 (tolérance: #3)';
	phrTestOrthogonaliteDesDroites:P:='Teste orthogonalité delle rette #1 e #2';
	phrTestOrthogonaliteDesDroitesPrecision:P:='Teste orthogonalité delle rette #1 e #2 (tolérance: #3)';
	phrTestCoplanariteDesValeursDesDroitesPrecision:P:='Teste coplanarité des valori delle rette #1 e #2 (tolérance: #3)';
	phrTestCoplanariteDesValeursDesDroites:P:='Teste coplanarité des valori delle rette #1 e #2';
	phrTestCoplanariteDesDroitesPrecision:P:='Teste coplanarité delle rette #1 e #2 (tolérance: #3)';
	phrTestCoplanariteDesDroites:P:='Teste coplanarité delle rette #1 e #2';
  phrTestValeursDesDroitesSecantesPrecision:P:='Teste valori delle rette #1 e #2 sécantes (tolérance: #3)';
  phrTestValeursDesDroitesSecantes:P:='Teste valori delle rette #1 e #2 sécantes';
  phrTestDroitesSecantesPrecision:P:='Teste rette #1 e #2 sécantes (tolérance: #3)';
  phrTestDroitesSecantes:P:='Teste rette #1 e #2 sécantes';
  phrTestValeurDeDroiteDansValeurDePlan:P:='Teste valore della retta #1 dans valeur del piano #2';
  phrTestValeurDeDroiteDansValeurDePlanPrecision:P:='Teste valore della retta #1 dans valeur del piano #2 (tolérance: #3)';
  phrTestDroiteDansPlan:P:='Teste retta #1 dans piano #2';
  phrTestDroiteDansPlanPrecision:P:='Teste retta #1 dans piano #2 (tolérance: #3)';
  phrTestValeurDeDroiteParalleleAValeurDePlan:P:='Teste valore della retta #1 parallelo à valeur del piano #2';
  phrTestValeurDeDroiteParalleleAValeurDePlanPrecision:P:='Teste valore della retta #1 parallelo à valeur del piano #2 (tolérance: #3)';
  phrTestDroiteParalleleAPlanPrecision:P:='Teste retta #1 parallelo à piano #2 (tolérance: #3)';
  phrTestDroiteParalleleAPlan:P:='Teste retta #1 parallelo à piano #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlan:P:='Teste valore della retta #1 perpendicolare à valeur del piano #2';
  phrTestValeurDeDroitePerpendiculaireAValeurDePlanPrecision:P:='Teste valore della retta #1 perpendicolare à valeur del piano #2 (tolérance: #3)';
  phrTestDroitePerpendiculaireAPlan:P:='Teste retta #1 perpendicolare à piano #2';
  phrTestDroitePerpendiculaireAPlanPrecision:P:='Teste retta #1 perpendicolare à piano #2 (tolérance: #3)';
  phrTestParallelismeDesValeursDesPlans:P:='Teste perallélisme des valori dei piani #1 e #2';
  phrTestParallelismeDesValeursDesPlansPrecision:P:='Teste perallélisme des valori dei piani #1 e #2 (tolérance: #3)';
  phrTestParallelismeDesPlans:P:='Teste perallélisme dei piani #1 e #2';
  phrTestParallelismeDesPlansPrecision:P:='Teste perallélisme dei piani #1 e #2 (tolérance: #3)';
  phrTestObjetAAntecedentsVariables:P:='Teste #1 a des antécédents variabili';
  phrTestObjetVariable:P:='Teste #1 variabile';
  phrTestValeurDuCercleDansValeurDuPlanPrecision:P:='Teste valore del cerchio #1 dans valeur del piano #2 (tolérance: #3)';
  phrTestValeurDuCercleDansValeurDuPlan:P:='Teste valore del cerchio #1 dans valeur del piano #2';
  phrTestCercleDansPlanPrecision:P:='Teste cerchio #1 dans piano #2 (tolérance: #3)';
  phrTestCercleDansPlan:P:='Teste cerchio #1 dans piano #2';
  phrTestValeurDuCercleSurValeurDeSpherePrecision:P:='Teste valore del cerchio #1 su valeur della sfera #2 (tolérance: #3)';
  phrTestValeurDuCercleSurValeurDeSphere:P:='Teste valore del cerchio #1 su valeur della sfera #2';
  phrTestCercleSurSpherePrecision:P:='Teste cerchio #1 su sfera #2 (tolérance: #3)';
  phrTestCercleSurSphere:P:='Teste cerchio #1 su sfera #2';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygonePrecision:P:='Teste valore del poligono #1 inclus dans valeur du poligono #2 (tolérance: #3)';
  phrTestValeurDuPolygoneInclusDansValeurDuPolygone:P:='Teste valore del poligono #1 inclus dans valeur du poligono #2';
  phrTestPolygoneInclusDansPolygonePrecision:P:='Teste poligono #1 inclus dans poligono #2 (tolérance: #3)';
  phrTestPolygoneInclusDansPolygone:P:='Teste poligono #1 inclus dans poligono #2';
  phrTestExpressionAlgebrique:P:='Teste #1 est une espressione algébrique';
  phrTestExpressionVectorielle:P:='Teste #1 est une espressione vettoriale';

{PHRASES CODES POUR LES POINTS}
	BasePhrCode+cm_PointLibre:P:='punto libero nel piano';
	BasePhrCode+cm_PointMobileDansPlan:P:='punto libero dans un piano';
	BasePhrCode+cm_PointLibreDansPolygone:P:='punto libero dans un poligono';
	BasePhrCode+cm_PointLibreSurSphere:P:='punto libero su une sfera';
	BasePhrCode+cm_PointRepereEspace:P:='punto con coordinate nello spazio';
	BasePhrCode+cm_PointReperedansPlan:P:='punto con coordinate dans un piano';
	BasePhrCode+cm_InterDroitePlan:P:='intersezione d''une retta e di un piano';
	BasePhrCode+cm_InterDroiteSphere2pts:P:='intersezione retta-sfera (2 punti)';
	BasePhrCode+cm_InterDroiteSphere1pt:P:='intersezione retta-sfera (2° punto)';
	BasePhrCode+cm_ParSymetrieAxiale:P:='immagine per simmetria axiale';
	BasePhrCode+cm_ParSymetrieCentrale:P:='immagine per simmetria centrale';
	BasePhrCode+cm_ParSymetriePlane:P:='immagine per simmetria rispetto à un piano';
	BasePhrCode+cm_ParRotationAxeAngle:P:='immagine per rotazione axe-angle';
	BasePhrCode+cm_ParProjectionOrthogonaleSurPlan:P:='immagine per proiezione ortogonale su piano';
	BasePhrCode+cm_ParProjectionSurPlanParallelementADroite:P:='immagine per proiezione su piano parallelamente à droite';
{PHRASES CODES POUR LES LIGNES}
	BasePhrCode+cm_Parallele:P:='retta parallelo à une retta';
	BasePhrCode+cm_DroitePerpendiculaireAdroite:P:='retta perpendicolare ad une retta';
	BasePhrCode+cm_DroitePerpendiculaireAplan:P:='retta perpendicolare ad un piano';
	BasePhrCode+cm_DroiteInterPlans:P:='retta intersezione di 2 piani';
	BasePhrCode+cm_DroiteVecteurDirecteur:P:='retta definita da punto e vettore direttore';
	BasePhrCode+cm_CerPlanCentreRayon:P:='cerchio definito da piano, centro e raggio';
	BasePhrCode+cm_CerAxePoint:P:='cerchio definito da asse e punto';
	BasePhrCode+cm_CerPlanCentrePoint:P:='cerchio definito da piano, centro e punto';
	BasePhrCode+cm_InterPlanSphere:P:='intersezione d''une sfera e di un piano';
	BasePhrCode+cm_CercleInterSpheres:P:='intersezione di due sfere';
	BasePhrCode+cm_ArcAxeOrigineExtremite:P:='arc di cerchio';
	BasePhrCode+cm_PolygoneConvexeParSommets:P:='poligono convesso definito da sui vertici';
	BasePhrCode+cm_SectionPlanPolyedre:P:='section di un poliedro per un piano';
	BasePhrCode+cm_PolygoneImage:P:='poligono immagine';
	BasePhrCode+cm_PolygoneRegulier:P:='poligono regolare';
	BasePhrCode+cm_PolygoneEnveloppe:P:='poligono enveloppe convesso';
{PHRASES CODES POUR LES PLANS}
	BasePhrCode+cm_PlanParallele:P:='piano parallelo';
	BasePhrCode+cm_PlanPerpendiculaire:P:='piano perpendicolare';
	BasePhrCode+cm_PlanEquation:P:='piano definito da une equazione';
	BasePhrCode+cm_PlanRepere:P:='piano muni di un sistema di coordinate';
	BasePhrCode+cm_PlanMediateur:P:='piano médiateur';
	BasePhrCode+cm_PlanParalleleA2droites:P:='piano parallelo à 2 rette';
	BasePhrCode+cm_PlanNommeTroisPoints:P:='piano nommé definito da 3 punti';
	BasePhrCode+cm_PlanPointDroite:P:='piano definito da un punto e une retta';
	BasePhrCode+cm_PlanDeuxDroites:P:='piano definito da due rette';
{PHRASES CODES POUR LES TRANSFORMATIONS}
	BasePhrCode+cm_SymetriePlane:P:='simmetria rispetto à un piano';
	BasePhrCode+cm_RotAngleNum:P:='rotazione (asse-angolo)';
	BasePhrCode+cm_RotAxePointImage:P:='rotazione (asse e 2 punti)';
{PHRASES CODES POUR LE NUMERIQUE}
	BasePhrCode+cm_CalDistancePointPlan:P:='distanza di un punto à un piano';
	BasePhrCode+cm_CalVolumeSolide:P:='volume di un solido';
	BasePhrCode+cm_CalAireConvexe:P:='area di un convesso';
	BasePhrCode+cm_CalAbscissePointEspace:P:='ascissa di un punto nello spazio';
	BasePhrCode+cm_CalOrdonneePointEspace:P:='ordinata di un punto nello spazio';
	BasePhrCode+cm_CalCotePointEspace:P:='quota di un punto nello spazio';
	BasePhrCode+cm_CalCoteVecteur:P:='quota di un vettore';
	BasePhrCode+cm_PerimetrePolygone:P:='perimetro di un poligono';
{PHRASES CODES POUR LES SOLIDES}
	BasePhrCode+cm_PolyedreConvexe:P:='poliedro convesso';
	BasePhrCode+cm_InterPolyedreDemiEspace:P:='intersezione poliedro/demi-espace';
	BasePhrCode+cm_PolyedreImage:P:='poliedro immagine';
	BasePhrCode+cm_InterPolyedres:P:='intersezione di due poliedri';
	BasePhrCode+cm_SphereCentreRayon:P:='sfera definita per centro e raggio';
	BasePhrCode+cm_PatronPolyedre:P:='sagoma di un poliedro';
	BasePhrCode+cm_CylindreAxeRayon:P:='cilindro definito da asse e raggio';
	BasePhrCode+cm_Cone:P:='cono definito da vertice e base';
	BasePhrCode+cm_TroncDeCone:P:='tronc di cono definito da raggi e centri delle basi';
	BasePhrCode+cm_CalotteSpherique:P:='intersezione sfera/demi-espace';
	BasePhrCode+cm_PrismeRegulier:P:='prisme regolare';
	BasePhrCode+cm_PyramideReguliere:P:='pyramide regolare';
	BasePhrCode+cm_PolyedreEnveloppe:P:='poliedro enveloppe convesso';
{PHRASES CODES POUR LES AFFICHAGES}
	BasePhrCode+cm_AffichageEquationPlan:P:='visualizzazione di un equazione di un piano';
{PHRASES CODES POUR LES COMMANDES}
	BasePhrCode+cm_ComVueMemorisee:P:='comando di memorizazzione di una vizualizazzione';
	BasePhrCode+cm_ComPlanDeFace:P:='comando per voir un piano frontale';
	BasePhrCode+cm_ComRotationRelative:P:='comando di rotazione (relative) del dessin';
	BasePhrCode+cm_ComRotationAbsolue:P:='comando di rotazione (absolue) del dessin';
	BasePhrCode+cm_ComProjectionOblique:P:='comando di proiezione obliqua';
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

