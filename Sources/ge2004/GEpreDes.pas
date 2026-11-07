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
{version delphi du 02-01-2003}
{fabrication de la maquette virtuelle}
unit GEPreDes;
interface
uses Windows,GEconst,GCconst,baseType,baseProc,GPbasCal,GEensCm,GEnumero,
	GEbasCal,GEtype,GEcovex0,GEtronc,GEcovex2,GEmaillage;

type
	{types pour les objets dessinables et le bloc dessin tournable}
  {TobjetTournable déclaré dans GEcovex0}

	PpointTournable=^TpointTournable;
	TpointTournable=object(TobjetTournable)
		PtT:Tpoint3D;{position du point}
		end;


  TnoeudDeMaillageTournable=object {doit servir aussi pour les traces tournables}
		NMTinvalide:boolean;
    {le noeud tournable est invalide si le noeud réel est HS
    ou si les limitations de dessin qui s'appliquent aux dessins
    tournables ne sont pas respectées par ce point}
		NMTpt:Tpoint3D;
	end;{13 octets}

  PmaillageTournable=^TmaillageTournable;
  TmaillageTournable=object(TobjetTournable)
  	monoLigneT:boolean;tousValidesT:boolean;
    pilotesInversesT:boolean;
  	NbValT,NbValXT,NbValYT:integer;
  	NmT:array[1..NbPtMaxParMaillage] of TnoeudDeMaillageTournable;
  	end;

  PmaillageAdessiner=^TmaillageAdessiner;
	TmaillageAdessiner=record
		EGD:TgroupeDessin;
		typ:byte;
    pilotesInversesD:boolean;
    monoLigneD,tousValidesD:boolean;
    NbValD,NbValXD,NbValYD:integer;
    NmD:array[1..NbPtMaxParMaillage] of TpointDeCourbe;
		end;{5 ko}

	PligneTournable=^TligneTournable;
	TligneTournable=object(TobjetTournable)
		P1T,P2T:Tpoint3D;
		end;{13 octets pour droite,demi-droite,segment}

	 PdroitegradueeTournable=^TdroiteGradueeTournable;
	 TdroitegradueeTournable=object(TobjetTournable)
		 P1,P2:Tpoint3D;{extrémités de l'axe}
		 PtT:array[1..50] of Tpoint3D;{graduations ordinaires}
		 NbGr:byte;{nombre de graduations ordinaires}
		 {NbChif:byte;{nombre de graduations chiffrées}
		 {placeMarque:array[1..10] of Tpoint3D;
		 texte:array[1..10] of chaine10;}
	 end;{300 octets}

	{types concernant les traces}

	PtracesTournablesDunObjet=^TtracesTournablesDunObjet;
	TtracesTournablesDunObjet=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		end;

	TtracePoint=record
		Pt:Tpoint3D;
		cache,dansPlanIsole:boolean;
    couleurTrace:integer;
		Xec,Yec:integer;
		end;

	PtracesTournablesDunPoint=^TtracesTournablesDunPoint;
	TtracesTournablesDunPoint=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		trace:array[1..maxTracesPointTournable] of TtracePoint;
		end;

	TtraceLigne=record
		Pt1,Pt2:Tpoint3D;
		dansPlanIsole:boolean;
    couleurTrace:integer;
		ligne:TligneEmiettee;
		end;

	PtracesTournablesDuneLigne=^TtracesTournablesDuneLigne;
	TtracesTournablesDuneLigne=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		trace:array[1..maxTracesLigneTournable] of TtraceLigne;
		end;

	PtraceCourbe=^TTraceCourbe;
	TtraceCourbe=record
		dansPlanIsole:boolean;
    couleurTrace:integer;
		courbeT:TcourbeTournable;
		courbeD:TcourbeAdessiner;
		end;

	PtracesTournablesDuneCourbe=^TtracesTournablesDuneCourbe;
	TtracesTournablesDuneCourbe=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		courbeTD:array[1..maxTracesCourbeTournable] of PtraceCourbe;
		end;

  PtraceMaillage=^TtraceMaillage;
  TtraceMaillage=record
    dansPlanIsole:boolean;
    couleurTrace:integer;
		maillageT:TmaillageTournable;
		maillageD:TmaillageAdessiner;
  	end;

  PtracesTournablesDunMaillage=^TtracesTournablesDunMaillage;
	TtracesTournablesDunMaillage=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		maillageTD:array[1..maxTracesMaillageTournable] of PtraceMaillage;
		end;

	PtracePolyLigne=^TTracePolyLigne;
	TtracePolyLigne=record
		dansPlanIsole:boolean;
    couleurTrace:integer;
		casPolygoneT:boolean;
		polyLigneT:TpolyLigneTournable;
		polyLigneD:TpolyLigneAdessiner;
		end;

	PtracesTournablesDunePolyLigne=^TtracesTournablesDunePolyligne;
	TtracesTournablesDunePolyligne=record NbTracesT,dernierT:integer;
		typTrace:byte;nouvelleTrace,couleurChangeante:boolean;
    premiereCouleur:integer;
		polyligneTD:array[1..maxTracesPolyligne] of PtracePolyligne;
		end;

	PTracesTournables=^TtracesTournables;
	TtracesTournables=record
		NbTracesTournables:word;
		TT:array[premDessinable..255] of PtracesTournablesDunObjet;
		end;

procedure partieVisibleSegment(fig:PfigureGeospace;X1,Y1,Z1,X2,Y2,Z2:real;
	numLimitant:byte;var P1,P2:Tpoint3D;var HS:boolean);
procedure NewDessinTournable(var P:pointer);
procedure DisposeDessinTournable(var P:pointer);
procedure CopieDessinTournable(source,dest:PdessinTournable);
procedure prepareDessinTournableOC(fig:PfigureGeospace;num:byte);
procedure prepareDessinTournable(fig:PfigureGeospace);
procedure prepareDessinTournablePartieMobile(fig:PfigureGeospace);
procedure prepareDessinTournableEnsemble(fig:PfigureGeospace;ens:byteSet);
procedure disposeElementTournable(var P:pointer);
procedure DisposeTracesTournables(var P:pointer);
procedure NewTracesTournables(var P:pointer);
procedure NewCopieTracesTournables(source:pointer;var dest:pointer);
procedure metAjourGeneralDansPlanIsole(fig:PfigureGeospace);
procedure controleSiPlanIsoleModifie(fig:PfigureGeospace);
procedure calculeSiDansPlanIsole(fig:PfigureGeospace;num:byte);
procedure actualiseCouleur(fig:PfigureGeospace;numObj:byte);

implementation
uses GEmodele;
const {constantes pour le codage des directions}
	avantArriere=1;{plutôt parallèle à ox}
	gaucheDroite=2;{plutôt parallèle à oy}
	hautBas=3;{plutôt parallèle à oz}

	{*** PROCEDURES UTILITAIRES ***}

procedure actualiseCouleur(fig:PfigureGeospace;numObj:byte);
var HSlocal:boolean;xx:real;
begin with fig^,OC[numObj],GD do begin
if (nuModele<>0) and
	PblocModeles(figureMere^.blocModeles)^.modele[numodele]^.prototypeCouleurVariable
  then exit;
setCouleurHS(false);
if (numRouge=0)and(numBleu=0)and(numVert=0) then exit;
if numRouge>0 then begin
  if OC[numRouge].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numRouge);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBrouge:=round(xx);
  end;
if numVert>0 then begin
  if OC[numVert].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numVert);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBVert:=round(xx);
  end;
if numBleu>0 then begin
  if OC[numBleu].HS then begin setCouleurHS(true);exit;end;
  xx:=CR1(numBleu);
  if (xx<-0.1)or(xx>255.1) then begin setCouleurHS(true);exit;end;
  RVBbleu:=round(xx);
  end;
end;end;
{-----------------------------------------------------------------}  
procedure newElementTournable(genre:byte;var P:pointer);
var i,ty:byte;
begin if P<>nil then exit;
case genre of
	ge_point:begin ty:=typ_pointTournable;P:=new(PpointTournable);end;
	ge_droite,ge_demiDroite,ge_segment:
		begin ty:=typ_ligneTournable;P:=new(PligneTournable);end;
	ge_courbe,ge_arc,ge_cercle:begin ty:=typ_courbeTournable;P:=new(PcourbeTournable);
		with PcourbeTournable(P)^ do disqueHachureT:=nil;
		end;
	ge_sphere:begin ty:=typ_sphereTournable;P:=new(PsphereTournable);
		with PsphereTournable(P)^ do sphereHachureeT:=nil;
		end;
	ge_calotteSpherique:begin ty:=typ_calotteTournable;P:=new(PcalotteTournable);
		with PcalotteTournable(P)^ do calotteHachureeT:=nil;
		end;
	ge_cone,ge_cylindre,ge_troncDeCone:begin ty:=typ_troncDeConeTournable;
		P:=new(PtroncDeConeTournable);
		with PtroncDeConeTournable(P)^ do troncDeConeHachureT:=nil;end;
	ge_droiteGraduee:begin ty:=typ_droiteGradueeTournable;
		P:=new(PdroiteGradueeTournable);end;
	ge_polyedreConvexe,ge_polygoneConvexe:begin ty:=typ_polyedreTournable;
		P:=new(PpolyedreTournable);
		with PpolyedreTournable(P)^ do begin NbFHT:=0;
			for i:=1 To NbFacesMax do faceHachureeT[i]:=nil;end;
		end;
	ge_patronPolyedre:begin ty:=typ_PolyedreTournable;
		P:=new(PPolyedreTournable);
		with PPolyedreTournable(P)^ do begin NbFHT:=0;
			for i:=1 To NbFacesMax do faceHachureeT[i]:=nil;end;
		end;
  ge_maillage:begin ty:=typ_maillageTournable;P:=new(PmaillageTournable);
		end;
  else ty:=0;
	end;
with PobjetTournable(P)^ do begin typT:=ty;dansPlanIsole:=false;end;end;
{-----------------------------------------------------------------}
procedure disposeElementTournable(var P:pointer);
var i:byte;
begin if P<>nil then case PpointTournable(P)^.typT of
	typ_pointTournable:dispose(PpointTournable(P));
	typ_ligneTournable:dispose(PligneTournable(P));
	typ_polyLigneTournable:dispose(PpolyLigneTournable(P));
	typ_courbeTournable:begin with PcourbeTournable(P)^ do
		if disqueHachureT<>nil then dispose(disqueHachureT);
		dispose(PcourbeTournable(P));end;
	typ_sphereTournable:begin with PsphereTournable(P)^ do
		if sphereHachureeT<>nil then dispose(sphereHachureeT);
		dispose(PsphereTournable(P));end;
	typ_calotteTournable:begin with PcalotteTournable(P)^ do
		if calotteHachureeT<>nil then dispose(calotteHachureeT);
		dispose(PcalotteTournable(P));end;
	typ_troncDeConeTournable:begin with PtroncDeConeTournable(P)^ do
		if troncDeConeHachureT<>nil then dispose(troncDeConeHachureT);
		dispose(PtroncDeConeTournable(P));end;
	typ_droiteGradueeTournable:dispose(PdroitegradueeTournable(P));
	typ_polyedreTournable:begin
		with PpolyedreTournable(P)^ do for i:=1 to NbFacesMax do
			if faceHachureeT[i]<>nil then dispose(faceHachureeT[i]);
		dispose(PpolyedreTournable(P));end;
  typ_maillageTournable:begin dispose(PmaillageTournable(P));end;
