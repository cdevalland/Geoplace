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
{version delphi du 28-11-2002}
unit GPType;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,math,classes,graphics,GCConst,GPconst,baseType,BaseProc,
	GPatome,Destext,GPbasCal,Gpenscm,GPnumero,fenExpr, Types, WinCompat, SurfaceDessin;


type
    PlisteLignes=^TlisteLignes;
		TlisteLignes=record {pour les options interdites}
			Nblignes:byte;
			lignes:array[1..15] of mot;
			nbCmInterdits:byte;
			cmInterdits:array350word;
			ligneL:string;
		end;
		QuatreReels=record XG,YG,XD,YD:real;end;

{----------------}
const
	NbOCmax=252;{nombre maximum d'objets}
	NbCRmax=2300;{8 réels en moyenne par objet}
	NbPCmax=18000;{nombre maximum de points pour courbes}
	NbPCmaxPC=1500;{nombre maximum de points pour une seule courbe}
	NbEXmax=1000;{nombre maximum d'expressions stockées}
	NbANmax=2000;{nombre maximum de numéros d'antécédents stockés}
	NbBCmax=8*NbEXmax;{8 byte-calcul en moyenne par expression}
	NbCTmax=2*NbEXmax;{2 constantes en moyenne par expression}
	NbIntMaxPourTraces=10000;
	NbOCPredef=8;{Nbre d'objets prédéfinis :o, ox, ...}
	premOC=NbOCpreDef+1;
	delaiTempsMin=50;{millisecondes}
	delaiTempsDefaut=100;{millisecondes}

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
to_majHaut=#211;		to_majBas=#212;			to_majGauche=#213;	to_majDroite=#214;
to_F1=#215;					to_F2=#216;					to_F3=#217;					to_F4=#218;
to_F5=#219;					to_F6=#220;					to_F7=#221;					to_F8=#222;
to_F9=#223;					to_F10=#224;				to_F11=#225;				to_F12=#226;
to_main=#227;       to_aucune=#255;

{***************************************************}
{pour la boîte de style}
{***************************************************}
{Les couleurs correspondent aux styles de 0 à 15 -voir dans basetype-}
	{Les points}
	Sty_Lettre=16;Sty_MarqueEtLettre=17;Sty_MarqueEpaisseEtLettre=18;
	Sty_MarqueFine=19;Sty_Marque=20;Sty_MarqueEpaisse=21;
	Sty_deplacerNom=22;{sty_changerTailleMarque=19;sty_changerTailleNom=21;}
	{les lignes}
	Sty_ContinuFin=23;Sty_ContinuEpais=24;
	Sty_TireteFin=25;Sty_TireteEpais=26;
	{les repères}
	Sty_NonGradue=27;Sty_Gradue=28;
	Sty_Chiffre=29;Sty_Quadrille=30;
	{les motifs}
	Sty_Transparent=31;Sty_CouleurFond=32;
	Sty_Plein=33;Sty_hHorizontal=34;
	Sty_hVertical=35;Sty_hDiagonal=36;
	Sty_hDiagonalInverse=37;Sty_Croise=38;
	Sty_CroiseDiagonal=39;
	{les états}
	Sty_NonDessine=40;Sty_Dessine=41;
  {pour les couleurs RVB, voir dans baseType}

{***************************************************}
{pour les boîtes de saisie}
{***************************************************}
const
	MaxInvites=10;{nombre maximum de lignes boite de saisie}
type
		LigneDialogue=record
		Invite:word;{numero d'une phrase à chercher dans une table si non nul,
									si c'est nul, il n'y a pas d'invite}
		phraseDinvitePerso:mot;{pour boite perso}
		Reponse:mot;{au départ la réponse par defaut}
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
		boitePerso:boolean;
		numeroPerso:byte;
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
    numeroAsterisque:word;{numéro d'une phrase de remarque}
		procedure ajLdlg(numeroInvite:word;longueurReponse:byte;codeSelection:word);
		procedure dessous;
	end;

{***************************************************}
{pour les objets de la figureGeoplan}
{***************************************************}
{*}const{*}
{*********}
{constantes pour la méthode recoitBooleen de TobjetConstruit}
	rb_enDegres=$0001;
	rb_protege=$0002;
	rb_accesInterdit=$0004;
	rb_bloque=$0008;
	rb_ferme=$0008;{pour les demi-plans définis par une inéquation}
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
  cd_couleurHS=$0001;{1 en bit 1}{les bits 1 à 4 ne sont plus utilisés pour le stockage de la couleur}

{********}
{*}type{*}
{********}
	PbyteSet=^byteSet;

	TpointDeCourbe=object
		bloc:byte;{contient l'ancien debut + de la précision sur Xec,Yec}
		Xec,Yec:integer;{coordonnees écran du point}
		function debut:boolean; {indique si le point est à relier au précédent}
		function XecR:real;{donne un résultat 8 fois plus précis}
		function YecR:real;
		procedure setPC(X,Y:real;debutRecu:boolean);
		{dans cette procédure X,Y sont déjà des coordonnées écran}
	end;{5 octets}

	TtableauDePointsDeCourbe=array[1..NbPCmax] of TpointDeCourbe;
	PblocPC=^TblocPC;
	TblocPC=record
		PC:TtableauDePointsDeCourbe;                     {5x2000=10000 octets}
	end;

	PtableauDeCoefficientsReels=^TtableauDeCoefficientsReels;
	TtableauDeCoefficientsReels=array[1..NbCRmax] of real;

	PtableauDeConstantes=^TtableauDeConstantes;
	TtableauDeConstantes=array[1..NbCTmax] of real;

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
		function Aremplir:boolean;
		function Agraduer:boolean;
		function Achiffrer:boolean;
		function Aquadriller:boolean;
		function Amarquer:boolean;
		function MarqueFine:boolean;
		function MarqueEpaisse:boolean;
		function Anommer:boolean;
		function EpaisseurMarque:integer;{pour les marques des points}
		function pointsNonLies:boolean;
		{function coul:byte;}
		function epaisseurCrayon:integer;
		function styleCrayon:integer;
		function stylePinceau:word;
		function styleHachures:integer;
		function PleinCoulFond:boolean;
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
		procedure recoitStyle(numero:word);
    procedure recoitCouleurStandard(col:byte);
    function couleurStandard:boolean;{1 en bit 3 si oui 0 si non}
    procedure recoitCouleurEnRVB(rougeR,vertR,bleuR,nuR,nuV,nuB:byte);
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
		code:word; {voir détail ailleurs}
		nuCdr:byte;{numéro du cadre auquel est limité le dessin de l'objet,
						 0 si le dessin n'est pas limité}
		nuUL:byte;{numéro de l'unité de longueur utilisée, si inutile 7 si Uoxy}
    numeroAimant:byte;{numéro du point auquel un point libre devrait resté accroché}
		booleensGroupes:word;
		GD:TgroupeDessin;
		HS:boolean;
		numCauseHS:word;
		nuModele:byte;{0 si l'objet n'a pas été construit à l'aide d'un modèle}
    nuFonction:byte;{numero de l'objetFonction dans la table des objetFonction
    	de blocFonction}
		{37 octets}
		{portage : curseur d'une variable libre dans un intervalle, dessiné dans la zone des affichages}
		avecCurseur:boolean;
		xCurseur,yCurseur:integer;{coordonnées écran du coin haut-gauche du curseur}
		pasCurseur:real;{pas quand on tire le bouton ; 0 : continu (ou 1 pour une variable entière)}
		longueurCurseur:integer;{longueur de la barre en pixels ; 0 : longueur par défaut}
		function curseurPossible:boolean;{portage}
		function lieAuLibreActif:boolean;
		function libre:boolean;{pouvant être libre actif si non bloqué}
    function pilotableEnBoucle:boolean;
		function librePourAleatoire:boolean;
		function pilotePossible:boolean;
		function protege:boolean;
		function protegeSaufRedefinition:boolean;
		function accesInterdit:boolean;
		function dessinable:boolean;
		function bloque:boolean;
		function ferme:boolean;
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
	end;{ type objetConstruit}


	array40byte=array[1..40] of byte;
	array40integer=array[1..40] of integer;

{******************}
{*LA FIGUREGEOPLAN*}
{******************}

	PfigureGeoplan=^TfigureGeoplan;
	TfigureGeoplan=object
		NbOC:byte;
		NbCR,NbPC,NbAn,NbEX,NbCTEX,NbBC:word;
		uX,Xorig,Yorig, {uX=16;Xorig=0;Yorig=0 au depart}
		uXinit,XorigInit,YorigInit,{stockés au chargement, rendus par ALT-F1}
		XorigEcr,YorigEcr,uXecr,ratX:real;
{initialisés dans GPDesFig  méthode nouveauCadre}
		numeroVersion:byte;
		sauveGardeInutile,OkLettres:boolean;
		nomFic:mot;
	 NomFichierComplet:string;
	 {153 ?? pour que la DLL puisse savoir si une figure est déjà ouverte}
	 {22/11/95 MD}
		Espion:boolean;{pour avertir que l'espion est actif}
		toucheEsp:char;
		nbrepete:array[#2..#5] of word;
		erreur:boolean;
		texteFaux:Pchar ;
		{optionsIntegrees:boolean;
		ensembleOptionsIntegrees:byteSet;}
		NbCom:byte;
		TX:ANSIstring;
		CR:TtableauDeCoefficientsReels;                  {6x2000=12000 octets}
		CTEX:TtableauDeConstantes;                       {6x1000=6000 octets}
		AN:array[1..NbANmax] of byte;											{2000 octets}
		blocPC:PblocPC;
		BC:array[1..NbBCmax] of byte;                     {4000 octets}
		CHEX:ANSIstring;
		EX:array[1..NbEXmax] of Texpression;              {10x500=5000 octets}
		OC:array[0..255] of TobjetConstruit;              {26x256=6656 octets}
		ensembleOptions,EnsembleGrises{ensemble des options menus grisées en mode trace}:byteSet;
		EnsSelectionTrace:byteSet;
		modeTrace,{signale de ne pas enregistrer d'ordre de cadrage}
		modeTraceAlaDemande,{si on est dans le mode correspondant}
		modeRepetition,{signale qu'au moins une commande de répétition est active}
		LettresPlacees,figureModifiee:boolean;
{*utilisés dans GPDesFig}
		BlocAdessiner:Pointer;{toujours transtypé, sert à stocker un pointeur
	 de type blocDessin déclaré dans GPDesFig}
		cadrePrincipal:Trect;{dans lequel est dessinée la figure}
		LargCadre,HautCadre:integer;{dimensions de la figure en points écrans}
    OldLargCadre,OldHautCadre:integer;oldRatX:real;{pour correction des traces}
		Araffiner:boolean;{signale à dessineFigure d'avoir à améliorer
												l'affichage des lettres}
		CadreDessin:HRgn;
		DCdeLaFigure:TSurfaceDessin;DCenService,
		crayonCree,PinceauCree:boolean;
		fenetre,FenetreControle,fenetreInterne,fenetrePageHTML:hwnd;
    {Il s'agit des handle fournis par Windows et non pas des objets delphi.
    fenetre désigne toujours celle dans laquelle on dessine et qui est visible, si l'application
    propriétaire le permet.
    Dans le cas de Geoplace, il s'agit d'une fenêtre appartenant à Geoplace. FenetreContrôle
    et FenetreInterne sont alors égaux à 0 et la fonction fenetreCourrier renvoie fenetre.
    Dans le cas d'un contrôle ActiveX, fenetre peut être égal à FenetreControle ou FenetreInterne.
    FenetreControle est celle du contrôle ActiveX
    FenetreInterne est celle fournie par GP32 (appelée aussi fenêtre Delphi).
    Dans ce cas, la fonction fenetreCourrier renvoie fenetreInterne.}
		tracesArafraichir:Pointer;{toujours transtypé, sert à stocker un pointeur
	 de type PtracesArafraichir déclaré dans GPDesFig}
		optionCopieNB:boolean;{pour copie de la figure dans le presse papier}
{*fin de GPDesFig}
		PsourisInitial:Tpoint; {stocké à l'appui d'un bouton de la souris}
		boutonDroitEnService,BoutonGaucheEnService:boolean;{pour interdire la
	 gestion	simultanée des 2 boutons}
		NLibreActif:byte;   {numéro du libre actif par clavier ou souris}
		DernierLibreBouge:byte;   {numéro du dernier objet libre déplacé}
		adapt:array[#2..#5] of char;{pour l'ergonomie de la mobilité}
		PsourisApplique,{position occuppée par le point mobile et donc la
	 souris lors de la dernière reconstruction}
		PsourisPrepare:Tpoint;{position occupée par la souris lors de la
	 derniere préparation, le dessin ne sera effectué que si la souris
	 n'a pas trop bougé depuis et n'a pas été lachée}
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
		typeSelection:byte;{pour indiquer à quelle fenêtre s'intéresse la sélection
		1:saisie,2:style,3:InfoObjet lorsque dialogueOuvert est à true}
		UniteDeLongueurEnCours:byte;
		RepereEnCours:byte;
		DegresEnCours:boolean;{sinon radians}
{pour l'impression et la copie ajustée}
		cadreImpressionCopie:QuatreReels;{paramètres du double cadre}
    copieImpressionMMdefaut:integer;
    copieImpressionLargeurImageDefaut:boolean;
    copieImpressionCadreDefaut:byte;
    typeDeCopieParDefaut:byte;
		cadreImpressionCopieAffiche:boolean;{pas de limitation si false}
    ImpressionEnCours,copieEnCours:boolean;
    NumCadreCopieImpressionEnCours:byte;{non nul seulement le temps de calculer le cadre total
    si un cadre particulier a été selectionné pour l'impression ou la copie ajustée}
    copieVectoriseeDemandee:boolean;
 {fin}
		yCloison:integer;{dessus: zone numérique dessous: zone graphique
	 est mis à 0 s'il n'y a aucun affichage créé,
	 sinon minimum 4 maximum hautCadre-4 pour pouvoir saisir la cloison}
		Pselection:PbyteSet;
		ensembleSelectionne:byteSet;
		figureReclassee:boolean;{pour Serge}
		AvoirDeLoin:boolean;{si vrai affichage grossi,faux au chargement}
		CreerHS:boolean;{si faux les HS ne sont pas créés}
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
		controleClavier:boolean;{false par defaut. Si true, l'appui d'une touche au clavier
		provoque l'envoi sans exécution d'un message wm_toucheAppuyee
		avec le code de la touche dans wParam.
		 Si la fenêtre propriétaire est d'accord, elle exécute la
		fonction executeTouche(fig,char(wParam));}
		NePasEnregistrerLesTraces:boolean;
		BlocModeles:pointer;
		exportAutorise:boolean;
		CouleurFond,couleurFondParTexte:integer;
    chaineCouleurFond:mot;
    DemarrerAffichageEnGrosCaractere:boolean;
		CreationObjetsHSHorsCFG:boolean;
    numeroFigure:integer;
		MenuFigure:hmenu;
		nomFigure:mot;
    PlusMoinsAafficher,plusMoinsAffiche:boolean;
    chainePas:mot;
    {pour les images en fond}
    bitmapDeFond:Tbitmap;NomFichierImage:string;
    {pour la gestion des prototype}
    figureMere:PfigureGeoplan;
    fenetreControlePasseeParPaint:boolean;{géré dans GPbase et GPfenFig}
    {ce boolean sert à retarder l'exécution des phrases différées tant que le
    contrôle n'est pas prêt à les recevoir}
    executionDiffereeEnAttente:boolean;
    largPagPix:word;{pour l'impression}
    animationSuspendue:boolean;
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
    fournitureDeTexteEnCours:boolean;{initialisé dans GPbase}
    ligneCompactee:string;{cette chaine sert de stockage pour les phrases à exécution différée,
    lorsqu'elles ne peuvent pas être exécutée, entre le moment ou on exécute la procedure
    executeLigne et le moment où on transfère la chaine dans la variable locale PAED (futur
    paragrapheAexecutionDifferee) dans la procedure executeTexteFigure.
    cette chaine se présente sous la forme suivante :
    - le numéro de la phrase mis en texte
    - les différentes parties variables séparées par des points-virgule
    Le but de ce compactage est de rendre la chaine indépendante de la future langue
    dans laquelle elle sera restituée au moment de l'écriture du texte de la figure}
    figurePrototypeInterditAuMenu:boolean;
    ensDonnesReperes:byteSet;{initialisé à vide, il contient, dans le cas d'une figure de
    prototype, l'ensemble des objets donnés qui doivent être munis d'un repère, compte-tenu
    de l'utilisation qui en est faite}
    dernierMessage:Tmessage;
    ensLibresParametresDansPrototype:byteSet;{cet ensemble n'est utilisé que dans une figure
    contenue dans un prototype pour mémoriser la présence en lecture de la ligne
    indiquant le(s) paramètre(s) de l'objet libre, dans ce cas seulement, la phrase est
    mise aussi en écriture}
    {total:45 ko environ}

		function CR1(numeroObjet:byte):real;{premier réel appartenant à l'objet}
		function CR2(numeroObjet:byte):real;
		function CR3(numeroObjet:byte):real;
		function CR4(numeroObjet:byte):real;
		function CR5(numeroObjet:byte):real;
		function CR6(numeroObjet:byte):real;
		function CR7(numeroObjet:byte):real;
		function CR8(numeroObjet:byte):real;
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
		function Xecra(X:real):integer;
		function Yecra(Y:real):integer;
		function Xreal(Xecr:integer):real;
		function Yreal(Yecr:integer):real;
		procedure vecteurN(n1,n2:byte;var Xdir,Ydir:real);
		 {vecteur directeur de n1,n2 ou du vecteur n1 ou de la droite n1}
    procedure extremitesN(n1,n2:byte;var X1,Y1,X2,Y2:real);
		function normeN(n1,n2:byte):real;
		procedure vecteurU(n1,n2:byte;var Xdir,Ydir:real;var HS:boolean);
		 {vecteur unitaire de n1,n2 ou de la droite n1}
		function UniteDeLongueur(numObj:byte):real;
		function optionPermise(numero:byte):boolean;
		function nomOC(num:byte):mot;
    function alias(num:byte):mot;{nom affiché à la place de celui du point}
		function nomOCavecVec(num:byte):mot;
		function nomOCavecVecEtCrochets(num:byte):mot;
		function numOCselonGenre(nomRecu:chaine10;genreRecu:byte):byte;
		function numOCselonNomAvecVec(nomRecu:chaine10):byte;
		 {renvoie 0 si l'objet n'existe pas}
		function repereUnique:boolean;
		function UniteLongueurUnique:boolean;
		procedure abandonneSelection;
    function fenetreCourrier:Hwnd;
    function figureDeGeoplace:boolean;
    function NbTX:integer;
    function NbCHEX:integer;
	end;
{fin de  TfigureGeoplan}

procedure ensembleAntecedents(fig:PfigureGeoplan;numeroObjet:byte;
						var ensAnte:byteSet);
procedure ListeAntecedents(fig:PfigureGeoplan;numeroObjet:byte;
						var NbAnte:byte;var ListeAnte:array40byte);
function objetVariable(fig:PfigureGeoplan;numeroObjet:byte):boolean;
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
			fig:PfigureGeoplan;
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
		fig:PfigureGeoplan;
		ConstanteDeChoix:byte;
		tolerance:byte;
		Donnees:string;
	end;

	PTestPlus=^TTestPlus;
	TTestPlus=record
		fig:PfigureGeoplan;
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
		PositionParticuliere:Tposition;
        PlaceDuHS:byte;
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
var	TableDesFigures:array[1..64]of PfigureGeoplan;
		dejaTeste:boolean;

{-----------------------------------------------------------------}
implementation
uses GPFenFig;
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

function TpointDeCourbe.XecR:real;
begin XecR:=Xec+byte(bloc and 28)/32-7/16;end;
{28: bits 3,4,5 divisé par 4 pour se ramener sur [0..7] puis par 8}

function TpointDeCourbe.YecR:real;
begin YecR:=Yec+byte(bloc and 224)/256-7/16;end;
{224: bits 6,7,8 divisé par 32 pour se ramener sur [0..7] puis par 8}

procedure Tpointdecourbe.setPC(X,Y:real;debutRecu:boolean);
var kx,ky:byte;
begin Xec:=roundSecurite(X);Yec:=roundSecurite(Y);
if abs(X)<30000 then begin X:=(X-Xec+0.5)*8;
	if X<1 then kx:=0 else if X>7 then kx:=7 else kx:=trunc(X);end else kx:=0;
if abs(Y)<30000 then begin Y:=(Y-Yec+0.5)*8;
	if Y<1 then ky:=0 else if Y>7 then ky:=7 else ky:=trunc(Y);end else ky:=0;
bloc:=4*kx+32*ky;{kx aux bits 3,4,5 et ky aux bits 6,7,8}
if debutRecu then inc(bloc);{debut au bit 1}end;

{********  Méthodes de Tgroupedessin  ******************}

{function Tgroupedessin.coul:byte; {bits 1 à 4}
{begin coul:=byte(donneesGroupees and $000F);end;}

function Tgroupedessin.styleHachures:integer;         {bits 5 à 8}
begin
 case (donneesGroupees and $00F0) div $10 of
	{0 correspond à plein dans la couleur du bord}
	1:styleHachures:=hs_Bdiagonal; {/}
	2:styleHachures:=hs_cross;     {+}
	3:styleHachures:=hs_diagCross; {x}
	4:styleHachures:=hs_Fdiagonal; {\}
	5:styleHachures:=hs_horizontal;{-}
	6:styleHachures:=hs_vertical;  {|}
	{7 correspond à plein dans la couleur de fond}
  else styleHachures:=0;
	end;end;

function TGroupeDessin.PleinCoulFond:boolean;
begin	PleinCoulFond:=((donneesGroupees and $00F0) div $10)=7;end;

function Tgroupedessin.stylePinceau:word;             {bits 5 à 8}
begin if ((donneesGroupees and $00F0) div $10) in [1..6] then
 stylePinceau:=bs_hatched
 else stylePinceau:=bs_solid;   {plein, couleur de fond}  end;
 {remarque brosse transparente se traduit par Aremplir:=false:}

function Tgroupedessin.styleCrayon:integer;           {bit  9}
begin if ((donneesGroupees and $0100)=0)or typeCourbe then
	styleCrayon:=ps_solid else styleCrayon:=ps_dot;end;

function Tgroupedessin.epaisseurCrayon:integer;       {bit 10}
begin if ((donneesGroupees and $0200)=0)or
	(typeCourbe and((donneesGroupees and $0100)<>0)){points liés}
	then epaisseurcrayon:=1 else epaisseurCrayon:=2;end;

function TGroupeDessin.EpaisseurMarque:integer;{sur les bits 10 et 11}
{00:epaisseur 0 (cad sans marque),01 épaisseur 1,10 épaisseur 2,11 épaisseur3}
begin epaisseurMarque:=smallint((hi(donneesGroupees) and 6) div 2);end;

function Tgroupedessin.pointsFins:boolean;             {0 en bit 10}
begin pointsfins:=not((hi(donneesGroupees) and 2)<>0);end;

function Tgroupedessin.Amarquer:boolean;
begin AMarquer:=EpaisseurMarque<>0;end;
{begin Amarquer:=boolean(hi(donneesGroupees) and 4);end;}

function Tgroupedessin.marqueFine:boolean;
begin MarqueFine:=EpaisseurMarque=1;end;

function Tgroupedessin.marqueEpaisse:boolean;
begin MarqueEpaisse:=EpaisseurMarque=3;end;

function Tgroupedessin.Agraduer:boolean;              {0 en bit 11}
begin Agraduer:=not ((hi(donneesGroupees) and 4)<>0);end;     {D2}

function Tgroupedessin.Achiffrer:boolean;              {1 en bit 14}
begin Achiffrer:=boolean(hi(donneesGroupees) and 32);end;

function Tgroupedessin.Aquadriller:boolean;           {1 en bit 12}
begin Aquadriller:=boolean(hi(donneesGroupees) and 8);end;

function Tgroupedessin.Anommer:boolean;               {0 en bit 12}
begin Anommer:=not((hi(donneesGroupees) and 8)<>0);end;{A nommer quand le bit 12 est à 0}{D2}

function Tgroupedessin.pointsNonLies:boolean;            {0 en bit 12}
begin pointsNonLies:=not((hi(donneesGroupees) and 8)<>0);end;
 {points non liés quand le bit est à 0}

function Tgroupedessin.Alaisser:boolean;              {1 en bit 13}
begin Alaisser:=boolean(hi(donneesGroupees) and 16);end;

function Tgroupedessin.ARemplir:boolean;              {1 en bit 14}
begin Aremplir:=boolean(hi(donneesGroupees) and 32);end;

function Tgroupedessin.Adessiner:boolean;             {bit 15}
begin Adessiner:=not((hi(donneesGroupees) and 64)<>0);end;{A dessiner quand le bit est à 0}{D2}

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
  exBlanc:RVB(255,255,255);{couleur de fond:setAdessinerEnCouleurDeFond(true);}
    {la couleur de fond effective sera installée plus tard}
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
*)	{les lignes}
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
		donneesGroupees:=(donneesGroupees and $F6FF) or $0200;{0 en 9 et 12,1 en 10}
{		else donneesGroupees:=donneesGroupees or $0300;{1 en 9 et en 10}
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
	{les motifs}
	Sty_Transparent:donneesGroupees:=donneesGroupees and $DFFF;{0 en bit 14}
	Sty_CouleurFond:donneesGroupees:=(donneesGroupees and $FF0F) or $2070;{1 en 14 et 7 en 5-8}
	Sty_Plein:donneesGroupees:=(donneesGroupees and $FF0F) or $2000;{1 en 14 et 0 en 5-8}
	Sty_hHorizontal:donneesGroupees:=(donneesGroupees and $FF0F) or $2050;{1 en 14 et 5 en 5-8}
	Sty_hVertical:donneesGroupees:=(donneesGroupees and $FF0F) or $2060;{1 en 14 et 6 en 5-8}
	Sty_hDiagonalInverse:donneesGroupees:=(donneesGroupees and $FF0F) or $2010;{1 en 14 et 1 en 5-8}
	Sty_hDiagonal:donneesGroupees:=(donneesGroupees and $FF0F) or $2040;{1 en 14 et 4 en 5-8}
	Sty_Croise:donneesGroupees:=(donneesGroupees and $FF0F) or $2020;{1 en 14 et 2 en 5-8}
	Sty_CroiseDiagonal:donneesGroupees:=(donneesGroupees and $FF0F) or $2030;{1 en 14 et 3 en 5-8}
	{les états}
	Sty_Dessine:donneesGroupees:=donneesGroupees and $BFFF;{0 en bit 15}
	Sty_NonDessine:donneesGroupees:=donneesGroupees or $4000;{1 en 15}
	end;
end;
 {----------------------------------------------------------------}
{**********  méthodes de Tobjetconstruit  *************}
const
ensCmLibres=ensCmPointsLibres+ensCmScalairesLibres;
ensCmLibresPourAleatoire=ensCmLibres
-[cm_PointMobileSurDemiDroite,cm_PointMobilesurDroite,cm_VariableReelleLibre,cm_variableEntiereLibre];
ensCmPilotablesEnBoucle=[cm_VariableReelle,cm_variableEntiere];
ensCmPilotePossible=[cm_PointMobileSurSegment,cm_PointMobileSurCercle,
	cm_PointMobileSurArc,cm_VariableReelle,cm_variableEntiere];

function TobjetConstruit.enDegres:boolean;
begin EnDegres:=BooleensGroupes and rb_enDegres>0;end;

function TobjetConstruit.protege:boolean;
begin protege:=booleensGroupes and rb_protege>0;end;

function TobjetConstruit.protegeSaufRedefinition:boolean;
begin protegeSaufRedefinition:=booleensGroupes and rb_protegeSaufRedefinition>0;end;

function TobjetConstruit.AccesInterdit:boolean;
begin AccesInterdit:=booleensGroupes and rb_accesInterdit>0;end;

function TobjetConstruit.curseurPossible:boolean;
begin curseurPossible:=(nuModele=0)and(code in ensCmPilotablesEnBoucle);end;
{-----------------------------------------------------------------}
function TobjetConstruit.lieAuLibreActif:boolean;
begin lieAuLibreActif:=booleensGroupes and rb_lieAuLibreActif>0;end;

function TobjetConstruit.dessinable:boolean;
begin dessinable:=code in ensCmDessinables;end;

function TobjetConstruit.bloque:boolean;
begin bloque:=libre and(booleensGroupes and rb_bloque>0);end;

function TobjetConstruit.ferme:boolean;
begin ferme:=booleensGroupes and rb_ferme>0;end;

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

function TobjetConstruit.pilotableEnBoucle:boolean;
begin pilotableEnBoucle:=(code in ensCmPilotablesEnBoucle)and(nuModele=0);end;

function TobjetConstruit.librePourAleatoire:boolean;
begin librePourAleatoire:=(code in ensCmLibresPourAleatoire)and(nuModele=0);end;

function TobjetConstruit.pilotePossible:boolean;
begin pilotePossible:=(code in ensCmPilotePossible)and(nuModele=0);end;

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

  {methodes de TfigureGeoplan}

function TfigureGeoplan.CR1(numeroObjet:byte):real;
begin CR1:=CR[OC[numeroObjet].nuCR];end;
function TfigureGeoplan.CR2(numeroObjet:byte):real;
begin CR2:=CR[OC[numeroObjet].nuCR+1];end;
function TfigureGeoplan.CR3(numeroObjet:byte):real;
begin CR3:=CR[OC[numeroObjet].nuCR+2];end;
function TfigureGeoplan.CR4(numeroObjet:byte):real;
begin CR4:=CR[OC[numeroObjet].nuCR+3];end;
function TfigureGeoplan.CR5(numeroObjet:byte):real;
begin CR5:=CR[OC[numeroObjet].nuCR+4];end;
function TfigureGeoplan.CR6(numeroObjet:byte):real;
begin CR6:=CR[OC[numeroObjet].nuCR+5];end;
function TfigureGeoplan.CR7(numeroObjet:byte):real;
begin CR7:=CR[OC[numeroObjet].nuCR+6];end;
function TfigureGeoplan.CR8(numeroObjet:byte):real;
begin CR8:=CR[OC[numeroObjet].nuCR+7];end;
{-----------------------------------------------------------------}
function TfigureGeoplan.AN1(numeroObjet:byte):byte;
begin AN1:=AN[OC[numeroObjet].nuAN];end;
function TfigureGeoplan.AN2(numeroObjet:byte):byte;
begin AN2:=AN[OC[numeroObjet].nuAN+1];end;
function TfigureGeoplan.AN3(numeroObjet:byte):byte;
begin AN3:=AN[OC[numeroObjet].nuAN+2];end;
function TfigureGeoplan.AN4(numeroObjet:byte):byte;
begin AN4:=AN[OC[numeroObjet].nuAN+3];end;
function TfigureGeoplan.AN5(numeroObjet:byte):byte;
begin AN5:=AN[OC[numeroObjet].nuAN+4];end;
function TfigureGeoplan.AN6(numeroObjet:byte):byte;
begin AN6:=AN[OC[numeroObjet].nuAN+5];end;
function TfigureGeoplan.AN7(numeroObjet:byte):byte;
begin AN7:=AN[OC[numeroObjet].nuAN+6];end;
{-----------------------------------------------------------------}
function TfigureGeoplan.EX1(numeroObjet:byte):word;
begin EX1:=OC[numeroObjet].nuEX;end;
function TfigureGeoplan.EX2(numeroObjet:byte):word;
begin EX2:=OC[numeroObjet].nuEX+1;end;
function TfigureGeoplan.EX3(numeroObjet:byte):word;
begin EX3:=OC[numeroObjet].nuEX+2;end;
function TfigureGeoplan.EX4(numeroObjet:byte):word;
begin EX4:=OC[numeroObjet].nuEX+3;end;
function TfigureGeoplan.EX5(numeroObjet:byte):word;
begin EX5:=OC[numeroObjet].nuEX+4;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.Xecra(X:real):integer;
begin Xecra:=roundSecuriteLong(XorigEcr+(X*uXecr));end;
{-----------------------------------------------------------------}
function TfigureGeoplan.Yecra(Y:real):integer;
begin Yecra:=roundSecuriteLong(YorigEcr-(Y*uXecr));end;
{-----------------------------------------------------------------}
function TfigureGeoplan.Xreal(Xecr:integer):real;
begin Xreal:=(Xecr-XorigEcr)/uXecr;end;
{----------------------------------------------------------------}
function TfigureGeoplan.Yreal(Yecr:integer):real;
begin Yreal:=(YorigEcr-Yecr)/uXecr;end;
{-----------------------------------------------------------------}
procedure TfigureGeoplan.vecteurN(n1,n2:byte;var Xdir,Ydir:real);
begin if n2=0 then case OC[n1].genre of
	ge_vecteur:begin Xdir:=CR1(n1);Ydir:=CR2(n1);end;
	ge_droite:if (n1>7)and
  ((OC[n1].code=cm_droiteavecrepere)
  	or((OC[n1].code=cm_droiteDonnee)and(n1 in ensDonnesReperes)))
		then begin Xdir:=CR5(n1);Ydir:=CR6(n1);end else
		begin Xdir:=CR3(n1);Ydir:=CR4(n1);end;
  ge_demiDroite:begin Xdir:=CR3(n1);Ydir:=CR4(n1);end;
  ge_segment:begin Xdir:=CR3(n1)-CR1(n1);Ydir:=CR4(n1)-CR2(n1);end;
	end
else begin Xdir:=CR1(n2)-CR1(n1);Ydir:=CR2(n2)-CR2(n1);end;end;
{-----------------------------------------------------------------}
procedure TfigureGeoplan.extremitesN(n1,n2:byte;var X1,Y1,X2,Y2:real);
begin X1:=CR1(n1);Y1:=CR2(n1);if n2=0 then begin X2:=CR3(n1);Y2:=CR4(n1);end
else begin X2:=CR1(n2);Y2:=CR2(n2);end;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.normeN(n1,n2:byte):real;
var X,Y:real;  begin vecteurN(n1,n2,X,Y);normeN:=hypot(X,Y);end;
{-----------------------------------------------------------------}
procedure TfigureGeoplan.vecteurU(n1,n2:byte;var Xdir,Ydir:real;var HS:boolean);
var no:real;
begin vecteurN(n1,n2,Xdir,Ydir);no:=hypot(Xdir,Ydir);
HS:=no<1E-10;if HS then exit;Xdir:=Xdir/no;Ydir:=Ydir/no;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.UniteDeLongueur(numObj:byte):real;
begin with OC[numObj] do if nuUL=0 then UniteDeLongueur:=1
else UniteDeLongueur:=CR1(nuUL);end;
{-----------------------------------------------------------------}
function TfigureGeoplan.optionPermise(numero:byte):boolean;
begin optionPermise:=numero in ensembleOptions;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.nomOC(num:byte):mot;
var nomLocal:mot;i:word;
begin if (num=0)or(num>NbOC) then begin nomOC:='';exit;end;
with OC[num] do if (code in ensCmLignesDefiniesParDeuxPoints)
	then nomOC:=nomOC(AN[nuAN])+nomOC(AN[nuAN+1]) else begin
	nomLocal:='';
	if noTX>0 then for i:=nuTX to nuTX+noTX-1 do begin
		if TX[i]=' ' then break;nomLocal:=nomLocal+TX[i];end;
	nomOC:=nomLocal;end;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.alias(num:byte):mot;
var nomLocal:mot;i,posi:word;
begin alias:='';nomLocal:='';
if (num=0)or(num>NbOC)or not (OC[num].genre in [ge_point,ge_affichage]) then exit;
with OC[num] do begin
posi:=nuTX;
repeat inc(posi);if posi>NbTX then exit; until (TX[posi]=' ')or(posi>=nuTX+noTX-1);
if TX[posi]<>' ' then exit;
for i:=posi+1 to nuTX+noTX-1 do nomLocal:=nomLocal+TX[i];
alias:=nomLocal;end;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.nomOCavecVec(num:byte):mot;
begin with OC[num] do if genre=ge_vecteur then nomOCavecVec:='vec('+nomOC(num)+')'
else nomOCavecVec:=nomOC(num);end;
{-----------------------------------------------------------------}
function TfigureGeoplan.nomOCavecVecEtCrochets(num:byte):mot;
begin case OC[num].code of
	cm_Droites2pts:nomOCavecVecEtCrochets:='('+nomOC(num)+')';
	cm_DemiDroites:nomOCavecVecEtCrochets:='['+nomOC(num)+')';
	cm_segments:nomOCavecVecEtCrochets:='['+nomOC(num)+']';
	else nomOCavecVecEtCrochets:=nomOCavecVec(num);end;end;
{-----------------------------------------------------------------}

function TfigureGeoplan.numOCselonGenre(nomRecu:chaine10;genreRecu:byte):byte;
var i:byte;
begin i:=NbOC+1;repeat dec(i) until (i=0)or
	((OC[i].genre=genreRecu)and(nomOC(i)=nomRecu));
{if i>NbOC then i:=0;}numOCselonGenre:=i;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.numOCselonNomAvecVec(nomRecu:chaine10):byte;
var i:byte;
  function nomOCinverse(i:byte):mot;{pour codes 2pts}
	begin with OC[i] do nomOCinverse:=nomOC(AN[nuAN+1])+nomOC(AN[nuAN]);end;

  function numOCpourDeuxPoints(nomRecu:chaine10):byte;
	var i,codeRecu:byte;deb,fin:char;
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
	repeat dec(i) until (i=0)or
		((OC[i].code in [cm_segments,cm_DemiDroites,cm_droites2pts])
			and
				((nomOCavecVec(i)=nomRecu)or
					((nomOCinverse(i)=nomRecu)and(OC[i].code<>cm_demiDroites))));
	end;
numOCselonNomAvecVec:=i;
end;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.repereUnique:boolean;
var i:byte;
begin for i:=premOC to NbOC do if OC[i].genre=ge_repere then
	begin repereUnique:=false;exit;end;repereUnique:=true;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.UniteLongueurUnique:boolean;
var i:byte;
begin for i:=premOC to NbOC do
  if (OC[i].genre=ge_UniteDeLongueur)and not OC[i].accesInterdit then
	begin UniteLongueurUnique:=false;exit;end;UniteLongueurUnique:=true;end;
{-----------------------------------------------------------------}
procedure TfigureGeoplan.abandonneSelection;
begin if Pselection=nil then exit;dispose(Pselection);Pselection:=nil;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.fenetreCourrier:Hwnd;
begin if fenetreControle=0 then fenetreCourrier:=fenetre
else fenetreCourrier:=fenetreInterne;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.figureDeGeoplace:boolean;
begin result:=fenetreControle=0;end;
{-----------------------------------------------------------------}
function TfigureGeoplan.NbTX:integer;
begin result:=length(TX);end;
{-----------------------------------------------------------------}
function TfigureGeoplan.NbCHEX:integer;
begin result:=length(CHEX);end;
{-----------------------------------------------------------------}
procedure ensembleAntecedents(fig:PfigureGeoplan;numeroObjet:byte;
						var ensAnte:byteSet);
var i,j:word;
begin with fig^ do with OC[numeroObjet] do begin ensAnte:=[];
if nuUL<>0 then include(ensAnte,nuUL);
if noAN>0 then for i:=nuAN to nuAN+noAN-1 do include(ensAnte,AN[i]);
if noEX>0 then for i:=nuEX to nuEX+noEX-1 do with EX[i] do if ExnoBC>0
	then for j:=1 to BC[EXnuBC+1] do {nombre d'antécédents de l'expression}
	if not(libre and(i=nuEX+noEX-1)and(BC[EXnuBC+2+j]=numeroObjet)) then
	{pour la dernière expression d'un objet libre, qui correspond au pas de
	pilotage, on ne note pas l'objet qui est son propre antécédent}
		include(ensAnte,BC[EXnuBC+2+j]);
ensAnte:=ensAnte-[0];
end;end;
{-----------------------------------------------------------------}
function objetVariable(fig:PfigureGeoplan;numeroObjet:byte):boolean;
var ensAnte:byteSet;
begin ensembleAntecedents(fig,numeroObjet,ensAnte);
objetVariable:=fig^.OC[numeroObjet].libre or(ensAnte-[0..NbOCpreDef]+[8{numTime}]<>[]);end;
{-----------------------------------------------------------------}
procedure ListeAntecedents(fig:PfigureGeoplan;numeroObjet:byte;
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
  nouveau:=RendFenetreAnnexeFlottante(handle,tableDesVariablesPartagees.zoneFiguresGeoplace);{portage : fenêtre flottante au-dessus de la zone des figures}
  with tableDesVariablesPartagees^ do if (nouveau<>handle)and(handleFenetreAnnexe=handle) then handleFenetreAnnexe:=nouveau;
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
	tableDesVariablesPartagees^.zoneFiguresGeoplace,rectMax)
	else LCLIntf.getClientRect(fenetrePageHTML{getDeskTopWindow},rectMax);end;
{------------------------------------------------------------------}
procedure actualiserTexteSelonFig(numFig:integer;important:boolean);
begin with TableDesFigures[numFig]^ do
if not figureDeGeoplace then begin SendMessage(FenetreControle,WM_KEYUP,BasePourKeyUp+1,0);
if important then SendMessage(FenetreControle,WM_KEYUP,BasePourKeyUp+64,0);end;end;
{------------------------------------------------------------------}
var i:byte;
initialization
SetFontTaille(TaillePetite);
for i:=1 to NumeroFigMax do TableDesFigures[i]:=NIL;
end.
