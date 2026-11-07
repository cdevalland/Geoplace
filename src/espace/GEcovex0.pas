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
{version delphi du 15-09-2002}
unit GEcovex0;
interface
uses windows,baseType,baseProc,GPbascal,GEbascal,GCconst,GEconst,GEtype,
	geEnsCm,GEnumero;

const
	typCvx_polyedre=1;
	typCvx_sphere=3;
	typCvx_calotte=4;
	typCvx_cercle=5;
	typCvx_patronPolyedre=6;
	typCvx_troncDeCone=8;
	NbBoutsMax=15;
	typ_pointTournable=1;
	typ_ligneTournable=2;
	typ_courbeTournable=3;
	typ_polygoneTournable=5;
	typ_arcTournable=6;
	typ_droiteGradueeTournable=7;
	typ_polyedreTournable=8;
	typ_sphereTournable=9;
	typ_troncDeConeTournable=10;
	typ_polyLigneTournable=11;
	typ_calotteTournable=12;
  typ_maillageTournable=13;
	ge_droiteGraduee=50;
	maxTracesPointTournable=5000;
	maxTracesLigneTournable=800;
	maxTracesPolygoneTournable=100;
	maxTracesCourbeTournable=100;
  maxTracesMaillageTournable=20;
	maxTracesArcTournable=100;
	maxTracesPolyligne=100;
	NbPtHCTmax=240;{pour une hachure de sphère}
	NbPtHCDmax=4368;{241x18 pour l'ensemble de la sphère}
	NbHachuresMax=50;{pour une face}
	NbLignesMax=160;

type

	PfaceHachureeT=^TfaceHachureeT;
	TfaceHachureeT=record
		FHTdansPlanIsole:boolean;
		NbHT:byte;
		H1T,H2T:array[1..NbHachuresMax] of Tpoint3D;
		end;

	ThachureCirculaire=record
		NbPtHCT:word;
		PtHCT:array[1..NbPtHCTmax+1] of TpointDeCourbeTournable;
		end;

	PsphereHachureeT=^TsphereHachureeT;
	TsphereHachureeT=record
		demiNbH:word;
		hachureCirculaire:array[-17..17] of ThachureCirculaire;
		end;

	PcalotteHachureeT=^TcalotteHachureeT;
	TcalotteHachureeT=record
		demiNbH:word;
		hachureCirculaire:array[-17..17] of ThachureCirculaire;
		faceT:TfaceHachureeT;
		end;

	PtroncDeConeHachureT=^TtroncDeConeHachureT;
	TtroncDeConeHachureT=record
		faceT:array[1..3] of TfaceHachureeT;
		end;

	PDessinTournable=^TDessinTournable;
	TDessinTournable=record
		ELT:array[premDessinable..255] of  Pointer;{4x252=1004 octets}
		end;
		{14x200+4x400=5200 octets}

  PobjetTournable=^TObjetTournable;
	TObjetTournable=object
		typT:byte;
		dansPlanIsole:boolean;
    couleurTournable:integer;
		end;{toujours transtypé}

	PpolyedreTournable=^TpolyedreTournable;
	TpolyedreTournable=object(TobjetTournable)
		casPolygoneT:boolean;
		NbAret:word;
		areteDansPlanIsole:array[1..NbAretesMax] of boolean;
		areteHS:array[1..NbAretesMax] of boolean;
		P1T,P2T:array[1..NbAretesMax] of Tpoint3D;
		NbFHT:byte;
		faceHachureeT:array[1..NbFacesMax] of PfaceHachureeT;
		end;{281 octets}

	PpolyLigneTournable=^TpolyLigneTournable;
	TpolyLigneTournable=object(TobjetTournable)
		NbLigne:word;
		LigneHS,LigneDansPlanIsole:array[1..NbLignesMax] of boolean;
		L1T,L2T:array[1..NbLignesMax] of Tpoint3D;
		end;{281 octets}

	PcourbeTournable=^TcourbeTournable;
	TcourbeTournable=object(TobjetTournable)
		NbPtT:word;
		PtT:array[1..NbPCmaxPC] of TpointDeCourbeTournable;
		disqueHachureT:PfaceHachureeT;
		end;{7003 octets}

	PsphereTournable=^TsphereTournable;
	TsphereTournable=object(TobjetTournable)
		NbS:word;
		co,si:array[0..NbPCmaxPC-1] of real;
		sphereHachureeT:PsphereHachureeT;
		end;

	PcalotteTournable=^TcalotteTournable;
	TcalotteTournable=object(TobjetTournable)
		NbPtTC,NbPtS:word;
		PtTC,PtTS:array[1..NbPCmaxPC] of TpointDeCourbeTournable;
		NbSS,NbSC:word;
		co,si:array[0..NbPCmaxPC-1] of real;
		calotteHachureeT:PcalotteHachureeT;
		end;

	PtroncDeConeTournable=^TtroncDeConeTournable;
	TtroncDeConeTournable=object(TobjetTournable)
		base1DansPlanIsole,base2DansPlanIsole:boolean;
		NbPtT1,NbPtT2:word;
		PtT1,PtT2:array[1..NbPCmaxPC] of TpointDeCourbeTournable;
		troncDeConeHachureT:PtroncDeConeHachureT;
		P1T,P2T:array[1..2] of Tpoint3D;
		end;

	PligneEmiettee=^TligneEmiettee;
	TligneEmiettee=record
	Xec,Yec:array[0..NbBoutsMax] of integer;
	debutCache:boolean;
	NbBouts:byte;
	end;{24 octets}

	PfaceHachureeD=^TfaceHachureeD;
	TfaceHachureeD=record
	NbHD:byte;
	hachureEmiettee:array[1..NbHachuresMax] of TligneEmiettee;
	end;

	PsphereHachureeD=^TsphereHachureeD;
	TsphereHachureeD=record
	NbPtD:word;
	pcd:array[1..NbPtHCDmax] of TpointDeCourbe;
	end;

	PcalotteHachureeD=^TcalotteHachureeD;
	TcalotteHachureeD=record
	NbPtD:word;
	pcd:array[1..NbPtHCDmax] of TpointDeCourbe;
	faceD:PfaceHachureeD;
	end;

	PpolyedreAdessiner=^TpolyedreAdessiner;
	TpolyedreAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
		NbAr:byte;
		areteDHS:array[1..NbAretesMax] of boolean;
		areteEmiettee:array[1..NbAretesMax] of TligneEmiettee;
		NbFHD:byte;
		faceHachureeD:array[1..NbFacesMax] of PfaceHachureeD;
		end;{174 octets}

	TarrayPC=array[1..NbPCmaxPC] of TpointDeCourbe;

	PcourbeAdessiner=^TcourbeAdessiner;
		 TcourbeAdessiner=record
			 EGD:TgroupeDessin;
			 typ:byte;
			 NbPt:word;
			 pcd:TarrayPC;
			 disqueHachureD:PfaceHachureeD;
			 end;{5 ko}

	PpolyligneAdessiner=^TpolyligneAdessiner;
	TpolyligneAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
		NbLg:byte;
		ligneDHS:array[1..NbLignesMax] of boolean;
		ligneDEmiettee:array[1..NbLignesMax] of TligneEmiettee;
		end;

	PsphereAdessiner=^TsphereAdessiner;
	TsphereAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
		NbPtS:word;
		pcdS:TarrayPC;
		sphereHachureeD:PsphereHachureeD;
		end;{5 ko}

	PcalotteAdessiner=^TcalotteAdessiner;
	TcalotteAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
		casSphereD:boolean;
		NbPtDS,NbPtDC:word;
		pcdDS,pcdDC:TarrayPC;
		calotteHachureeD:PcalotteHachureeD;
		end;{5 ko}

	PtroncDeConeAdessiner=^TtroncDeConeAdessiner;
	TtroncDeConeAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
		NbPt1,NbPt2:word;
		pcd1,pcd2:TarrayPC;
		generatricesDeContourVisibles:boolean;
		GHS:array[1..2] of boolean;
		bordEmiette:array[1..2] of TligneEmiettee;
		faceD:array[1..3] of PfaceHachureeD;
		end;{174 octets}

	PligneAemietter=^TligneAemietter;
	TligneAemietter=object
		X1,Y1,Z1,XV,YV,ZV:real;
		cf:array[0..100] of real;
		NbBout:byte;
		t1,t2:real;
		debuCache,horsEcran:boolean;
		ps,nu,m:real;

		procedure interClasse;
		procedure initLigne(fig:PfigureGeospace;P1,P2:Tpoint3D);
		procedure enregistre(fig:PfigureGeospace;ligneEmiettee:PligneEmiettee);
		end;


	PobjetConvexe=^TobjetConvexe;{toujours transtypé sauf recherche du type}
	TobjetConvexe=object
		typeConvexe:byte;
		end;

	TplanCachant=record u,v,w,t:real;end;
		{équation ux*+vy+wz+t=0 avec (u,v,w) vecteur normal vers l'extérieur}
	arrayBytesAretes=array[1..NbAretesMax] of byte;
	Tarete=record P1,P2,F1,F2:byte;autoVisible:boolean;
		{autovisible: non cachée par le convexe auquel elle appartient}
		end;
	Tface=object NbCotes:byte;
		cachante:boolean;
		faceSautee:boolean;{utilisé pour la gestion de l'ordonnancement des
			faces en prévision des patrons}
		numSom:array[1..NbCotesMax+1] of byte;
		a,b,c:real;{vecteur normal unitaire dirigé vers l'extérieur}
		d:real;{pour l'équation aX+bY+cZ+d=0 de la face en coordonnées réelles}
		faceDeRattachement:byte;{pour patron, vaut 0 pour la face 1}
		numeroCoteRattachement:byte;{pour patron, vaut 0 pour la face 1}
		function sommetDeFace(numS:byte):boolean;
		end;
	Tsommet=record X,Y,Z:real;end;
	PpolyedreConvexe=^TpolyedreConvexe;
	TpolyedreConvexe=object typeConvexe:byte;
		casPolygone,casAvecSommets:boolean;
		{Principes:
			1/ Les sommets confondus ou sur une arête sont tolérés pour les polygones
			2/ Les sommets à l'intérieur ou à la surface ou sur le bord sont tolérés
				pour les enveloppes
			3/ Les sommets tolérés mais qui ne sont pas vraiment des sommets sont retirés
				de la liste officielle des sommets}
		polygoneModifieParAffectationAleatoire:boolean;{pour point libre dans polygone}
		NbSommets,NbAretes,NbFaces:byte;
		sommet:array[1..NbSommetsMaxPolyedre] of Tsommet;
		arete:array[1..NbAretesMax] of Tarete;
		face:array[1..NbFacesMax] of Tface;
		xG,yG,zG:real;
		{champs utilisés par la méthode calculeFacesEtAretes ou ses sous-méthodes}
		ensSommetsReliesA,ensSommetsInterditsPour:
			array[1..NbSommetsMaxPolyedre] of byteSet;
		pointsDevant,pointsderriere:boolean;
		ensSommetsAbandonnes:byteSet;
		numSconteste,numSconteste2,numSconteste3:byte;
		{la situation de ces sommets ne rend pas le polyèdre ou polygone HS
		ils seront retirés de la liste en fin de procédure}
		{champ utilisé par la méthode ordonneFace}
		ensSommetsDansFace,ensSommetsSurSegment,ensSommetsInterdits:byteSet;
		{pour la gestion des parties cachées}
		NbPlansCachants:byte;
		planCachant:array[1..NbFacesMax+NbCotesMax] of TplanCachant;

		procedure ajouteArete(n1,n2,numF:byte);
		procedure completeArete(n1,n2,numF:byte);
		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		procedure ordonneFace(numFace:byte;var HS:boolean;var numCauseHS:word);
		procedure rechercheFace1(var HS:boolean;var numCauseHS:word);
		procedure calculeFacesEtAretes(var HS:boolean;var numCauseHS:word);
		procedure calculePolygone(var HS:boolean;var numCauseHS:word);
		function cachePoint(X,Y,Z:real):boolean;
		function PointDedansOuDessus(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		procedure limiteSegment(fig:PfigureGeospace;var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
		function aireDeFace(numFace:byte):real;
		function aire:real;
		function volume:real;
		function perimetre:real;{pour les polygones}
	end;

	PcercleConvexe=^TcercleConvexe;
	TcercleConvexe=object typeConvexe:byte;
		cer_XC,cer_YC,cer_ZC,cer_XP,cer_YP,cer_ZP,cer_a,cer_b,cer_c,cer_d,rayon:real;
		{plan du cercle:aX+bY+cZ+d=0 avec (a,b,c) unitaire}
		XCP,YCP,ZCP,XCQ,YCQ,ZCQ:real;{repère orthogonal dans le plan du cercle
			les 2 vecteurs ayant une norme égale au rayon du cercle}
		cer_u,cer_v,cer_w,cer_t:real;{idem mais tourné vers l'extérieur et pour coordonnées entières}
		cosi:real;{cosinus de l'angle du vecteur normal extérieur
			et du vecteur normal de l'écran}
		cachant:boolean;{s'il n'est pas sur la tranche}
		XTR,YTR,ZTR:real;{pour translater les points dans le plan du cercle,
		parallèlement au vecteur normal de l'écran}
		R2T:real;{carré du rayon en coordonnées tournables}
		XCT,YCT,ZCT:real;{centre en coordonnées tournables}
		{pour la gestion des lignes cachées}
		XAB,YAB,ZAB,XCA,YCA,ZCA,CAAB,AB2,delta,k1,k2,ps2:real;

		function cachePoint(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		function PointDedansOuDessus(X,Y,Z:real):boolean;
		procedure limiteSegment(fig:PfigureGeospace;var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		function aire:real;
		end;

	PsphereConvexe=^TsphereConvexe;
	TsphereConvexe=object typeConvexe:byte;
		sph_XC,sph_YC,sph_ZC,XP,YP,ZP,sph_a,sph_b,sph_c,sph_d,rayon:real;
		{plan du cercle:aX+bY+cZ+d=0 avec (a,b,c) unitaire}
		sph_u,sph_v,sph_w,sph_t:real;{idem mais tourné vers l'extérieur et pour coordonnées entières}
		cachant:boolean;{s'il n'est pas sur la tranche}
		XTR,YTR,ZTR:real;{pour translater les points dans le plan du cercle,
		parallèlement au vecteur normal de l'écran}
		R2T:real;{carré du rayon en coordonnées tournables}
		XCT,YCT,ZCT:real;{centre en coordonnées tournables}
		uP1,vP1,wP1,tP1,uP2,vP2,wP2,tP2,RTmin,R2Tmin,
		n1P1,n1P2,n1P3:real;
		{pour la gestion des lignes cachées}
		XAB,YAB,ZAB,XCA,YCA,ZCA,CAAB,AB2,EF2,CEEF,delta,k1,k2,ps2,CA2:real;
		k1devant,k2devant:boolean;

		function cachePoint(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		function PointDedansOuDessus(X,Y,Z:real):boolean;
		procedure limiteSegment(fig:PfigureGeospace;var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		function aire:real;
		function volume:real;
		end;

		PcalotteConvexe=^TcalotteConvexe;
	TcalotteConvexe=object typeConvexe:byte;
		{champs dont la valeur est déterminée à la construction}
		casSphere,casDemiSphere,petiteCalotte:boolean;
		rayonS,rayonC,{rayons de la sphère et de la base}
		rayonScarre,rayonCcarre,{carrés de ceux-ci}
		niveauCentre,{valeur de a*XS+b*YS+c*ZS+d}
		XS,YS,ZS,XC,YC,ZC,{centres de la sphère et de la base}
		XSC,YSC,ZSC,{vecteur du centre de la sphère au centre du cercle de base}
		XCP,YCP,ZCP,XCQ,YCQ,ZCQ:real;{repère orthogonal dans le plan du cercle
			les 2 vecteurs ayant une norme égale au rayon du cercle}
		a,b,c,d:real;{plan du cercle de base avec (a,b,c) unitaire vers l'extérieur}

		{champs à usage de variables locales utilisées par certaines procédures}
		ps,nu,m,t1,t2,XAB,YAB,ZAB,XCA,YCA,ZCA,CAAB,AB2,EF2,CEEF,delta,k1,k2,ps2,CA2:real;
		k1devant,k2devant:boolean;

		{champs utilisés pour la gestion des parties cachées}
		XTR,YTR,ZTR:real;{pour translater les points dans le plan du cercle,
		parallèlement au vecteur normal de l'écran}
		R2T:real;{carré du rayon en coordonnées tournables}
		XCT,YCT,ZCT:real;{centre en coordonnées tournables}
		RTmin,R2Tmin:real;
		cosAxeDeBout,sinAxeDeBout:real;{angle entre l'axe et le vecteur de bout}
		baseVisible,baseSecanteContourSphere,baseDeFace,baseSurLaTranche:boolean;
		{P1: plan sur la tranche contenant l'axe}
		uP1,vP1,wP1,tP1:real;{équation de P1 en coordonnées tournables}
		n1P1,nVP1:real;{niveau d'un point /P1 en coordonnées tournables}
		{P2: plan sur la tranche orthogonal à P1 et passant par le centre de la sphere
			avec un vecteur normal dirigé vers le centre du cercle de base.}
		uP2,vP2,wP2,tP2:real;{équation de P2 en coordonnées tournables}
		niveauMinP2,niveauMaxP2,{niveaux des plans tangents parallèles à P2}
		niveauSection,{niveau du plan parallèle à P2 passant par les points
		d'intersection du cercle de base avec le contour apparent, s'ils existent,
		c'est-à-dire si baseSecanteContourSphere = true}
		n1P2,nVP2:real;{niveau d'un point / P2 en coordonnées tournables}
		{P3: plan de la base avec un vecteur normal dirigé vers l'extérieur}
		tP3:real;{équation de P3 en coordonnées tournables (autres coeff: a,b,c)}
		n1P3,nVP3:real;{niveau d'un point / P3 en coordonnées tournables}
		{P4: plan orthogonal à P1 et P3 contenant l'axe et formant avec eux
		un repère orthonormé}
		uP4,vP4,wP4,tP4:real;{équation de P4 en coordonnées tournables}
		n1P4,nVP4:real;{niveau d'un point / P4 en coordonnées tournables}
		{P5: plan de face passant par le centre de la sphère, formant avec P1 et P2
		un repère orthonormé}
		tP5:real;{équation de P5 en coordonnées tournables (autres coef: Xdebout, etc...)k; }
		n1P5,nVP5:real;{niveau d'un point / P5 en coordonnées tournables}


		function cachePoint(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		function PointDedansOuDessus(X,Y,Z:real):boolean;
		procedure limiteSegment(fig:PfigureGeospace;var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		function aire:real;
		function volume:real;
		end;

	TfaceDePatron=object NbCotes:byte;
		angRot:real;{angle dont cette face doit tourner autour de sa charnière}
		Alendroit:boolean;{pour déduire si une autre face peut la cacher}
		numSom:array[1..NbCotesMax+1] of byte;
		a,b,c:real;{vecteur normal unitaire dirigé vers l'extérieur}
		d:real;{pour l'équation aX+bY+cZ+d=0 de la face en coordonnées réelles}
		faceMere:byte;{pour patron, vaut 0 pour la face 1}
		numeroCharniere:byte;{pour patron, vaut 0 pour la face 1}
		CRot:array[1..12] of real;{coefficients de la rotation subie par la face}
		numPremierPlanCachant:word;
		surLaTranche:boolean;
		end;

	PpatronPolyedreConvexe=^TpatronPolyedreConvexe;
	TpatronPolyedreConvexe=object typeConvexe:byte;
		NbSommets,NbAretes,NbFaces:byte;
		sommet:array[1..NbSommetsMaxPatron] of Tsommet;
		arete:array[1..NbAretesMax] of Tarete;
		face:array[1..NbFacesMax] of TfaceDePatron;
		{pour la gestion des parties cachées}
		NbPlansCachants:word;
		planCachant:array[1..2*NbFacesMax+NbAretesMax] of TplanCachant;
		xG,yG,zG:real;
		coefDouverture:real;
		CrBis:array[1..12] of real;{utilisés à la construction comme variables locales}
		Aplat,ferme:boolean;

		procedure prepareCalculPartiesCachees(fig:PfigureGeospace);
		function cachePoint(X,Y,Z:real):boolean;
		procedure cacheSegment(ligneAemietter:PligneAemietter);
		{function aire:real;}
	end;


	PblocConvexe=^TblocConvexe;
	TBlocConvexe=object
		numConvexeCachant:array[1..NbConvexesMax] of byte;
		convexe:array[1..NbConvexesMax] of PobjetConvexe;

		function numeroLibre:byte;{0 si aucun}
		function NombreDeNumerosLibres:byte;
		end;

implementation

uses GEprecon;

procedure ordonne(var n1,n2:byte);
var sto:byte;
begin if n2>n1 then begin sto:=n1;n1:=n2;n2:=sto;end;end;
{-----------------------------------------------------------------}

			 {Méthodes de TligneAemietter}
procedure TligneAemietter.interClasse;
{le bout caché t1,t2 est ajouté dans le tableau des cf}
var i,numInf,numSup:byte;
begin if t1>1E-3 then t1:=t1-1E-3;if t2<1-1E-3 then t2:=t2+1E-3;
{if t1>5E-4 then t1:=t1-5E-4;if t2<1-5E-4 then t2:=t2+5E-4;}
if (t1>=cf[NbBout])or(t2<=cf[0]) then exit;
if t2>=cf[NbBout] then numSup:=NbBout
else begin numSup:=0;repeat inc(numSup) until cf[numSup]>t2;
	if debuCache xor (numSup mod 2=1) then begin
		for i:=0 to NbBout-numSup do cf[NbBout+1-i]:=cf[NbBout-i];
		inc(NbBout);cf[numSup]:=t2;end;
	end;
if t1<=cf[0] then numinf:=0
else begin numInf:=NbBout;repeat dec(numInf) until cf[numInf]<t1;
	if not(debuCache xor (numinf mod 2=1)) then begin
		for i:=0 to NbBout-numInf-1 do cf[NbBout+1-i]:=cf[NbBout-i];
		inc(NbBout);inc(numSup);inc(numInf);cf[numInf]:=t1;end;
	end;
if numSup>numInf+1 then begin
	for i:=0 to NbBout-numSup do cf[numInf+1+i]:=cf[numSup+i];
	dec(NbBout,numSup-numInf-1);end;
if numInf=0 then debucache:=true;end;
{-----------------------------------------------------------------}
procedure TligneAemietter.initLigne(fig:PfigureGeospace;P1,P2:Tpoint3D);
var psBis:real;plutotVerticale:boolean;
begin 
debuCache:=false;NbBout:=1;cf[0]:=0;cf[1]:=1;horsEcran:=false;
with P1 do begin X1:=X;Y1:=Y;Z1:=Z;end;
with P2 do begin XV:=X-X1;YV:=Y-Y1;ZV:=Z-Z1;end;
{il faut recouper avec les bords de l'écran pour éviter les ennuis
avec les cartes graphiques très fines comme celle de Colette}
with fig^ do begin
ps:=coefHx*XV+coefHy*YV+coefHz*ZV;{abscisse-Ecran de P1P2}
psBis:=coefVx*XV+coefVy*YV+coefVz*ZV;{ordonnee-Ecran de P1P2}
if (abs(ps)<largCadre)and(abs(psbis)<hautCadre) then exit;
plutotVerticale:=abs(ps)/largCadre<abs(psbis)/hautCadre;
t1:=0;t2:=1;
if plutotVerticale then begin
	nu:=coefVx*X1+coefVy*Y1+coefVz*Z1+YorigEcr;{ordonnee écran de P1}
	horsEcran:=((psbis>0)and((nu>hautCadre-1)or(nu+psbis<1)))
		or((psbis<0)and((nu<1)or(nu+psbis>hautCadre-1)));
	if horsEcran then exit;
	m:=-nu/psbis;{paramètre de l'intersection avec le haut de l'écran}
	if psbis>0 then begin if m>0 then t1:=m;end else if m<1 then t2:=m;
	m:=(hautcadre-nu)/psbis;{paramètre de l'intersection avec le bas de l'écran}
	if psbis>0 then begin if m<1 then t2:=m;end else if m>0 then t1:=m;
end else begin
	nu:=coefHx*X1+coefHy*Y1+coefHz*Z1+XorigEcr;
	horsEcran:=((ps>0)and((nu>largCadre-1)or(nu+ps<1)))
		or((ps<0)and((nu<1)or(nu+ps>largCadre-1)));
	if horsEcran then exit;
	m:=-nu/ps;{paramètre de l'intersection avec la gauche de l'écran}
	if ps>0 then begin if m>0 then t1:=m;end else if m<1 then t2:=m;
	m:=(largCadre-nu)/ps;{paramètre de l'intersection avec la droite de l'écran}
	if ps>0 then begin if m<1 then t2:=m;end else if m>0 then t1:=m;
end;
if (t1=0)and(t2=1) then exit;
if t1>0 then begin X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;end;
m:=t2-t1;XV:=XV*m;YV:=YV*m;ZV:=ZV*m;
end;end;
{-----------------------------------------------------------------}
procedure TligneAemietter.enregistre(fig:PfigureGeospace;ligneEmiettee:PligneEmiettee);
var i:byte;P:Tpoint3D;
begin with fig^,ligneEmiettee^,P do begin
if HorsEcran then NbBouts:=0 else NbBouts:=NbBout;if NbBouts=0 then exit;
debutCache:=debuCache;if NbBouts>NbBoutsMax then NbBouts:=NbBoutsMax;
for i:=0 to NbBouts do begin X:=round(X1+cf[i]*XV);Y:=round(Y1+cf[i]*YV);
	Z:=round(Z1+cf[i]*ZV);
	Xec[i]:=Xecra(P);
	Yec[i]:=Yecra(P);end;
end;end;
{-----------------------------------------------------------------}

			{Méthodes de Tface}
function Tface.sommetDeFace(numS:byte):boolean;
var i:byte;
begin sommetDeFace:=false;
for i:=1 to NbCotes do if numS=numSom[i] then begin sommetDeFace:=true;
	exit;end;end;
{-----------------------------------------------------------------}


			{Méthodes de TpolyedreConvexe}
procedure TpolyedreConvexe.completeArete(n1,n2,numF:byte);
var numArete:byte;
begin ordonne(n1,n2);numArete:=0;
repeat inc(numArete) until (arete[numArete].P1=n1)and(arete[numArete].P2=n2);
with arete[numArete] do begin F2:=numF;
	include(ensSommetsInterditsPour[P1],P2);include(ensSommetsInterditsPour[P2],P1);
end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.ajouteArete(n1,n2,numF:byte);
begin ordonne(n1,n2);inc(NbAretes);
with arete[NbAretes] do begin F1:=numF;F2:=numF;P1:=n1;P2:=n2;
	include(ensSommetsReliesA[P1],P2);include(ensSommetsReliesA[P2],P1);
	autoVisible:=casPolygone;end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin NbPlansCachants:=0;
{recherche des faces cachantes}
for i:=1 to NbFaces do with face[i] do begin
  {en projection centrale, on prendra le signe de a*Xoeil+b*Yoeil+c*zOeil+d}
	cachante:=produitScalaire3D(a,b,c,Xdebout,Ydebout,Zdebout)>1E-4;
	if cachante then begin inc(NbPlansCachants);
		with planCachant[NbPlansCachants] do begin u:=a;v:=b;w:=c;t:=d;end;
		end;
	end;
{recherche des arêtes visibles et sur le contour apparent}
for i:=1 to NbAretes do with arete[i] do begin
	autoVisible:=face[F1].cachante or face[F2].cachante or casPolygone;
	if face[F1].cachante Xor face[F2].cachante then begin {arête du contour}
		inc(NbPlansCachants);
		with planCachant[NbPlansCachants] do begin
		{calculer l'équation du plan frontal contenant l'arête}
    {en projection centrale, on prendra l'équation du plan contenant l'arête et l'oeil}
		produitVectoriel(sommet[P1].X-sommet[P2].X,sommet[P1].Y-sommet[P2].Y,
			sommet[P1].Z-sommet[P2].Z,Xdebout,Ydebout,Zdebout,u,v,w);
			unitarise3D(u,v,w);
			with sommet[P1] do t:=-u*X-v*Y-w*Z;
			if u*xG+v*yG+w*zG+t>0 then begin u:=-u;v:=-v;w:=-w;t:=-t;end;
			end;
		end;
	end;
	{passage aux coordonnées tournables}
for i:=1 to NbPlansCachants do with planCachant[i] do t:=t*coefReelsEntiers+1;
end;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.cachePoint(X,Y,Z:real):boolean;
var i:byte;
begin if NbPlansCachants=0 then begin cachePoint:=false;exit;end;
if casPolygone then begin
	with planCachant[1] do
	if u*X+v*Y+w*Z+t>-4 then begin cachePoint:=false;exit;end;
	for i:=2 to NbPlanscachants do with planCachant[i] do
	if u*X+v*Y+w*Z+t>1 then begin cachePoint:=false;exit;end;
end else
for i:=1 to NbPlanscachants do with planCachant[i] do
	if u*X+v*Y+w*Z+t>-4 then begin cachePoint:=false;exit;end;
cachePoint:=NbPlansCachants<>0;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.PointDedansOuDessus(X,Y,Z:real):boolean;
var i:byte;NbF:byte;
begin NbF:=NbFaces;if casPolygone then inc(NbF,NbAretes);
for i:=1 to NbF do with face[i] do
	if a*X+b*Y+c*Z+d>1E-6 then begin pointDedansOuDessus:=false;exit;end;
pointDedansOuDessus:=true;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.cacheSegment(ligneAemietter:PligneAemietter);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
var i:byte;
begin if NbPlansCachants=0 then exit;with ligneAemietter^ do begin t1:=0;t2:=1;
for i:=1 to NbPlanscachants do with planCachant[i] do begin
	ps:=u*XV+v*YV+w*ZV;nu:=u*X1+v*Y1+w*Z1+t;
	if abs(ps)<10 then begin if nu<-5 then continue else exit;end
	else begin m:=-nu/ps;
		if ps>0 then begin if m<t1 then exit else if m>t2 then continue else t2:=m;end
		else if m<t1 then continue else if m>t2 then exit else t1:=m;end;
end;
interclasse;end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.limiteSegment(fig:PfigureGeospace;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
var NbF:byte;
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
var ps,nu,m,t1,t2,XV,YV,ZV:real;i:byte;
begin with fig^ do begin
NbF:=NbFaces;
if casPolygone then inc(NbF,NbAretes);
XV:=X2-X1;YV:=Y2-Y1;ZV:=Z2-Z1;
t1:=0;t2:=1;segmentHS:=true;
for i:=1 to NbF do with face[i] do begin
	ps:=a*XV+b*YV+c*ZV;nu:=a*X1+b*Y1+c*Z1+d;
	if abs(ps)<1E-6 then begin if nu<1E-4 then continue else exit;end
	else begin m:=-nu/ps;
		if ps>0 then begin if m<t1 then exit else if m>t2 then continue else t2:=m;end
		else if m<t1 then continue else if m>t2 then exit else t1:=m;
	end;
end;
segmentHS:=false;
X2:=X1+t2*XV;Y2:=Y1+t2*YV;Z2:=Z1+t2*ZV;X1:=X1+t1*XV;Y1:=Y1+t1*YV;Z1:=Z1+t1*ZV;
end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.ordonneFace(numFace:byte;var HS:boolean;var numCauseHS:word);
{A l'appel de cette méthode, la face doit avoir son équation (a,b,c,d) calculée. Les
numéros des sommets de la première arête doivent être rangés dans numSom[1],numSom[2].
ensSommetsDansFace doit être rempli}
var u,v,w,t,{équation du plan orthogonal à la face contenant l'arête recherchée}
		XV1,YV1,ZV1,{coordonnées du vecteur de l'arête connue dont on veut la suivante}
		XV2,YV2,ZV2,{coordonnées du vecteur de la peut-être arête suivante}
		X0,Y0,Z0,{coordonnées du sommet charnière}
		niv:real;{position d'un autre sommet par rapport à l'arête potentielle}
		i,j,n1,n2,n3,n4:byte;
		possible:boolean;
		ensLocal:byteSet;
begin with face[numFace] do begin n1:=numSom[1];n2:=numSom[2];NbCotes:=1;n3:=0;
if NbAretes=NbAretesMax then begin HS:=true;numCauseHS:=er_tropDaretes;exit;end;
if numFace=1 then ajouteArete(n1,n2,1) else completeArete(n1,n2,numFace);
repeat {recherche de l'arête suivante}
	exclude(ensSommetsDansFace,n2);{n2 a déjà été utilisé comme extrémité d'arête}
	ensLocal:=ensSommetsDansFace-[n1];
	if ensLocal*ensSommetsReliesA[n2]<>[] then begin {l'arête a déjà été
		trouvée à partir d'une autre face}
		n3:=0;ensLocal:=ensLocal*ensSommetsReliesA[n2];
		repeat inc(n3)until n3 in ensLocal;
		inc(NbCotes);
		if NbCotes>NbCotesMax then begin HS:=true;numCauseHS:=er_tropDeCotes;exit;end;
		numSom[NbCotes+1]:=n3;
		completeArete(n2,n3,numFace);
		n1:=n2;n2:=n3;
		continue;
		end;
	X0:=sommet[n2].X;Y0:=sommet[n2].Y;Z0:=sommet[n2].Z;
	XV1:=X0-sommet[n1].X;YV1:=Y0-sommet[n1].Y;ZV1:=Z0-sommet[n1].Z;
	n3:=1;
	while not(n3 in ensLocal)	do inc(n3);
	repeat {recherche de l'extrémité de l'arête suivante}
		XV2:=sommet[n3].X-X0;YV2:=sommet[n3].Y-Y0;ZV2:=sommet[n3].Z-Z0;
		produitVectoriel(XV2,YV2,ZV2,a,b,c,u,v,w);
		{u,v,w vecteur orthogonal à V2, dans le plan de la face, vers l'extérieur}
		unitarise3D(u,v,w);t:=-(u*X0+v*Y0+w*Z0);
		ensSommetsSurSegment:=[];
		n4:=n3+1;
		while (n4<=NbSommets)and not(n4 in ensLocal) do inc(n4);
		possible:=true;
		while n4<=NbSommets do begin
			with sommet[n4] do niv:=u*X+v*Y+w*Z+t;
			if niv<-1E-6 then begin inc(n4);{sommet derrière arête}
				while (n4<=NbSommets)and not(n4 in ensLocal) do inc(n4);
			end else if niv>1E-6 then begin {sommet devant}possible:=false;n3:=n4;break;
			end else begin{sommet sur arête, éliminer celui entre les deux autres}
			if norme3D(sommet[n4].X-X0,sommet[n4].Y-Y0,sommet[n4].Z-Z0)>norme3D(XV2,YV2,ZV2)
				then begin include(ensSommetsSurSegment,n3);n3:=n4;n4:=n3+1;
				while (n4<=NbSommets)and not(n4 in ensLocal) do inc(n4);
				XV2:=sommet[n3].X-X0;YV2:=sommet[n3].Y-Y0;ZV2:=sommet[n3].Z-Z0;
				end else begin include(ensSommetsSurSegment,n4);inc(n4);
					while (n4<=NbSommets)and not(n4 in ensLocal) do inc(n4);
					end;
				end;
			end;
	until possible;
	{enregistrement de la nouvelle arête}
	inc(NbCotes);
	if NbCotes>NbCotesMax then begin HS:=true;numCauseHS:=er_tropDeCotes;exit;end;
	numSom[NbCotes+1]:=n3;
	if NbAretes=NbAretesMax then begin HS:=true;numCauseHS:=er_tropDaretes;exit;end;
	ajouteArete(n2,n3,numFace);
	n1:=n2;n2:=n3;
	{abandon d'éventuels sommets situés sur cette nouvelle arête}
	if ensSommetsSurSegment<>[] then for n4:=1 to NbSommets do if n4 in ensSommetsSurSegment
		then begin
		if casAvecsommets and not casPolygone then begin
			HS:=true;numCauseHS:=er_sommetSurArete;numSConteste:=n4;
			numSconteste2:=n1;numSconteste3:=n2;
			exit;end;
		include(ensSommetsAbandonnes,n4);exclude(ensSommetsDansFace,n4);end;
until n3=numSom[1];{la boucle est bouclée}
{élimination de certaines possibilités d'arêtes}
for i:=1 to NbCotes do include(ensSommetsInterditsPour[numSom[i]],numSom[i+1]);
if NbCotes>3 then begin {on élimine les segments qui coupent la face en diagonale}
	for j:=3 to NbCotes-1 do begin
	include(ensSommetsInterditsPour[numSom[1]],numSom[j]);
	include(ensSommetsInterditsPour[numSom[j]],numSom[1]);end;
	for i:=2 to NbCotes-2 do for j:=i+2 to NbCotes do begin
		include(ensSommetsInterditsPour[numSom[i]],numSom[j]);
		include(ensSommetsInterditsPour[numSom[j]],numSom[i]);end;
	end;
{recherche et abandon de sommets à l'intérieur de la face}
exclude(ensSommetsDansFace,numSom[1]);
if ensSommetsDansFace<>[] then begin HS:=casAvecSommets;
	for n4:=1 to NbSommets do if n4 in ensSommetsDansFace then begin
		if HS then begin numSconteste:=n4;numSconteste2:=numFace;
			if casPolygone then numCauseHS:=er_sommetInterieurPolygone
					else numCauseHS:=er_sommetInterieurFace;
			exit;end;
		include(ensSommetsAbandonnes,n4);
		end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.rechercheFace1(var HS:boolean;var numCauseHS:word);
var u,v,w,t,X0,Y0,Z0,XV1,YV1,ZV1,niv:real;
		n1,n2,n3,n4:byte;
		faceTrouvee:boolean;
begin with face[1] do begin
{initialisations}
ensSommetsAbandonnes:=[];NbAretes:=0;n2:=0;
faceTrouvee:=false;X0:=0;Y0:=0;Z0:=0;XV1:=0;YV1:=0;ZV1:=0;
faceSautee:=false;faceDeRattachement:=0;numeroCoteRattachement:=0;
for n1:=1 to NbSommets do begin ensSommetsReliesA[n1]:=[];
	ensSommetsInterditsPour[n1]:=[n1];end;
{recherche de la face 1}
for n1:=1 to NbSommets-2 do if not(n1 in ensSommetsAbandonnes) then begin
	with sommet[n1] do begin X0:=X;Y0:=Y;Z0:=Z;end;
	for n2:=n1+1 to NbSommets-1 do if not(n2 in ensSommetsAbandonnes) then begin
		with sommet[n2] do begin XV1:=X-X0;YV1:=Y-Y0;ZV1:=Z-Z0;end;
		if norme3D(XV1,YV1,ZV1)<1E-6 then begin {sommets confondus}
			HS:=casAvecSommets and not casPolygone;
			if HS then begin numSconteste:=n1;numSconteste2:=n2;
				numCauseHS:=er_sommetsConfondus;exit;end;
			include(ensSommetsAbandonnes,n2);continue;end;
		for n3:=n2+1 to NbSommets do if not(n3 in ensSommetsAbandonnes) then begin
			with sommet[n3] do produitVectoriel(XV1,YV1,ZV1,X-X0,Y-Y0,Z-Z0,a,b,c);
			d:=norme3D(a,b,c);
			if d<1E-6 then continue;{sommets alignés}
			a:=a/d;b:=b/d;c:=c/d;d:=-(a*X0+b*Y0+c*Z0);{équation du plan}
			pointsDevant:=false;pointsDerriere:=false;
			ensSommetsDansFace:=[n1,n2,n3];
			ensSommetsInterdits:=ensSommetsAbandonnes+ensSommetsDansFace;
			for n4:=1 to NbSommets do if not(n4 in ensSommetsInterdits) then begin
				with sommet[n4] do niv:=a*X+b*Y+c*Z+d;
				if niv>1E-6 then pointsDevant:=true
					else if niv<-1E-6 then pointsDerriere:=true
					else include(ensSommetsDansFace,n4);
				if pointsDevant and pointsDerriere then break;
				end;{sortie de la boucle n4}
			if casPolygone and(pointsDevant or pointsDerriere) then begin HS:=true;
				numCauseHS:=er_sommetsNonCoplanaires;exit;end;
			if not casPolygone and not pointsDevant and not pointsDerriere then begin
				HS:=true;numCauseHS:=er_sommetsCoplanaires;exit;end;
			faceTrouvee:=not pointsDevant or not pointsDerriere;
			if faceTrouvee then break;
			end;{sortie de la boucle n3}
		if faceTrouvee then break;
		end;{sortie de la boucle n2}
	if faceTrouvee then break;
	end;{sortie de la boucle n1}
HS:=not faceTrouvee;
if HS then begin numCauseHS:=er_sommetsalignes;exit;end;
if pointsDevant then begin a:=-a;b:=-b;c:=-c;d:=-d;end;{a,b,c vers l'extérieur}
{recherche de la première arête}
for n1:=1 to NbSommets-1 do if n1 in ensSommetsDansFace then begin
	with sommet[n1] do begin X0:=X;Y0:=Y;Z0:=Z;end;
	for n2:=n1+1 to NbSommets do if n2 in ensSommetsDansFace then begin
		with sommet[n2] do begin XV1:=X-X0;YV1:=Y-Y0;ZV1:=Z-Z0;end;
		if norme3D(XV1,YV1,ZV1)<1E-6 then begin {sommets confondus}
			HS:=casAvecSommets and not casPolygone;
			if HS then begin numSconteste:=n1;numSconteste2:=n2;
				numCauseHS:=er_sommetsConfondus;exit;end;
			include(ensSommetsAbandonnes,n2);exclude(ensSommetsDansFace,n2);continue;end;
		produitVectoriel(XV1,YV1,ZV1,a,b,c,u,v,w);
		{u,v,w vecteur orthogonal à V, dans le plan de la face}
		unitarise3D(u,v,w);t:=-(u*X0+v*Y0+w*Z0);
		ensSommetsSurSegment:=[];pointsDevant:=false;pointsDerriere:=false;
		for n3:=1 to NbSommets do if (n3 in ensSommetsDansFace)and(n3<>n1)and(n3<>n2)
			then begin with sommet[n3] do niv:=u*X+v*Y+w*Z+t;
			if niv>1E-6 then pointsDevant:=true
				else if niv<-1E-6 then pointsDerriere:=true
				else include(ensSommetsSurSegment,n3);
			if pointsDevant and pointsDerriere then break;
			end;
		if not pointsDevant or not pointsDerriere then break;
		end;
	if not pointsDevant or not pointsDerriere then break;
	end;
{élimination des sommets intermédiaires superflus sur cette arête}
if ensSommetsSurSegment<>[] then for n3:=1 to NbSommets do
	if n3 in ensSommetsSursegment then with sommet[n3] do begin
	if produitScalaire3D(XV1,YV1,ZV1,X-X0,Y-Y0,Z-Z0)<0 then begin {n1 entre n2 et n3}
		HS:=casAvecSommets and not casPolygone;
		if HS then begin numSconteste:=n1;numSconteste2:=n2;numSconteste3:=n3;
			numCauseHS:=er_sommetSurArete;exit;end;
		include(ensSommetsAbandonnes,n1);exclude(ensSommetsDansFace,n1);n1:=n3;
		X0:=sommet[n1].X;Y0:=sommet[n1].Y;Z0:=sommet[n1].Z;
		XV1:=sommet[n2].X-X0;YV1:=sommet[n2].Y-Y0;ZV1:=sommet[n2].Z-Z0;
	end else if produitScalaire3D(XV1,YV1,ZV1,sommet[n2].X-X,sommet[n2].Y-Y,sommet[n2].Z-Z)<0
		then begin {n2 entre n1 et n3}include(ensSommetsAbandonnes,n2);
		HS:=casAvecSommets and not casPolygone;
		if HS then begin numSconteste:=n2;numSconteste2:=n1;numSconteste3:=n3;
			numCauseHS:=er_sommetSurArete;exit;end;
		exclude(ensSommetsDansFace,n2);n2:=n3;
		XV1:=sommet[n2].X-X0;YV1:=sommet[n2].Y-Y0;ZV1:=sommet[n2].Z-Z0;
	end else begin{n3 entre n2 et n1} include(ensSommetsAbandonnes,n3);
		HS:=casAvecSommets and not casPolygone;
		if HS then begin numSconteste:=n3;numSconteste2:=n1;numSconteste3:=n2;
			numCauseHS:=er_sommetSurArete;exit;end;
		exclude(ensSommetsDansFace,n3);end;
	end;
if pointsDevant then begin n3:=n1;n1:=n2;n2:=n3;end;{on ordonne l'arête}
numSom[1]:=n1;numSom[2]:=n2;
{recherche des autres arêtes}
ordonneFace(1,HS,numCauseHS);
{suppression sans attendre des sommets abandonnés pour un polygone}
if not HS and casPolygone and(ensSommetsAbandonnes<>[]) then
	for n1:=NbSommets downto 1 do if n1 in ensSommetsAbandonnes then begin
	for n2:=n1 to NbSommets-1 do sommet[n2]:=sommet[n2+1];
	dec(NbSommets);
	for n2:=1 to NbAretes do with arete[n2] do begin
		if P1>n1 then dec(P1);if P2>n1 then dec(P2);end;
	with face[1] do for n3:=1 to NbCotes+1 do
		if numSom[n3]>n1 then dec(numSom[n3]);
	end;
end;end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.calculeFacesEtAretes(var HS:boolean;var numCauseHS:word);
var i,j,num,derniereFaceEncerclee:byte;
		X0,Y0,Z0,XV1,YV1,ZV1:real;

	function tenteFace(n1,n2,n3,faceMere,numeroCharniere:byte):byte;
	{renvoie 0 si c'est la bonne, sinon le numéro d'un point qui est devant}
	var n4:byte;niv:real;
	begin with face[NbFaces]do begin
	with sommet[n3] do produitVectoriel(XV1,YV1,ZV1,X-X0,Y-Y0,Z-Z0,a,b,c);
	unitarise3D(a,b,c);d:=-(a*X0+b*Y0+c*Z0);
	for n4:=n3+1 to NbSommets do if not(n4 in ensSommetsInterdits) then	begin
		with sommet[n4] do niv:=a*X+b*Y+c*Z+d;
		if niv>1E-6 then begin tenteFace:=n4;exit;end
		else if niv>-1E-6 then include(ensSommetsDansFace,n4);
		end;
	ordonneFace(NbFaces,HS,numCauseHS);tenteFace:=0;end;end;
	{----------------------------}
	procedure creeFaceAdjacente(n1,n2,faceMere,numeroCharniere:byte);
	var k:byte;
	begin inc(NbFaces);
	if NbFaces>NbFacesMax then begin HS:=true;numCauseHS:=er_tropDeFaces;exit;end;
	with face[NbFaces] do begin faceSautee:=false;faceDeRattachement:=faceMere;
		numeroCoteRattachement:=numeroCharniere;numSom[1]:=n1;numSom[2]:=n2;end;
	with sommet[n1] do begin X0:=X;Y0:=Y;Z0:=Z;end;
	with sommet[n2] do begin XV1:=X-X0;YV1:=Y-Y0;ZV1:=Z-Z0;end;
	k:=1;while (k in ensSommetsInterdits) do inc(k);
	while k<>0  do begin ensSommetsDansFace:=[n1,n2,k];
		k:=tenteFace(n1,n2,k,faceMere,numeroCharniere);if HS then exit;end;
	end;
	{--------------------------------}
	procedure creeFacesAdjacentes(faceConcernee:byte);
	var i:byte;
	begin with face[faceConcernee]do begin ensSommetsInterdits:=ensSommetsAbandonnes;
	for i:=1 to NbCotes do include(ensSommetsInterdits,numSom[i]);
	for i:=1 to NbCotes do if not( numSom[i] in ensSommetsInterditsPour[numSom[i+1]])
		then begin
		creeFaceAdjacente(numSom[i+1],numSom[i],faceConcernee,i);if HS then exit;end;
	end;end;
	{--------------------------------}
begin rechercheFace1(HS,numCauseHS);if HS then exit;NbFaces:=1;
{recherche des autres faces}
derniereFaceEncerclee:=0;
repeat inc(derniereFaceEncerclee);
	with face[derniereFaceEncerclee] do {pour prismes et pyramides}
		if (faceDeRattachement>0)and(NbCotes*2>=NbSommets)and(NbCotes>4) then
			begin faceSautee:=true;continue;end;
	creeFacesAdjacentes(derniereFaceEncerclee);
	if HS then exit;
until derniereFaceEncerclee=NbFaces;
{récupération de faces éventuellement oubliées à cause des contraintes
utilisées en prévision des patrons de prismes et de cylindres}
derniereFaceEncerclee:=1;
repeat inc(derniereFaceEncerclee);
	if face[derniereFaceEncerclee].faceSautee then begin
		creeFacesAdjacentes(derniereFaceEncerclee);
		if HS then exit;
		end;
until derniereFaceEncerclee=NbFaces;
{contrôle si sommets tous pris}
for i:=1 to NbSommets do if not(i in ensSommetsAbandonnes)and(ensSommetsReliesA[i]=[])
	then begin HS:=casAvecSommets;
	if HS then begin numCauseHS:=er_sommetInterieurPolyedre;numSconteste:=i;exit;end;
	include(ensSommetsAbandonnes,i);
	end;
{suppression des sommetsAbandonnes}
if ensSommetsAbandonnes<>[] then for i:=NbSommets downto 1 do
	if i in ensSommetsAbandonnes then begin
	for j:=i to NbSommets-1 do sommet[j]:=sommet[j+1];
	dec(NbSommets);
	for j:=1 to NbAretes do with arete[j] do begin
		if P1>i then dec(P1);if P2>i then dec(P2);end;
	for j:=1 to NbFaces do with face[j] do for num:=1 to NbCotes+1 do
		if numSom[num]>i then dec(numSom[num]);
	end;
end;
{-----------------------------------------------------------------}
procedure TpolyedreConvexe.calculePolygone(var HS:boolean;var numCauseHS:word);
var i,numPtDep,numPtSuiv:byte;u,v,w:real;
begin rechercheFace1(HS,numCauseHS);if HS then exit;
NbFaces:=2;face[2]:=face[1];
with face[2] do begin u:=a;v:=b;w:=c;a:=-a;b:=-b;c:=-c;d:=-d;
	for i:=1 to NbCotes+1 do numSom[i]:=face[1].numSom[NbCotes+2-i];end;
for i:=1 to NbAretes do with arete[i] do begin F2:=2;autovisible:=true;end;
{rajouter dans les faces suivantes les équations des plans
contenant les arêtes et orthogonaux au plan du polygone}
for i:=1 to NbAretes do with arete[i],face[i+2] do begin
	numPtDep:=face[1].numSom[i];numPtSuiv:=face[1].numSom[i+1];
	a:=sommet[numPtSuiv].X-sommet[numPtDep].X;
	b:=sommet[numPtSuiv].Y-sommet[numPtDep].Y;
	c:=sommet[numPtSuiv].Z-sommet[numPtDep].Z;
	unitarise3D(a,b,c);
	produitVectoriel(a,b,c,u,v,w,a,b,c);
	with sommet[P1] do d:=-a*X-b*Y-c*Z;
end;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.aireDeFace(numFace:byte):real;
var i:byte;var X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,total:real;
begin with face[numFace] do begin total:=0;
with sommet[numSom[1]] do begin X0:=X;Y0:=Y;Z0:=Z;end;
with sommet[numSom[2]] do begin X2:=X-X0;Y2:=Y-Y0;Z2:=Z-Z0;end;
for i:=2 to NbCotes-1 do begin X1:=X2;Y1:=Y2;Z1:=Z2;
	with sommet[numSom[i+1]] do begin X2:=X-X0;Y2:=Y-Y0;Z2:=Z-Z0;end;
	produitVectoriel(X1,Y1,Z1,X2,Y2,Z2,X1,Y1,Z1);
	total:=total+norme3D(X1,Y1,Z1);end;
aireDeFace:=total/2;end;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.aire:real;
var total:real;i:byte;
begin if casPolygone then aire:=aireDeFace(1) else begin
total:=0;for i:=1 to NbFaces do total:=total+aireDeFace(i);aire:=total;end;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.volume:real;
var total:real;i:byte;
begin total:=0;for i:=1 to NbFaces do with face[i] do
	total:=total+aireDeFace(i)*abs(a*XG+b*YG+c*ZG+d);volume:=total/3;end;
{-----------------------------------------------------------------}
function TpolyedreConvexe.perimetre:real;{pour polygone convexe}
var i:byte;var X1,Y1,Z1,total:real;
begin with face[1] do begin total:=0;
with sommet[numSom[1]] do begin X1:=X;Y1:=Y;Z1:=Z;end;
for i:=1 to NbCotes do with sommet[numSom[i+1]] do begin
	total:=total+norme3D(X-X1,Y-Y1,Z-Z1);X1:=X;Y1:=Y;Z1:=Z;end;
perimetre:=total;end;end;
{-----------------------------------------------------------------}

						{méthodes de TcercleConvexe}

function TcercleConvexe.cachePoint(X,Y,Z:real):boolean;
var m:real;{m distance du point au plan en unités entières}
begin if not cachant then begin cachePoint:=false;exit;end;
{en projection centrale, il faudra utiliser l'intersection
de la ligne du point à l'oeil avec le plan du cercle}
m:=cer_u*X+cer_v*Y+cer_w*Z+cer_t;
if m>-1 then begin cachePoint:=false;exit;end;
m:=-m;
cachePoint:=sqr(X+m*XTR-XCT)+sqr(Y+m*YTR-YCT)+sqr(Z+m*ZTR-ZCT)<R2T;
end;
{-----------------------------------------------------------------}
procedure TcercleConvexe.cacheSegment(ligneAemietter:PligneAemietter);
begin with ligneAemietter^ do begin if not cachant then exit;t1:=0;t2:=1;
ps:=cer_u*XV+cer_v*YV+cer_w*ZV;nu:=cer_u*X1+cer_v*Y1+cer_w*Z1+cer_t;{positions par rapport au plan du cercle}
{on cherche la partie du segment qui est derrière le plan du cercle}
if abs(ps)<1 then begin if nu>=-1 then exit;end
else begin m:=-nu/ps;
	if ps>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
	else if m>t1 then if m>t2 then exit else t1:=m;end;
{on projette sur le plan du cercle, parallèlement au vecteur normal de l'écran}
{en projection centrale, il faudra calculer les points d'intersection des lignes reliant
les extrémités du segment à l'oeil}
XAB:=XV-ps*XTR;YAB:=YV-ps*YTR;ZAB:=ZV-ps*ZTR;
XCA:=X1-nu*XTR-XCT;YCA:=Y1-nu*YTR-YCT;ZCA:=Z1-nu*ZTR-ZCT;
{on calcule l'intersection avec le cercle}
CAAB:=XCA*XAB+YCA*YAB+ZCA*ZAB;AB2:=sqr(XAB)+sqr(YAB)+sqr(ZAB);
delta:=sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-R2T);
if delta<1 then exit;delta:=sqrt(delta);
k1:=(-CAAB-delta)/AB2;if k1>=t2 then exit else if k1>t1 then t1:=k1;
k2:=(-CAAB+delta)/AB2;if k2<=t1 then exit else if k2<t2 then t2:=k2;
interclasse;end;end;
{-----------------------------------------------------------------}
function TcercleConvexe.PointDedansOuDessus(X,Y,Z:real):boolean;
begin pointDedansOuDessus:=(abs(cer_a*X+cer_b*Y+cer_c*Z+cer_d)<1E-6)
	and(norme3D(X-cer_XC,Y-cer_YC,Z-cer_ZC)<rayon+1E-6);end;
{-----------------------------------------------------------------}
procedure TcercleConvexe.limiteSegment(fig:PfigureGeospace;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with fig^ do begin
segmentHS:=(abs(cer_a*X1+cer_b*Y1+cer_c*Z1+cer_d)>1E-6)or(abs(cer_a*X2+cer_b*Y2+cer_c*Z2+cer_d)>1E-6);
if segmentHS then exit;
XCA:=X1-cer_XC;YCA:=Y1-cer_YC;ZCA:=Z1-cer_ZC;
XAB:=X2-X1;YAB:=Y2-Y1;ZAB:=Z2-Z1;
CAAB:=produitScalaire3D(XCA,YCA,ZCA,XAB,YAB,ZAB);
AB2:=sqr(XAB)+sqr(YAB)+sqr(ZAB);
delta:=sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-sqr(rayon));
segmentHS:=delta<1E-4;if segmentHS then exit;
k1:=(-CAAB-sqrt(delta))/AB2;k2:=(-CAAB+sqrt(delta))/AB2;
segmentHS:=(k2<=0)or(k1>=1);
if (k2<=0)or(k1>=1) then exit;if segmentHS then exit;
if k1<0 then k1:=0;if k2>1 then k2:=1;
if k2<1 then begin X2:=X1+k2*XAB;Y2:=Y1+k2*YAB;Z2:=Z1+k2*ZAB;end;
if k1>0 then begin X1:=X1+k1*XAB;Y1:=Y1+k1*YAB;Z1:=Z1+k1*ZAB;end;
end;end;
{-----------------------------------------------------------------}
procedure TcercleConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
begin with fig^ do begin
cosi:=produitScalaire3D(cer_a,cer_b,cer_c,Xdebout,Ydebout,Zdebout);
cachant:=abs(cosi)>1E-4;if not cachant then exit;
if cosi>0 then begin cer_u:=cer_a;cer_v:=cer_b;cer_w:=cer_c;cer_t:=cer_d;end
	else begin cer_u:=-cer_a;cer_v:=-cer_b;cer_w:=-cer_c;cer_t:=-cer_d;cosi:=-cosi;end;
{en projection centrale, il faudra définir et utiliser d'autres coefficients}  
XTR:=Xdebout/cosi;
YTR:=Ydebout/cosi;
ZTR:=Zdebout/cosi;
cer_t:=cer_t*coefReelsEntiers;
R2T:=sqr(rayon*coefReelsEntiers);
XCT:=cer_XC*coefReelsEntiers;
YCT:=cer_YC*coefReelsEntiers;
ZCT:=cer_ZC*coefReelsEntiers;
end;end;
{-----------------------------------------------------------------}
function TcercleConvexe.aire:real;
begin aire:=pi*sqr(rayon);end;
{-----------------------------------------------------------------}

						{méthodes de TsphereConvexe}

function TsphereConvexe.cachePoint(X,Y,Z:real):boolean;
begin cachePoint:=false;
{en projection centrale il faudra revoir ce calcul}
n1P1:=abs(uP1*X+vP1*Y+wP1*Z+tP1);if n1P1>RTmin then exit;
n1P2:=abs(uP2*X+vP2*Y+wP2*Z+tP2);if n1P2>RTmin then exit;
n1P3:=sph_u*X+sph_v*Y+sph_w*Z+sph_t;if n1P3>RTmin then exit;
n1P1:=sqr(n1P1)+sqr(n1P2);if n1P1>R2Tmin then exit;
cachePoint:=(n1P3<-1)or(n1P1+sqr(n1P3)<R2Tmin);
end;
{-----------------------------------------------------------------}
procedure TsphereConvexe.cacheSegment(ligneAemietter:PligneAemietter);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with ligneAemietter^ do begin t1:=0;t2:=1;
{on calcule l'intersection du segment projeté et du cercle de contour}
{il faudra revoir le calcul du cercle de contour en projection centrale}
ps:=sph_u*XV+sph_v*YV+sph_w*ZV;ps2:=sqr(ps);
AB2:=sqr(XV)+sqr(YV)+sqr(ZV);
EF2:=AB2-ps2;
XCA:=X1-XCT;YCA:=Y1-YCT;ZCA:=Z1-ZCT;
nu:=XCA*sph_u+YCA*sph_v+ZCA*sph_w;
CA2:=sqr(XCA)+sqr(YCA)+sqr(ZCA)-R2T;
CAAB:=XV*XCA+YV*YCA+ZV*ZCA;CEEF:=CAAB-ps*nu;
EF2:=AB2-ps2;
delta:=sqr(CEEF)-EF2*(CA2-sqr(nu));
if delta<1 then exit;
delta:=sqrt(delta);
k1:=(-CEEF-delta)/EF2;if k1>=1 then exit;
k2:=(-CEEF+delta)/EF2;if k2<=0 then exit;
k1devant:=nu+k1*ps>1;k2devant:=nu+k2*ps>1;
if not k1devant and not k2devant then begin
	if k1>0 then t1:=k1;if k2<1 then t2:=k2;interclasse;exit;end;
{on calcule l'intersection réelle avec la sphère}
delta:=sqr(CAAB)-AB2*CA2;if delta<1 then exit;
delta:=sqrt(delta);
if k1devant then t1:=(-CAAB-delta)/AB2 else t1:=k1;
if k2devant then t2:=(-CAAB+delta)/AB2 else t2:=k2;
if t1<0 then t1:=0;if t2>1 then t2:=1;
interclasse;end;end;
{-----------------------------------------------------------------}
function TsphereConvexe.PointDedansOuDessus(X,Y,Z:real):boolean;
begin pointDedansOuDessus:=norme3D(X-sph_XC,Y-sph_YC,Z-sph_ZC)<rayon+1E-6;end;
{-----------------------------------------------------------------}
procedure TsphereConvexe.limiteSegment(fig:PfigureGeospace;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with fig^ do begin
XCA:=X1-sph_XC;YCA:=Y1-sph_YC;ZCA:=Z1-sph_ZC;
XAB:=X2-X1;YAB:=Y2-Y1;ZAB:=Z2-Z1;
CAAB:=produitScalaire3D(XCA,YCA,ZCA,XAB,YAB,ZAB);
AB2:=sqr(XAB)+sqr(YAB)+sqr(ZAB);
delta:=sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-sqr(rayon));
segmentHS:=delta<1E-4;if segmentHS then exit;
k1:=(-CAAB-sqrt(delta))/AB2;k2:=(-CAAB+sqrt(delta))/AB2;
segmentHS:=(k2<=0)or(k1>=1);
if (k2<=0)or(k1>=1) then exit;if segmentHS then exit;
if k1<0 then k1:=0;if k2>1 then k2:=1;
if k2<1 then begin X2:=X1+k2*XAB;Y2:=Y1+k2*YAB;Z2:=Z1+k2*ZAB;end;
if k1>0 then begin X1:=X1+k1*XAB;Y1:=Y1+k1*YAB;Z1:=Z1+k1*ZAB;end;
end;end;
{-----------------------------------------------------------------}
procedure TsphereConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
begin with fig^ do begin
sph_u:=Xdebout;sph_v:=Ydebout;sph_w:=Zdebout;sph_t:=-(sph_u*sph_XC+sph_v*sph_YC+sph_w*sph_ZC);
XTR:=Xdebout;
YTR:=Ydebout;
ZTR:=Zdebout;
sph_t:=sph_t*coefReelsEntiers;
R2T:=sqr(rayon*coefReelsEntiers);
XCT:=sph_XC*coefReelsEntiers;
YCT:=sph_YC*coefReelsEntiers;
ZCT:=sph_ZC*coefReelsEntiers;
RTmin:=rayon*coefReelsEntiers-1;
R2Tmin:=sqr(RTmin);
vecteurOrthogonalUnitaire(Xdebout,Ydebout,Zdebout,uP1,vP1,wP1);
produitVectoriel(Xdebout,Ydebout,Zdebout,uP1,vP1,wP1,uP2,vP2,wP2);
tP1:=-(uP1*XCT+vP1*YCT+wP1*ZCT);tP2:=-(uP2*XCT+vP2*YCT+wP2*ZCT);
{calculs à revoir avec de nouveaux coefficients en projection centrale}
end;end;
{-----------------------------------------------------------------}
function TsphereConvexe.aire:real;
begin aire:=4*pi*sqr(rayon);end;
{-----------------------------------------------------------------}
function TsphereConvexe.volume:real;
begin volume:=4*pi*sqr(rayon)*rayon/3;end;
{-----------------------------------------------------------------}

{méthodes de TcalotteConvexe}

function TcalotteConvexe.cachePoint(X,Y,Z:real):boolean;
begin cachePoint:=false;
n1P1:=abs(uP1*X+vP1*Y+wP1*Z+tP1);if n1P1>RTmin then exit;
n1P2:=abs(uP2*X+vP2*Y+wP2*Z+tP2);if n1P2>RTmin then exit;
{n1P3:=u*X+v*Y+w*Z+t;if n1P3>RTmin then exit;}
n1P1:=sqr(n1P1)+sqr(n1P2);if n1P1>R2Tmin then exit;
cachePoint:=(n1P3<-1)or(n1P1+sqr(n1P3)<R2Tmin);
{if sqrt(sqr(X-XCT)+sqr(Y-YCT)+sqr(Z-ZCT))<sqrt(R2T)-1 then begin
	cachePoint:=true;exit;end;
m:=u*X+v*Y+w*Z+t;
if m>-1 then begin cachePoint:=false;exit;end;
m:=-m;
cachePoint:=sqr(X+m*XTR-XCT)+sqr(Y+m*YTR-YCT)+sqr(Z+m*ZTR-ZCT)<R2T;}
end;
{-----------------------------------------------------------------}
procedure TcalotteConvexe.cacheSegment(ligneAemietter:PligneAemietter);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with ligneAemietter^ do begin t1:=0;t2:=1;

{on calcule l'intersection du segment projeté et du cercle de contour}
{ps:=u*XV+v*YV+w*ZV;ps2:=sqr(ps);}
AB2:=sqr(XV)+sqr(YV)+sqr(ZV);
EF2:=AB2-ps2;
XCA:=X1-XCT;YCA:=Y1-YCT;ZCA:=Z1-ZCT;
{nu:=XCA*u+YCA*v+ZCA*w;}
CA2:=sqr(XCA)+sqr(YCA)+sqr(ZCA)-R2T;
CAAB:=XV*XCA+YV*YCA+ZV*ZCA;CEEF:=CAAB-ps*nu;
EF2:=AB2-ps2;
delta:=sqr(CEEF)-EF2*(CA2-sqr(nu));
if delta<1 then exit;
delta:=sqrt(delta);
k1:=(-CEEF-delta)/EF2;if k1>=1 then exit;
k2:=(-CEEF+delta)/EF2;if k2<=0 then exit;
k1devant:=nu+k1*ps>1;k2devant:=nu+k2*ps>1;
if not k1devant and not k2devant then begin
	if k1>0 then t1:=k1;if k2<1 then t2:=k2;interclasse;exit;end;
{on calcule l'intersection réelle avec la sphère}
delta:=sqr(CAAB)-AB2*CA2;if delta<1 then exit;
delta:=sqrt(delta);
if k1devant then t1:=(-CAAB-delta)/AB2 else t1:=k1;
if k2devant then t2:=(-CAAB+delta)/AB2 else t2:=k2;
if t1<0 then t1:=0;if t2>1 then t2:=1;
interclasse;end;end;
{-----------------------------------------------------------------}
function TcalotteConvexe.PointDedansOuDessus(X,Y,Z:real):boolean;
begin pointDedansOuDessus:=(norme3D(X-XS,Y-YS,Z-ZS)<rayonS+1E-6)
and(casSphere or(a*X+b*Y+c*Z+d+1E-6>0));end;
{-----------------------------------------------------------------}
procedure TcalotteConvexe.limiteSegment(fig:PfigureGeospace;
	var X1,Y1,Z1,X2,Y2,Z2:real;var segmentHS:boolean);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
begin with fig^ do begin t1:=0;t2:=1;
XAB:=X2-X1;YAB:=Y2-Y1;ZAB:=Z2-Z1;
ps:=a*XAB+b*YAB+c*ZAB;nu:=a*X1+b*Y1+c*Z1+d;
	if abs(ps)<1E-6 then begin if not (nu<1E-4) then exit;end
	else begin m:=-nu/ps;
		if ps>0 then begin if m<t1 then exit else if m<t2 then t2:=m;end
		else if m>t1 then if m>t2 then exit else t1:=m;
	end;
XCA:=X1-XC;YCA:=Y1-YC;ZCA:=Z1-ZC;
CAAB:=produitScalaire3D(XCA,YCA,ZCA,XAB,YAB,ZAB);
AB2:=sqr(XAB)+sqr(YAB)+sqr(ZAB);
delta:=sqr(CAAB)-AB2*(sqr(XCA)+sqr(YCA)+sqr(ZCA)-sqr(rayonS));
segmentHS:=delta<1E-4;if segmentHS then exit;
k1:=(-CAAB-sqrt(delta))/AB2;k2:=(-CAAB+sqrt(delta))/AB2;
segmentHS:=(k2<=t1)or(k1>=t2);
if segmentHS then exit;
if k1<t1 then k1:=t1;if k2>t2 then k2:=t2;
if k2<1 then begin X2:=X1+k2*XAB;Y2:=Y1+k2*YAB;Z2:=Z1+k2*ZAB;end;
if k1>0 then begin X1:=X1+k1*XAB;Y1:=Y1+k1*YAB;Z1:=Z1+k1*ZAB;end;
end;end;
{-----------------------------------------------------------------}
procedure TcalotteConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
begin with fig^ do begin
{u:=Xdebout;v:=Ydebout;w:=Zdebout;t:=-(u*XC+v*YC+w*ZC);}
XTR:=Xdebout;
YTR:=Ydebout;
ZTR:=Zdebout;
{t:=t*coefReelsEntiers;}
R2T:=sqr(rayonS*coefReelsEntiers);
XCT:=XC*coefReelsEntiers;
YCT:=YC*coefReelsEntiers;
ZCT:=ZC*coefReelsEntiers;
RTmin:=rayonS*coefReelsEntiers-1;
R2Tmin:=sqr(RTmin);
vecteurOrthogonalUnitaire(Xdebout,Ydebout,Zdebout,uP1,vP1,wP1);
produitVectoriel(Xdebout,Ydebout,Zdebout,uP1,vP1,wP1,uP2,vP2,wP2);
tP1:=-(uP1*XCT+vP1*YCT+wP1*ZCT);tP2:=-(uP2*XCT+vP2*YCT+wP2*ZCT);
end;end;
{-----------------------------------------------------------------}
function TcalotteConvexe.aire:real;
begin aire:=4*pi*sqr(rayonS);end;
{-----------------------------------------------------------------}
function TcalotteConvexe.volume:real;
begin volume:=4*pi*sqr(rayonS)*rayonS/3;end;
{-----------------------------------------------------------------}

{méthodes de TpatronPolyedreConvexe}

function TpatronPolyedreConvexe.cachePoint(X,Y,Z:real):boolean;
var cach:boolean;i:byte;j:word;
begin if NbPlansCachants=0 then begin cachePoint:=false;exit;end;
if ferme then begin
	for j:=1 to NbPlanscachants do with planCachant[j] do
	if u*X+v*Y+w*Z+t>-1 then begin cachePoint:=false;exit;end;
	cachePoint:=true;exit;end;
for i:=1 to NbFaces do with face[i] do if not surLaTranche then begin
	cach:=true;
	for j:=numPremierPlanCachant to numPremierPlanCachant+NbCotes do
		with planCachant[j] do if u*X+v*Y+w*Z+t>-1 then begin cach:=false;break;end;
	if cach then begin cachePoint:=true;exit;end;
	end;
cachePoint:=false;end;
{-----------------------------------------------------------------}
procedure TpatronPolyedreConvexe.cacheSegment(ligneAemietter:PligneAemietter);
{t1 et t2 sont les paramètres sur [0,1] de début et de fin de partie cachée dans le
	repère d'origine P1 et de point unité P2}
var cach:boolean;i:byte;j:word;
begin if NbPlansCachants=0 then exit;
with ligneAemietter^ do begin t1:=0;t2:=1;
if ferme then begin
	for j:=1 to NbPlanscachants do with planCachant[j] do begin
		ps:=u*XV+v*YV+w*ZV;nu:=u*X1+v*Y1+w*Z1+t;
		if abs(ps)<10 then begin if nu<-2 then continue else exit;end
		else begin m:=-nu/ps;
			if ps>0 then begin if m<t1 then exit else if m>t2 then continue else t2:=m;end
			else if m<t1 then continue else if m>t2 then exit else t1:=m;end;
		end;
	interclasse;exit;end;
{cas général}
for i:=1 to NbFaces do with face[i] do if not surLaTranche then begin
	t1:=0;t2:=1;cach:=true;
	for j:=numPremierPlanCachant to numPremierPlanCachant+NbCotes do
		with planCachant[j] do begin
		ps:=u*XV+v*YV+w*ZV;nu:=u*X1+v*Y1+w*Z1+t;
		if abs(ps)<10 then begin if nu<-2 then continue else begin cach:=false;break;end;end
		else begin m:=-nu/ps;
			if ps>0 then begin if m<t1 then begin cach:=false;break;end
				else if m>t2 then continue else t2:=m;end
			else if m<t1 then continue else if m>t2 then begin cach:=false;break;end
			else t1:=m;end;
		end;
	if cach then interclasse;
	end;
end;end;
{-----------------------------------------------------------------}
procedure TpatronPolyedreConvexe.prepareCalculPartiesCachees(fig:PfigureGeospace);
var i,j:byte;
begin with fig^ do begin
NbPlansCachants:=0;
{recherche des faces cachantes}
for i:=1 to NbFaces do with face[i] do begin
  {en projection centrale, on prendra la distance orientée de l'oeil au plan de la face}

	CRbis[1]:=produitScalaire3D(a,b,c,Xdebout,Ydebout,Zdebout);
  Alendroit:=CRbis[1]>1E-4;
	surLaTranche:=abs(CRbis[1])<=1E-4;
	end;
{recherche des arêtes autovisibles}
for i:=1 to NbAretes do with arete[i] do
		autoVisible:=face[F1].Alendroit or face[F2].Alendroit;
if ferme then begin
	for i:=1 to NbFaces do with face[i] do begin
		if Alendroit then begin inc(NbPlansCachants);
			with planCachant[NbPlansCachants] do begin u:=a;v:=b;w:=c;t:=d;end;
			end;
		end;
	{recherche des arêtes visibles et sur le contour apparent}
	for i:=1 to NbAretes do with arete[i] do begin
		if face[F1].Alendroit Xor face[F2].Alendroit then begin {arête du contour}
			inc(NbPlansCachants);
			with planCachant[NbPlansCachants] do begin
      {en projection centrale, il s'agira du plan contenant l'arête et l'oeil}

			{calculer l'équation du plan frontal contenant l'arête}
			produitVectoriel(sommet[P1].X-sommet[P2].X,sommet[P1].Y-sommet[P2].Y,
				sommet[P1].Z-sommet[P2].Z,Xdebout,Ydebout,Zdebout,u,v,w);
				unitarise3D(u,v,w);
				with sommet[P1] do t:=-u*X-v*Y-w*Z;
				if u*xG+v*yG+w*zG+t>0 then begin u:=-u;v:=-v;w:=-w;t:=-t;end;
				end;
			end;
		end;
		{passage aux coordonnées tournables}
	for i:=1 to NbPlansCachants do with planCachant[i] do t:=t*coefReelsEntiers;
	exit;end;{cas fermé}
{cas non fermé}
NbPlansCachants:=0;
if Aplat and face[1].surLaTranche then exit;
for i:=1 to NbFaces do with face[i] do begin
	if surLaTranche then continue;
	inc(NbPlansCachants);
	numPremierPlanCachant:=NbPlansCachants;
	with planCachant[NbPlansCachants] do begin u:=a;v:=b;w:=c;t:=d;
		if not Alendroit then begin u:=-u;v:=-v;w:=-w;t:=-t;end;end;
	for j:=1 to NbCotes do begin
		inc(NbPlansCachants);
		with planCachant[NbPlansCachants] do begin
      {en projection centrale, il s'agira du plan contenant l'arête et l'oeil}

			{calculer l'équation du plan frontal contenant l'arête}
			produitVectoriel(sommet[numSom[j+1]].X-sommet[numsom[j]].X,
				sommet[numSom[j+1]].Y-sommet[numSom[j]].Y,
				sommet[numSom[j+1]].Z-sommet[numsom[j]].Z,Xdebout,Ydebout,Zdebout,u,v,w);
			unitarise3D(u,v,w);
			with sommet[numSom[j]] do t:=-u*X-v*Y-w*Z;
			if not Alendroit then begin u:=-u;v:=-v;w:=-w;t:=-t;end;
			t:=t-2/coefReelsEntiers;{pour opacifier les bords des faces}
			end;
		end;
	end;
{passage aux coordonnées tournables}
	for i:=1 to NbPlansCachants do with planCachant[i] do t:=t*coefReelsEntiers;
end;end;
{-----------------------------------------------------------------}


						{méthodes de TblocConvexe}
function TblocConvexe.numeroLibre:byte;
var numConvexe:byte;
begin numConvexe:=0;
repeat inc(numConvexe) until
	(numConvexe>NbConvexesMax)or(convexe[numConvexe]=nil);
if numConvexe>NbConvexesMax then numConvexe:=0;
numeroLibre:=numConvexe;end;
{-----------------------------------------------------------------}
function TblocConvexe.nombreDeNumerosLibres:byte;
var i,nbConvexe:byte;
begin nbConvexe:=0;
for i:=1 to NbConvexesMax do if convexe[i]=nil then inc(nbConvexe);
nombreDeNumerosLibres:=nbConvexe;end;
{-----------------------------------------------------------------}
begin end.