end;P:=nil;end;
{-----------------------------------------------------------------}
procedure NewcopieElementTournable(Psource:PobjetTournable;var Pdest:Pointer);
var i:byte;
begin if Psource=nil then exit;
case Psource^.typT of
	typ_pointTournable:begin Pdest:=new(PpointTournable);
		PpointTournable(Pdest)^:=PpointTournable(Psource)^;end;
	typ_ligneTournable:begin Pdest:=new(PligneTournable);
		PligneTournable(Pdest)^:=PligneTournable(Psource)^;end;
	typ_polyLigneTournable:begin Pdest:=new(PpolyLigneTournable);
		PpolyLigneTournable(Pdest)^:=PpolyLigneTournable(Psource)^;end;
	typ_courbeTournable:begin Pdest:=new(PcourbeTournable);
		PcourbeTournable(Pdest)^:=PcourbeTournable(Psource)^;
		with PcourbeTournable(Pdest)^ do if disqueHachureT<>nil then
			 begin new(disqueHachureT);
				disqueHachureT^:=PcourbeTournable(Psource)^.disqueHachureT^;end;
		end;
	typ_sphereTournable:begin Pdest:=new(PsphereTournable);
		PsphereTournable(Pdest)^:=PsphereTournable(Psource)^;
			with PsphereTournable(Pdest)^ do if sphereHachureeT<>nil then
				begin new(sphereHachureeT);
				sphereHachureeT^:=PsphereTournable(Psource)^.sphereHachureeT^;end;
		end;
	typ_calotteTournable:begin Pdest:=new(PcalotteTournable);
		PcalotteTournable(Pdest)^:=PcalotteTournable(Psource)^;
			with PcalotteTournable(Pdest)^ do if calotteHachureeT<>nil then
				begin new(calotteHachureeT);
				calotteHachureeT^:=PcalotteTournable(Psource)^.calotteHachureeT^;end;
		end;
	typ_troncDeConeTournable:begin Pdest:=new(PtroncDeconeTournable);
		PtroncDeConeTournable(Pdest)^:=PtroncDeConeTournable(Psource)^;
			with PtroncDeConeTournable(Pdest)^ do if troncDeconeHachureT<>nil then
				begin new(troncdeConeHachureT);
				troncdeconeHachureT^:=PtroncdeconeTournable(Psource)^.troncdeconeHachureT^;
				end;
		end;
	typ_droiteGradueeTournable:begin Pdest:=new(PdroiteGradueeTournable);
		PdroiteGradueeTournable(Pdest)^:=PdroitegradueeTournable(Psource)^;end;
  typ_maillageTournable:begin Pdest:=new(PmaillageTournable);
		PmaillageTournable(Pdest)^:=PmaillageTournable(Psource)^;end;
	typ_polyedreTournable:begin Pdest:=new(PpolyedreTournable);
		PpolyedreTournable(Pdest)^:=PpolyedreTournable(Psource)^;
			with PpolyedreTournable(Pdest)^ do for i:=1 to NbFacesMax do
				if faceHachureeT[i]<>nil then begin new(faceHachureeT[i]);
				faceHachureeT[i]^:=PpolyedreTournable(Psource)^.faceHachureeT[i]^;end;
		end;
	end;
