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
{version delphi du 04-10-2002}
unit GEtype;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,dialogs,Graphics,basetype,GPbasCal,gcconst,Geconst,
	BaseProc,GEensCm,GEnumero,Gebascal,GPGEimpor,GEatome, Types, WinCompat, SurfaceDessin;

type
	PlisteLignes=^TlisteLignes;
	TlisteLignes=record {pour les options interdites}
		Nblignes:byte;
		lignes:array[1..15] of mot;
		nbCmInterdits:byte;
		cmInterdits:array250word;
		ligneL:string;
	end;
	QuatreReels=record XG,YG,XD,YD:real;end;
{----------------}
const
	NbAretesMax=160;
	NbFacesMax=80;
	NbCotesMax=40;{pour une face}
	NbConvexesMax=100;
	NbSommetsMax=40;{pour polygone ou polyèdre défini par ses sommets}
	NbSommetsMaxPolyedre=160;{pour polyèdre calculé comme intersection}
	NbSommetsMaxPatron=160;
	NbVuesMax=1000;
	NbOCmax=250;{nombre maximum d'objets}
	NbCRmax=2000;{8 réels en moyenne par objet}
	NbPCmax=9000;{nombre maximum de points pour courbes}
	NbPtCercleMax=250;{nombre maximum de points par cercle ou arc}
	NbPCmaxPC=1000;{nombre maximum de points pour une seule courbe}
	NbEXmax=500;{nombre maximum d'expressions stockées}
	NbANmax=2000;{nombre maximum de numéros d'antécédents stockés}
	NbBCmax=8*NbEXmax;{8 byte-calcul en moyenne par expression}
	NbCTmax=2*NbEXmax;{2 constantes en moyenne par expression}
	NbIntMaxPourTraces=10000;
	numRxyz=1;numUxyz=2;numTime=3;numVeci=4;numvecj=5;numveck=6;
	numo=7;numox=8;numoy=9;numoz=10;numoxy=11;numoyz=12;numozx=13;{prédéfinis}
	NbOCPredef=13;{Nbre d'objets prédéfinis :
		Rxyz, Uxyz, time, vec(i), vec(j), vec(k), o, ox, oy, oz, oxy, oyz, ozx}
	CoefDeVisibiliteParDefaut=10;{rapport du côté du cube visible par rapport
			à la plus petite dimension de la fenêtre}
	premOC=NbOCpreDef+1;
	premDessinable=numo;
	delaiTempsMin=50;{millisecondes}
	delaiTempsDefaut=100;{millisecondes}
	EnsMajuscules=['A'..'Z'];
	EnsLettres=['A'..'Z','a'..'z'];
	EnsChiffres=['0'..'9'];
	EnsPrimeChiffres=['''','"']+ensChiffres;
	EnsLettresChiffres=EnsLettres+ensChiffres;
	EnsLettresPrimeChiffres=EnsLettres+EnsPrimeChiffres;

{***************************************************}
{pour la boîte de style}
{***************************************************}
{Les couleurs correspondent aux styles de 0 à 15 -voir dans basetype-}
{Les points}
	Sty_Lettre=16;Sty_MarqueEtLettre=17;Sty_MarqueEpaisseEtLettre=18;
	Sty_MarqueFine=19;Sty_Marque=20;Sty_MarqueEpaisse=21;
	Sty_deplacerNom=22;
{les lignes}
	Sty_ContinuFin=23;Sty_ContinuEpais=24;
	Sty_TireteFin=25;Sty_TireteEpais=26;
{les maillages}
  sty_maillageLieFin=27;sty_maillagenonLieFin=28;sty_maillageliePilote1Fin=29;
  sty_maillageliePilote2Fin=30;sty_maillageLieEpais=31;sty_maillageNonLieEpais=32;
  sty_maillageliePilote1Epais=33;sty_maillageliePilote2Epais=34;
{les repères}
	Sty_NonGradue=35;Sty_Gradue=36;Sty_Chiffre=37;Sty_Quadrille=38;
{les objets opacifiables}
	Sty_FilDeFer=39;Sty_Opaque=40;
	Sty_hHorizontal=41;
	Sty_hVertical=42;Sty_hDiagonal=43;
	Sty_hDiagonalInverse=44;
{les états}
	Sty_NonDessine=45;Sty_Dessine=46;

{codage des touches du clavier}
to_ctrlA=#129;		  to_ctrlB=#130;			to_ctrlC=#131;			to_ctrlD=#132;
to_ctrlE=#133;			to_ctrlF=#134;		  to_ctrlG=#135;			to_ctrlH=#136;
to_ctrlI=#137;			to_ctrlJ=#138;  		to_ctrlK=#139;			to_ctrlL=#140;
to_ctrlM=#141;      to_ctrlN=#142;      to_ctrlO=#143;      to_ctrlP=#144;
to_ctrlQ=#145;      to_ctrlR=#146;      to_ctrlS=#147;      to_ctrlT=#148;
to_ctrlU=#149;      to_ctrlV=#150;      to_ctrlW=#151;      to_ctrlX=#152;
to_ctrlY=#153;      to_ctrlZ=#154;

to_espace=#32;      to_entree=#13;      to_esc=#27;
to_haut=#2;         to_bas=#3;          to_droite=#4;       to_gauche=#5;
to_pgUp=#6;         to_pgDn=#7;
to_majHaut=#211;		to_majBas=#212;			to_majGauche=#213;	to_majDroite=#214;
to_F1=#215;					to_F2=#216;					to_F3=#217;					to_F4=#218;
to_F5=#219;					to_F6=#220;					to_F7=#221;					to_F8=#222;
to_F9=#223;					{to_F10=#224 non reçue;}	to_F11=#225;				to_F12=#226;
to_main=#227;       to_majPgUp=#228;    to_majPgDn=#229;
to_CTRLHaut=#230;		to_CTRLBas=#231;			to_CTRLGauche=#232;	to_CTRLDroite=#233;
to_CTRLF1=#234; to_CTRLF2=#235; to_CTRLF3=#236; {to_CTRLF4=#237 ferme fenêtre;}
to_CTRLF5=#238; {to_CTRLF6=#239 non reçue;} to_CTRLF7=#240; to_CTRLF8=#241;
to_CTRLF9=#242; {to_CTRLF10=#243 non reçue;} to_CTRLF11=#244; to_CTRLF12=#245;
to_CTRLPlus=#246; to_CTRLMoins=#247; to_aucune=#255;
{***************************************************}
{pour les boîtes de saisie}
{***************************************************}
const
	MaxInvites=10;{nombre maximum de lignes boite de saisie}
type
	LigneDialogue=record
		Invite:word;{numero d'une phrase à chercher dans une table si non nul,
									si c'est nul, il n'y a pas d'invite}
		Reponse:mot;{au départ la réponse par defaut}
    phraseDinvitePerso:mot;{pour boite perso}
		LongRep:byte;{longueur de la réponse attendue}
		ACote:boolean;{si false la réponse est attendue en dessous de l'invite}
    reponseVideAutorisee:boolean;
		TypeRep:word;{pour déterminer le type de sélection correspondante}
		ExprPermise:boolean;{pour savoir si le bouton E de la boîte de saisie est actif}
		{92 octets}
	end;
	PStructureDialogue=^StructureDialogue;
	StructureDialogue=object
		Titre,Commentaire:word;{numero de phrases à prendre dans une table
														,0 si n'existe pas }
    boitePerso:boolean;	numeroPerso:byte;
    phraseDeTitrePerso,texteDeLaidePerso:pchar;{pour boite perso}
		PartieDuCommentaire:mot;{Dans le cas où le commentaire
			 a une partie qui dépend de la commande en cours - comme dans la modification
			 des paramètres de pilotage d'une variable libre}
		DlgAvec:byte;{qui peut prendre les valeurs Dlg_avecRien, Dlg_avecUniteAngle,
							 Dlg_avecUniteLongueur,Dlg_avecRepere,Dlg_avecVariable,Dlg_ouvertFerme}
		DlgUL:boolean;{true si on rajoute un ComboBox pour le choix des
		 unités de longueur pour les expressions, utilisé aussi pour les paramètres
		 de pilotage pour le choix variable bouclée ou non ou choix relatif absolu}
		ULaDemander:boolean;{la demande d'unité de longueur n'apparaît
			que si les expressions proposées nécessitent une unité de longueur
			dans le cas paramètres de pilotage est mis à true lorsque DlgUL est à true}
		ComboBoxSurDeuxLignes:boolean;{la modification des paramètres
			de pilotage prend trop de place}
		NbLignes:byte;{nombre de lignes sans l'eventuel commentaire}
		LDlg:array[0..MaxInvites+1] of LigneDialogue;
				{la ligne 0 ne sert que si on demande unité angle ou unité de
				 longueur ou repère, la dernière ligne est réservée au demande de
				 uniteLongueur supplémentaire}
		NumAide:word;{0 si pas d'aide}
		NumLigne:byte;{numero de la reponse courante}
		PosDebut,PosFin:integer;{positions du curseur dans la ligne courante,
			tous les caractères entre Posdebut et PosFin sont sélectionnés}
		Expression:shortString;{pour stocker une expression prête à être dessinée}
		AvecBarreOutilsExpression:boolean;{true si on souhaite qu'une barre
		d'outils soit ajoutée à la fenêtre dans le cas où des expressions
		sont attendues}
		{PS}numeroPremiereLigne,ligneEtudiee,ligneErronee:byte;
		procedure ajLdlg(numeroInvite:word;longueurReponse:byte;codeSelection:word);
		procedure dessous;
	end;

{***************************************************}
{pour les objets de la figureGeospace}
{***************************************************}
{*}const{*}
{*********}
{constantes pour la méthode recoitBooleen de TobjetConstruit}
	rb_enDegres=$0001;
	rb_protege=$0002;
	rb_accesInterdit=$0004;
	rb_bloque=$0008;
  rb_sansInterpolation=$0008;{pour les fonctions définies par valeurs}
	rb_sensPositif=$0010;{pour les intersections doubles
												ou les demi-plans définis par une inéquation}
	rb_EnBoucle=$0010;{pour le pilotage au clavier des réels}
	rb_pilotageNonParDefaut=$0010;{pour le pilotage au clavier des points}
	rb_pasNonModifiable=$0020;
	rb_protegeSaufRedefinition=$0040;
	rb_rappelLimite=$0080;
{booléens calculés à ne pas modifier de l'extérieur}
	rb_lieAuLibreActif=$0200;
	rb_utiliseRepereCree=$0400;

{constantes pour préciser le dessin dans création d'objet par programmeur}
	cd_nonDessine=$4000;{1 en bit 15}
	cd_Aquadriller=$0C00;{1 en bit 12 et en bit 11}
	cd_Achiffrer=$2000;{1 en bit 14}
	cd_Alaisser=$1000;{1 en bit 13}
	cd_pointsLies=$0800;{1 en bit 12}
	cd_Amarquer=$0400;{1 en 11}
	cd_NonNomme=$0800;{1 en bit 12}
	cd_NonGradue=$0400;{1 en bit 11}
	cd_epais=$0200;{1 en bit 10}
	cd_tirete=$0100;{1 en bit 9}
	cd_PleinCouleurFond=$2070;{1 en bit 14 et 7 comme brosse}
	cd_Plein=$2000;{1 en bit 14 et 0 comme brosse}
	cd_hHorizontal=$2050;{1 en bit 14 et 5 comme brosse}
	cd_hVertical=$2060;{1 en bit 14 et 6 comme brosse}
	cd_hDiagonal=$2010;{1 en bit 14 et 1 comme brosse}
	cd_hDiagonalInverse=$2040;{1 en bit 14 et 4 comme brosse}
	cd_hCroise=$2020;{1 en bit 14 et 2 comme brosse}
	cd_hCroiseDiagonal=$2030;{1 en bit 14 et 3 comme brosse}
	cd_filDeFer=$0400;{1 en bit 11}
  cd_couleurHS=$0001;{1 en bit 1}{les bits 1 à 4 ne sont plus utilisés pour le stockage de la couleur}

{********}
{*}type{*}
{********}
	PbyteSet=^byteSet;

	TpointDeCourbe=object {utilisé aussi pour les maillages}
    private
		bloc:byte;{détails ur le dessin}
    {bit 1 : pour une courbe : indique si le point est à relier au précédent
     bit 2 : indique si le point ou noeud est caché
     Les bits suivants ne sont utilisés que pour un maillage
     bit 3 : indique si le noeud est valide
     bit 3 : indique si le noeud est isolé
     Les bits suivants ne sont utilisés qu'en mode points liés et pour des points non cachés
     bit 4 : indique qu'il faut faire un lineTo à partir du précédent en X
     bit 5 : indique qu'il faut faire un moveTo en prévision du suivant en X
     bit 6 : indique qu'il faut faire un lineTo à partir du précédent en Y
     bit 7 : indique qu'il faut faire un moveTo en prévision du suivant en Y
     bit 8 : indique si le noeud est valide
    }
		XecCache,YecCache:integer;{coordonnees écran du point * 32}
    public
		function debut:boolean; {bit 1 du bloc indique si le point est à relier au précédent}
		function cache:boolean;{bit 2 du bloc}
    function noeudValide:boolean;{bit 8 du bloc}
		procedure setCache(cacheRecu:boolean);
    function Xec:integer;{coordonnées écran}
		function Yec:integer;
		function XecR:real;{coordonnées écran 32 fois plus précis avant changement d'échelle}
		function YecR:real;
  	procedure setPC(X,Y:real;debutRecu:boolean);{pour les points de courbe}
		{dans cette procédure X,Y sont déjà des coordonnées écran non encore arrondies}
    procedure setNM(X,Y:real;invalide:boolean);
	end;{5 octets}

	{portage : Tpoint3D dans l'original ; FPC 3.2.4 a son propre TPoint3D (unité Types), à coordonnées réelles, qui le masquait}
	Tpoint3DEntier=record x,y,z:integer;end;
	TpointDeCourbeTournable=record
		debutT:boolean; {indique si le point est à relier au point précédent}
		pt:Tpoint3DEntier;
	end;{7 octets}

  PtableauDePointsDeCourbeTournables=^TtableauDePointsDeCourbeTournables;
	TtableauDePointsDeCourbeTournables=array[1..NbPCmax] of TpointDeCourbeTournable;

	PblocPC=^TblocPC;
	TblocPC=record
		PC:TtableauDePointsDeCourbeTournables;                     {5x2000=10000 octets}
	end;

	PtableauDeCoefficientsReels=^TtableauDeCoefficientsReels;
	TtableauDeCoefficientsReels=array[1..NbCRmax] of real;

	PtableauDeConstantes=^TtableauDeConstantes;
	TtableauDeConstantes=array[1..NbCTmax] of real;

	type PblocSouris=^TblocSouris;
	TblocSouris=record
		PsourisApplique,{position occuppée par le point mobile et donc la
	 souris lors de la dernière reconstruction}
		PsourisPrepare:BaseType.TpointInteger;{position occupée par la souris lors de la     D2
	 derniere préparation, le dessin ne sera effectué que si la souris
	 n'a pas trop bougé depuis et n'a pas été lachée}
	 PsourisInitial:Tpoint; {stocké à l'appui d'un bouton de la souris}
	 boutonDroitEnService,BoutonGaucheEnService:boolean;{pour interdire la
	 gestion	simultanée des 2 boutons}
	 Xsouris,Ysouris:integer;{coordonnees écran de la souris}
	 n1,n2:byte;{antécédents du libre actif}
	 XS,YS,ZS,{coordonnées souris dans l'espace}
	 param1,param2,param3,{paramètres déduits de la position de la souris}
	 psX,psY,psZ,X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,X3,Y3,Z3,rayon,
	 angleArc,tmin,tmax,
	 unite,unite2,XminVis,XmaxVis:real;{variables utilisées dans divers calculs}
	 possible,{indique la possibilité de déduire un paramètre de la position
											 de la souris}
	 plutotH:boolean;
	 Aplan,Bplan,Cplan,Dplan:real;{équation du plan dans lequel on déplace le point
		sous la forme AX+BY+CZ+D=0 par rapport à Rxyz}
	XXprecedent,YYprecedent,ZZprecedent:real;{pour ne pas redessiner si non bouge}
	deplacementCloisonEnCours,deplacementCadreImpressionCopieEnCours:boolean;
	NumCote:byte;{le numero du coté du cadreImpressioCopie à déplacer}
	numeroCurseurAdeplacer:byte;{portage : variable dont on tire le bouton du curseur, ou 0}
	dxAff,dyAff:integer;{décalage entre la position de la souris
		et l'angle supérieur gauche de l'affichage}
	mainTournanteEnCours,mainGlissanteEnCours,MainPinceeEnCours:boolean;
	HcurseurMainTournante,HcurseurMainGlissante,HcurseurMainPincee,
	HcurseurMainPlateTournante:Hcursor;
	codeErreurSouris:word;
	planSurLaTranche:boolean;{si point libre dans plan qui est sur la tranche}
	XPtranche,YPtranche,ZPtranche,XVtranche,YVtranche,ZVtranche:real;
	{paramètres de la droite sur laquelle se déplace le point dans ce cas}
 versLavant:boolean;{pour le pilotage des points sur sphere}
	 end;

	Texpression=record
		ExNoCT:byte; {nombre de constantes appartenant à l'expression}
		ExNuCT:word; {numéro de la première dans le tableau des CT.}
		ExNoCh:byte; {nombre de caracteres de l'expression (longueur)}
		ExNuCh:word; {numéro du premier d'entre eux dans le tableau des Ch}
		ExNoBC:byte; {nombre de "byte-calcul" appartenant à l'expression}
		ExNuBC:word; {numéro du premier d'entre eux dans le tableau des BC}
			{Les "byte-calculs" sont expliqués et calculés dans GPctrExp}
		constante:boolean;{si oui, sa valeur est stockée par l'objet}
	end;{10 octets}

	TgroupeDessin=object
		donneesGroupees:word;
		typeCourbe:boolean;
    RVBrouge,RVBvert,RVBbleu,
    numRouge,numVert,numBleu:byte;
		function Alaisser:boolean;{pour le mode Trace}
		function Adessiner:boolean;
		function Agraduer:boolean;
		function Achiffrer:boolean;
		function Aquadriller:boolean;
		function Amarquer:boolean;
		function MarqueFine:boolean;
		function MarqueEpaisse:boolean;
		function Anommer:boolean;
		function EpaisseurMarque:integer;{pour les marques des points}
		function pointsNonLies:boolean;
    function maillageLiePilote1Seul:boolean;
    function maillageLiePilote2Seul:boolean;
		{function coul:byte;}
		function epaisseurCrayon:integer;
		function styleCrayon:integer;
		function opaque:boolean;
		function hachure:boolean;
		function styleObjetOpacifiable:byte;
		function pointsFins:boolean;
		function nomAuDessus:boolean;
		function nomAuDessous:boolean;
		function nomADroite:boolean;
		function nomAgauche:boolean;
    function couleurHS:boolean;{1 en bit 1 si oui 0 si non}
    procedure setCouleurHS(valeur:boolean);
    function couleurRVB:integer;
    function AdessinerEnCouleurDeFond:boolean;{1 en bit 2 si oui 0 si non}
    procedure setAdessinerEnCouleurDeFond(valeur:boolean);
    procedure recoitCouleurStandard(col:byte);
    function couleurStandard:boolean;{1 en bit 3 si oui 0 si non}
    procedure recoitCouleurEnRVB(rougeR,vertR,bleuR,nuR,nuV,nuB:byte);
		procedure recoitStyle(numero:word);
	end;

	TobjetConstruit=object
		genre:byte;
		NoTX:byte; {nombre de caractères appartenant à l'objet (nom)}
		NuTX:word; {numéro du premier d'entre eux dans le tableau des TX}
		NoCR:byte; {nombre de réels appartenant à l'objet}
		NuCR:word; {numéro du premier d'entre eux dans le tableau des CR}
		NoAn:byte; {nombre d'objets-antécédents de l'objet}
		NuAn:word; {numéro du premier d'entre eux dans le tableau des AN}
		NoEx:byte; {nombre d'expressions appartenant à l'objet}
		NuEx:word; {numéro de la première d'entre elles dans le tableau des EX}
		NoPC:word; {nombre de points de courbe appartenant à l'objet}
		NuPC:word; {numéro du premier d'entre eux dans le tableau des PC}
		code:byte; {voir détail ailleurs}
		nuUL:byte;{numéro de l'unité de longueur utilisée, 0 si inutile}
		booleensGroupes:word;
		GD:TgroupeDessin;
		HS:boolean;
		NumCauseHS:word;
		nuCdr:byte;
    nuModele:byte;{0 si l'objet n'a pas été construit à l'aide d'un modèle}
    nuFonction:byte;{numero de l'objetFonction dans la table des objetFonction
    	de blocFonction}
		nuCvx:byte;{numéro du convexe dans la table des convexes de blocConvexes}
     numeroAimant:byte;{numéro du point auquel un point libre devrait resté accroché}
		{26 octets}
		{portage : curseur d'une variable libre dans un intervalle, dessiné dans la zone des affichages}
		avecCurseur:boolean;
		xCurseur,yCurseur:integer;{coordonnées écran du coin haut-gauche du curseur}
		pasCurseur:real;{pas quand on tire le bouton ; 0 : continu (ou 1 pour une variable entière)}
		longueurCurseur:integer;{longueur de la barre en pixels ; 0 : longueur par défaut}
		function curseurPossible:boolean;{portage}
		function lieAuLibreActif:boolean;
		function libre:boolean;{pouvant être libre actif si non bloqué}
		function protege:boolean;
		function protegeSaufRedefinition:boolean;
		function accesInterdit:boolean;
		function dessinable:boolean;
		function bloque:boolean;
    function sansInterpolation:boolean;
		function rappelLimite:boolean;
		function enDegres:boolean; {créé avec unité en degré utile}
		function sensPositif:boolean;{pour les intersections doubles}
		function enBoucle:boolean;{pour le pilotage des reels au clavier}
		function utiliseRepereCree:boolean;{numéro du repère: AN1(numObjet)}
		function touche:char;
		function nomDeTouche:chaine10;
		function pasNonModifiable:boolean;{pilotage au clavier}
		function pilotageNonPardefaut:boolean;
		procedure recoitBooleen(rb_XXX:word;vraiOuFaux:boolean);
		procedure recoitTouche(toucheFournie:char);
    function pilotableEnBoucle:boolean;
	end;{ type objetConstruit}


	array40byte=array[1..40] of byte;
	array40integer=array[1..40] of integer;

	Tvue=record rotV,rotH,rotF:real;end;
	PtableDesVues=^TtableDesVues;
	TtableDesVues=record
		numeroVue,numeroDerniereVue:integer;
		vue:array[1..NbVuesMax] of Tvue;
		end;

{******************}
{*LA FIGUREGeospace*}
{******************}

	PfigureGeospace=^TfigureGeospace;
	TfigureGeospace=object
		NbOC:byte;
		NbCR,NbPC,NbAn,NbEX,NbCTEX,NbBC:word;

		{-----les champs suivants doivent être initialisés avant la construction des	courbes}
		coefDeVisibilite:real;{rapport du côté du cube visible par rapport
			à la plus petite dimension de la fenêtre, au départ égal à 2,
			pour le moment c'est en fait une constante}
		UxyzParRapportAfenetre,{c'est Uxyz par rapport à la plus petite dimension de
			la vue}
			{0.1 au départ, soit de - 5 à 5 sur la plus petite dimension de la e
			modifié en cas de zoom}
		coordMin,CoordMax:real;{modifié en cas de zoom, domaine de visibilité en coordonnées réelles,
			pas de coordonnées entières 3D, donc pas de dessin au-delà}
		coefReelsEntiers:real;{coef de passage des coordonnées réelles aux coordonnées entieres 3D
		utilisé dans la méthode XT ci-dessous}
		espacementStandard:real;{pour les hachures}

		{-----les champs suivants concernent la dernière étape du dessin}
		rotVerticale, rotHorizontale, rotFrontale:real;
			{orientation du repère Rxyz mémorisée en radians, sauvée en degrés}
			{initialisés à -10, -5, 0  et recalculés en cas de rotation}

					{pour convertir les coordonnées entières 3D en coordonnées écran
		en tenant compte de l'orientation du repère}
		XorigEcr,YorigEcr,{origine du repère en coordonnées écran}
		XorigRel,YorigRel,{origine du repère sur [0.1]x[0,1]}
		coefHx,coefHy,coefHz,coefVx,coefVy,coefVz,
		{ces coefficients de passage des coordonnées entières 3D aux coordonnées écran sont
		initialisés dans GEDesFig par la procédure calculeCoefsDePassageEntiersTournablesEcran
		et utilisés ci-dessous par les méthodes Xecra et Yecra}
		Xdebout,Ydebout,Zdebout,
		{coordonnées dans Rxyz d'un vecteur unitaire vu de bout dirigé vers l'avant}
		XperpDeFace,YperpDeFace,ZperpDeFace,
		{le même que le précédent si on est en projection orthogonale, mais en projection
		oblique, il reste perpendiculaire au plan de face et donc n'est pas vu de bout}
		coefReelsPixels,{nombre de pixels par unité de Rxyz utile pour copie ou impression
			basée sur l'unité du repère de Rxyz}
		rotVerticaleInit, rotHorizontaleInit, rotFrontaleInit:real;
		{stockés au chargement, rendus par ALT-F1}
		pasRotClavier:real;{stocké en degrés}
		projectionOblique:boolean;
		abscisseProjete,ordonneeProjete:real;
		numeroVersion:byte;
		sauveGardeInutile,OkLettres:boolean;
		nomFic:mot;
	 NomFichierComplet:string;
		toucheEsp:char;
		erreur:boolean;
		texteFaux:Pchar ;
		TX:ANSIstring;
		CR:TtableauDeCoefficientsReels;                  {6x2000=12000 octets}
		blocPC:PblocPC;
		CTEX:TtableauDeConstantes;                       {6x1000=6000 octets}
		AN:array[1..NbANmax] of byte;                     {2000 octets}
		BC:array[1..NbBCmax] of byte;                     {4000 octets}
		CHEX:ANSIstring;
		EX:array[1..NbEXmax] of Texpression;              {10x500=5000 octets}
		OC:array[0..255] of TobjetConstruit;              {24x256=6144 octets}
		ensembleOptions,EnsembleGrises,{ensemble des options menus grisées en mode trace}
		EnsSelectionTrace:byteSet;
		modeTrace,{signale de ne pas enregistrer d'ordre de cadrage}
		modeTraceAlaDemande,{si on est dans le mode correspondant}
		modeRepetition,{signale qu'au moins une commande de répétition est active}
		LettresPlacees,figureModifiee:boolean;
		blocLibre:pointer;{toujours transtypé et défini dans GElibre}
{*utilisés dans GEpreDes ou GEDesFig}
		blocConvexe:Pointer;{toujours transtypé, sert à stocker un pointeur
			du type TblocConvexe défini dans GEconvex}
    blocMaillages:Pointer;{toujours transtypé, sert à stocker un pointeur
			du type TblocMaillages défini dans GEmaillage}
		dessinTournable,blocADessiner:Pointer;{toujours transtypés,
		 servent à stocker un pointeur de type PDessinTournable (GEpreDes)
		 et un pointeur de type PblocDessin (GEDesFig)}
		tracesTournables:Pointer;{toujours transtypé,
		 sert à stocker un pointeur de type PtracesTournables (GEpreDes)}
		cadrePrincipal:Trect;{dans lequel est dessinée la figure}
		LargCadre,HautCadre:integer;{dimensions de la figure en points écrans}
		Araffiner:boolean;{signale à dessineFigure d'avoir à améliorer
	 l'affichage des lettres}
		DC:TSurfaceDessin;DCenService,
		crayonCree:boolean;
		fenetre:Hwnd;{Handle de la fenêtre propriétaire de la figure}
		optionCopieNB:boolean;{pour copie de la figure dans le presse papier}
		filDeFer:boolean;
		creerHS:boolean;
		NbObjetsCachants:byte;{mis à jour par prepareObjetsCachants}
		partiesCacheesEnPointille:boolean;
		partiesCachantesModifiees,planIsoleModifie:boolean;
{*fin de GPDesFig}
		blocSouris:PblocSouris;{utilisé dans GEsouris}
		NLibreActif:byte;   {numéro du libre actif par clavier ou souris}
		DernierLibreBouge:byte;   {numéro du dernier objet libre déplacé}
		adapt:array[#2..#7] of char;{pour l'ergonomie de la mobilité}
		commandeEnCours,CommandePrecedente:word;
	 {CommandePrecedente est utilisee lorsque deux boites de saisie
		doivent être ouverte à la suite- c'est le cas pour la
		commande Modifier/Duppliquer}
		NumObjetAModifier:byte;{lors de la commande Modifier/Dupliquer
	 la figure mémorise l'objet demandé entre les deux boîtes de saisie}
{*pour les boites de création et de style dialogues}
    CouleurParDefautNonRVB:byte;{couleur courante de dessin, peut être changée
	 par la boîte de style}
		StyleSelectionne:byte;{changé par la boîte de style}
		LeDialogue:Pstructuredialogue;{utilisé par toutes les boîtes de dialogue
	 de création, le pointeur est à nil lorsqu'aucune boîte n'est ouverte}
		{si l'un est vrai le clavier ne répond plus pour la figure
		et les points mobiles ne le sont plus}
		typeSelection:byte;{pour indiquer à quelle fenêtre s'intéresse la sélection
		1:saisie,2:style,3:InfoObjet lorsque dialogueOuvert est à true}
{*fin}
		UniteDeLongueurEnCours:byte;
		RepereEnCours:byte;
		DegresEnCours:boolean;{sinon radians}
{pour la copie spéciale ou l'impression}
  ImpressionEnCours:boolean;
  copieImpressionMMdefaut:integer;
  copieImpressionNBdefaut:boolean;
  copieImpressionLargeurImageDefaut:boolean;
	CopieEnCours:boolean;
  cadreImpressionCopie:QuatreReels;
	cadreImpressionCopieAffiche:boolean;{pas de limitation si false}
  typeDeCopieParDefaut:byte;
 {fin}
		yCloison:integer;{dessus: zone numérique dessous: zone graphique
	 est mis à 0 s'il n'y a aucun affichage créé,
	 sinon minimum 4 maximum hautCadre-4 pour pouvoir saisir la cloison}
		affichagesTasses:boolean;{portage : figure d'Interesp, zone des affichages tassée}
		yCloisonRef:integer;{portage : hauteur de la zone lue dans la figure (yCloison varie
	 si affichagesTasses)}
		Pselection:PbyteSet;
		ensembleSelectionne:byteSet;
		figureReclassee:boolean;{pour Serge}
		AvoirDeLoin:boolean;{si vrai affichage grossi,faux au chargement}
		Commentaire:PChar;{le commentaire de la figure:
		texte situé après la ligne composée du mot-clef "Commentaire"}
    ParagrapheAexecutionDifferee:Pchar;
		Import:boolean;{autorisent l'import ou l'import du mouvement}
		blocImportFig:PblocImport;
		annulerPossible,annulerAnnulerPossible:boolean;
		historiqueEnCours:boolean;
    NbListeHistorique:byte;{hors objets de bases et commandes}
    listeHistorique:array250byte;
    posDansListeHistorique:byte;
		delaiTemps:word;{en millisecondes}
		delaiTempsModifie,tempsActif:boolean;
		EnsTouchesInterdites:charSet;
		ChangementDeCadrageInterdit:boolean;
		tableDesVues:PtableDesVues;
		controleClavier:boolean;{false par defaut. Si true, l'appui d'une touche au clavier
		provoque l'envoi sans exécution d'un message wm_toucheAppuyee
		avec le code de la touche dans wParam.
		 Si la fenêtre propriétaire est d'accord, elle exécute la
		fonction executeTouche(fig,char(wParam));}
		{champs concernant le plan à mettre de face et le plan isolé}
		n1PF,n2PF,n3PF:byte;{numéros du plan de face}
		aPF,bPF,cPF:real;{vecteur normal du plan de face}
		netaPF:byte;{nombre d'étapes pour mettre le plan de face}
		n1PI,n2PI,n3PI:byte;{numéros du plan isolé}
		netaPI:byte;{nombre d'étapes pour extraire le plan}
		aPI,bPI,cPI,dPI,{équation du plan isolé /Rxyz}
		dPIT:real;{4° coefficient de l'équation en coordonnées tournables 3D}
		VuePlanIsole,planIsoleHS,planDeFaceMaintenu,planIsoleDeFaceParDefaut:boolean;
		affectationAleatoireEnCours:boolean;
		ensAffecteAleatoirement:byteSet;
		constructionLieuEnCours:boolean;
		FenPlusMoinsActivePourPasLibreActif,
		FenPlusMoinsActivePourPasRotationClavier:boolean;
		exportationAutorisee:boolean;
		ChangementDeVueAutorise:boolean;
    CouleurFond,couleurFondParTexte:integer;
    chaineCouleurFond:mot;
    ExporterRotations,ImporterRotations:boolean;{SH 11 déc 98, pour lier les rot des 2 fig}
		NumeroFigure:integer;{SH 11 déc 98: le n° dans la TableDesFigures}
		menuFigure:hmenu;
		nomFigure:mot;
    casControlPlusMoins:boolean;
    plusMoinsAafficher,plusMoinsAffiche:boolean;
    chainePas:mot;
    {pour les images en fond}
    bitmapDeFond:Tbitmap;NomFichierImage:string;
    DemarrerAffichageEnGrosCaractere:boolean;
		CreationObjetsHSHorsCFG:boolean;
		figureMere:PfigureGeospace;
    FenetreControle,fenetreInterne,fenetrePageHTML:hwnd;
    executionDiffereeEnAttente:boolean;
    largPagPix:word;{pour l'impression}
    cadreTotal,cadreTotalAvecBordure:Trect;{pour fenêtre delphi activée}
    BlocModeles:pointer;
    BlocFonctions:pointer;
    fonctionParValeursAmodifier:byte;{toujours nulle sauf si modifier/dupliquer
    concerne une fonction définie par valeurs}
    executionDeParagrapheProgrammeurEnCours:boolean;{si ce boolean est à true, la façon dont s'exécute
    la ligne "valeurs pour #1: #2 est modifiée, de plus les fonctions définies par valeur
    qui ont été modifiées sont recensées dans le bitset ci-dessous pour une mise à jour avec
    descendants en fin d'exécution du paragraphe. La phrase Antécédents supprimés pour #1: #2
    provoque également ce recensement}
    ensFonctionsDefiniesParValeurModifiees:byteSet;
    PcharPourFournitureDeTexte:Pchar;{ne pas toucher à la création ni à la suppression
    	de la figure}
    fournitureDeTexteEnCours:boolean;{initialisé dans GEbase}
    figurePrototypeInterditAuMenu:boolean;
    ensDonnesReperes:byteSet;{initialisé à vide, il contient, dans le cas d'une figure de
    prototype, l'ensemble des objets donnés qui doivent être munis d'un repère, compte-tenu
    de l'utilisation qui en est faite}
    dernierMessage:Tmessage;
    ensLibresParametresDansPrototype:byteSet;{cet ensemble n'est utilisé que dans une figure
    contenue dans un prototype pour mémoriser la présence en lecture de la ligne
    indiquant le(s) paramètre(s) de l'objet libre, dans ce cas seulement, la phrase est
    mise aussi en écriture}
    {paramètres pour une projection centrale}
    pc_dVitreRepere:real;{distance de la vitre à o dans l'unité "largeur de l'écran"}
    {cette distance doit être prise en compte pour le domaine de visibilité ?}
    pc_dVitreOeil:real;{distance de l'oeil à o idem ci-dessus}
    pc_xOeil,pc_yOeil,pc_zOeil:real;{coordonnées de l'oeil / Roxy}
    pc_doeilVitre:real;{dans l'unité Uoxy}
    pc_uVitre,pc_vVitre,pc_wVitre,pc_tVitre:real;
    {coefficients unitaires de l'équation sous la forme ux+vy+xz+t=0 de la vitre  / Roxy}

 {total:60 ko environ}

		function CR1(numeroObjet:byte):real;{premier réel appartenant à l'objet}
		function CR2(numeroObjet:byte):real;
		function CR3(numeroObjet:byte):real;
		function CR4(numeroObjet:byte):real;
		function CR5(numeroObjet:byte):real;
		function CR6(numeroObjet:byte):real;
		function CR7(numeroObjet:byte):real;
		function CR8(numeroObjet:byte):real;
		function CR9(numeroObjet:byte):real;
		function CR10(numeroObjet:byte):real;
		function CR11(numeroObjet:byte):real;
		function CR12(numeroObjet:byte):real;
		function AN1(numeroObjet:byte):byte;{numéro du premier antécédent}
		function AN2(numeroObjet:byte):byte;
		function AN3(numeroObjet:byte):byte;
		function AN4(numeroObjet:byte):byte;
		function AN5(numeroObjet:byte):byte;
		function AN6(numeroObjet:byte):byte;
		function AN7(numeroObjet:byte):byte;
		function EX1(numeroObjet:byte):word;{numéro de la première expression}
		function EX2(numeroObjet:byte):word;
		function EX3(numeroObjet:byte):word;
		function EX4(numeroObjet:byte):word;
		function EX5(numeroObjet:byte):word;
		procedure vecteurN(n1,n2:byte;var Xdir,Ydir,Zdir:real);
		 {vecteur directeur de n1,n2 ou du vecteur n1 ou de la droite n1}
    procedure extremitesN(n1,n2:byte;var X1,Y1,Z1,X2,Y2,Z2:real);
		function normeN(n1,n2:byte):real;
		procedure vecteurU(n1,n2:byte;var Xdir,Ydir,Zdir:real;var HS:boolean);
		 {vecteur unitaire de n1,n2 ou de la droite n1}
		procedure vecteurNU(n1,n2,n3:byte;var Xn,Yn,Zn:real;var HS:boolean);
		 {vecteur normal unitaire du plan n1 ou n1n2n3}
		procedure equaPlanN(n1,n2,n3:byte;var a,b,c,d:real;var HS:boolean);
			{pour plan n1 ou n1n2n3}
		function UniteDeLongueur(numObj:byte):real;
		function optionPermise(numero:byte):boolean;
		function nomOC(num:byte):mot;
		function nomOCavecVec(num:byte):mot;
		function nomOCavecVecEtCrochets(num:byte):mot;
    function alias(num:byte):mot;{nom affiché à la place de celui du point}
		function numOCselonGenre(nomRecu:chaine10;genreRecu:byte):byte;
		function numOCselonNomAvecVec(nomRecu:chaine10):byte;
		 {renvoie 0 si l'objet n'existe pas}
		function repereUnique:boolean;
		function UniteLongueurUnique:boolean;
		procedure abandonneSelection;
		function XT(X:real):integer;{calcule l'entier tournable}
		function Xecra(P:Tpoint3DEntier):integer;
		function Yecra(P:Tpoint3DEntier):integer;
		function dehors(X:real):boolean;
		function pointHorsEcran(x,y:integer):boolean;
		function PointTournabledansPlanIsole(XTo,YTo,ZTo:integer):boolean;
    function fenetreCourrier:Hwnd;
    function figureDeGeoplace:boolean;
    function NbTX:integer;
    function NbCHEX:integer;
	end;
{fin de  TfigureGeospace}

procedure ensembleAntecedents(fig:PfigureGeospace;numeroObjet:byte;
						var ensAnte:byteSet);
procedure ListeAntecedents(fig:PfigureGeospace;numeroObjet:byte;
						var NbAnte:byte;var ListeAnte:array40byte);
function objetVariable(fig:PfigureGeospace;numeroObjet:byte):boolean;
function existeFigureDeNumero(numFig:integer):boolean;
procedure InstalleFenetreAnnexe(numFig:integer;handle:Hwnd);
procedure montrePageHTMLSelonFig(numFig:integer);
procedure getClientRectSelonFig(numFig:integer;var rectMax:Trect);
procedure actualiserTexteSelonFig(numFig:integer;important:boolean);

						{***************************************************}
{pour GPTest, GPAnim et GPExist}
{***************************************************}
const
	NbOSmax=20;
	ND=10; {nombre de donnees}
	NA=20;{nombre d'agités}

type
	TNDChaines=array[1..ND] of string;
	TNDConstChoix=array[0..ND] of byte;
	TAlea=array[1..NA] of boolean;
	TNALong=array[1..NA] of longint;

	OS=record {OS pour Objet Selectionné}
		NumOC,Genre,code:byte;
		Nom:chaine10;
		HS:boolean;
	end;
	DesOS=array[1..NbOSmax] of OS;

				 {rajouté le 22/9/95 pour GPExist-AV}
    PCherche=^TCherche;
		TCherche=record
			fig:PfigureGeospace;
			ControleMinimal:boolean;
			Genre:byte;
			codes:byteset; {les anciens champs de Critere}
			Noms,Ante,Exp:string;
			NumErreur,NbOS:byte;
			LesOS:DesOS;{les anciens champs de Reponse}
		end;
						 {fin modif du 18/12/95 pour GPExist-AV}


		PReponse=^TReponse;
		TReponse=record
			NumErreur,NbOS:byte;
			LesOS:DesOS;
		end;
						 {fin ajout du 22/9/95 pour GPExist-AV}

		PTest=^TTest;
	TTest=record
		fig:PfigureGeospace;
		ConstanteDeChoix:byte;
		tolerance:byte;
		Donnees:string;
	end;

	PTestPlus=^TTestPlus;
	TTestPlus=record
		fig:PfigureGeospace;
		TConstanteDeChoix:TNDConstChoix;
		TDonnees:TNDChaines;
		ET:boolean;
		tolerance:byte;
	end;

		TPosition=record
		 NbreNumeros,NbreCR:byte;
		 EnsNumeros:ByteSet;
		 LesCR:Array40real;
		 PremierCoup,VientDeStocke:boolean;
		 end;

	PBoolRes=^TBoolRes;
	TBoolRes={object}record
		TestReussi,ObjetsCoherents,ObjetsHS,UnHS:boolean;
		placeDuHS:byte;
		PositionParticuliere:Tposition;
	end;

	PAgit=^TAgit;
	TAgit=record
		Agites,FI,PasAgites:string;
		Visible,Proximite:boolean;
		alea,Rebond,SensTrigo:TAlea;
		Amplitude:TNALong;
		NBAffectation,IntervalleDeTemps:byte;
		Vitesse:real;
	end;
{-----------------------------------------------------------------}
var	TableDesFigures:array[0..64]of PfigureGeospace;
		dejaTeste:boolean;

implementation
uses GEfenfig;
{********  Méthodes de StructureDialogue  ***************}
procedure StructureDialogue.ajLdlg(numeroInvite:word;longueurReponse:byte;codeSelection:word);
begin inc(NbLignes);with Ldlg[nbLignes] do begin invite:=numeroInvite;
longRep:=longueurReponse;typeRep:=codeSelection;
if typeRep=sel_expression then exprPermise:=true;end;end;

procedure StructureDialogue.dessous;
begin Ldlg[NbLignes].Acote:=false;end;
{********  Méthodes de TpointDeCourbe  ******************}

function TpointDeCourbe.debut:boolean;{bit 1}
begin debut:=boolean(bloc and 1);end;

function TpointDeCourbe.cache:boolean;{bit 2}
begin cache:=boolean(bloc and 2);end;

function TpointDeCourbe.noeudValide:boolean;{bit 8}
begin result:=boolean(bloc and 128);end;

procedure TpointDeCourbe.setCache(cacheRecu:boolean);{bit 2}
begin if cacheRecu then bloc:=bloc or 2 else bloc:=bloc and 253;end;

function TpointDeCourbe.Xec:integer;
begin Xec:=round(XecCache/32);end;

function TpointDeCourbe.Yec:integer;
begin Yec:=round(YecCache/32);end;

function TpointDeCourbe.XecR:real;
begin XecR:=XecCache/32;end;

function TpointDeCourbe.YecR:real;
begin YecR:=YecCache/32;end;

procedure Tpointdecourbe.setPC(X,Y:real;debutRecu:boolean);
begin XecCache:=roundSecurite(32*X);YecCache:=roundSecurite(32*Y);
bloc:=0;if debutRecu then inc(bloc);{debut au bit 1}end;

procedure Tpointdecourbe.setNM(X,Y:real;invalide:boolean);
begin bloc:=0;if invalide then exit;bloc:=128;{bit 8 mis à 1}
XecCache:=roundSecurite(32*X);YecCache:=roundSecurite(32*Y);end;

{********  Méthodes de Tgroupedessin  ******************}

(*function Tgroupedessin.coul:byte; {bits 1 à 4}
begin coul:=byte(donneesGroupees and $000F);end;*)

function Tgroupedessin.opaque:boolean;           {>0 en 5 à 7}
begin opaque:=(donneesGroupees and $0070) div $10>0;end;

function Tgroupedessin.hachure:boolean;           {>1 en 5 à 7}
begin hachure:=(donneesGroupees and $0070) div $10>1;end;

function Tgroupedessin.styleObjetOpacifiable:byte;         {bits 5 à 7}
begin case (donneesGroupees and $0070) div $10 of
	0:result:=sty_filDeFer;
	1:result:=sty_opaque;
	2:result:=sty_hDiagonal; {/}
	3:result:=sty_hDiagonalInverse; {\}
	4:result:=sty_hHorizontal;{-}
	5:result:=sty_hVertical;  {|}
        else result:=0;
	end;end;

function Tgroupedessin.maillageLiePilote1Seul:boolean;             {1 en bit 5}
begin result:=boolean(lo(donneesGroupees) and 16);end;
function Tgroupedessin.maillageLiePilote2Seul:boolean;             {1 en bit 6}
begin result:=boolean(lo(donneesGroupees) and 32);end;

function Tgroupedessin.styleCrayon:integer;           {bit  9}
begin if ((donneesGroupees and $0100)=0)or typeCourbe then
	styleCrayon:=ps_solid else styleCrayon:=ps_dash;end;

function Tgroupedessin.epaisseurCrayon:integer;       {bit 10}
begin if ((donneesGroupees and $0200)=0)or
	(typeCourbe and((donneesGroupees and $0100)<>0)){points liés}
	then epaisseurcrayon:=1 else epaisseurCrayon:=2;end;

function TGroupeDessin.EpaisseurMarque:integer;{sur les bits 10 et 11}
{00:epaisseur 0 (cad sans marque),01 épaisseur 1,10 épaisseur 2,11 épaisseur3}
begin epaisseurMarque:=SmallInt((hi(donneesGroupees) and 6) div 2);end;     {D2}

function Tgroupedessin.pointsFins:boolean;             {0 en bit 10}
begin pointsfins:=not ((hi(donneesGroupees) and 2)<>0);end;       {D2}

function Tgroupedessin.Amarquer:boolean;
begin AMarquer:=EpaisseurMarque<>0;end;

function Tgroupedessin.marqueFine:boolean;
begin MarqueFine:=EpaisseurMarque=1;end;

function Tgroupedessin.marqueEpaisse:boolean;
begin MarqueEpaisse:=EpaisseurMarque=3;end;

function Tgroupedessin.Agraduer:boolean;              {0 en bit 11}
begin Agraduer:=not ((hi(donneesGroupees) and 4)<>0);end;       {D2}

function Tgroupedessin.Achiffrer:boolean;              {1 en bit 14}
begin Achiffrer:=boolean(hi(donneesGroupees) and 32);end;

function Tgroupedessin.Aquadriller:boolean;           {1 en bit 12}
begin Aquadriller:=boolean(hi(donneesGroupees) and 8);end;

function Tgroupedessin.Anommer:boolean;               {0 en bit 12}
begin Anommer:=not ((hi(donneesGroupees) and 8)<>0);end;{A nommer quand le bit 12 est à 0}  {D2}

function Tgroupedessin.pointsNonLies:boolean;            {0 en bit 12}
begin pointsNonLies:=not((hi(donneesGroupees) and 8)<>0);end;   {D2}
 {points non liés quand le bit est à 0}

function Tgroupedessin.Alaisser:boolean;              {1 en bit 13}
begin Alaisser:=boolean(hi(donneesGroupees) and 16);end;

function Tgroupedessin.Adessiner:boolean;             {bit 15}
begin Adessiner:=not ((hi(donneesGroupees) and 64)<>0);end;{A dessiner quand le bit est à 0}{D2}

function Tgroupedessin.nomAuDessus:boolean;             {1 en bit 5}
begin nomAuDessus:=boolean(lo(donneesGroupees) and 16);end;

function Tgroupedessin.nomAuDessous:boolean;             {1 en bit 6}
begin nomAuDessous:=boolean(lo(donneesGroupees) and 32);end;

function Tgroupedessin.nomADroite:boolean;             {1 en bit 8}
begin nomAdroite:=boolean(lo(donneesGroupees) and 128);end;

function Tgroupedessin.nomAgauche:boolean;             {1 en bit 7}
begin nomAgauche:=boolean(lo(donneesGroupees) and 64);end;

{pour la gestion des couleurs RVB}
function Tgroupedessin.couleurHS:boolean;             {1 en bit 1}
begin result:=boolean(lo(donneesGroupees) and 1);end;

procedure Tgroupedessin.setcouleurHS(valeur:boolean);{1 en bit 1 si HS, 0 sinon}
begin if valeur then DonneesGroupees:=DonneesGroupees or $0001 {1 en 1}
else DonneesGroupees:=DonneesGroupees and $FFFE {0 en 1}end;

function Tgroupedessin.AdessinerEnCouleurDeFond:boolean;{1 en bit 2}
begin result:=boolean(lo(donneesGroupees) and 2);end;

procedure Tgroupedessin.setAdessinerEnCouleurDeFond(valeur:boolean);{1 en bit 2 si oui}
begin if valeur then DonneesGroupees:=DonneesGroupees or $0002 {1 en 2}
else DonneesGroupees:=DonneesGroupees and $FFFD {0 en 2}end;

function TgroupeDessin.couleurRVB:integer;
begin result:=RVBrouge+256*(RVBvert+256*RVBbleu);end;

function Tgroupedessin.couleurStandard:boolean;
begin result:=true;if AdessinerEnCouleurDeFond then exit;
if (numRouge<>0)or(numVert<>0)or(numBleu<>0) then begin result:=false;exit;end;
case couleurRVB of JauneCR,JauneFR,VertCR,VertFR,RougeCR,RougeFR,bleuCR,BleuFR,
	cielCR,CielFR,GrisCR,GrisFR,RoseCR,RoseFR,NoirFR,blancCR:;
  else if stySelonRVB(RVBrouge,RVBvert,RVBbleu) in [sty_RVBmin..sty_RVBmax] then begin end
  else result:=false;end;
end;

procedure TgroupeDessin.recoitCouleurStandard(col:byte);
  procedure RVB(R,V,B:byte);
  begin RVBrouge:=R;RVBvert:=V;RVBbleu:=B;numRouge:=0;numVert:=0;numBleu:=0;end;
  procedure RVBC(coul:integer);
  var R,V,B:byte;
  begin R:=coul mod 256;coul:=(coul-R)div 256;V:=coul mod 256;B:=(coul-V)div 256;
  RVBrouge:=R;RVBvert:=V;RVBbleu:=B;numRouge:=0;numVert:=0;numBleu:=0;end;
begin setCouleurHS(false);setAdessinerEnCouleurDeFond(false);
case col of
  exNoir:RVB(1,0,0);  exBleu:RVB(0,0,255);  exVert:RVB(0,255,0);  exCiel:RVB(0,255,255);
  exRouge:RVB(255,0,0);     exRose:RVB(255,0,255);      exGris:RVB(192,192,192);
  exGrisFonce:RVB(128,128,128);   exJauneFonce:RVB(128,128,0);   exVertFonce:RVB(0,128,0);
  exRougeFonce:RVB(128,0,0); exBleuFonce:RVB(0,0,128);   exCielFonce:RVB(0,128,128);
  exRoseFonce:RVB(128,0,128);     exJaune:RVB(255,255,0);
  sty_RVBmin..sty_RVBMax:RVBC(coulRVBdeNonRVB(col));
  exBlanc:RVB(255,255,255);
  {15couleur de fond:setAdessinerEnCouleurDeFond(true);
    la couleur de fond effective sera installée plus tard}
  end;
end;

procedure TgroupeDessin.recoitCouleurEnRVB(rougeR,vertR,bleuR,nuR,nuV,nuB:byte);
begin RVBrouge:=rougeR;RVBvert:=vertR;RVBbleu:=bleuR;setAdessinerEnCouleurDeFond(false);
numRouge:=nuR;numVert:=nuV;numBleu:=nuB;end;

procedure Tgroupedessin.recoitStyle(numero:word);
begin case numero of
	{les couleurs (0 à 14) standard pour une prise en compte par la boite de style
  15:couleur de fond}
  0..15,sty_RVBmin..sty_RVBmax:recoitCouleurStandard(numero);
	{0..15:donneesGroupees:=(donneesGroupees and $FFF0)+numero;}
	{Les points}
	Sty_Lettre:DonneesGroupees:=DonneesGroupees and $F1FF;{0 en 10, 11 et 12}
	Sty_MarqueEtLettre:DonneesGroupees:=(DonneesGroupees and $F1FF) or $0400;{0 en 12 et 10, 1 en 11}
	Sty_MarqueEpaisseEtLettre:DonneesGroupees:=(DonneesGroupees and $F1FF) or $0600;{0 en 12, 1 en 11 et en 10}
	Sty_MarqueFine:DonneesGroupees:=(DonneesGroupees and $F1FF) or $0A00;{1 en 12, 0 en 11 et 1 en 10}
	Sty_Marque:DonneesGroupees:=(DonneesGroupees and $F1FF) or $0C00;{1 en 12, 1 en 11 et 0 en 10}
	Sty_MarqueEpaisse:DonneesGroupees:=(DonneesGroupees and $F1FF) or $0E00;{1 en 12, 1 en 11 et 1 en 10}
	sty_DeplacerNom:if nomAuDessus then begin
			if nomAgauche then {on annulle le bit 7 (à gauche) on va au centre}
				DonneesGroupees:=DonneesGroupees and $FFBF {0 en 7}
			else if nomAdroite then {on annulle le bit 5 (au dessus) (on descend)}
				DonneesGroupees:=DonneesGroupees and $FFEF {0 en 5}
			else {on passe du centre à droite: bit 8 mis à 1}
				DonneesGroupees:=DonneesGroupees or $0080; {1 en 8}
		end else if nomAuDessous then begin
			if nomAgauche then {on annulle le bit 6 (au dessous) (on monte)}
				DonneesGroupees:=DonneesGroupees and $FFDF {0 en 6}
			else if nomAdroite then {on annulle le bit 8 (à droite) on va au centre}
				DonneesGroupees:=DonneesGroupees and $FF7F {0 en 8}
			else {on passe du centre à gauche: bit 7 mis à 1}
				DonneesGroupees:=DonneesGroupees or $0040; {1 en 7}
		end else if nomAgauche then {on monte au-dessus: bit 5 à 1}
			DonneesGroupees:=DonneesGroupees or $0010 {1 en 5}
		else if nomAdroite then {on descend au-dessous: bit 6 à 1}
			DonneesGroupees:=DonneesGroupees or $0020 {1 en 6}
		else {nom libre passe à gauche}
			DonneesGroupees:=DonneesGroupees or $0040; {1 en 7}
(*	Sty_MarqueEtLettre:donneesGroupees:=(donneesGroupees and $F7FF) or $0400;{1 en 11 et 0 en 12}
	Sty_Marque:donneesGroupees:=donneesGroupees or $0C00;{1 en 11 et 12}
	Sty_Lettre:donneesGroupees:=donneesGroupees and $F3FF;{0 en 11 et 12}
*)
	{les lignes}
	Sty_ContinuFin:begin
		donneesGroupees:=donneesGroupees and $FCFF;{0 en bit 9 et 10}
		if typeCourbe then donneesGroupees:=donneesGroupees or $0800;{1 en 12}
		end;
	Sty_ContinuEpais:begin
		donneesGroupees:=(donneesGroupees and $FEFF) or $0200;{0 en 9 et 1 en 10}
		if typeCourbe then donneesGroupees:=donneesGroupees or $0800;{1 en 12}
		end;
	Sty_TireteFin:if typeCourbe then
		donneesGroupees:=donneesGroupees and $F4FF{0 en bit 9 et 10, 0 en 12 (points non liés)}
		else donneesGroupees:=(donneesGroupees and $FDFF) or $0100;{1 en 9 et 0 en 10}
	Sty_TireteEpais:if typeCourbe then
		donneesGroupees:=(donneesGroupees and $F6FF) or $0200{0 en 9 et 12,1 en 10}
		else donneesGroupees:=donneesGroupees or $0300;{1 en 9 et en 10}
  {les maillages} {touche les bits 5,6,9,10,12 (9 toujours nul)}
  sty_maillageLieFin:donneesGroupees:=(donneesGroupees and $F4CF)or $0800;{1 en 12}
  sty_maillagenonLieFin:donneesGroupees:=donneesGroupees and $F4CF;{0 en 5, 6, 9, 10, 12}
  sty_maillageliePilote1Fin:donneesGroupees:=(donneesGroupees and $F4CF)or $0810;{1 en 5,12}
  sty_maillageliePilote2Fin:donneesGroupees:=(donneesGroupees and $F4CF)or $0820;{1 en 6,12}
  sty_maillageLieEpais:donneesGroupees:=(donneesGroupees and $F4CF)or $0A00;{1 en 10,12}
  sty_maillagenonLieEpais:donneesGroupees:=(donneesGroupees and $F4CF)or $0200;{1 en 10}
  sty_maillageliePilote1Epais:donneesGroupees:=(donneesGroupees and $F4CF)or $0A10;{1 en 5,10,12}
  sty_maillageliePilote2Epais:donneesGroupees:=(donneesGroupees and $F4CF)or $0A20;{1 en 6,10,12}
  	{les repères}
	Sty_Gradue:donneesGroupees:=donneesGroupees and $D3FF;{0 en 11 et 12 et 14}
	Sty_NonGradue:donneesGroupees:=(donneesGroupees and $D7FF) or $0400;{1 en 11 et 0 en 12 et 0 en 14}
	Sty_Chiffre:begin
		donneesGroupees:=(donneesGroupees or $2000);{1 en bit 14}
		if not Aquadriller then donneesGroupees:=donneesGroupees and $FBFF;
		{Si le repère n'est pas quadrillé on met 0 en 11 pour rajouter les graduations}
		end;
	Sty_Quadrille:donneesGroupees:=donneesGroupees or $0C00;{1 en 11 et 12
	et on ne touche pas aux chiffres}
	{les objets opacifiables}
	Sty_FilDeFer:donneesGroupees:=donneesGroupees and $FF8F;{0 en 5 à 7}
	Sty_Opaque:donneesGroupees:=(donneesGroupees and $FF8F) or $0010;{1 en 5 à 7}
	Sty_hHorizontal:donneesGroupees:=(donneesGroupees and $FF8F) or $0040;{4 en 5 à 7}
	Sty_hVertical:donneesGroupees:=(donneesGroupees and $FF8F) or $0050;{5 en 5 à 7}
	Sty_hDiagonalInverse:donneesGroupees:=(donneesGroupees and $FF8F) or $0030;{3 en 5 à 7}
	Sty_hDiagonal:donneesGroupees:=(donneesGroupees and $FF0F) or $0020;{2 en 5 à 7}
	{les états}
	Sty_Dessine:donneesGroupees:=donneesGroupees and $BFFF;{0 en bit 15}
	Sty_NonDessine:donneesGroupees:=donneesGroupees or $4000;{1 en 15}
	end;
end;
 {----------------------------------------------------------------}
{**********  méthodes de Tobjetconstruit  *************}
const ensCmPilotablesEnBoucle=[cm_VariableReelle,cm_variableEntiere];

function TobjetConstruit.enDegres:boolean;
begin EnDegres:=BooleensGroupes and rb_enDegres>0;end;

function TobjetConstruit.protege:boolean;
begin protege:=booleensGroupes and rb_protege>0;end;

function TobjetConstruit.protegeSaufRedefinition:boolean;
begin protegeSaufRedefinition:=booleensGroupes and rb_protegeSaufRedefinition>0;end;

function TobjetConstruit.AccesInterdit:boolean;
begin AccesInterdit:=booleensGroupes and rb_accesInterdit>0;end;

function TobjetConstruit.lieAuLibreActif:boolean;
begin lieAuLibreActif:=booleensGroupes and rb_lieAuLibreActif>0;end;

function TobjetConstruit.dessinable:boolean;
begin dessinable:=code in ensCmDessinables;end;

function TobjetConstruit.bloque:boolean;
begin bloque:=libre and(booleensGroupes and rb_bloque>0);end;

function TobjetConstruit.sansInterpolation:boolean;
begin sansInterpolation:=booleensGroupes and rb_sansInterpolation>0;end;

function TobjetConstruit.rappelLimite:boolean;
begin rappelLimite:=booleensGroupes and rb_rappelLimite>0;end;

function TobjetConstruit.utiliserepereCree:boolean;
begin utiliseRepereCree:=BooleensGroupes and rb_utiliseRepereCree>0;end;

function TobjetConstruit.sensPositif:boolean;
begin sensPositif:=BooleensGroupes and rb_sensPositif>0;end;

function TobjetConstruit.enBoucle:boolean;
begin enBoucle:=BooleensGroupes and rb_enBoucle>0;end;

function TobjetConstruit.libre:boolean;
begin libre:=(code in ensCmLibres)and(nuModele=0);end;

function TobjetConstruit.pilotageNonParDefaut:boolean;
begin pilotageNonParDefaut:=BooleensGroupes and rb_pilotageNonParDefaut>0;end;

function TobjetConstruit.pasNonModifiable:boolean;
begin pasNonModifiable:=BooleensGroupes and rb_pasNonModifiable>0;end;

procedure TobjetConstruit.recoitBooleen(rb_XXX:word;vraiOuFaux:boolean);
begin if vraiOuFaux then booleensGroupes:=booleensGroupes or rb_XXX
else booleensGroupes:=booleensGroupes and not rb_XXX;
if rb_XXX=rb_protege then
	booleensGroupes:=booleensGroupes and not rb_protegeSaufRedefinition;end;

procedure TobjetConstruit.recoitTouche(toucheFournie:char);
begin GD.donneesGroupees:=byte(toucheFournie);end;

function TobjetConstruit.touche:char;
begin touche:=char(lobyte(GD.donneesGroupees));end;

function TobjetConstruit.nomDeTouche:chaine10;
var c:char;
begin c:=touche;case c of
  ' ':nomDeTouche:=PhraseDeNumero(MotEspace);
	to_aucune:nomDeTouche:=Majuscule(PhraseDeNumero(MotAucuneSousEntenduTouche));
	#129..#154:nomDeTouche:='CTRL-'+chr(byte(c)-64);
	else nomDeTouche:=c;end;end;

function TobjetConstruit.pilotableEnBoucle:boolean;
begin pilotableEnBoucle:=(code in ensCmPilotablesEnBoucle)and(nuModele=0);end;

function TobjetConstruit.curseurPossible:boolean;
begin curseurPossible:=(nuModele=0)and(code in ensCmPilotablesEnBoucle);end;

	{methodes de TfigureGeospace}

function TfigureGeospace.CR1(numeroObjet:byte):real;
begin CR1:=CR[OC[numeroObjet].nuCR];end;
function TfigureGeospace.CR2(numeroObjet:byte):real;
begin CR2:=CR[OC[numeroObjet].nuCR+1];end;
function TfigureGeospace.CR3(numeroObjet:byte):real;
begin CR3:=CR[OC[numeroObjet].nuCR+2];end;
function TfigureGeospace.CR4(numeroObjet:byte):real;
begin CR4:=CR[OC[numeroObjet].nuCR+3];end;
function TfigureGeospace.CR5(numeroObjet:byte):real;
begin CR5:=CR[OC[numeroObjet].nuCR+4];end;
function TfigureGeospace.CR6(numeroObjet:byte):real;
begin CR6:=CR[OC[numeroObjet].nuCR+5];end;
function TfigureGeospace.CR7(numeroObjet:byte):real;
begin CR7:=CR[OC[numeroObjet].nuCR+6];end;
function TfigureGeospace.CR8(numeroObjet:byte):real;
begin CR8:=CR[OC[numeroObjet].nuCR+7];end;
function TfigureGeospace.CR9(numeroObjet:byte):real;
begin CR9:=CR[OC[numeroObjet].nuCR+8];end;
function TfigureGeospace.CR10(numeroObjet:byte):real;
begin CR10:=CR[OC[numeroObjet].nuCR+9];end;
function TfigureGeospace.CR11(numeroObjet:byte):real;
begin CR11:=CR[OC[numeroObjet].nuCR+10];end;
function TfigureGeospace.CR12(numeroObjet:byte):real;
begin CR12:=CR[OC[numeroObjet].nuCR+11];end;
{-----------------------------------------------------------------}
function TfigureGeospace.AN1(numeroObjet:byte):byte;
begin AN1:=AN[OC[numeroObjet].nuAN];end;
function TfigureGeospace.AN2(numeroObjet:byte):byte;
begin AN2:=AN[OC[numeroObjet].nuAN+1];end;
function TfigureGeospace.AN3(numeroObjet:byte):byte;
begin AN3:=AN[OC[numeroObjet].nuAN+2];end;
function TfigureGeospace.AN4(numeroObjet:byte):byte;
begin AN4:=AN[OC[numeroObjet].nuAN+3];end;
function TfigureGeospace.AN5(numeroObjet:byte):byte;
begin AN5:=AN[OC[numeroObjet].nuAN+4];end;
function TfigureGeospace.AN6(numeroObjet:byte):byte;
begin AN6:=AN[OC[numeroObjet].nuAN+5];end;
function TfigureGeospace.AN7(numeroObjet:byte):byte;
begin AN7:=AN[OC[numeroObjet].nuAN+6];end;
{-----------------------------------------------------------------}
function TfigureGeospace.EX1(numeroObjet:byte):word;
begin EX1:=OC[numeroObjet].nuEX;end;
function TfigureGeospace.EX2(numeroObjet:byte):word;
begin EX2:=OC[numeroObjet].nuEX+1;end;
function TfigureGeospace.EX3(numeroObjet:byte):word;
begin EX3:=OC[numeroObjet].nuEX+2;end;
function TfigureGeospace.EX4(numeroObjet:byte):word;
begin EX4:=OC[numeroObjet].nuEX+3;end;
function TfigureGeospace.EX5(numeroObjet:byte):word;
begin EX5:=OC[numeroObjet].nuEX+4;end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.vecteurN(n1,n2:byte;var Xdir,Ydir,Zdir:real);
var nuCR2:word;
begin with OC[n1] do if n2=0 then case genre of
	ge_vecteur:begin Xdir:=CR[nuCR];Ydir:=CR[nuCR+1];Zdir:=CR[nuCR+2];end;
	ge_droite:if (n1>NbOCpreDef)and((code=cm_droiteavecrepere)
    or((OC[n1].code=cm_droiteDonnee)and(n1 in ensDonnesReperes)))
		then begin Xdir:=CR[nuCR+6];Ydir:=CR[nuCR+7];Zdir:=CR[nuCR+8];end
		else begin Xdir:=CR[nuCR+3];Ydir:=CR[nuCR+4];Zdir:=CR[nuCR+5];end;
	ge_segment:begin Xdir:=CR4(n1)-CR1(n1);Ydir:=CR5(n1)-CR2(n1);
    Zdir:=CR6(n1)-CR3(n1);end;
  ge_demiDroite:begin Xdir:=CR4(n1);Ydir:=CR5(n1);Zdir:=CR6(n1);end;
  end
else begin nuCR2:=OC[n2].nuCR;Xdir:=CR[nuCR2]-CR[nuCR];
		Ydir:=CR[nuCR2+1]-CR[nuCR+1];Zdir:=CR[nuCR2+2]-CR[nuCR+2];exit;end;
 end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.extremitesN(n1,n2:byte;var X1,Y1,Z1,X2,Y2,Z2:real);
begin X1:=CR1(n1);Y1:=CR2(n1);Z1:=CR3(n1);
if n2=0 then begin X2:=CR4(n1);Y2:=CR5(n1);Z2:=CR6(n1);end
else begin X2:=CR1(n2);Y2:=CR2(n2);Z2:=CR3(n2);end;end;
{-----------------------------------------------------------------}
function TfigureGeospace.normeN(n1,n2:byte):real;
var X,Y,Z:real;  begin vecteurN(n1,n2,X,Y,Z);normeN:=norme3D(X,Y,Z);end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.vecteurU(n1,n2:byte;var Xdir,Ydir,Zdir:real;var HS:boolean);
var no:real;
begin vecteurN(n1,n2,Xdir,Ydir,Zdir);no:=norme3D(Xdir,Ydir,Zdir);
HS:=no<1E-10;if HS then exit;Xdir:=Xdir/no;Ydir:=Ydir/no;Zdir:=Zdir/no;end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.vecteurNU(n1,n2,n3:byte;var Xn,Yn,Zn:real;var HS:boolean);
var no:real;X1,Y1,Z1:real;
begin if n2=0 then begin Xn:=CR1(n1);Yn:=CR2(n1);Zn:=CR3(n1);exit;end;
vecteurN(n1,n2,X1,Y1,Z1);vecteurN(n1,n3,Xn,Yn,Zn);
produitVectoriel(X1,Y1,Z1,Xn,Yn,Zn,Xn,Yn,Zn);
no:=norme3D(Xn,Yn,Zn);HS:=no<1E-10;if HS then exit;Xn:=Xn/no;Yn:=Yn/no;Zn:=Zn/no;end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.equaPlanN(n1,n2,n3:byte;var a,b,c,d:real;var HS:boolean);
var no:real;X1,Y1,Z1:real;
begin if n2=0 then begin a:=CR1(n1);b:=CR2(n1);c:=CR3(n1);d:=CR4(n1);exit;end;
vecteurN(n1,n2,X1,Y1,Z1);vecteurN(n1,n3,a,b,c);
produitVectoriel(X1,Y1,Z1,a,b,c,a,b,c);
no:=norme3D(a,b,c);HS:=no<1E-10;if HS then exit;a:=a/no;b:=b/no;c:=c/no;
d:=-(a*CR1(n1)+b*CR2(n1)+c*CR3(n1));end;
{-----------------------------------------------------------------}
function TfigureGeospace.UniteDeLongueur(numObj:byte):real;
begin with OC[numObj] do if nuUL=0 then UniteDeLongueur:=1
else UniteDeLongueur:=CR1(nuUL);end;
{-----------------------------------------------------------------}
function TfigureGeospace.optionPermise(numero:byte):boolean;
begin optionPermise:=numero in ensembleOptions;end;
{-----------------------------------------------------------------}
function TfigureGeospace.nomOC(num:byte):mot;
var nomLocal:mot;i:word;
begin if (num=0)or(num>NbOC) then begin nomOC:='';exit;end;
with OC[num] do if (code in ensCmLignesDefiniesParDeuxPoints)
	then nomOC:=nomOC(AN[nuAN])+nomOC(AN[nuAN+1]) else begin
	nomLocal:='';
	if noTX>0 then for i:=nuTX to nuTX+noTX-1 do begin
		if TX[i]=' ' then break;nomLocal:=nomLocal+TX[i];end;
	nomOC:=nomLocal;end;end;
{-----------------------------------------------------------------}
function TfigureGeospace.alias(num:byte):mot;
var nomLocal:mot;i,posi:word;
begin alias:='';nomLocal:='';
if (num=0)or(num>NbOC)or not(OC[num].genre in [ge_point,ge_affichage]) then exit;
with OC[num] do begin
posi:=nuTX;repeat inc(posi); if posi>NbTX then exit;until (TX[posi]=' ')or(posi>=nuTX+noTX-1);
if TX[posi]<>' ' then exit;
for i:=posi+1 to nuTX+noTX-1 do nomLocal:=nomLocal+TX[i];
alias:=nomLocal;end;end;
{-----------------------------------------------------------------}
function TfigureGeospace.nomOCavecVec(num:byte):mot;
begin with OC[num] do if genre=ge_vecteur then nomOCavecVec:='vec('+nomOC(num)+')'
else nomOCavecVec:=nomOC(num);end;
{-----------------------------------------------------------------}
function TfigureGeospace.nomOCavecVecEtCrochets(num:byte):mot;
begin case OC[num].code of
	cm_Droites2pts:nomOCavecVecEtCrochets:='('+nomOC(num)+')';
	cm_DemiDroites:nomOCavecVecEtCrochets:='['+nomOC(num)+')';
	cm_segments:nomOCavecVecEtCrochets:='['+nomOC(num)+']';
	else nomOCavecVecEtCrochets:=nomOCavecVec(num);end;end;
{-----------------------------------------------------------------}

function TfigureGeospace.numOCselonGenre(nomRecu:chaine10;genreRecu:byte):byte;
var i:byte;
begin i:=0;repeat inc(i) until (i>NbOC)or
	((OC[i].genre=genreRecu)and(nomOC(i)=nomRecu));
if i>NbOC then i:=0;numOCselonGenre:=i;end;
{-----------------------------------------------------------------}
function TfigureGeospace.numOCselonNomAvecVec(nomRecu:chaine10):byte;
var i:byte;
	function nomOCinverse(i:byte):mot;{pour codes 2pts}
	begin with OC[i] do nomOCinverse:=nomOC(AN[nuAN+1])+nomOC(AN[nuAN]);end;

	function numOCpourDeuxPoints(nomRecu:chaine10):byte;
 var i:byte;deb,fin:char;
  begin deb:=nomRecu[1];fin:=nomRecu[length(nomRecu)];
	if not (deb in ['(','['])or not (fin in [')',']']) or(length(nomRecu)<3) then begin
    numOCpourDeuxPoints:=0;exit;end;
  i:=0;nomRecu:=copy(nomRecu,2,length(nomRecu)-2);
  if (deb='(')and(fin=')') then repeat inc(i) until (i>NbOC)
		or((OC[i].code=cm_Droites2pts)and((nomOC(i)=nomRecu)or(nomOCinverse(i)=nomRecu)))
	else if (deb='[')and(fin=']') then repeat inc(i) until (i>NbOC)
		or((OC[i].code=cm_segments)and((nomOC(i)=nomRecu)or(nomOCinverse(i)=nomRecu)))
	else if (deb='[')and(fin=')') then repeat inc(i) until (i>NbOC)
		or((OC[i].code=cm_DemiDroites)and(nomOC(i)=nomRecu))
	else repeat inc(i) until (i>NbOC)
		or((OC[i].code=cm_DemiDroites)and(nomOCinverse(i)=nomRecu));
	if i>NbOC then i:=0;numOCpourDeuxPoints:=i;end;

begin if nomRecu[1] in ['(','['] then
	numOCselonNomAvecVec:=numOCpourDeuxPoints(nomRecu) else begin
i:=NbOC+1;
repeat dec(i) until (i=0)or ((nomOCavecVec(i)=nomRecu)
	and not (OC[i].code in [cm_segments,cm_DemiDroites,cm_droites2pts]));
if i=0 then begin i:=NbOC+1;
	repeat dec(i) until (i=0)or (nomOCavecVec(i)=nomRecu);end;
numOCselonNomAvecVec:=i;
end;end;
{-----------------------------------------------------------------}
function TfigureGeospace.repereUnique:boolean;
var i:byte;
begin for i:=premOC to NbOC do if OC[i].genre=ge_repere then
	begin repereUnique:=false;exit;end;repereUnique:=true;end;
{-----------------------------------------------------------------}
function TfigureGeospace.UniteLongueurUnique:boolean;
var i:byte;
begin for i:=premOC to NbOC do
	if (OC[i].genre=ge_UniteDeLongueur)and not OC[i].accesInterdit then
	begin UniteLongueurUnique:=false;exit;end;UniteLongueurUnique:=true;end;
{-----------------------------------------------------------------}
procedure TfigureGeospace.abandonneSelection;
begin if Pselection=nil then exit;dispose(Pselection);Pselection:=nil;end;
{-----------------------------------------------------------------}
function TfigureGeospace.XT(X:real):integer;
{à n'utiliser que si X est compris entre coordMin et coordMax, sinon plantage}
begin XT:=round(coefReelsEntiers*X);end;
{-----------------------------------------------------------------}
function TfigureGeospace.dehors(X:real):boolean;
begin dehors:=(X>coordMax)or(X<coordMin);end;
{-----------------------------------------------------------------}
function TfigureGeospace.Xecra(P:Tpoint3DEntier):integer;
begin with P do Xecra:=round(XorigEcr+x*coefHx+y*coefHy+z*coefHz);end;
{-----------------------------------------------------------------}
function TfigureGeospace.Yecra(P:Tpoint3DEntier):integer;
begin with P do Yecra:=round(YorigEcr+x*coefVx+y*coefVy+z*coefVz);end;
{-----------------------------------------------------------------}
function TfigureGeospace.pointHorsEcran(x,y:integer):boolean;
begin pointHorsEcran:=(x<0)or(x>largCadre)or(y<0)or(y>hautCadre);end;
{-----------------------------------------------------------------}
function TfigureGeospace.PointTournabledansPlanIsole(XTo,YTo,ZTo:integer):boolean;
begin pointTournableDansPlanIsole:=not planIsoleHS
	and(abs(aPI*XTo+bPI*YTo+cPI*ZTo+dPIT)<10);end;
{-----------------------------------------------------------------}
function TfigureGeospace.fenetreCourrier:Hwnd;
begin if figureDeGeoplace then fenetreCourrier:=fenetre
else fenetreCourrier:=fenetreInterne;end;
{-----------------------------------------------------------------}
function TfigureGeospace.figureDeGeoplace:boolean;
begin result:=fenetreControle=0;end;
{-----------------------------------------------------------------}
function TfigureGeospace.NbTX:integer;
begin result:=length(TX);end;
{-----------------------------------------------------------------}
function TfigureGeospace.NbCHEX:integer;
begin result:=length(CHEX);end;
{-----------------------------------------------------------------}
procedure ensembleAntecedents(fig:PfigureGeospace;numeroObjet:byte;
						var ensAnte:byteSet);
var i,j:word;
begin with fig^ do with OC[numeroObjet] do begin ensAnte:=[];
if nuUL<>0 then include(ensAnte,nuUL);
if noAN>0 then for i:=nuAN to nuAN+noAN-1 do include(ensAnte,AN[i]);
if noEX>0 then for i:=nuEX to nuEX+noEX-1 do with EX[i] do if ExnoBC>0
	then for j:=1 to BC[EXnuBC+1] do {nombre d'antécédents de l'expression}
		include(ensAnte,BC[EXnuBC+2+j]);
ensAnte:=ensAnte-[0];
end;end;
{-----------------------------------------------------------------}
function objetVariable(fig:PfigureGeospace;numeroObjet:byte):boolean;
var ensAnte:byteSet;
begin ensembleAntecedents(fig,numeroObjet,ensAnte);
objetVariable:=fig^.OC[numeroObjet].libre or(ensAnte-[0..NbOCpreDef]+[numTime]<>[]);end;
{-----------------------------------------------------------------}
procedure ListeAntecedents(fig:PfigureGeospace;numeroObjet:byte;
						var NbAnte:byte;var ListeAnte:array40byte);
var i:byte;ensAnte:byteSet;
begin with fig^ do begin NbAnte:=0;
ensembleAntecedents(fig,numeroObjet,ensAnte);
if ensAnte<>[] then for i:=1 to numeroObjet-1 do if i in ensAnte then
	begin inc(NbAnte);ListeAnte[NbAnte]:=i;end;
end;end;
{-----------------------------------------------------------------}
function existeFigureDeNumero(numFig:integer):boolean;
begin result:=(numFig<=numeroFigMax)and(numFig>0)and(TableDesFigures[numFig]<>nil);end;
{------------------------------------------------------------------}
{portage : sous Windows, la LCL recrée la fenêtre annexe en la rendant flottante (PopupParent),
 avec un nouveau handle. Plusieurs fenêtres (dialogue de construction...) ont déjà noté leur handle
 dans handleFenetreAnnexe : sans mise à jour, leurs demandes de fermeture étaient refusées
 (dialogue impossible à fermer, puis « Access violation » au second clic sur Ok).}
procedure InstalleFenetreAnnexe(numFig:integer;handle:Hwnd);
var nouveau:Hwnd;
begin with TableDesFigures[numFig]^ do if figureDeGeoplace then begin
  nouveau:=RendFenetreAnnexeFlottante(handle,GPtableDesVariablesPartagees.zoneFiguresGeoplace);{portage : fenêtre flottante au-dessus de la zone des figures}
  with GPtableDesVariablesPartagees^ do if (nouveau<>handle)and(handleFenetreAnnexe=handle) then handleFenetreAnnexe:=nouveau;
  end
else if fenetrePageHTML<>0 then LCLIntf.setParent(handle,fenetrePageHTML);
end;
{------------------------------------------------------------------}
procedure montrePageHTMLSelonFig(numFig:integer);
begin if numFig=0 then exit;
with TableDesFigures[numFig]^ do begin if figureDeGeoplace then exit;
LCLIntf.setActiveWindow(fenetrePageHTML);
end;end;
{------------------------------------------------------------------}
procedure getClientRectSelonFig(numFig:integer;var rectMax:Trect);
begin with TableDesFigures[numFig]^ do
if figureDeGeoplace then LCLIntf.getClientRect(
	GPtableDesVariablesPartagees^.zoneFiguresGeoplace,rectMax)
	else LCLIntf.getClientRect(fenetrePageHTML{getDeskTopWindow},rectMax);end;
{------------------------------------------------------------------}
procedure actualiserTexteSelonFig(numFig:integer;important:boolean);
begin with TableDesFigures[numFig]^ do
if not figureDeGeoplace then begin SendMessage(FenetreControle,WM_KEYUP,BasePourKeyUp+1,0);
if important then SendMessage(FenetreControle,WM_KEYUP,BasePourKeyUp+64,0);end;end;
{------------------------------------------------------------------}
initialization
end.