end;
{-----------------------------------------------------------------}
procedure DisposeDessinTournable(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PdessinTournable(P)^ do for i:=premDessinable to 255 do
	disposeElementTournable(ELT[i]);
dispose(PdessinTournable(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewDessinTournable(var P:pointer);
var i:byte;
begin if P<>nil then disposeDessinTournable(P);P:=New(PdessinTournable);
with PdessinTournable(P)^ do for i:=premDessinable to 255 do ELT[i]:=nil;end;
{-----------------------------------------------------------------}
procedure CopieDessinTournable(source,dest:PdessinTournable);
var i:byte;
begin dest^:=source^;
for i:=premDessinable to 255 do with dest^ do if ELT[i]<>nil
	then newCopieElementTournable(source^.ELT[i],ELT[i]);
end;
{------------------------------------------------------------------}
procedure disposeTracesTournablesDunObjet(var P:PtracesTournablesDunObjet);
var i:word;
begin if P<>nil then begin
case P^.typTrace of
	typ_pointTournable:dispose(PtracesTournablesDunPoint(P));
	typ_ligneTournable:dispose(PtracesTournablesDuneLigne(P));
	typ_courbeTournable:begin with PtracesTournablesDuneCourbe(P)^ do
		for i:=1 to maxTracesCourbeTournable do if courbeTD[i]<>nil then begin
			dispose(courbeTD[i]);courbeTD[i]:=nil;end;
		dispose(PtracesTournablesDuneCourbe(P));end;
  typ_maillageTournable:begin with PtracesTournablesDunMaillage(P)^ do
		for i:=1 to maxTracesMaillageTournable do if maillageTD[i]<>nil then begin
			dispose(maillageTD[i]);maillageTD[i]:=nil;end;
		dispose(PtracesTournablesDunMaillage(P));end;
	typ_polyLigneTournable:begin with PtracesTournablesDunePolyligne(P)^ do
		for i:=1 to maxTracesPolyligne do if polyLigneTD[i]<>nil then begin
			dispose(polyLigneTD[i]);polyLigneTD[i]:=nil;end;
		dispose(PtracesTournablesDunePolyLigne(P));end;
	end;
P:=nil;
end;end;
{-----------------------------------------------------------------}
procedure newTracesTournablesDunObjet(genre:byte;var P:PtracesTournablesDunObjet);
var i:word;
begin if P<>nil then disposeTracesTournablesDunObjet(P);
case genre of
	ge_point:begin new(PtracesTournablesDunPoint(P));
		P^.typTrace:=typ_pointTournable;end;
	ge_segment,ge_droite,ge_demiDroite:begin new(PtracesTournablesDuneLigne(P));
		P^.typTrace:=typ_ligneTournable;end;
	ge_courbe,ge_arc,ge_cercle:begin new(PtracesTournablesDuneCourbe(P));
		P^.typTrace:=typ_courbeTournable;
		with PtracesTournablesDuneCourbe(P)^ do
		for i:=1 to maxTracesCourbeTournable do courbeTD[i]:=nil;end;
  ge_maillage:begin new(PtracesTournablesDunMaillage(P));
		P^.typTrace:=typ_maillageTournable;
		with PtracesTournablesDunMaillage(P)^ do
		for i:=1 to maxTracesMaillageTournable do maillageTD[i]:=nil;end;
	ge_polygoneConvexe,ge_polyedreConvexe:begin new(PtracesTournablesDunePolyligne(P));
		P^.typTrace:=typ_polyLigneTournable;
		with PtracesTournablesDunePolyligne(P)^ do
		for i:=1 to maxTracesPolyligne do polyLigneTD[i]:=nil;end;
	end;
with P^ do begin NbTracesT:=0;dernierT:=0;nouvelleTrace:=false;couleurChangeante:=false;end;end;
{-----------------------------------------------------------------}
procedure newCopieTracesTournablesDunObjet
	(source:PtracesTournablesDunObjet;var dest:PtracesTournablesDunObjet);
var i:word;
begin if source=nil then exit;
case source^.typTrace of
	typ_pointTournable:begin new(PtracesTournablesDunPoint(dest));
		PtracesTournablesDunPoint(dest)^:=PtracesTournablesDunPoint(source)^;end;
	typ_ligneTournable:begin new(PtracesTournablesDuneLigne(dest));
		PtracesTournablesDuneLigne(dest)^:=PtracesTournablesDuneLigne(source)^;end;
	typ_courbeTournable:begin new(PtracesTournablesDuneCourbe(dest));
		PtracesTournablesDuneCourbe(dest)^:=PtracesTournablesDuneCourbe(source)^;
		with PtracesTournablesDuneCourbe(dest)^ do for i:=1 to maxTracesCourbeTournable
			do if courbeTD[i]<>nil then begin new(courbeTD[i]);
			courbeTD[i]^:=PtracesTournablesDuneCourbe(source)^.courbeTD[i]^;end;
		end;
  typ_maillageTournable:begin new(PtracesTournablesDunMaillage(dest));
		PtracesTournablesDunMaillage(dest)^:=PtracesTournablesDunMaillage(source)^;
		with PtracesTournablesDunMaillage(dest)^ do for i:=1 to maxTracesMaillageTournable
			do if maillageTD[i]<>nil then begin new(maillageTD[i]);
			maillageTD[i]^:=PtracesTournablesDunMaillage(source)^.maillageTD[i]^;end;
		end;
	typ_polyLigneTournable:begin new(PtracesTournablesDunePolyLigne(dest));
		PtracesTournablesDunePolyLigne(dest)^:=PtracesTournablesDunePolyLigne(source)^;
		with PtracesTournablesDunePolyLigne(dest)^ do for i:=1 to maxTracesPolyLigne
			do if polyLigneTD[i]<>nil then begin new(polyLigneTD[i]);
			polyLigneTD[i]^:=PtracesTournablesDunePolyLigne(source)^.polyLigneTD[i]^;end;
		end;
	end;
end;
{-----------------------------------------------------------------}
procedure DisposeTracesTournables(var P:pointer);
var i:byte;
begin if P=nil then exit;
with PtracesTournables(P)^ do for i:=premDessinable to 255 do
	if TT[i]<>nil then disposeTracesTournablesDunObjet(TT[i]);
dispose(PtracesTournables(P));P:=nil;end;
{-----------------------------------------------------------------}
procedure NewTracesTournables(var P:pointer);
var i:word;
begin if P<>nil then disposeTracesTournables(P);P:=New(PtracesTournables);
with PtracesTournables(P)^ do begin NbTracesTournables:=0;
	for i:=premDessinable to 255 do TT[i]:=nil;end;end;
{-----------------------------------------------------------------}
procedure NewCopieTracesTournables(source:pointer;var dest:pointer);
var i:byte;
begin if source=nil then exit;
dest:=new(PtracesTournables);
PtracesTournables(dest)^:=PtracesTournables(source)^;
with PtracesTournables(dest)^ do for i:=premDessinable to 255 do
	if TT[i]<>nil then newCopieTracesTournablesDunObjet(
	PtracesTournables(source)^.TT[i],TT[i]);
end;
{-----------------------------------------------------------------}
procedure enregistreTraceTournable(fig:PfigureGeospace;num:byte);
var i:word;
begin with fig^, PdessinTournable(dessinTournable)^ do if ELT[num]<>nil then
begin if tracesTournables=nil then newTracesTournables(tracesTournables);
with PtracesTournables(tracesTournables)^,OC[num] do begin
if TT[num]=nil then newTracesTournablesDunObjet(genre,TT[num]);
if (genre=ge_point)and not GD.Amarquer then exit;
case genre of
	ge_point:with PtracesTournablesDunPoint(TT[num])^ do begin
			if NbTracesT<maxTracesPointTournable then begin inc(NbTracesT);
				dernierT:=NbTracesT;end
				else if dernierT=NbTracesT then dernierT:=1 else inc(dernierT);
			trace[dernierT].Pt:=PpointTournable(ELT[num])^.PtT;
      trace[dernierT].couleurTrace:=PobjetTournable(ELT[num])^.couleurTournable;
      if NbTracesT=1 then premiereCouleur:=PobjetTournable(ELT[num])^.couleurTournable
      else couleurChangeante:=couleurChangeante
      	or(premiereCouleur<>PobjetTournable(ELT[num])^.couleurTournable);
			trace[dernierT].dansPlanIsole:=PpointTournable(ELT[num])^.dansPlanIsole;end;
	ge_droite,ge_demiDroite,ge_segment:
		with PtracesTournablesDuneLigne(TT[num])^ do begin
			if NbTracesT<maxTracesLigneTournable then begin inc(NbTracesT);
				dernierT:=NbTracesT;end
				else if dernierT=NbTracesT then dernierT:=1 else inc(dernierT);
			with trace[dernierT] do begin Pt1:=PligneTournable(ELT[num])^.P1T;
				Pt2:=PligneTournable(ELT[num])^.P2T;end;
        trace[dernierT].couleurTrace:=PobjetTournable(ELT[num])^.couleurTournable;
        if NbTracesT=1 then premiereCouleur:=PobjetTournable(ELT[num])^.couleurTournable
      else couleurChangeante:=couleurChangeante
      	or(premiereCouleur<>PobjetTournable(ELT[num])^.couleurTournable);
				trace[dernierT].dansPlanIsole:=PligneTournable(ELT[num])^.dansPlanIsole;end;
	ge_courbe,ge_cercle,ge_arc:with PtracesTournablesDuneCourbe(TT[num])^ do begin
			if NbTracesT<maxTracesCourbeTournable then begin inc(NbTracesT);
				dernierT:=NbTracesT;end
				else if dernierT=NbTracesT then dernierT:=1 else inc(dernierT);
				if courbeTD[dernierT]=nil then new(courbeTD[dernierT]);
				courbeTD[dernierT]^.courbeT:=PcourbeTournable(ELT[num])^;
        courbeTD[dernierT].couleurTrace:=PobjetTournable(ELT[num])^.couleurTournable;
        if NbTracesT=1 then premiereCouleur:=PobjetTournable(ELT[num])^.couleurTournable
      else couleurChangeante:=couleurChangeante
      	or(premiereCouleur<>PobjetTournable(ELT[num])^.couleurTournable);
				courbeTD[dernierT]^.dansPlanIsole:=PcourbeTournable(ELT[num])^.dansPlanIsole;
			end;
  ge_maillage:with PtracesTournablesDunMaillage(TT[num])^ do begin
			if NbTracesT<maxTracesMaillageTournable then begin inc(NbTracesT);
				dernierT:=NbTracesT;end
				else if dernierT=NbTracesT then dernierT:=1 else inc(dernierT);
				if maillageTD[dernierT]=nil then new(maillageTD[dernierT]);
				maillageTD[dernierT]^.maillageT:=PmaillageTournable(ELT[num])^;
        maillageTD[dernierT].couleurTrace:=PobjetTournable(ELT[num])^.couleurTournable;
        if NbTracesT=1 then premiereCouleur:=PobjetTournable(ELT[num])^.couleurTournable
      else couleurChangeante:=couleurChangeante
      	or(premiereCouleur<>PobjetTournable(ELT[num])^.couleurTournable);
				maillageTD[dernierT]^.dansPlanIsole:=PmaillageTournable(ELT[num])^.dansPlanIsole;
			end;
	ge_polygoneConvexe,ge_polyedreConvexe:
		with PtracesTournablesDunePolyLigne(TT[num])^ do begin
			if NbTracesT<maxTracesPolyLigne then begin inc(NbTracesT);
				dernierT:=NbTracesT;end
				else if dernierT=NbTracesT then dernierT:=1 else inc(dernierT);
				if polyLigneTD[dernierT]=nil then new(polyLigneTD[dernierT]);
				with polyLigneTD[dernierT]^.polyLigneT,PpolyedreTournable(ELT[num])^ do
				begin polyLigneTD[dernierT]^.polyLigneT.typT:=typ_polyLigneTournable;
          polyligneTD[dernierT].couleurTrace:=PobjetTournable(ELT[num])^.couleurTournable;
          if NbTracesT=1 then premiereCouleur:=PobjetTournable(ELT[num])^.couleurTournable
      else couleurChangeante:=couleurChangeante
      	or(premiereCouleur<>PobjetTournable(ELT[num])^.couleurTournable);
					polyLigneTD[dernierT]^.dansPlanIsole:=PpolyedreTournable(ELT[num])^.dansPlanIsole;
					polyLigneTD[dernierT]^.casPolygoneT:=PpolyedreTournable(ELT[num])^.casPolygoneT;
					NbLigne:=NbAret;for i:=1 to NbLigne do begin
					 L1T[i]:=P1T[i];L2T[i]:=P2T[i];LigneHS[i]:=areteHS[i];
					end;end;
			end;
	end;{of case}
TT[num]^.nouvelleTrace:=true;end;end;end;
{-----------------------------------------------------------------}

function direction(XV,YV,ZV:real):byte;
begin XV:=abs(XV);YV:=abs(YV);ZV:=abs(ZV);
if XV>YV then begin {pas gaucheDroite}
	if ZV>XV then direction:=hautBas else direction:=avantArriere;
end else {pas avantArriere}
	if ZV>YV then direction:=hautBas else direction:=gaucheDroite;end;
{-----------------------------------------------------------------}
function pointDedans(fig:PfigureGeospace;X,Y,Z:real):boolean;
begin with fig^ do pointDedans:=
	(not dehors(X))and(not dehors(Y))and(not dehors(Z));end;
{-----------------------------------------------------------------}
procedure partieVisibleSegment(fig:PfigureGeospace;X1,Y1,Z1,X2,Y2,Z2:real;
	numLimitant:byte;var P1,P2:Tpoint3D;var HS:boolean);
var ecart:real;
	procedure echange; 			var xx:real;
	begin xx:=X1;X1:=X2;X2:=xx;xx:=Y1;Y1:=Y2;Y2:=xx;xx:=Z1;Z1:=Z2;Z2:=xx;end;

	procedure coupeOrigine(absi:real);
	begin with fig^ do begin if absi>=coordMin then exit;
		absi:=(coordMin-absi)/ecart;end;
	X1:=X1+absi*(X2-X1);Y1:=Y1+absi*(Y2-Y1);Z1:=Z1+absi*(Z2-Z1);end;

	procedure coupeExtremite(absi:real);
	begin with fig^ do begin if absi<=coordMax then exit;
		absi:=(coordMax-absi)/ecart;end;
	X2:=X2+absi*(X2-X1);Y2:=Y2+absi*(Y2-Y1);Z2:=Z2+absi*(Z2-Z1);end;

	procedure coupeAvantArriere;
	begin if HS then exit;
	if X1>X2 then echange;{X1 vers l'arrière, X2 vers l'avant}
	with fig^ do HS:=((X1<coordMin)and(X2<=coordMin))or((X1>=coordMax)and(X2>coordMax));
	if HS then exit;ecart:=X2-X1;if ecart<1E-10 then exit;
	coupeOrigine(X1);ecart:=X2-X1;if ecart<1E-10 then exit;coupeExtremite(X2);end;

	procedure coupeGaucheDroite;
	begin if HS then exit;
	if Y1>Y2 then echange;{Y1 à gauche, Y2 à droite}
	with fig^ do HS:=((Y1<coordMin)and(Y2<=coordMin))or((Y1>=coordMax)and(Y2>coordMax));
	if HS then exit;ecart:=Y2-Y1;if ecart<1E-10 then exit;
	coupeOrigine(Y1);ecart:=Y2-Y1;if ecart<1E-10 then exit;coupeExtremite(Y2);end;

	procedure coupeHautBas;
	begin if HS then exit;
	if Z1>Z2 then echange;{Z1 en bas, Z2 en haut}
	with fig^ do HS:=((Z1<coordMin)and(Z2<=coordMin))or((Z1>=coordMax)and(Z2>coordMax));
	if HS then exit;ecart:=Z2-Z1;if ecart<1E-10 then exit;
	coupeOrigine(Z1);ecart:=Z2-Z1;if ecart<1E-10 then exit;coupeExtremite(Z2);end;

begin with fig^ do begin HS:=false;
if not (pointDedans(fig,X1,Y1,Z1)and pointDedans(fig,X2,Y2,Z2))
	then begin coupeAvantArriere;
	coupeGaucheDroite;
	coupeHautBas;
	end;
if not HS and(numLimitant<>0)and not OC[numLimitant].HS then
	calculSegmentLimite(fig,numLimitant,X1,Y1,Z1,X2,Y2,Z2,HS);
if not HS then begin P1.X:=XT(X1);P1.Y:=XT(Y1);P1.Z:=XT(Z1);P2.X:=XT(X2);
	P2.Y:=XT(Y2);P2.Z:=XT(Z2);end;
end;end;
{-----------------------------------------------------------------}

	{***  PREPARATION DES DESSINS TOURNABLES PAR GENRE D'OBJET ***}

procedure calculeDessinTournablePoint(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var xx,yy,zz:real;
begin with fig^ do with OC[num] do with PpointTournable(P)^ do
	with PtT do begin
xx:=CR1(num);dessinHS:=dehors(xx);if dessinHS then exit;
yy:=CR2(num);dessinHS:=dehors(yy);if dessinHS then exit;
zz:=CR3(num);dessinHS:=dehors(zz);if dessinHS then exit;
if (nuCdr<>0)and not OC[nuCdr].HS then begin dessinHS:=not calculPointLimite(fig,nuCdr,xx,yy,zz);
	if dessinHS then exit;end;
x:=XT(xx);y:=XT(yy);z:=XT(zz);end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournablePolyedre(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		pr:array[1..NbSommetsMaxPolyedre] of real;
		nsg,nsd:byte;{sommets les plus à droite ou à gauche}
		nsh,nsb:array[1..NbSommetsMaxPolyedre] of byte;
			{sommets de gauche à droite, en haut et en bas}
		nbsh,nbsb:byte;{nombre de sommets en haut et en bas}
		largeur,espacement,niveau,nivh1,nivh2,nivb1,nivb2:real;
		numh,numb,numhprec,numbprec:byte;
		xH,yH,zH,xB,yB,zB,xh1,yh1,zh1,xh2,yh2,zh2,xb1,yb1,zb1,xb2,yb2,zb2:real;
		chx1,chx2,chy1,chy2,chz1,chz2,cbx1,cbx2,cby1,cby2,cbz1,cbz2:real;
		NbHTmax:byte;
		end;

var numface,i:byte;varLoc:PvarLoc;
begin with fig^,OC[num],GD,
	PpolyedreConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^,
	PpolyedreTournable(P)^ do begin
new(varloc);with varloc^ do begin
if opaque and not vuePlanIsole then partiesCachantesModifiees:=true;
NbAret:=NbAretes;NbFHT:=0;
casPolygoneT:=casPolygone;
for i:=1 to NbAretes do with arete[i] do begin
	{HSlocal:=(i=3)and(sommet[P1].X=-100)and(sommet[P2].X=100);}
	partieVisibleSegment(fig,sommet[P1].X,sommet[P1].Y,sommet[P1].Z,sommet[P2].X,
	sommet[P2].Y,sommet[P2].Z,nuCdr,S1,S2,areteHS[i]);
	if not areteHS[i] then begin P1T[i]:=S1;P2T[i]:=S2;end;
	end;
{calcul des hachures tournables}
if hachure and not dessinHS then begin
	if casPolygone then NbFHT:=1 else NbFHT:=NbFaces;
	for numFace:=1 to NbFHT do with face[numFace] do begin new(faceHachureeT[numFace]);
		with faceHachureeT[numFace]^ do begin NbHT:=0;
			{calcul du vecteur normal unitaire du plan de coupe}
			X1:=sommet[numSom[2]].X-sommet[numSom[1]].X;
			Y1:=sommet[numSom[2]].Y-sommet[numSom[1]].Y;
			Z1:=sommet[numSom[2]].Z-sommet[numSom[1]].Z;
			unitarise3D(X1,Y1,Z1);
			produitVectoriel(a,b,c,X1,Y1,Z1,X2,Y2,Z2);
			case styleObjetOpacifiable of
				sty_hVertical:begin X2:=X1;Y2:=Y1;Z2:=Z1;end;
				sty_hDiagonalInverse:begin X2:=(X1+X2)/sqrt(2);Y2:=(Y1+Y2)/sqrt(2);
					Z2:=(Z1+Z2)/sqrt(2);end;
				sty_hDiagonal:begin X2:=(X1-X2)/sqrt(2);Y2:=(Y1-Y2)/sqrt(2);
					Z2:=(Z1-Z2)/sqrt(2);end;
				end;
			{calcul des positions relatives des sommets par rapport au plan de coupe}
			for i:=1 to NbCotes do with sommet[numSom[i]] do begin
				pr[i]:=X2*X+Y2*Y+Z2*Z;end;
			{recherche des sommets les plus à gauche ou à droite}
			nsg:=1;for i:=2 to NbCotes do if pr[i]<pr[nsg] then nsg:=i;
			nsd:=1;for i:=2 to NbCotes do if pr[i]>pr[nsd] then nsd:=i;
			{recherche des sommets en haut et en bas}
			nbsh:=0;nbsb:=0;
			if nsd<nsg then for i:=nsg downto nsd do begin inc(nbsh);nsh[nbsh]:=i;end
			else begin for i:=nsg downto 1 do begin inc(nbsh);nsh[nbsh]:=i;end;
				for i:=NbCotes downto nsd do begin inc(nbsh);nsh[nbsh]:=i;end;end;
			if nsd>nsg then for i:=nsg to nsd do begin inc(nbsb);nsb[nbsb]:=i;end
			else begin for i:=nsg to NbCotes do begin inc(nbsb);nsb[nbsb]:=i;end;
				for i:=1 to nsd do begin inc(nbsb);nsb[nbsb]:=i;end;end;
			{alignement des pr sur celui de gauche}
			X1:=pr[nsg];
			for i:=1 to Nbcotes do pr[i]:=pr[i]-X1;
			{calcul du nombre maximum des hachures}
			largeur:=pr[nsd];espacement:=espacementStandard;
			if largeur/espacement>NbHachuresMax then espacement:=largeur/NbHachuresMax;
			NbHTMax:=trunc(largeur/espacement);
			if NbHTMax=0 then continue;{on passe à la face suivante}
			{calcul des hachures}
			numh:=0;numb:=0;{position dans les listes de sommets en haut et en bas}
			numhprec:=numh;numbprec:=numb;
			if espacement*NbHTmax>=pr[nsd] then dec(NbHTmax);
			for i:=1 to NbHTMax do begin niveau:=espacement*i;
				while pr[nsh[numh+1]]<niveau do inc(numh);
				while pr[nsb[numb+1]]<niveau do inc(numb);
				if numh>numhPrec then begin numhprec:=numh;
					with sommet[numSom[nsh[numh]]] do begin xh1:=X;yh1:=Y;zh1:=Z;end;
					with sommet[numSom[nsh[numh+1]]] do begin xh2:=X;yh2:=Y;zh2:=Z;end;
					nivh1:=pr[nsh[numh]];nivh2:=pr[nsh[numh+1]];
					chx1:=(xh2-xh1)/(nivh2-nivh1);chx2:=xh1-chx1*nivh1;
					chy1:=(yh2-yh1)/(nivh2-nivh1);chy2:=yh1-chy1*nivh1;
					chz1:=(zh2-zh1)/(nivh2-nivh1);chz2:=zh1-chz1*nivh1;
					end;
				if numb>numbPrec then begin numbprec:=numb;
					with sommet[numSom[nsb[numb]]] do begin xb1:=X;yb1:=Y;zb1:=Z;end;
					with sommet[numSom[nsb[numb+1]]] do begin xb2:=X;yb2:=Y;zb2:=Z;end;
					nivb1:=pr[nsb[numb]];nivb2:=pr[nsb[numb+1]];
					cbx1:=(xb2-xb1)/(nivb2-nivb1);cbx2:=xb1-cbx1*nivb1;
					cby1:=(yb2-yb1)/(nivb2-nivb1);cby2:=yb1-cby1*nivb1;
					cbz1:=(zb2-zb1)/(nivb2-nivb1);cbz2:=zb1-cbz1*nivb1;
					end;
				xh:=chx1*niveau+chx2;yh:=chy1*niveau+chy2;zh:=chz1*niveau+chz2;
				xb:=cbx1*niveau+cbx2;yb:=cby1*niveau+cby2;zb:=cbz1*niveau+cbz2;
				partieVisibleSegment(fig,xh,yh,zh,xb,yb,zb,nuCdr,S1,S2,HSLocal);
				if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
				end;{fin du calcul des hachures}
			end;{with faceHachureeT[numFace]^ do begin}
		end;
	end;
end;dispose(varLoc);end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournablePatronPolyedre(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		pr:array[1..NbSommetsMaxPolyedre] of real;
		nsg,nsd:byte;{sommets les plus à droite ou à gauche}
		nsh,nsb:array[1..NbSommetsMaxPolyedre] of byte;
			{sommets de gauche à droite, en haut et en bas}
		nbsh,nbsb:byte;{nombre de sommets en haut et en bas}
		largeur,espacement,niveau,nivh1,nivh2,nivb1,nivb2:real;
		numh,numb,numhprec,numbprec:byte;
		xH,yH,zH,xB,yB,zB,xh1,yh1,zh1,xh2,yh2,zh2,xb1,yb1,zb1,xb2,yb2,zb2:real;
		chx1,chx2,chy1,chy2,chz1,chz2,cbx1,cbx2,cby1,cby2,cbz1,cbz2:real;
		NbHTmax:byte;
		end;

var numface,i:byte;varLoc:PvarLoc;
begin with fig^,OC[num],GD,
	PpatronPolyedreConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^,
	PPolyedreTournable(P)^ do begin
new(varloc);with varloc^ do begin
if opaque and not vuePlanIsole then partiesCachantesModifiees:=true;
NbAret:=NbAretes;NbFHT:=0;
for i:=1 to NbAretes do with arete[i] do begin
	{HSlocal:=(i=3)and(sommet[P1].X=-100)and(sommet[P2].X=100);}
	partieVisibleSegment(fig,sommet[P1].X,sommet[P1].Y,sommet[P1].Z,sommet[P2].X,
	sommet[P2].Y,sommet[P2].Z,nuCdr,S1,S2,areteHS[i]);
	if not areteHS[i] then begin P1T[i]:=S1;P2T[i]:=S2;end;
	end;
{calcul des hachures tournables}
if hachure and not dessinHS then begin
	NbFHT:=NbFaces;
	for numFace:=1 to NbFHT do with face[numFace] do begin new(faceHachureeT[numFace]);
		with faceHachureeT[numFace]^ do begin NbHT:=0;
			{calcul du vecteur normal unitaire du plan de coupe}
			X1:=sommet[numSom[2]].X-sommet[numSom[1]].X;
			Y1:=sommet[numSom[2]].Y-sommet[numSom[1]].Y;
			Z1:=sommet[numSom[2]].Z-sommet[numSom[1]].Z;
			unitarise3D(X1,Y1,Z1);
			produitVectoriel(a,b,c,X1,Y1,Z1,X2,Y2,Z2);
			case styleObjetOpacifiable of
				sty_hVertical:begin X2:=X1;Y2:=Y1;Z2:=Z1;end;
				sty_hDiagonalInverse:begin X2:=(X1+X2)/sqrt(2);Y2:=(Y1+Y2)/sqrt(2);
					Z2:=(Z1+Z2)/sqrt(2);end;
				sty_hDiagonal:begin X2:=(X1-X2)/sqrt(2);Y2:=(Y1-Y2)/sqrt(2);
					Z2:=(Z1-Z2)/sqrt(2);end;
				end;
			{calcul des positions relatives des sommets par rapport au plan de coupe}
			for i:=1 to NbCotes do with sommet[numSom[i]] do begin
				pr[i]:=X2*X+Y2*Y+Z2*Z;end;
			{recherche des sommets les plus à gauche ou à droite}
			nsg:=1;for i:=2 to NbCotes do if pr[i]<pr[nsg] then nsg:=i;
			nsd:=1;for i:=2 to NbCotes do if pr[i]>pr[nsd] then nsd:=i;
			{recherche des sommets en haut et en bas}
			nbsh:=0;nbsb:=0;
			if nsd<nsg then for i:=nsg downto nsd do begin inc(nbsh);nsh[nbsh]:=i;end
			else begin for i:=nsg downto 1 do begin inc(nbsh);nsh[nbsh]:=i;end;
				for i:=NbCotes downto nsd do begin inc(nbsh);nsh[nbsh]:=i;end;end;
			if nsd>nsg then for i:=nsg to nsd do begin inc(nbsb);nsb[nbsb]:=i;end
			else begin for i:=nsg to NbCotes do begin inc(nbsb);nsb[nbsb]:=i;end;
				for i:=1 to nsd do begin inc(nbsb);nsb[nbsb]:=i;end;end;
			{alignement des pr sur celui de gauche}
			X1:=pr[nsg];
			for i:=1 to Nbcotes do pr[i]:=pr[i]-X1;
			{calcul du nombre maximum des hachures}
			largeur:=pr[nsd];espacement:=espacementStandard;
			if largeur/espacement>NbHachuresMax then espacement:=largeur/NbHachuresMax;
			NbHTMax:=trunc(largeur/espacement);
			if NbHTMax=0 then continue;{on passe à la face suivante}
			{calcul des hachures}
			numh:=0;numb:=0;{position dans les listes de sommets en haut et en bas}
			numhprec:=numh;numbprec:=numb;
			if espacement*NbHTmax>=pr[nsd] then dec(NbHTmax);
			for i:=1 to NbHTMax do begin niveau:=espacement*i;
				while pr[nsh[numh+1]]<niveau do inc(numh);
				while pr[nsb[numb+1]]<niveau do inc(numb);
				if numh>numhPrec then begin numhprec:=numh;
					with sommet[numSom[nsh[numh]]] do begin xh1:=X;yh1:=Y;zh1:=Z;end;
					with sommet[numSom[nsh[numh+1]]] do begin xh2:=X;yh2:=Y;zh2:=Z;end;
					nivh1:=pr[nsh[numh]];nivh2:=pr[nsh[numh+1]];
					chx1:=(xh2-xh1)/(nivh2-nivh1);chx2:=xh1-chx1*nivh1;
					chy1:=(yh2-yh1)/(nivh2-nivh1);chy2:=yh1-chy1*nivh1;
					chz1:=(zh2-zh1)/(nivh2-nivh1);chz2:=zh1-chz1*nivh1;
					end;
				if numb>numbPrec then begin numbprec:=numb;
					with sommet[numSom[nsb[numb]]] do begin xb1:=X;yb1:=Y;zb1:=Z;end;
					with sommet[numSom[nsb[numb+1]]] do begin xb2:=X;yb2:=Y;zb2:=Z;end;
					nivb1:=pr[nsb[numb]];nivb2:=pr[nsb[numb+1]];
					cbx1:=(xb2-xb1)/(nivb2-nivb1);cbx2:=xb1-cbx1*nivb1;
					cby1:=(yb2-yb1)/(nivb2-nivb1);cby2:=yb1-cby1*nivb1;
					cbz1:=(zb2-zb1)/(nivb2-nivb1);cbz2:=zb1-cbz1*nivb1;
					end;
				xh:=chx1*niveau+chx2;yh:=chy1*niveau+chy2;zh:=chz1*niveau+chz2;
				xb:=cbx1*niveau+cbx2;yb:=cby1*niveau+cby2;zb:=cbz1*niveau+cbz2;
				partieVisibleSegment(fig,xh,yh,zh,xb,yb,zb,nuCdr,S1,S2,HSLocal);
				if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
				end;{fin du calcul des hachures}
			end;{with faceHachureeT[numFace]^ do begin}
		end;
	end;
end;dispose(varLoc);end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableSegment(fig:PfigureGeospace;num:byte;
	P:pointer;var dessinHS:boolean);
var X1,Y1,Z1,X2,Y2,Z2:real;
begin with fig^,OC[num],PligneTournable(P)^ do begin
if code=cm_segments then extremitesN(AN1(num),AN2(num),X1,Y1,Z1,X2,Y2,Z2)
	else extremitesN(num,0,X1,Y1,Z1,X2,Y2,Z2);
partieVisibleSegment(fig,X1,Y1,Z1,X2,Y2,Z2,nuCdr,P1T,P2T,dessinHS);
	end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableDroite(fig:PfigureGeospace;num:byte;
	P:pointer;var dessinHS:boolean);
var XP,YP,ZP,XD,YD,ZD,X1,Y1,Z1,X2,Y2,Z2:real;
	procedure calcul(coef1,coef2:real);
	begin X1:=XP+coef1*XD;Y1:=YP+coef1*YD;Z1:=ZP+coef1*ZD;
	X2:=XP+coef2*XD;Y2:=YP+coef2*YD;Z2:=ZP+coef2*ZD;end;
begin with fig^,OC[num],PligneTournable(P)^ do begin
XP:=CR1(num);YP:=CR2(num);ZP:=CR3(num);
XD:=CR4(num);YD:=CR5(num);ZD:=CR6(num);
case direction(XD,YD,ZD) of
	avantArriere:calcul((coordMin-XP)/XD,(coordMax-XP)/XD);
	gaucheDroite:calcul((coordMin-YP)/YD,(coordMax-YP)/YD);
	hautBas:calcul((coordMin-ZP)/ZD,(coordMax-ZP)/ZD);
	end;
partieVisibleSegment(fig,X1,Y1,Z1,X2,Y2,Z2,nuCdr,P1T,P2T,dessinHS);
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableDemiDroite(fig:PfigureGeospace;num:byte;
	P:pointer;var dessinHS:boolean);
var XD,YD,ZD,X1,Y1,Z1,X2,Y2,Z2:real;
	procedure calcul(coef:real);
	begin X2:=X1+coef*XD;Y2:=Y1+coef*YD;Z2:=Z1+coef*ZD;end;
begin with fig^,OC[num],PligneTournable(P)^ do begin
X1:=CR1(num);Y1:=CR2(num);Z1:=CR3(num);
XD:=CR4(num);YD:=CR5(num);ZD:=CR6(num);
case direction(XD,YD,ZD) of
	avantArriere:if XD>0 then calcul((coordMax-X1)/XD)
		else calcul((coordMin-X1)/XD);
	gaucheDroite:if YD>0 then calcul((coordMax-Y1)/YD)
		else calcul((coordMin-Y1)/YD);
	hautBas:if ZD>0 then calcul((coordMax-Z1)/ZD)
		else calcul((coordMin-Z1)/ZD);
	end;
partieVisibleSegment(fig,X1,Y1,Z1,X2,Y2,Z2,nuCdr,P1T,P2T,dessinHS);
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableCourbe(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:word;precedentInvalide:boolean;dessinLimite:boolean;NbPtLoc:word;
begin with fig^,blocPC^,OC[num],PcourbeTournable(P)^ do begin NbPtLoc:=round(CR2(num));
NbPtT:=0;precedentInvalide:=true;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
for i:=1 to NbPtLoc do with PC[nuPC+i-1] do begin
	if dessinLimite and not calculPointLimite(fig,nuCdr,
  pt.x/coefReelsEntiers,pt.y/coefReelsEntiers,pt.z/coefReelsEntiers)
  {il faut diviser par coefReelsEntiers parce que les points de courbes
  ont déjà été convertis avant}
   then begin  precedentInvalide:=true;continue;end;
	if NbPtT=NbPCmaxPC then begin dessinHS:=true;exit;end;
	inc(NbPtT);PtT[NbPtT]:=PC[nuPC+i-1];
	with PtT[NbPtT],Pt do debutT:=precedentInvalide;
	precedentInvalide:=false;
end;
dessinHS:=NbPtT<2;
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableMaillage(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
var i:word;dessinLimite:boolean;
begin with fig^,OC[num],PmaillageTournable(P)^,PblocMaillages(blocMaillages)^,
  PobjetMaillage(objetMaillage[nuCvX])^ do begin tousValidesT:=true;
pilotesInversesT:=pilotesInverses;  
monoLigneT:=monoligne;NbValT:=NbVal;NbValXT:=NbValX;NbValYT:=NbValY;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
for i:=1 to NbValXT*NbValYT do with NMT[i] do begin
  NMTinvalide:=HSnoeud[i]or(dessinLimite and not
  	calculPointLimite(fig,nuCdr,Xnoeud[i],Ynoeud[i],Znoeud[i]));
  if not NmTinvalide then begin NMTpt.x:=roundSecurite(Xnoeud[i]*coefReelsEntiers);
    NMTpt.y:=roundSecurite(Ynoeud[i]*coefReelsEntiers);NMTpt.z:=roundSecurite(Znoeud[i]*coefReelsEntiers);
  	dessinHS:=false;end else tousValidesT:=false;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableCercle(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		largeur,espacement,niveau,demiHauteur,rayonAuCarre:real;
		xH,yH,zH,xB,yB,zB:real;
		NbHTmax:byte;
		NbS:word;
		pasAng,co,si:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		end;
var i:word;varLoc:PvarLoc;
begin with fig^,blocPC^,OC[num],PcourbeTournable(P)^,GD,
	PcercleConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
NbS:=roundSecurite(500*rayon*UxyzParRapportAfenetre);{au pif}
dessinHS:=(NbS>10000)or(NbS<2);if dessinHS then begin dispose(varloc);exit;end;
if NbS<10 then NbS:=10;
pasAng:=2*pi/NbS;
X1:=cer_XP-cer_XC;Y1:=cer_YP-cer_YC;Z1:=cer_ZP-cer_ZC;
produitVectoriel(cer_a,cer_b,cer_c,X1,Y1,Z1,X2,Y2,Z2);
NbPtT:=0;precedentInvalide:=true;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
for i:=0 to NbS do begin
	co:=cos(pasAng*i);si:=sin(pasAng*i);
	xH:=cer_XC+X1*co+X2*si;if dehors(xH)then begin precedentInvalide:=true;continue;end;
	yH:=cer_YC+Y1*co+Y2*si;if dehors(yH) then begin precedentInvalide:=true;continue;end;
	zH:=cer_ZC+Z1*co+Z2*si;if dehors(zH) then begin precedentInvalide:=true;continue;end;
	if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
		precedentInvalide:=true;continue;end;
	if NbPtT=NbPCmaxPC then begin dessinHS:=true;dispose(varloc);exit;end;
	inc(NbPtT);
	with PtT[NbPtT],Pt do begin debutT:=precedentInvalide;
		x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
	precedentInvalide:=false;
end;
{calcul des hachures tournables}
if hachure and not dessinHS then begin
	unitarise3D(X1,Y1,Z1);unitarise3D(X2,Y2,Z2);
	new(disqueHachureT);
	with disqueHachureT^ do begin NbHT:=0;
	case styleObjetOpacifiable of
				sty_hVertical:begin X2:=X1;Y2:=Y1;Z2:=Z1;end;
				sty_hDiagonalInverse:begin X2:=(X1+X2)/sqrt(2);Y2:=(Y1+Y2)/sqrt(2);
					Z2:=(Z1+Z2)/sqrt(2);end;
				sty_hDiagonal:begin X2:=(X1-X2)/sqrt(2);Y2:=(Y1-Y2)/sqrt(2);
					Z2:=(Z1-Z2)/sqrt(2);end;
		end;
	largeur:=2*rayon;espacement:=espacementStandard;
	if largeur/espacement>NbHachuresMax then espacement:=largeur/(NbHachuresMax-1);
	NbHTMax:=trunc(largeur/espacement);
	if espacement*NbHTmax>=largeur then dec(NbHTmax);
	if NbHTMax=0 then begin dispose(DisqueHachureT);disqueHachureT:=nil;
		dessinHS:=true;dispose(varLoc);exit;end;
	{calcul des hachures}
	produitVectoriel(cer_a,cer_b,cer_c,X2,Y2,Z2,X1,Y1,Z1);
	rayonAuCarre:=sqr(rayon);
	while NbHTmax>NbHachuresMax do dec(NbHTmax);
	for i:=1 to NbHTMax do begin niveau:=espacement*i-rayon;
		demiHauteur:=sqrt(rayonAuCarre-sqr(niveau));
		xH:=cer_XC+X2*niveau+X1*demiHauteur;
		yH:=cer_YC+Y2*niveau+Y1*demiHauteur;
		zH:=cer_ZC+Z2*niveau+Z1*demiHauteur;
		xB:=cer_XC+X2*niveau-X1*demiHauteur;
		yB:=cer_YC+Y2*niveau-Y1*demiHauteur;
		zB:=cer_ZC+Z2*niveau-Z1*demiHauteur;
		partieVisibleSegment(fig,xh,yh,zh,xb,yb,zb,nuCdr,S1,S2,HSLocal);
		if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
		end;
	if NbHT=0 then begin dispose(DisqueHachureT);disqueHachureT:=nil;
		dessinHS:=true;dispose(varLoc);exit;end;
	end;end;
dispose(varLoc);end;end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableTroncDeCone(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		largeur,espacement,niveau,demiHauteur:real;
		xH,yH,zH,xB,yB,zB:real;
		NbHTmax:byte;
		NbS:word;
		pasAng,co,si:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		end;
var i:word;varLoc:PvarLoc;
begin with fig^,blocPC^,OC[num],PtroncDeConeTournable(P)^,GD,
	PtroncDeConeConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
{calcul base 1}
NbS:=roundSecurite(500*rayon1*UxyzParRapportAfenetre);{au pif}
dessinHS:=(NbS>10000)or(NbS<1);if dessinHS then begin dispose(varloc);exit;end;
if NbS<10 then NbS:=10;
pasAng:=2*pi/NbS;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
NbPtT1:=0;precedentInvalide:=true;
for i:=0 to NbS do begin
	co:=cos(pasAng*i);si:=sin(pasAng*i);
	xH:=XC1+XR1C1*co+XR2C1*si;
	if dehors(xH)then begin precedentInvalide:=true;continue;end;
	yH:=YC1+YR1C1*co+YR2C1*si;
	if dehors(yH) then begin precedentInvalide:=true;continue;end;
	zH:=ZC1+ZR1C1*co+ZR2C1*si;
	if dehors(zH) then begin precedentInvalide:=true;continue;end;
	if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
		precedentInvalide:=true;continue;end;
	if NbPtT1=NbPCmaxPC then begin dessinHS:=true;dispose(varloc);exit;end;
	inc(NbPtT1);
	with PtT1[NbPtT1],Pt do begin debutT:=precedentInvalide;
		x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
	precedentInvalide:=false;
	end;
{calcul base 2}
NbPtT2:=0;
if not casCone then begin
	NbS:=roundSecurite(500*rayon2*UxyzParRapportAfenetre);{au pif}
	dessinHS:=(NbS>10000)or(NbS<1);if dessinHS then begin dispose(varloc);exit;end;
	if NbS<10 then NbS:=10;
	pasAng:=2*pi/NbS;
	dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	NbPtT2:=0;precedentInvalide:=true;
	for i:=0 to NbS do begin
		co:=cos(pasAng*i);si:=sin(pasAng*i);
		xH:=XC2+XR1C2*co+XR2C2*si;
		if dehors(xH)then begin precedentInvalide:=true;continue;end;
		yH:=YC2+YR1C2*co+YR2C2*si;
		if dehors(yH) then begin precedentInvalide:=true;continue;end;
		zH:=ZC2+ZR1C2*co+ZR2C2*si;
		if dehors(zH) then begin precedentInvalide:=true;continue;end;
		if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
			precedentInvalide:=true;continue;end;
		if NbPtT2=NbPCmaxPC then begin dessinHS:=true;dispose(varloc);exit;end;
		inc(NbPtT2);
		with PtT2[NbPtT2],Pt do begin debutT:=precedentInvalide;
			x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
		precedentInvalide:=false;
		end;
	end;
if dessinHS or not hachure then begin dispose(varLoc);exit;end;
{calcul des hachures}
new(troncDeConeHachureT);
with troncDeConeHachureT^ do begin
{calcul des hachures de la base 1}
X1:=XR1C1;Y1:=YR1C1;Z1:=ZR1C1;X2:=XR2C1;Y2:=YR2C1;Z2:=ZR2C1;
unitarise3D(X1,Y1,Z1);unitarise3D(X2,Y2,Z2);
case styleObjetOpacifiable of
	sty_hVertical:begin X2:=X1;Y2:=Y1;Z2:=Z1;end;
	sty_hDiagonalInverse:begin X2:=(X1+X2)/sqrt(2);Y2:=(Y1+Y2)/sqrt(2);
		Z2:=(Z1+Z2)/sqrt(2);end;
	sty_hDiagonal:begin X2:=(X1-X2)/sqrt(2);Y2:=(Y1-Y2)/sqrt(2);
		Z2:=(Z1-Z2)/sqrt(2);end;
	end;
largeur:=2*rayon1;espacement:=espacementStandard;
if largeur/espacement>NbHachuresMax then espacement:=largeur/NbHachuresMax;
NbHTMax:=trunc(largeur/espacement);
if espacement*NbHTmax>=largeur then dec(NbHTmax);
produitVectoriel(ab,bb,cb,X2,Y2,Z2,X1,Y1,Z1);
with faceT[1] do begin NbHT:=0;
	for i:=1 to NbHTMax do begin niveau:=espacement*i-rayon1;
		demiHauteur:=sqrt(rayon1Carre-sqr(niveau));
		xH:=XC1+X2*niveau+X1*demiHauteur;
		yH:=YC1+Y2*niveau+Y1*demiHauteur;
		zH:=ZC1+Z2*niveau+Z1*demiHauteur;
		xB:=XC1+X2*niveau-X1*demiHauteur;
		yB:=YC1+Y2*niveau-Y1*demiHauteur;
		zB:=ZC1+Z2*niveau-Z1*demiHauteur;
		partieVisibleSegment(fig,xh,yh,zh,xb,yb,zb,nuCdr,S1,S2,HSLocal);
		if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
		end;
	end;{with faceT[1]}
{calcul des hachures latérales}
with faceT[3] do begin NbHT:=0;
	NbS:=roundSecurite(2*pi*rayon1/espacementStandard);
	if NbS>NbHachuresMax then NbS:=NbHachuresMax else if NbS<10 then NbS:=10;
	pasAng:=2*pi/NbS;
	for i:=1 to NbS do begin
		co:=cos(pasAng*i);si:=sin(pasAng*i);
		X1:=XC1+XR1C1*co+XR2C1*si;X2:=XC2+XR1C2*co+XR2C2*si;
		Y1:=YC1+YR1C1*co+YR2C1*si;Y2:=YC2+YR1C2*co+YR2C2*si;
		Z1:=ZC1+ZR1C1*co+ZR2C1*si;Z2:=ZC2+ZR1C2*co+ZR2C2*si;
		partieVisibleSegment(fig,X1,Y1,Z1,X2,Y2,Z2,nuCdr,S1,S2,HSLocal);
		if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
		end;
	end;{hachures laterales}
with faceT[2] do NbHT:=0;
if casCone then begin dispose(varLoc);exit;end;
{calcul des hachures de la base 2}
X1:=XR1C2;Y1:=YR1C2;Z1:=ZR1C2;X2:=XR2C2;Y2:=YR2C2;Z2:=ZR2C2;
unitarise3D(X1,Y1,Z1);unitarise3D(X2,Y2,Z2);
case styleObjetOpacifiable of
	sty_hVertical:begin X2:=X1;Y2:=Y1;Z2:=Z1;end;
	sty_hDiagonalInverse:begin X2:=(X1+X2)/sqrt(2);Y2:=(Y1+Y2)/sqrt(2);
		Z2:=(Z1+Z2)/sqrt(2);end;
	sty_hDiagonal:begin X2:=(X1-X2)/sqrt(2);Y2:=(Y1-Y2)/sqrt(2);
		Z2:=(Z1-Z2)/sqrt(2);end;
	end;
largeur:=2*rayon2;espacement:=espacementStandard;
if largeur/espacement>NbHachuresMax then espacement:=largeur/NbHachuresMax;
NbHTMax:=trunc(largeur/espacement);
if espacement*NbHTmax>=largeur then dec(NbHTmax);
produitVectoriel(ab,bb,cb,X2,Y2,Z2,X1,Y1,Z1);
with faceT[2] do begin NbHT:=0;
	for i:=1 to NbHTMax do begin niveau:=espacement*i-rayon2;
		demiHauteur:=sqrt(rayon2Carre-sqr(niveau));
		xH:=XC2+X2*niveau+X1*demiHauteur;
		yH:=YC2+Y2*niveau+Y1*demiHauteur;
		zH:=ZC2+Z2*niveau+Z1*demiHauteur;
		xB:=XC2+X2*niveau-X1*demiHauteur;
		yB:=YC2+Y2*niveau-Y1*demiHauteur;
		zB:=ZC2+Z2*niveau-Z1*demiHauteur;
		partieVisibleSegment(fig,xh,yh,zh,xb,yb,zb,nuCdr,S1,S2,HSLocal);
		if not HSlocal then begin inc(NbHT);H1T[NbHT]:=S1;H2T[NbHT]:=S2;end;
		end;
	end;{with faceT[2]}
end;{with troncDeConeHachure}
end;{with varLoc}dispose(varLoc);
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableSphere(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		largeur,espacement,niveau,demiHauteur,rayonAuCarre:real;
		NbHTmax:byte;
		pasAng,ang,ang2:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		NbSH:word;
		rayonH,YCH,ZCH,XPH,YPH,ZPH,Rco:real;
		end;
var i:integer;j:word;varLoc:PvarLoc;
begin with fig^,blocPC^,OC[num],PsphereTournable(P)^,GD,
	PsphereConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
{calculs destinés à préparer le calcul du contour apparent}
NbS:=roundSecurite(500*rayon*UxyzParRapportAfenetre);{au pif}
dessinHS:=(NbS>5000)or(NbS<1);if dessinHS then begin dispose(varloc);exit;end;
if NbS>=NbPCmaxPC then NbS:=NbPCmaxPC-1;
if NbS<10 then NbS:=10;
pasAng:=2*pi/NbS;
for i:=0 to NbS do begin co[i]:=rayon*cos(pasAng*i);
	si[i]:=rayon*sin(pasAng*i);end;
{calcul des hachures tournables}
if hachure and not dessinHS then begin
	X1:=0;
	case styleObjetOpacifiable of
		sty_hHorizontal:begin Y1:=0;Z1:=1;end;
		sty_hVertical:begin Y1:=1;Z1:=0;end;
		sty_hDiagonalInverse:begin Y1:=1/sqrt(2);Z1:=Y1;end;
		sty_hDiagonal:begin Y1:=-1/sqrt(2);Z1:=-Y1;end;
		end;
	produitVectoriel(X1,Y1,Z1,1,0,0,X2,Y2,Z2);
	new(sphereHachureeT);
	dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	with sphereHachureeT^ do begin
		demiNbH:=roundSecurite(rayon*UxyzParRapportAFenetre*35);{au pif}
		if demiNbH>17 then demiNbH:=17;if demiNbH<1 then demiNbH:=1;
		for i:=-demiNbH to demiNbH do with hachureCirculaire[i] do begin
		NbPtHCT:=0;precedentInvalide:=true;
		ang:=pi/2*i/(demiNbH+1);
		rayonH:=rayon*cos(ang);
		NbSH:=roundSecurite(500*rayonH*UxyzParRapportAfenetre);{au pif}
		if NbSH>NbPtHCTmax then NbSH:=NbPtHCTmax else if NbSH<10 then NbSH:=10;
		YCH:=sph_YC+Y1*rayon*sin(ang);ZCH:=sph_ZC+Z1*rayon*sin(ang);
		for j:=0 to NbSH do begin {calcul d'une hachure}
			ang2:=2*pi*j/NbSH;Rco:=rayonH*cos(ang2);
			XPH:=sph_XC+rayonH*sin(ang2);
			if dehors(XPH)then begin precedentInvalide:=true;continue;end;
			YPH:=YCH+Rco*Y2;
			if dehors(YPH)then begin precedentInvalide:=true;continue;end;
			ZPH:=ZCH+Rco*Z2;
			if dehors(ZPH)then begin precedentInvalide:=true;continue;end;
			if dessinLimite and not calculPointLimite(fig,nuCdr,XPH,YPH,ZPH) then begin
				precedentInvalide:=true;continue;end;
			inc(NbPtHCT);
			with PtHCT[NbPtHCT],Pt do begin debutT:=precedentInvalide;
				x:=XT(XPH);y:=XT(YPH);z:=XT(ZPH);end;
			precedentInvalide:=false;
			end;
		end;
end;end;
dispose(VarLoc);end;end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableCalotte(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
type PvarLoc=^Tvarloc;
	Tvarloc=record
		coLoc,siLoc,XH,YH,ZH,X1,Y1,Z1,X2,Y2,Z2:real;
		HSlocal:boolean;
		S1,S2:Tpoint3D;
		largeur,espacement,niveau,demiHauteur,rayonAuCarre:real;
		NbHTmax:byte;
		pasAng,ang,ang2:real;
		precedentInvalide:boolean;dessinLimite:boolean;
		NbSH:word;
		rayonH,YCH,ZCH,XPH,YPH,ZPH,Rco:real;
		end;
var i:integer;j:word;varLoc:PvarLoc;
begin with fig^,blocPC^,OC[num],PcalotteTournable(P)^,GD,
	PcalotteConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do begin
	new(varloc);with varloc^ do begin
{calcul du contour de la base}
if not casSphere then begin
	NbSC:=roundSecurite(500*rayonC*UxyzParRapportAfenetre);{au pif}
	dessinHS:=(NbSC>10000)or(NbSC<2);if dessinHS then begin dispose(varloc);exit;end;
	if NbSC<10 then NbSC:=10;
	pasAng:=2*pi/NbSC;
	NbPtTC:=0;precedentInvalide:=true;
	dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	for i:=0 to NbSC do begin
		coLoc:=cos(pasAng*i);siLoc:=sin(pasAng*i);
		xH:=XC+XCP*coLoc+XCQ*siLoc;
		if dehors(xH)then begin precedentInvalide:=true;continue;end;
		yH:=YC+YCP*coLoc+YCQ*siLoc;
		if dehors(yH) then begin precedentInvalide:=true;continue;end;
		zH:=ZC+ZCP*coLoc+ZCQ*siLoc;
		if dehors(zH) then begin precedentInvalide:=true;continue;end;
		if dessinLimite and not calculPointLimite(fig,nuCdr,xH,yH,zH) then begin
			precedentInvalide:=true;continue;end;
		if NbPtTC=NbPCmaxPC then begin dessinHS:=true;dispose(varloc);exit;end;
		inc(NbPtTC);
		with PtTC[NbPtTC],Pt do begin debutT:=precedentInvalide;
			x:=XT(xH);y:=XT(yH);z:=XT(zH);end;
		precedentInvalide:=false;
		end;
	end;
{calculs destinés à préparer le calcul du contour apparent}
NbSS:=roundSecurite(500*rayonS*UxyzParRapportAfenetre);{au pif}
dessinHS:=(NbSS>5000)or(NbSS<1);if dessinHS then begin dispose(varloc);exit;end;
if NbSS>=NbPCmaxPC then NbSS:=NbPCmaxPC-1;
if NbSS<10 then NbSS:=10;
pasAng:=2*pi/NbSS;
for i:=0 to NbSS do begin co[i]:=rayonS*cos(pasAng*i);
	si[i]:=rayonS*sin(pasAng*i);end;
{calcul des hachures tournables}
if hachure and not dessinHS then begin
	new(calotteHachureeT);
	{pour la base}
	if not casSphere then begin
	end;
	{pour la sphère}
	X1:=0;
	case styleObjetOpacifiable of
		sty_hHorizontal:begin Y1:=0;Z1:=1;end;
		sty_hVertical:begin Y1:=1;Z1:=0;end;
		sty_hDiagonalInverse:begin Y1:=1/sqrt(2);Z1:=Y1;end;
		sty_hDiagonal:begin Y1:=-1/sqrt(2);Z1:=-Y1;end;
		end;
	produitVectoriel(X1,Y1,Z1,1,0,0,X2,Y2,Z2);
	dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
	with calotteHachureeT^ do begin
		demiNbH:=roundSecurite(rayonS*UxyzParRapportAFenetre*35);{au pif}
		if demiNbH>17 then demiNbH:=17;if demiNbH<1 then demiNbH:=1;
		for i:=-demiNbH to demiNbH do with hachureCirculaire[i] do begin
		NbPtHCT:=0;precedentInvalide:=true;
		ang:=pi/2*i/(demiNbH+1);
		rayonH:=rayonS*cos(ang);
		NbSH:=roundSecurite(500*rayonH*UxyzParRapportAfenetre);{au pif}
		if NbSH>NbPtHCTmax then NbSH:=NbPtHCTmax else if NbSH<10 then NbSH:=10;
		YCH:=YC+Y1*rayonS*sin(ang);ZCH:=ZC+Z1*rayonS*sin(ang);
		for j:=0 to NbSH do begin {calcul d'une hachure}
			ang2:=2*pi*j/NbSH;Rco:=rayonH*cos(ang2);
			XPH:=XC+rayonH*sin(ang2);
			if dehors(XPH)then begin precedentInvalide:=true;continue;end;
			YPH:=YCH+Rco*Y2;
			if dehors(YPH)then begin precedentInvalide:=true;continue;end;
			ZPH:=ZCH+Rco*Z2;
			if dehors(ZPH)then begin precedentInvalide:=true;continue;end;
			if dessinLimite and not calculPointLimite(fig,nuCdr,XPH,YPH,ZPH) then begin
				precedentInvalide:=true;continue;end;
			inc(NbPtHCT);
			with PtHCT[NbPtHCT],Pt do begin debutT:=precedentInvalide;
				x:=XT(XPH);y:=XT(YPH);z:=XT(ZPH);end;
			precedentInvalide:=false;
			end;
		end;
end;end;
dispose(VarLoc);end;end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableArc(fig:PfigureGeospace;num:byte;P:pointer;
	var dessinHS:boolean);
{centre en CR1,CR2,CR3,	vecteur normal unitaire en CR4,CR5,CR6,
	 rayon en CR7, point du cercle en CR8,CR9,CR10}
var i,NbS:word;X0,Y0,Z0,X1,Y1,Z1,X2,Y2,Z2,xx,yy,zz,pasAng,co,si:real;
	precedentInvalide,dessinLimite:boolean;
begin with fig^,blocPC^,OC[num],PcourbeTournable(P)^ do begin
NbS:=roundSecurite(500*CR7(num)*UxyzParRapportAfenetre*CR11(num)/(2*pi));{au pif}
dessinHS:=(NbS>10000)or(NbS<1);if dessinHS then exit;
if NbS<10 then NbS:=10;
pasAng:=CR11(num)/NbS;
X0:=CR1(num);Y0:=CR2(num);Z0:=CR3(num);
X1:=CR8(num)-X0;Y1:=CR9(num)-Y0;Z1:=CR10(num)-Z0;
produitVectoriel(CR4(num),CR5(num),CR6(num),X1,Y1,Z1,X2,Y2,Z2);
NbPtT:=0;precedentInvalide:=true;
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
for i:=0 to NbS do begin
	co:=cos(pasAng*i);si:=sin(pasAng*i);
	xx:=X0+X1*co+X2*si;if dehors(xx)then begin precedentInvalide:=true;continue;end;
	yy:=Y0+Y1*co+Y2*si;if dehors(yy) then begin precedentInvalide:=true;continue;end;
	zz:=Z0+Z1*co+Z2*si;if dehors(zz) then begin precedentInvalide:=true;continue;end;
	if dessinLimite and not calculPointLimite(fig,nuCdr,xx,yy,zz) then begin
		precedentInvalide:=true;continue;end;
	if NbPtT=NbPCmaxPC then begin dessinHS:=true;exit;end;
	inc(NbPtT);
	with PtT[NbPtT],Pt do begin debutT:=precedentInvalide;
		x:=XT(xx);y:=XT(yy);z:=XT(zz);end;
	precedentInvalide:=false;
end;
end;end;
{-----------------------------------------------------------------}
procedure calculeDessinTournableDroiteGraduee(fig:PfigureGeospace;num:byte;
	P:pointer;var dessinHS:boolean);
var XP,YP,ZP,XD,YD,ZD,xx,yy,zz,t,tmin,tmax,pas:real;
		dessinLimite:boolean;
begin with fig^,OC[num],GD,PdroiteGradueeTournable(P)^ do begin
XP:=CR1(num);YP:=CR2(num);ZP:=CR3(num);
XD:=CR7(num);YD:=CR8(num);ZD:=CR9(num);
tmin:=CR11(num);tmax:=CR12(num);
if num in [numox,numoy,numoz] then begin tmax:=0.47/UxyzParrapportAfenetre;
	tmin:=-tmax;end;
if tmin>tmax then begin t:=tmin;tmin:=tmax;tmax:=t;end;
partieVisibleSegment(fig,XP+tmin*XD,YP+tmin*YD,ZP+tmin*ZD,
	XP+tmax*XD,YP+tmax*YD,ZP+tmax*ZD,nuCdr,P1,P2,dessinHS);
dessinLimite:=(nuCdr<>0)and not OC[nuCdr].HS;
if dessinHS then exit;
NbGr:=0;
if Agraduer then begin pas:=CR10(num);
	if (pas<1E-10)or((tmax-tmin)/pas>49) then exit;
	t:=tmin/pas;if t<-32000 then exit;t:=round(t);t:=t*pas;
	if t<tmin then t:=t+pas;
	while (t<=tmax)and(NbGr<50) do begin inc(NbGr);
		with PtT[NbGr] do begin xx:=XP+t*XD;yy:=YP+t*YD;zz:=ZP+t*ZD;
			if dehors(xx)or dehors(yy)or dehors(zz)
				or(dessinLimite and not calculPointLimite(fig,nuCdr,xx,yy,zz))
			then dec(NbGr) else begin x:=XT(xx);y:=XT(yy);z:=XT(zz);end;
		end;
	t:=t+pas;end;
end;{if Agraduer}
end;end;
{-----------------------------------------------------------------}

{**********  PREPARE DESSIN GENERAL  *************}

procedure controleSiPlanIsoleModifie(fig:PfigureGeospace);
var aa,bb,cc,dd:real;planHS:boolean;
begin with fig^ do begin planIsoleModifie:=false;
if not vuePlanIsole then exit;
planHS:=OC[n1PI].HS;
if n2PI<>0 then planHS:=planHS or(OC[n2PI].HS)or(OC[n3PI].HS);
if not planHS then equaPlanN(n1PI,n2PI,n3PI,aa,bb,cc,dd,planHS);
{if planHS then info('plan HS','point 1');
if planIsoleHS then info('planIsoleHS','point 2');}
if planHS and not planIsoleHS {il devient HS}then begin planIsoleModifie:=true;
	planIsoleHS:=true;exit;end;
if planIsoleHS and planHS {il reste HS} then exit;
if planIsoleHS and not planHS then begin {il devient non HS}
	planIsoleModifie:=true;planIsoleHS:=false;
	aPI:=aa;bPI:=bb;cPI:=cc;dPI:=dd;dPIT:=dPI*coefReelsEntiers;exit;end;
if ((abs(aa)>0.5)and(aa*aPI<0))or((abs(bb)>0.5)and(bb*bPI<0))
	or((abs(cc)>0.5)and(cc*cPI<0)) then begin aa:=-aa;bb:=-bb;cc:=-cc;dd:=-dd;end;
planIsoleModifie:=(abs(aPI-aa)>1E-10)or(abs(bPI-bb)>1E-10)or(abs(cPI-cc)>1E-10)
	or(abs(dPI-dd)>1E-10);
if planIsoleModifie then begin aPI:=aa;bPI:=bb;cPI:=cc;dPI:=dd;
	dPIT:=dPI*coefReelsEntiers;end;
end;end;
{-----------------------------------------------------------------}
procedure metAjourDansPlanIsolePourTraces(fig:PfigureGeospace);
var num:byte;i,j:word;
begin with fig^ do if tracesTournables<>nil then
with PtracesTournables(tracesTournables)^ do begin
for num:=premDessinable to 255 do if (TT[num]<>nil)
	and(OC[num].code in ensCmDessinablesDansPlanIsole) then with TT[num]^ do
	case typTrace of
	typ_PointTournable:with PtracesTournablesDunPoint(TT[num])^ do
		for i:=1 to NbTracesT do with trace[i],Pt do
		dansPlanIsole:=pointTournableDansPlanIsole(x,y,z);
	typ_LigneTournable:	with PtracesTournablesDuneLigne(TT[num])^ do
		for i:=1 to NbTracesT do with trace[i] do dansPlanIsole:=
			pointTournableDansPlanIsole(Pt1.x,Pt1.y,Pt1.z)
			and pointTournableDansPlanIsole(Pt2.x,Pt2.y,Pt2.z);
	typ_courbeTournable:with PtracesTournablesDuneCourbe(TT[num])^ do
		for i:=1 to NbTracesT do if courbeTD[i]<>nil then with courbeTD[i]^,courbeT do
			begin dansPlanIsole:=NbPtT>0;
			for j:=1 to NbPtT do with PtT[j],pt do dansPlanIsole:=dansPlanIsole and
				pointTournableDansPlanIsole(x,y,z);end;
  typ_maillageTournable:with PtracesTournablesDunMaillage(TT[num])^ do
		for i:=1 to NbTracesT do if maillageTD[i]<>nil then with maillageTD[i]^,maillageT do
			begin dansPlanIsole:=false;{provisoire}
			{for j:=1 to NbPtT do with PtT[j],pt do dansPlanIsole:=dansPlanIsole and
				pointTournableDansPlanIsole(x,y,z);}end;
	typ_polyligneTournable:with PtracesTournablesDunePolyLigne(TT[num])^ do
		for i:=1 to NbTracesT do if polyligneTD[i]<>nil then with polyligneTD[i]^,polyLigneT do
			begin dansPlanIsole:=false;
			for j:=1 to NbLigne do if not ligneHS[j]
			then begin ligneDansPlanIsole[j]:=
				pointTournableDansPlanIsole(L1T[j].x,L1T[j].y,L1T[j].z)
				and pointTournableDansPlanIsole(L2T[j].x,L2T[j].y,L2T[j].z);
				 if ligneDansPlanIsole[j] then dansPlanIsole:=true;end;
			end;
	end;
end;end;
{-----------------------------------------------------------------}
procedure calculeSiDansPlanIsole(fig:PfigureGeospace;num:byte);
var i:integer;
begin with fig^,PdessinTournable(dessinTournable)^,OC[num] do begin
	if ELT[num]=nil then exit;
if not vuePlanIsole or not (code in ensCmDessinablesDansPlanIsole) then exit;
if planIsoleHS then with PobjetTournable(ELT[num])^ do begin dansPlanIsole:=false;
	exit;end;
with PobjetTournable(ELT[num])^ do case typT of
	typ_pointTournable:with PpointTournable(ELT[num])^,PtT do
		dansPlanIsole:=pointTournableDansPlanIsole(x,y,z);
	typ_ligneTournable:with PligneTournable(ELT[num])^ do
		dansPlanIsole:=pointTournableDansPlanIsole(P1T.x,P1T.y,P1T.z)
			and pointTournableDansPlanIsole(P2T.x,P2T.y,P2T.z);
	typ_droiteGradueeTournable:with PdroiteGradueeTournable(ELT[num])^ do
		dansPlanIsole:=pointTournableDansPlanIsole(P1.x,P1.y,P1.z)
			and pointTournableDansPlanIsole(P2.x,P2.y,P2.z);
	typ_polyedreTournable:with PpolyedreTournable(ELT[num])^ do begin
		dansPlanIsole:=false;
		for i:=1 to NbAret do if not areteHS[i] then begin
				areteDansPlanIsole[i]:=pointTournableDansPlanIsole(P1T[i].x,P1T[i].y,P1T[i].z)
					and pointTournableDansPlanIsole(P2T[i].x,P2T[i].y,P2T[i].z);
				if areteDansPlanIsole[i] then dansPlanIsole:=true;
				end;
		{pour les faces}
		if GD.hachure then if genre=ge_patronPolyedre then
			with PpatronPolyedreConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do
			for i:=1 to NbFHT do with face[i],faceHachureeT[i]^ do
				FHTdansPlanIsole:=plansConfondus(a,b,c,d,aPI,bPI,cPI,dPI)
		else with PpolyedreConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do
		for i:=1 to NbFHT do with face[i],faceHachureeT[i]^ do
			FHTdansPlanIsole:=plansConfondus(a,b,c,d,aPI,bPI,cPI,dPI);
		end;
	typ_courbeTournable:with PcourbeTournable(ELT[num])^ do begin
		dansPlanIsole:=NbPtT>0;
		for i:=1 to NbPtT do with PtT[i],pt do dansPlanIsole:=dansPlanIsole and
			pointTournableDansPlanIsole(x,y,z);
		end;
  typ_maillageTournable:with PmaillageTournable(ELT[num])^ do begin
		for i:=1 to NbValXT*NbValYT do with NmT[i] do dansPlanIsole:=dansPlanIsole and
			(NMTinvalide or pointTournableDansPlanIsole(NMTpt.x,NMTpt.y,NMTpt.z));
		end;
	typ_troncDeConeTournable:with PtroncDeConeTournable(ELT[num])^,
		PtroncDeConeConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do begin
		base1dansPlanIsole:=plansConfondus(ab,bb,cb,db,aPI,bPI,cPI,dPI);
		base2dansPlanIsole:=plansConfondus(ab,bb,cb,db+hauteurTronc,aPI,bPI,cPI,dPI);
		dansPlanIsole:=base1DansPlanIsole or base2DansPlanIsole;
		end;
	typ_calotteTournable:with PcalotteTournable(ELT[num])^,
		PcalotteConvexe(PblocConvexe(blocconvexe)^.convexe[nuCvx])^ do
		dansPlanIsole:=plansConfondus(a,b,c,d,aPI,bPI,cPI,dPI);
	else dansPlanIsole:=false;
	end;
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTournableOC(fig:PfigureGeospace;num:byte);
var dessinHS:boolean;genreObjLocal:byte;
	visibleAvant:boolean;	nouveau:Pointer;

begin with fig^,PdessinTournable(dessinTournable)^,OC[num],GD do begin
if not dessinable or (genre=ge_affichage) then exit;
genreObjLocal:=genre;nouveau:=nil;
visibleAvant:=ELT[num]<>nil;
if (modeTrace or modeTraceAlaDemande)and(ELT[num]<>nil)and Alaisser then begin
  if Adessiner then enregistreTraceTournable(fig,num);
	if modeTraceAlaDemande then
		donneesGroupees:=donneesGroupees and $EFFF;{bit 13 à 0 après enregistrement
		de la trace on remet Alaisser à zéro en attendant la demande de trace suivante}
	end;
if (code in ensCmOpacifiables)and not filDeFer and visibleAvant
	and opaque and not vuePlanIsole then partiesCachantesModifiees:=true;
disposeElementTournable(ELT[num]);
if HS or not Adessiner
	or((num in [numo,numox,numoy,numoz])and not OC[numRxyz].GD.Adessiner) then exit;
if (genreObjLocal=ge_droite)and(code=cm_DroiteAvecRepere) then
	genreObjLocal:=ge_droiteGraduee;
if (genreObjLocal=ge_point)and not OkLettres and not Amarquer then exit;
actualiseCouleur(fig,num);if couleurHS then exit;
newElementTournable(genreObjLocal,nouveau);
{prévoir le cas droite graduee}dessinHS:=false;
try
case genreObjLocal of
	ge_point:calculeDessinTournablePoint(fig,num,nouveau,dessinHS);
	ge_segment:calculeDessinTournableSegment(fig,num,nouveau,dessinHS);
	ge_droite:calculeDessinTournableDroite(fig,num,nouveau,dessinHS);
	ge_droitegraduee:
		calculeDessinTournableDroiteGraduee(fig,num,nouveau,dessinHS);
	ge_demiDroite:calculeDessinTournableDemiDroite(fig,num,nouveau,dessinHS);
	ge_courbe:calculeDessinTournableCourbe(fig,num,nouveau,dessinHS);
  ge_maillage:calculeDessinTournableMaillage(fig,num,nouveau,dessinHS);
	ge_cercle:calculeDessinTournableCercle(fig,num,nouveau,dessinHS);
	ge_sphere:calculeDessinTournableSphere(fig,num,nouveau,dessinHS);
	ge_cylindre,ge_cone,ge_troncDeCone:
		calculeDessinTournableTroncDeCone(fig,num,nouveau,dessinHS);
	ge_arc:calculeDessinTournableArc(fig,num,nouveau,dessinHS);
	ge_polyedreConvexe,ge_polygoneConvexe:calculeDessinTournablePolyedre(fig,num,nouveau,dessinHS);
	ge_patronPolyedre:calculeDessinTournablePatronPolyedre(fig,num,nouveau,dessinHS);
	ge_calotteSpherique:calculeDessinTournableCalotte(fig,num,nouveau,dessinHS);
	end;
except dessinHS:=true;end;  
if (code in ensCmOpacifiables)and not filDeFer and opaque
	and(visibleAvant or not dessinHS) and not vuePlanIsole then partiesCachantesModifiees:=true;
if dessinHS then begin disposeElementTournable(nouveau);exit;end;
ELT[num]:=nouveau;
PobjetTournable(ELT[num])^.couleurTournable:=couleurRVB;
if vuePlanIsole then calculeSiDansPlanIsole(fig,num);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTournable(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin
for i:=premDessinable to NbOC do with OC[i] do if dessinable and(genre<>ge_affichage)
 then prepareDessinTournableOC(fig,i);end;end;
{-----------------------------------------------------------------}
procedure metAjourGeneralDansPlanIsole(fig:PfigureGeospace);
var i:byte;
begin with fig^,PdessinTournable(dessinTournable)^ do begin
if not vuePlanIsole then exit;
for i:=premDessinable to NbOC do
	if (OC[i].code in ensCmDessinablesDansPlanIsole)and(ELT[i]<>nil) then
	calculeSiDansPlanIsole(fig,i);
if tracesTournables<>nil then metAjourDansPlanIsolePourTraces(fig);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTournablePartieMobile(fig:PfigureGeospace);
var i:byte;
begin with fig^ do begin partiesCachantesModifiees:=false;
if vuePlanIsole then controleSiPlanIsoleModifie(fig);
for i:=premDessinable to NbOC do with OC[i] do
	if dessinable and(genre<>ge_affichage)
	 and (lieAuLibreActif or((nuCdr<>0)and OC[nuCdr].lieAuLibreActif))
	 then prepareDessinTournableOC(fig,i);
metAjourGeneralDansPlanIsole(fig);
end;end;
{-----------------------------------------------------------------}
procedure prepareDessinTournableEnsemble(fig:PfigureGeospace;ens:byteSet);
var i:byte;
begin with fig^ do begin partiesCachantesModifiees:=false;
if vuePlanIsole then controleSiPlanIsoleModifie(fig);
for i:=premDessinable to NbOC do with OC[i] do
	if dessinable and(genre<>ge_affichage)
	 and ((i in ens) or((nuCdr<>0)and (nuCdr in ens)))
	 then prepareDessinTournableOC(fig,i);
metAjourGeneralDansPlanIsole(fig);
end;end;
{-----------------------------------------------------------------}
begin end.








