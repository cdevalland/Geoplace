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
{version delphi du 26-03-2001}
unit GEAnim;
Interface

uses Windows,SysUtils,GCconst,gEconst,baseProc,GEType,GEConstr,GEBascal,GPbascal,GEpremob,
	GEdesfig,GEctrl,GECreobj,GEctExpr,baseType,GEnumero;

{-------------------------------------}
Const
   NbDAff=10;DoubleND=2*ND;
			NbDAff2=50;{pour AnimFigJQFI, 50 positions intermédiaires maxi}
			rac=1.4142135;
   pi=3.1415927;
			ToutAgiter=255;
			NbOCPredef=10;{Nbre d'objets prédéfinis :o, ox, ...}
			EnsLibres=[cm_PointLibre,cm_PointMobileDansPlan,cm_VariableReelleLibre,
			 cm_PointMobileSurSegment,cm_PointMobileSurArc,cm_PointMobileSurCercle,
			 cm_VariableReelle,cm_VariableEntiere,
			 cm_PointMobileSurDemiDroite,
			 cm_PointMobileSurDroite,
			 cm_PointaAbscisseEntiere,
			 cm_PointACoordonneesEntieres,cm_VariableEntiereLibre,
				cm_pointLibreDansPolygone,cm_PointLibreSurSphere];

type PourPente=array[1..NA] of real;
			TNDByte=array[1..ND] of byte;
		 TDonn=array[1..DoubleND] of byte;
		 TTabDonn=array[1..ND] of TDonn;
		 REELS3=Array[1..3] of real;
		 TNDREELS3=array[1..ND] of REELS3;

		 TNAChaines=array[1..NA] of string;

		 TTendance=array [1..NA,1..2] of shortint;
		 {TabNBQNBQ=Array[1..NBQ] of TABNBQ;}
		 TabN3=array[1..3] of byte;
		 TPositionsIntermediaires=array [1..NbDAff2] of array40real;
		 TCasContinu=record
			Continu:Boolean; {sert à trier entre mouvement "continu" vers une position
			ou mouvement plutôt aléatoire; dans le premier cas la valeur de retour
			indique une éventuelle impossibilité (exemple un point sur un cercle
			ne peut aller vers le centre)}
			Buts:TNAChaines;
			Diviseur:byte;
   SensTri:TAlea;
			end;

     UnObjetAagiter=record
		 numeroOC:byte;{numéro d'objet construit de l'objet à agiter}
     nombreCR:byte;{nombre de cr à agiter}
		 TableauCR:TabN3;{est-ce suffisantQ à voir}{les numéros des CR à agiter}
		 TailleAFF:TabN3;{pour chaque CR, le nombre d'affectations à faire}
		 TableauAff:array[1..3,1..NbDAff2] of real;{au plus 50 affect}
       {pour chaque CR, la liste des affectations à faire}
		 end;

		 ObjetsAagiter=array[1..NA] of UnObjetAagiter;

{var CopieDeLaFigure:PfigureGeospace;}
procedure AnimFig(fig:PfigureGeospace;Parametres:PAgit;var Resultat:PboolRes);
export;

Procedure AnimFigJQFi(Fig:PfigureGeospace;Parametres:PAgit;
					var Resultat:PboolRes);export;
					{pour AnimFigJQFI, 50 positions intermédiaires maxi}
procedure AtteintPosition(fig:PfigureGeospace;Parametres:PAgit;
					var Resultat:PboolRes);export;

procedure ConstruitLesAgites(fig:PfigureGeospace;PourAgiter:TNAChaines;NombreDAAgiter:byte;
					vitesse:real;
					var ObjetsAgites:ObjetsAagiter;var NombreDAgites:byte;var CasContinu:TCasContinu;
					var IntervalleDeTemps:byte);{a priori NombreDAgiter et NombreDAgites sont identiques :
     survivance du temps passé que je n'ose pas modifier .... A voir}
procedure PrepareUneAgitation(fig:PfigureGeospace;var PourAgiter:TNAChaines;var NombreDAAgiter:byte;
					var Ampli:TNALong;var Ens:ByteSet;var tendance:TTendance;var pente:pourPente;var alea,Rebond,RebondRef:TAlea);
procedure CalculeNombreDaAgiter(fig:PfigureGeospace;PasAgites:shortString;var PourAgiter:TNAChaines;
					var NombreDAAgiter:byte);
procedure DonneesAgitees(fig:PfigureGeospace;Agitees:shortString;
					var PourAgiter:TNAChaines;var NombreDAAgiter:byte);
procedure temporisation(IntervalleDeTemps:byte); export;

Implementation
 {......................}
{procedure detruitCopie;
begin if CopieDelaFigure<>nil then begin dispose(CopieDelaFigure);
CopieDelaFigure:=nil;end;
end;
{......................}
{procedure copieLaFigure(figu:PfigureGeospace);
begin
	if CopieDelaFigure<>nil then detruitCopie;
	new(CopieDelaFigure);CopieDelaFigure^:=figu^;
end;
{......................}
{procedure recupereCopie
(figu:PfigureGeospace);
begin if CopieDelaFigure<>nil then figu^:=CopieDelaFigure^;detruitCopie;end;
{......................}

{---------------------------------------------------}
procedure Temporisation(IntervalleDeTemps:byte);
var hI,mI,sI,dI,h,m,s,d:word;
		tempsI,temps:longInt;
begin
{ 	getTime(hI,mI,sI,dI);
	tempsI:=sI+60*MI;
	tempsI:=tempsI*100+DI;
	repeat
		getTime(h,m,s,d);temps:=m*60+s;temps:=temps*100+D;
	until ((h=hI) and (temps>tempsI+IntervalleDeTemps))
		or ((h>hI) and (temps+360000>tempsI+IntervalleDeTemps));}{PS}
end;
{--------------------------------------------------------------}

procedure ConstruitLesAgites(fig:PfigureGeospace;PourAgiter:TNAChaines;NombreDAAgiter:byte;
					vitesse:real;var ObjetsAgites:ObjetsAagiter;
					var NombreDAgites:byte;Var CASContinu:TCasContinu;
					var IntervalleDeTemps:byte);
var i,j,k,NumObj{l},NumFi,NiveauControle,diviseur1,NBre:byte;
{codage des types d'affectation réel=1, réel dans [0,1]=2 ,réel dans -pi pi = 3
							 entier=4, réel positif=5, réel dans -180 180 = 6suivi de réel dans -90 90 = 7}
		codeErreur:Word;
		NBFI:REELS3;
		favorable:boolean;
		coef:Array40real;
		Valeur1:real;
				{---------------------------------------------------------}

			 function  Temps(cas:byte):longint;
			 var XD,XC,YD,YC:longint;
           dist:real;
              mem:longint;
			 begin
			 (*with fig^ do
			 begin

			 case cas of
				cm_PointLibre,cm_PointMobilesurSegment,cm_PointMobileSurDemiDroite,cm_PointMobileSurDroite:
					begin
					 XD:=Xecra(CR1(i));YD:=Yecra(CR2(i));
					 XC:=Xecra(CR1(Numfi));YC:=Yecra(CR2(Numfi));
					 Dist:=sqrt((XD-XC)*(XD-XC)+(YD-YC)*(YD-YC));
					end;
				cm_PointMobileSurCercle,cm_PointMobileSurArc:
					begin
					dist:={ici l''écart angulaire en rd}-CR3(i)+NBFi[1];
     if (CAsContinu.SensTri[NumObj]) and (dist<0) then dist:=2*pi+dist;
					if(not CasContinu.SensTri[NumObj])and(dist>0) then dist:=-2*pi+dist;
					end;
			 end;{of case}
			 if round((100*Dist)/(Vitesse*CasContinu.Diviseur))>255
			 then temps:=255 else
			 Temps:=round((100*abs(Dist)*180)/(pi*abs(Vitesse)*CasContinu.Diviseur));
			 end;{with fig^}
    *)
			 end;
				{---------------------------------------------------------}
			 procedure ChercheModif(diviseur1,n:byte;var modif:real);
			 var k:byte;
			 begin
				k:=0;
				repeat k:=k+1;
				until k*diviseur1>n;
				modif:=k-1;
			 end;
 {---------------------------------------------------------}
			 procedure PrepareAffectationsCONT(param:byte;NbFi:REELS3;diviseur1:byte);
							 var i,j,numero,decalage,n,coeff:byte;
									 Valreference,modif,modele:real;
							 begin
							 case param of
							 1,5:begin
								For j:=1 to ObjetsAgites[k].NombreCR do
								begin
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
								{if parite then coeff:=0 else coeff:=j-1;}
								For i:= 1 to diviseur1{+coeff} do
								begin
								modif:=-(Valreference-NbFI[j])/(diviseur1{+coeff});
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{réels}
								end;
								ObjetsAgites[k].TailleAFF[j]:=diviseur1{+coeff};
								end;
								end;
        2:begin
								For j:=1 to ObjetsAgites[k].NombreCR do
								begin
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
        modele:=-(Valreference-NbFI[j]);
								For i:= 1 to diviseur1 do
								begin
								modif:=modele/(diviseur1);
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{réels}
								end;
								ObjetsAgites[k].TailleAFF[j]:=diviseur1;
								end;
								end;
        3:begin
								For j:=1 to ObjetsAgites[k].NombreCR do
								begin
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
        modele:=-(Valreference-NbFI[j]);
        if (CAsContinu.SensTri[NumObj]) and (modele<0) then modele:=2*pi+modele;
								if(not CasContinu.SensTri[NumObj])and(modele>0) then modele:=-2*pi+modele;
								For i:= 1 to diviseur1 do
								begin
								modif:=modele/(diviseur1);
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{réels}
								end;
								ObjetsAgites[k].TailleAFF[j]:=diviseur1;
								end;
								end;
								4:For j:=1 to ObjetsAgites[k].NombreCR do
								begin{**}
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
								if (Valreference-NbFi[j]>0)and
								(round(Valreference-NbFi[j])<=diviseur1) then
									begin
									n:=round(Valreference-NbFi[j]);modif:=-1;
									end;
								if (Valreference-NbFi[j]<0)and
								(-round(Valreference-NbFi[j])<=diviseur1) then
									begin
									n:=-round(Valreference-NbFi[j]);modif:=1;
									end;
								{cas diviseur1 trop petit}
								if (Valreference-NbFi[j]>0)and
								(round(Valreference-NbFi[j])>diviseur1) then
									begin
									n:=round(Valreference-NbFi[j]);ChercheModif(diviseur1,n,modif);
									modif:=-modif;
									end;
								if (Valreference-NbFi[j]<0)and
								(-round(Valreference-NbFi[j])>diviseur1) then
									begin
									n:=-round(Valreference-NbFi[j]);ChercheModif(diviseur1,n,modif);
									end;
									{affectation dans le cas ou diviseur1 est trop grand}
								if n<=diviseur1 then
									begin
								ObjetsAgites[k].TailleAFF[j]:=n;
								For i:= 1 to n
								do begin
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{entiers}
								end;
									end;
									{affectation dans le cas ou diviseur1 est trop petit donc
									modif peut-être plus grande que 1}
								if n>diviseur1 then
									begin
								ObjetsAgites[k].TailleAFF[j]:=diviseur1;
								For i:= 1 to diviseur1-1
								do begin
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;
									 end;
								ObjetsAgites[k].TableauAff[j,diviseur1]:=NBfi[j];
									end;
							 end;{**}
        6:begin {résevé aux points sur sphère}
								{For j:=1 to ObjetsAgites[k].NombreCR do}
								begin
        j:=1;
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
        modele:=-(Valreference-NbFI[j]);
        if (CAsContinu.SensTri[NumObj]) and (modele<0) then modele:=2*180+modele;
								if(not CasContinu.SensTri[NumObj])and(modele>0) then modele:=-2*180+modele;
								For i:= 1 to diviseur1 do
								begin
								modif:=modele/(diviseur1);
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{réels}
								end;
								ObjetsAgites[k].TailleAFF[j]:=diviseur1;
								end;
        j:=2;
								numero:=ObjetsAgites[k].numeroOC;
								decalage:=ObjetsAgites[k].TableauCR[j];
								with fig^ do ValReference:=cr[OC[numero].NuCR+decalage];
        modele:=-(Valreference-NbFI[j]);
        if (CAsContinu.SensTri[NumObj]) and (modele<0) then modele:=2*90+modele;
								if(not CasContinu.SensTri[NumObj])and(modele>0) then modele:=-2*90+modele;
								For i:= 1 to diviseur1 do
								begin
								modif:=modele/(diviseur1);
								ObjetsAgites[k].TableauAff[j,i]:=ValReference+(i)*modif;{réels}
								end;
								ObjetsAgites[k].TailleAFF[j]:=diviseur1;
								end;
							 end;{of case}
							 end;
							 {-----------------------------------------}
							 {------------------------------------------}
						procedure PrepareAffectations(param:byte);
							 var i,j:byte;
        {dans ce cas TailleAff[j] transporte le genre de l'affectaion à effectuer :réel ou
        réel dans [0,1] ou réel positif ou entier ou réel dans -pi pi}
							 begin
							 case param of
         1:For j:=1 to ObjetsAgites[k].NombreCR do
           begin {For i:= 1 to NBDAff do}
								   ObjetsAgites[k].TailleAFF[j]:=1;
								end;
							 2:For j:=1 to ObjetsAgites[k].NombreCR do
                begin For i:= 1 to NBDAff do

								ObjetsAgites[k].TailleAFF[j]:=2;
								end;

								3:For j:=1 to ObjetsAgites[k].NombreCR do
                begin For i:= 1 to NBDAff do

								ObjetsAgites[k].TailleAFF[j]:=3;
								end;
								4:For j:=1 to ObjetsAgites[k].NombreCR do
                begin For i:= 1 to NBDAff do
								ObjetsAgites[k].TailleAFF[j]:=4;
                end;
								5:For j:=1 to ObjetsAgites[k].NombreCR do
								begin For i:= 1 to NBDAff do
								ObjetsAgites[k].TailleAFF[j]:=5;
								end;
        6:{réservé aux points sur sphere}
								begin {For i:= 1 to NBDAff do}
								ObjetsAgites[k].TailleAFF[1]:=6;
        ObjetsAgites[k].TailleAFF[2]:=7;
								end;

               end;{of case}
               end;

					{----------------------------------------------------}
begin{µµµ}
	 k:=0;
 begin{***}with fig^ do begin
	With CasContinu do begin
	NiveauControle:=1;
	 For i:=PremOC-1 to NbOC do
   begin{**}
		if (NombreDAAgiter<ToutAgiter) then
  begin
    favorable:=false;j:=1;
		While j<=NombreDAAgiter do
		 begin
			if (nomOC(i)=PourAgiter[j]) then
			begin numObj:=j;{numero dans le tableau des agites PourAgiter}
			j:=NombreDAAgiter+1;favorable:=true;end
			else inc(j);
		 end;
	end;
	 if (nombreDAAgiter=ToutAgiter)or(favorable) then
   begin
     case OC[i].code of
			 cm_PointLibre:begin
					k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=3;
					ObjetsAgites[k].tableauCR[1]:=0;ObjetsAgites[k].tableauCR[2]:=1;
     ObjetsAgites[k].tableauCR[3]:=2;
					{premier et deuxième et troisième réels associés}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NUMfi),NBFI[1],NbFi[2],NBfi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);

					prepareAffectationsCONT(1,NbFi,diviseur{1});
					end else
					prepareAffectations(1);
					end;
    cm_PointMobileDansPlan:begin
					k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=2;
					ObjetsAgites[k].tableauCR[1]:=3;ObjetsAgites[k].tableauCR[2]:=4;
					{ quatrième et cinquième réels associés}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(numFI),NBFI[1],NbFi[2],NBFI[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);

					prepareAffectationsCONT(1,NbFi,diviseur{1});
					end else
					prepareAffectations(1);
					end;
			 cm_VariableReelleLibre:begin
					k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=0;
					{premier réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controleObjetExistant(fig,ge_scalaire,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if codeerreur=0 then
						begin Valeur1:=CR1(NumFi);
						end else
						begin
					CodeErreur:=0;
					controleListeReels(fig,Buts[NumObj],niveauControle,coef,nbRe,codeErreur);
					if codeErreur=0 then
					valeur1:=coef[1];
					end;
					if CodeErreur<>0 then begin continu:=false;exit;end;

					ControleAffectation(fig,i,valeur1,1,1,NBFI[1],NbFi[2],NBFi[3],CodeErreur);
					NBFi[2]:=1;NbFi[3]:=1;
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					prepareAffectationsCONT(1,NbFi,diviseur);
					end else
					prepareAffectations(1);
					end;
			 cm_PointMobileSurSegment,cm_PointMobileSurArc:
				 begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;
					ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;{quatrième réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
     ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(numFI),NBFI[1],NbFi[2],NBFI[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);
					prepareAffectationsCONT(2,NbFi,diviseur);
					end else
					prepareAffectations(2);{réel dans [0,1]}
				 end;
			 cm_PointMobileSurCercle:
				 begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;
					ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;{quatrième réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(numFI),NBFI[1],NbFi[2],NBFI[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);
					prepareAffectationsCONT(3,NbFi,diviseur);
					end else
					prepareAffectations(3);{réel dans -pi pi}
				 end;
    cm_PointLibreSurSphere:begin
					k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=2;
					ObjetsAgites[k].tableauCR[1]:=3;ObjetsAgites[k].tableauCR[2]:=4;
					{ cinquième et quatrième réels associés}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(numFI),NBFI[1],NbFi[2],NBFI[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);

					prepareAffectationsCONT(6,NbFi,diviseur{1});
					end else
					prepareAffectations(6);
					end;
			 cm_VariableReelle,cm_VariableEntiere:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;
					ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;{quatrième réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controleObjetExistant(fig,ge_scalaire,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if codeerreur=0 then
						begin Valeur1:=CR1(NumFi);
						end else
						begin
					CodeErreur:=0;
					controleListeReels(fig,Buts[NumObj],niveauControle,coef,nbRe,codeErreur);
					if codeErreur=0 then
					valeur1:=coef[1];
					end;
					if CodeErreur<>0 then begin continu:=false;exit;end;
     ControleAffectation(fig,i,valeur1,1,1,NBFI[1],NbFi[2],NBFi[3],CodeErreur);
					NBFi[2]:=1;NbFi[3]:=1;
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					prepareAffectationsCONT(2,NbFi,diviseur);
					end else
					prepareAffectations(2);{réel dans [0,1]}
					end;
{Pour les entiers, ce n'est pas bien beau ; mais si l'on agit directement
sur le CR1, ce qui parait plus naturel, il faudrait recalculer le Cr4 qui sert à la construction}
			 cm_PointMobileSurDemiDroite:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;{quatrième réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NumFI),NBFI[1],NbFi[2],NbFi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);

					prepareAffectationsCONT(5,NbFi,diviseur);
					end else
					prepareAffectations(5);{réel positif}
				 end;

			 cm_PointMobileSurDroite:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NumFI),NBFI[1],NbFi[2],NbFi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);
					prepareAffectationsCONT(1,NbFi,diviseur);
					end else
				prepareAffectations(1);{réel}
				 end;

			 cm_pointLibreDansPolygone:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=2;
    ObjetsAgites[k].tableauCR[1]:=3;ObjetsAgites[k].tableauCR[2]:=4;
					{cinquième et quatrième réels associés}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NumFI),NBFI[1],NbFi[2],NbFi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					If (NombreDaAgiter=1)and(vitesse<>0) then
					IntervalleDeTemps:=Temps(OC[i].code);

					prepareAffectationsCONT(2,NbFi,diviseur);
					end else
					prepareAffectations(2);
          {réels dans [0,1], pas terrible mais on ne sait pas dans quoi cela varie}
         end;
			 cm_PointACoordonneesEntieres:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=3;
          ObjetsAgites[k].tableauCR[1]:=3;ObjetsAgites[k].tableauCR[2]:=4;
          ObjetsAgites[k].tableauCR[3]:=5;
					{4,5,6 réels associés}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
     ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NumFI),NBFI[1],NbFi[2],NbFi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;

					prepareAffectationsCONT(4,NbFi,diviseur);
					end else
					prepareAffectations(4);
					{entiers}
				 end;
			 cm_VariableEntiereLibre:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=0;
					{premier réel associé}
					if Continu then
				begin
					codeerreur:=0;
					controleObjetExistant(fig,ge_scalaire,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if codeerreur=0 then
						begin Valeur1:=CR1(NumFi);
						end else
						begin
					CodeErreur:=0;
					controleListeReels(fig,Buts[NumObj],niveauControle,coef,nbRe,codeErreur);
					if codeErreur=0 then
					valeur1:=coef[1];
					end;
					if CodeErreur<>0 then begin continu:=false;exit;end;

					ControleAffectation(fig,i,valeur1,1,1,NBFI[1],NbFi[2],NbFi[3],CodeErreur);
					NBFi[2]:=1;NbFi[3]:=1;
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					prepareAffectationsCONT(4,NbFi,diviseur);
					end else
					prepareAffectations(4);{réel dans [0,1]}
					end;
			 cm_PointAabscisseEntiere:begin k:=k+1;ObjetsAgites[k].NumeroOC:=i;ObjetsAgites[k].NombreCR:=1;
					ObjetsAgites[k].tableauCR[1]:=3;
					{quatrième réel associé}
					if Continu then
					begin
					codeerreur:=0;
					controlePointExistant(fig,Buts[NumObj],NiveauControle,NumFi,CodeErreur);
					if CodeErreur<>0 then begin continu:=false;exit;end;
					ControleAffectation(fig,i,CR1(NumFi),CR2(NumFI),CR3(NumFi),NBFI[1],NbFi[2],NBFi[3],CodeErreur);
					if CodeErreur=Er_AffectationImpossible then
						begin
							Continu:=false;exit;
						end;
					prepareAffectationsCONT(4,NbFi,diviseur);
					end else
					prepareAffectations(4);
          {entiers}
				 end;

		 end;{of case}
		end;
    end;{**}
 end;{de CasContinu}
 end;{de fig^}end;{***}
NombreDAgites:=k;
{if NombreDagites<>NombreDAAgiter then
info('NombreDagites et NombreDAAgiter peuvent être distincts',
'Prévenir AM Serfati SVP');}
end;{µµµ}

{--------------------------------------------------------}
procedure PrepareUneAgitation(fig:PfigureGeospace;var PourAgiter:TNAChaines;var NombreDAAgiter:byte;
					var Ampli:TNALong;var Ens:ByteSet;
					var tendance:TTendance;var pente:pourPente;var alea,Rebond,RebondRef:TAlea);
Type PVarLoc=^TVarLoc;
	TVarLoc=record
		k,l,decalage,NumAG:byte; {codage des types d'affectation réel=1, réel dans [0,1]=2
							 réel dans [a,b]=3, entier=4, réel positif=5}
		a,b,c,d,e,Valreference,modif,XR,NewVal1,NewVal2,angle,p,r:real;
  modifX,modifY,modifZ:real;
  X,Y:integer;
		favorable,suite,estdehors:boolean;
		XE,YE,signe,q:integer;
		diviseur1:TNALong;
		changeDesigne,impossible:byte;
  reel:real;
		end;
var VarLoc:PvarLoc;
		i,j,k:byte;
const epsilon=0.1;
	{---------------------------------------------------------------------}
	function PointDehors(i:byte;var X,Y:integer):boolean;
 var poi:TPoint3D;
	begin
				With fig^ do
				 begin
				 PointDehors:=false;
     if (dehors(cr1(i))or dehors (cr2(i)) or dehors(cr3(i)))
				 then PointDehors:=true
     else
      begin
       poi.x:=XT(cr1(i));Poi.y:=XT(CR2(i));poi.z:=XT(CR3(i));
				   X:=XEcra(poi);
				   Y:=YEcra(poi);
				   if PointHorsecran(X,Y) then
				   PointDehors:=true;
						 end;
     end;
	 end;
	{----------------------------------------------------------------------}
	function ControleDehorsAvecConstruction(i:byte):boolean;
 var X,Y:integer;
	begin
		frigoFigure(fig);
		PrepareMobilite(fig,i);
		ReconstruitPartieMobile(fig);
		ControleDehorsAvecConstruction:=PointDehors(i,X,Y);
		RecupereFrigoLocal(fig);
	end;
	{-----------------------------------------------------------------------}
begin{µµµ}
New(VarLoc);
With VarLoc^ do begin
 For i:=1 to NombreDAAgiter do
 begin
	ChangeDeSigne:=0;estdehors:=false;impossible:=0;
	case Ampli[i] of
	2,3,4,5,6 :diviseur1[i]:=50-(Ampli[i])*5;{40,35,30,25,20}
	7,8:diviseur1[i]:=50-(Ampli[i]+1)*5;{10,5}
	1:diviseur1[i]:=50;
	9:diviseur1[i]:=4;
	10:diviseur1[i]:=3;
	else diviseur1[i]:=2;
	end;{of case}
 end;
 with fig^ do begin
	 For i:=PremOC-1 to NbOC do
	 begin{**}
		favorable:=false;j:=1;
		While j<=NombreDAAgiter do
		 begin
			if (nomOC(i)=PourAgiter[j]) then
			begin signe:=tendance[j,1];
			NumAG:=j;j:=NombreDAAgiter+1;favorable:=true;end
			else inc(j);
		 end;

	 if (favorable) then
	 begin
		 case OC[i].code of

cm_PointLibre:{premier deuxième er troisième réels associés}
{pas de rebond dans ce cas}
							begin ens:=ens+[i];
        (*
								estdehors:=Pointdehors(i,X,Y);
								if estdehors and Rebond[NumAg] then
									Rebond[NumAg]:=false;
								if (not estdehors) and (not REBond[NumAG])and(RebondRef[NumAG])
									then Rebond[NumAg]:=true;
								estdehors:=false;  *)
								signe:=tendance[NUMAG,1];
								p:=ampli[NumAG]/CoefReelsPixels;{p amplitude modif max sur coordonnées dans repère Roxyz}
        j:=0;
								if alea[NumAg] then
								begin
								 signe:=random(2);
									if signe=0 then signe:=-1;
        end;
         repeat r:=random until r<>0;
         modifX:=signe*r*p;
         if alea[NumAg] then
								begin
         signe:=random(2);
									if signe=0 then signe:=-1;
        end;
         repeat r:=random until r<>0;
         modifY:=signe*r*p;
         if alea[NumAg] then
								begin
         signe:=random(2);
									if signe=0 then signe:=-1;
        end;
         repeat r:=random until r<>0;
         modifZ:=signe*r*p;
         cr[OC[i].nucr]:=cr1(i)+modifX;
         cr[OC[i].nucr+1]:=cr2(i)+modifY;
         cr[OC[i].nucr+2]:=cr3(i)+modifZ;

         (*
								 repeat
								 estdehors:=false;inc(j);
									XE:=round(X+signe*sqrt((sqr(Ampli[NumAG])/(1+sqr(pente[NumAG])))));
         YE:=round(Y+pente[NumAG]*(round(XE-X)));
         if (abs(XE-X)<1)or (abs(YE-Y)<1) then
         	begin
          	repeat r:=random(3) until r<>0;
											repeat p:=random until p<>0;
           q:=random(2);if q=0 then r:=p;
      					pente[NumAG]:=(pente[numAG]/abs(pente[NumAG]))*r;estdehors:=true;
          end else
          begin
									if Rebond[NumAg] then
										begin{*}
         	if ((XE<0)or(XE>fig^.LargCadre)or(YE<0)or(YE>fig^.HautCadre))and(round(j/2)<>j/2)then
										begin
           signe:=-signe;tendance[NumAG,1]:=-tendance[NumAG,1];estdehors:=true;
           {ici, on rebondit sur le bord ; on en profite pour changer la pente}
           {réfléchir à comment tirer une pente}
           repeat r:=random(10) until r<>0;
											repeat p:=random until p<>0;
											q:=random(2);
           if q=0 then r:=p;
      					pente[NumAG]:=(pente[numAG]/abs(pente[NumAG]))*r;
										end;
										if ((XE<0)or(XE>fig^.LargCadre)or(YE<0)or(YE>fig^.HautCadre))and(round(j/2)=j/2)then
          begin
           repeat r:=random(10) until r<>0;
											repeat p:=random until p<>0;
           q:=random(2);if q=0 then r:=p;
           q:=random(2);if q=0 then q:=-1;
      					pente[NumAG]:=q*r;
											estdehors:=true;
										end;
										end;{*}
          end;
								 until (not estdehors)or(j>10);
         if (j>10) then begin info('dans PrepareUneAgitation','problème');dispose(varloc);exit;end;
									cr[OC[i].NuCR]:=Xreal(XE);
         cr[OC[i].NuCR+1]:=Yreal(YE);   *)

														end;
   cm_PointMobileDansPlan:{quatrième et cinquième réels associés}
   {si j'ai bien compris ces réels sont des coordonnées dans un repère du plan que je ne maîtrise
   pas ; je suis donc incapable de donner un sens précis à amplitude ; il faudra
    régler l'amplitude en faisant des essais et sans savoir l'impact d'un changement
    du plan......; pas de rebond pour l'instant dans ce cas }

							begin ens:=ens+[i];

								signe:=tendance[NUMAG,1];
								p:=ampli[numAg]/10;{p amplitude modif max sur coordonnées dans repère du plan}
								if alea[NumAg] then
								begin
								 signe:=random(2);
									if signe=0 then signe:=-1;
        end;
         repeat r:=random until r<>0;
         modifX:=signe*r*p;
         if alea[NumAg] then
								begin
         signe:=random(2);
									if signe=0 then signe:=-1;
        end;
         repeat r:=random until r<>0;
         modifY:=signe*r*p;

         cr[OC[i].nucr+3]:=cr4(i)+modifX;
         cr[OC[i].nucr+4]:=cr5(i)+modifY;
  end;
		 cm_VariableReelleLibre:
							begin
							ens:=ens+[i];
							decalage:=0;
							ValReference:=cr[OC[i].NuCR+decalage];
							if alea[NumAg] then begin
															signe:=random(2);
															if signe=0 then signe:=-1;
															end;
							modif:=signe*Valreference/{5}diviseur1[NumAg];
							if abs(Valreference)<epsilon then modif:=3*signe*epsilon;
							cr[OC[i].NuCR+decalage]:=ValReference+modif;
								end;
			 cm_PointMobileSurSegment,
			 cm_VariableReelle{dans un intervalle}:
								begin
								ens:=ens+[i];
								decalage:=3; {quatrième réel associé }
        a:=0;b:=1;estdehors:=false;
								if alea[NumAg] then
								begin
        							ValReference:=cr[OC[i].NuCR+decalage];
               repeat
															modif:=random;
               until (abs(modif-Valreference)<(2.5/diviseur1[numAG]));
               cr[OC[i].NuCR+decalage]:=modif;
         					{	partie retirée retrouvable dans GPAnim}


								end else
        begin
        ValReference:=cr[OC[i].NuCR+decalage];
								modif:=signe*1/{5}diviseur1[NumAg];
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
								cr[OC[i].NuCR+decalage]:=ValReference+modif{réel entre a et b}
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];
									cr[OC[i].NuCR+decalage]:=ValReference-modif;
										end
        end;
								end;
			 cm_PointMobileSurArc,cm_PointMobileSurCercle:
								begin
								ens:=ens+[i];
								decalage:=3; {quatrième réel associé}
								if (OC[i].code=cm_PointMobileSurArc)
								 then begin a:=0;b:=1;angle:=abs(CR[OC[AN1(i)].nuCR+10]);end;
								if OC[i].code=cm_PointMobileSurCercle then begin angle:=1;a:=-10000;b:=10000;end;
        ValReference:=cr[OC[i].NuCR+decalage];
								if alea[NumAg] then
								begin
    if (OC[i].code=cm_PointMobileSurArc)then
    	begin
               repeat
															modif:=random;
               until (abs(modif-Valreference)<(pi*(2*ampli[numAG]/angle)/180));
               cr[OC[i].NuCR+decalage]:=modif;
    	end;
    if (OC[i].code=cm_PointMobileSurCercle)then
    	begin
       repeat
							 modif:=6.28*random-3.14;
        until (abs(modif-Valreference)<(pi*(2*ampli[numAG]/angle)/180));
        cr[OC[i].NuCR+decalage]:=modif;
    	end;
								end else
        begin
        ValReference:=cr[OC[i].NuCR+decalage];
								modif:=signe*pi*(ampli[numAG]/angle)/180;
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
         begin
								  cr[OC[i].NuCR+decalage]:=ValReference+modif;{réel entre a et b}
          e:=ValReference+modif;
           if (OC[i].code=cm_PointMobileSurCercle)and((e>pi)or(e<-pi))then
            begin
             repeat
              if e>pi then e:=e-2*pi;
              if e<-pi then e:=e+2*pi;
             until (e<=pi)and(e>=-pi);
             cr[OC[i].NuCR+decalage]:=e;
            end;
         end
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];cr[OC[i].NuCR+decalage]:=ValReference-modif;
										end
        end;
								end;
			 cm_VariableEntiere:{dans un intervalle}
							 	begin
								ens:=ens+[i];
								decalage:=3;
        With OC[i] do begin a:=cr2(i);b:=cr3(i);end;
        ValReference:=cr[OC[i].NuCR+decalage];
								if alea[NumAg] then
															begin
               repeat
															modif:=random;
               until (abs(modif-Valreference)<2*(Ampli[numAG])/(b-a));
               cr[OC[i].NuCR+decalage]:=modif;
															end else
        begin
								modif:=signe*Ampli[NumAG]/(b-a);
								a:=0;b:=1;
								ValReference:=cr[OC[i].NuCR+decalage];
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
								cr[OC[i].NuCR+decalage]:=ValReference+modif{entier entre a et b}
								else
									begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];cr[OC[i].NuCR+decalage]:=ValReference-modif;
									end;
        end;
							 end;
			 cm_PointMobileSurDemiDroite:
								begin ens:=ens+[i];
								decalage:=3;
								ChangeDeSigne:=0;
								estdehors:=PointDehors(i,X,Y);
								if estdehors and Rebond[NumAg] then
									Rebond[NumAg]:=false;
								if (not estdehors) and (not REBond[NumAG])and(RebondRef[NumAG])
									then Rebond[NumAg]:=true;
								estdehors:=false;
								ValReference:=cr[OC[i].NuCR+decalage];
								l:=an1(i);k:=an2(i);a:=normeN(l,k);
								if alea[NumAg] then
								Begin
															signe:=random(2);
															if signe=0 then signe:=-1;
               modif:=diviseur1[numAG]*random;
               if modif=0 then modif:=diviseur1[numAG]*0.75;
								   				modif:=(1/a)*(5/modif);
               repeat
               if valreference+signe*modif>=0 then
														cr[OC[i].NuCR+decalage]:=valreference+signe*modif else
														begin
											ChangeDeSigne:=ChangeDeSigne+1;signe:=-signe;
											cr[OC[i].NuCR+decalage]:=ValReference+signe*modif;
														end;
              if rebond[numAg] then
										begin
											estdehors:=ControleDehorsAvecConstruction(i);
											if estdehors then
												begin
            modif:=diviseur1[numAG]*random;signe:=-signe;
               if modif=0 then modif:=diviseur1[numAG]*0.75;
								   				modif:=(1/a)*(5/modif);
            end;
            end;
            until(not estdehors);
								End else
        Begin
								modif:=(1/a)*(5/diviseur1[NumAg]);
								k:=0;
								repeat
									if valreference+signe*modif>=0 then
									cr[OC[i].NuCR+decalage]:=valreference+signe*modif else
										begin
											tendance[NumAG,1]:=-tendance[NUMAG,1];
											ChangeDeSigne:=ChangeDeSigne+1;signe:=-signe;
											cr[OC[i].NuCR+decalage]:=ValReference+signe*modif;
										end;
										inc(k);
									if rebond[numAg] then
										begin
											estdehors:=ControleDehorsAvecConstruction(i);
											if estdehors then
												begin
													if ChangeDeSigne=0 then
														begin
															ChangeDeSigne:=ChangeDeSigne+1;signe:=-signe;
															tendance[NumAG,1]:=-tendance[NUMAG,1];
               modif:=diviseur1[numAG]*random;
               if modif=0 then modif:=diviseur1[numAG]*0.75;
								   				modif:=(1/a)*(5/modif);
														end else
														begin
															modif:=Modif/2;signe:=-signe;changeDeSigne:=0;
														end;
												end;
										end;
								until (not estdehors)or (k>10);
								if estdehors then 	cr[OC[i].NuCR+decalage]:=0.5;
								End;
        end;
			 cm_PointMobileSurDroite:
								begin ens:=ens+[i];
								decalage:=3;
								ChangeDeSigne:=0;
								estdehors:=PointDehors(i,X,Y);
								if estdehors and Rebond[NumAg] then
									Rebond[NumAg]:=false;
								if (not estdehors) and (not REBond[NumAG])and(RebondRef[NumAG])
									then Rebond[NumAg]:=true;
								estdehors:=false;
								ValReference:=cr[OC[i].NuCR+decalage];
								l:=an1(i);k:=an2(i);a:=normeN(l,k);

								if alea[NumAg] then
								Begin
				     modif:=2*diviseur1[numAG]*random-(diviseur1[NumAG]);
         if modif=0 then modif:=diviseur1[numAG]*0.75;
									modif:=(1/a)*(5/modif);estdehors:=false;
         repeat
         cr[OC[i].NuCR+decalage]:=valreference+modif;
         if rebond[numAg] then
										begin
											estdehors:=ControleDehorsAvecConstruction(i);
											if estdehors then
												begin
            modif:=2*diviseur1[numAG]*random-(diviseur1[NumAG]);
            if modif=0 then modif:=diviseur1[numAG]*0.75;
								   	modif:=(1/a)*(5/modif);
												end;
            end;
            until not estdehors;
											End else
        begin
								modif:=(1/a)*(5/diviseur1[NumAg]);
								k:=0;
								repeat
									cr[OC[i].NuCR+decalage]:=valreference+signe*modif;
									inc(k);
										if rebond[numAg] then
										begin
											estdehors:=ControleDehorsAvecConstruction(i);
											if estdehors then
												begin
													if ChangeDeSigne=0 then
														begin
															ChangeDeSigne:=ChangeDeSigne+1;signe:=-signe;
															tendance[NumAG,1]:=-tendance[NUMAG,1];
               modif:=diviseur1[numAG]*random;
               if modif=0 then modif:=diviseur1[numAG]*0.75;
								   				modif:=(1/a)*(5/modif);
														end else
														begin
															modif:=Modif/2;signe:=-signe;changeDeSigne:=0;
														end;
												end;
										end;
								until (not estdehors)or(k>10);
								if estdehors then 	cr[OC[i].NuCR+decalage]:=0.5;
								end;
        end;

	cm_pointLibreDansPolygone:
					{quatrième et cinquième réels associés}
								begin ens:=ens+[i];
        	if alea[NumAg] then begin
														cr[OC[i].NuCR+3]:=random;
              cr[OC[i].NuCR+4]:=random;
															end else
        begin
          a:=0;b:=1;ValReference:=cr[OC[i].NuCR+3];
								modif:=signe*1/{5}diviseur1[NumAg];
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
								cr[OC[i].NuCR+3]:=ValReference+modif{réel entre a et b}
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];
									cr[OC[i].NuCR+3]:=ValReference-modif;
										end;
          ValReference:=cr[OC[i].NuCR+4];
								modif:=signe*1/{5}diviseur1[NumAg];
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
								cr[OC[i].NuCR+4]:=ValReference+modif{réel entre a et b}
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];
									cr[OC[i].NuCR+4]:=ValReference-modif;
										end
								end;
        end;
cm_PointLibreSurSphere:
								begin {**}
								ens:=ens+[i];
								decalage:=3; {quatrième réel associé}
								a:=-180;b:=180;
        ValReference:=CR[OC[i].NUCR+decalage];
								if alea[NumAg] then
    	begin
       repeat
							 modif:=360*random-180;ValReference:=CR[OC[i].NUCR+3];
        until (abs(modif-Valreference))<(2*ampli[numAG]);
        cr[OC[i].NuCR+3]:=modif;
        repeat
							 modif:=180*random-90;ValReference:=CR[OC[i].NUCR+4];
        until (abs(modif-Valreference))<(2*ampli[numAG]);
        cr[OC[i].NuCR+4]:=modif;
								end else
        begin {pas aléatoire}
        ValReference:=cr[OC[i].NuCR+3];a:=-180;b:=180;
								modif:=signe*(ampli[numAG]);
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
         begin
								  cr[OC[i].NuCR+decalage]:=ValReference+modif;{réel entre a et b}
          e:=ValReference+modif;
           if ((e>180)or(e<-180))then
            begin
             repeat
              if e>180 then e:=e-2*180;
              if e<-180 then e:=e+2*180;
             until (e<=180)and(e>=-180);
             cr[OC[i].NuCR+decalage]:=e;
            end;
         end
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];cr[OC[i].NuCR+decalage]:=ValReference-modif;
        end;
        decalage:=4; {cinquième réel associé}
								a:=-90;b:=90;
        ValReference:=cr[OC[i].NuCR+decalage];
								modif:=signe*(ampli[numAG]);
								if (ValReference+modif<=b)and (ValReference+modif>=a) then
         begin
								  cr[OC[i].NuCR+decalage]:=ValReference+modif;{réel entre a et b}
          e:=ValReference+modif;
           if ((e>90)or(e<-90))then
            begin
             repeat
              if e>90 then e:=e-2*90;
              if e<-90 then e:=e+2*90;
             until (e<=90)and(e>=-90);
             cr[OC[i].NuCR+decalage]:=e;
            end;
         end
								else
										begin
									tendance[NumAG,1]:=-tendance[NUMAG,1];cr[OC[i].NuCR+decalage]:=ValReference-modif;
										end;
          end; {pas aléatoire}
        end;{**}


			 cm_PointACoordonneesEntieres,cm_PointaAbscisseEntiere:
				{troisième et quatrième réels associés oU premier}
								begin
								ens:=ens+[i];
								ChangeDeSigne:=0;Impossible:=0;
								estdehors:=PointDehors(i,X,Y);
								if estdehors and Rebond[NumAg] then
									Rebond[NumAg]:=false;
								if (not estdehors) and (not REBond[NumAG])and(RebondRef[NumAG])
									then Rebond[NumAg]:=true;
								estdehors:=false;
								if (OC[i].code=cm_PointaAbscisseEntiere) then decalage:=3;
								if (OC[i].code=cm_PointACoordonneesEntieres) then decalage:=random(3)+3;
								{For }j:=1;{ to k do}
							{begin}{*}
							{	if (OC[i].code=cm_PointACoordonneesEntieres) then decalage:=j+1;}
								ValReference:=cr[OC[i].NuCR+decalage];
								signe:=tendance[NuMAG,j];
								if alea[NumAg] then begin
															signe:=random(2);
															if signe=0 then signe:=-1;
															end;
								modif:=Ampli[NumAG];
								repeat
								estdehors:=false;
									cr[OC[i].NuCR+decalage]:=valreference+signe*modif;
										if rebond[numAg] then
										begin
											estdehors:=ControleDehorsAvecConstruction(i);
											if estdehors then
												begin
													if ChangeDeSigne=0 then
														begin
															ChangeDeSigne:=ChangeDeSigne+1;signe:=-signe;
															tendance[NumAG,j]:=-tendance[NUMAG,j];
														end else
														begin
															modif:=round(Modif/2);signe:=-signe;changeDeSigne:=0;
															impossible:=Impossible+1;
														end;
												end;
										end;
								until (not estdehors) or (Impossible>20);
							{end;}{*}
								end;
					{réels dans [0,1]}
 cm_VariableEntiereLibre:
				{troisième et quatrième réels associés oU premier}
								begin
								ens:=ens+[i];decalage:=0;
								ValReference:=cr[OC[i].NuCR+decalage];
								signe:=tendance[NuMAG,j];
								if alea[NumAg] then begin
															signe:=random(2);
															if signe=0 then signe:=-1;
															end;
								modif:=signe*Ampli[NumAG];
								cr[OC[i].NuCR+decalage]:=ValReference+modif;
								end;

		 end;{of case}
		end;
		end;{**}

 end;
 end;
 dispose(VarLoc);
end;{µµµ}
{-----------------------------------------------}
procedure CalculeNombreDaAgiter(fig:PfigureGeospace;PasAgites:shortString;var PourAgiter:TNAChaines;
					var NombreDAAgiter:byte);
var i:byte;
EnsPasAgites:byteset;
uneDonnee:string;
	begin
	with fig^ do begin
 EnsPasAgites:=[];
 if PAsAgites<>'' then
 	begin
   i:=0;
			repeat UneDonnee:=IsoleDonnee(pasAgites);
   if numOcSelonNomAvecVec(UneDonnee)<>0 then
   	begin
    inc(i);
			 EnsPasAgites:=EnsPasAgites+[numOcSelonNomAvecVec(UneDonnee)];
    end;
			until PasAgites='';
  end;
	NombreDAAgiter:=0;
	 For i:=PremOC-1 to NbOC do
	 begin{**}
    if not (i in EnsPasAgites) then
    begin
			 case OC[i].code of
			 cm_PointLibre,cm_PointMobileDansPlan,cm_VariableReelleLibre,
			 cm_PointMobileSurSegment,cm_PointMobileSurArc,cm_PointMobileSurCercle,
			 cm_VariableReelle,cm_VariableEntiere,
			 cm_PointMobileSurDemiDroite,
			 cm_PointMobileSurDroite,
			cm_PointaAbscisseEntiere,
			 cm_PointACoordonneesEntieres,cm_VariableEntiereLibre,
			cm_pointLibreDansPolygone,cm_PointLibreSurSphere:
			 begin NombreDAAgiter:=NombreDAAgiter+1;
			 if nombreDAAgiter<=NA then
			 PourAgiter[NombreDAAgiter]:=NOMOC(i) else
			 begin NombreDAAgiter:=NA;exit;end;
			 end;
			 end;{of case}
    end;{i n'est pas un numéro à ne pas agiter}
		end;{**}
							end;
		end;
{---------------------------------------------}
procedure DonneesButs(fig:PfigureGeospace;Agitees:shortString;
					var PourAgiter:TNAChaines;
					var NombreDAAgiter:byte);
var i:byte;
		Unedonnee:string;

begin with Fig^ do begin
i:=0;
repeat UneDonnee:=IsoleDonnee(Agitees);inc(i);
if (UneDonnee='') then begin NombreDAAgiter:=ToutAgiter;exit;end;
if i<=NA then
PourAgiter[i]:=UneDonnee else begin agitees:='';i:=NA;end;
until agitees='';
NombreDAAgiter:=i;

end;{fig}
end;
{---------------------------------------------}
procedure DonneesAgitees(fig:PfigureGeospace;Agitees:shortString;
					var PourAgiter:TNAChaines;
					var NombreDAAgiter:byte);
var i,j,num:byte;
		Unedonnee:string;
		PourAgiterProv:TNAchaines;
begin with Fig^ do begin
i:=0;
repeat UneDonnee:=IsoleDonnee(Agitees);inc(i);
if (UneDonnee='') then begin NombreDAAgiter:=ToutAgiter;exit;end;
if i<=NA then
PourAgiterProv[i]:=UneDonnee else begin agitees:='';i:=NA;end;
until agitees='';
NombreDAAgiter:=i;num:=1;
For i:=PremOC-1 to NBOC do
	begin
		for j:=1 to NombreDAAgiter do
			begin
				if (NomOC(i)=PourAgiterProv[j])and(Oc[i].code in EnsLibres)then
					begin
						PourAgiter[num]:=PourAgiterProv[j];inc(num);
					end;
			end;
	end;
	NombreDAAgiter:=num-1;
end;{fig}
end;
{---------------------------------------------------------------}
procedure AnimFig(fig:PfigureGeospace;Parametres:PAgit;var Resultat:PBoolRes);
Type PVarLoc=^TVarLoc;
	TVarLoc=record
  CasContinu:TCasContinu;
  	ObjetsAgites:ObjetsAAgiter;
		agitees:shortString;
  pente:pourPente;
		liste:array250byte;
		codeErreur:word;
		NombreDAgites,k,NombreDAAgiter,NiveauControle,NBObj,NBcoef,q,numero:byte;
  decalage,temps:byte;
		ens:ByteSet;
		signe:shortInt;
		PourAgiter:tNAChaines;
		tendance:TTendance;
		RebondRef:Talea;
  p,r,newval:real;
		end;
var VarLoc:PVarLoc;
		i:byte;
  {--------------------------------------------------------}
		procedure affecte;
  var i,j:byte;
  reel:real;
  wo:shortint;
		begin
		with VarLoc^do begin
  for i:=1 to NombreDAgites do begin
  for j:=1 to ObjetsAgites[i].nombreCR do
  begin
		numero:=ObjetsAgites[i].numeroOC;
  decalage:=ObjetsAgites[i].TableauCR[j];
  reel:=random;
	case ObjetsAgites[i].TailleAFF[j] of
 1:begin newval:=100*reel-50;end;  {réel entre -50 et 50}
 2:newval:=reel;{réel entre 0 et 1}
 3:begin newval:=pi*2*reel-pi;end;
 5:begin newval:=50*reel;end;{réel positif entre 0 et 50}
 4:begin wo:=random(100);newval:=wo-50{;info(chaine(newval),'')};end;{entier entre -50 et 50}
 6:begin newval:=360*reel-180;end;  {réel entre -180 et 180}
 7:begin newval:=180*reel-90;end;  {réel entre -90 et 90}
 end;{of case}
    with fig^ do cr[OC[numero].NuCR+decalage]:=newVal;
  end;end;
		end;end;
{-------------------------------------------------------}

begin
New(VarLoc);
with VarLoc^ do begin
With Parametres^ do begin
With Resultat^do begin
RebondRef:=REbond;
DonneesAgitees(fig,Agites,PourAgiter,NombreDAAgiter);
if NombreDAAgiter=ToutAgiter then
	begin
	CalculeNombreDaAgiter(fig,PasAgites,PourAgiter,NombreDAAgiter);
	For i:=2 to NombreDAAgiter do
		begin
			Alea[i]:=alea[1];Amplitude[i]:=Amplitude[1];Rebond[i]:=Rebond[1];
		end;
	end;
 if not Proximite then
begin
CasContinu.Continu:=false;temps:=intervalledetemps;
ConstruitLesAgites(fig,PourAgiter,NombreDAAgiter,Vitesse,ObjetsAgites,NombreDAgites,CasContinu,Temps);{randomize;}
intervalledetemps:=temps;
ens:=[];
for i:=1 to NombreDAgites do Ens:=Ens+[objetsAgites[i].numeroOC];
end;
				 For i:=1 to NombreDAAgiter do
					begin
						signe:=random(2);
						if signe=0 then signe:=-1;
						tendance[i,1]:=signe;
					end;

				 For i:=1 to NombreDAAgiter do
				 begin
					signe:=random(2);
					if signe=0 then signe:=-1;
					tendance[i,2]:=signe;
				 END;
     For i:=1 to NombreDAAgiter do
					begin
						signe:=random(2);
						if signe=0 then signe:=-1;
    						repeat r:=random(10)until r<>0;
    {réfléchir à comment tirer une pente}

											repeat p:=random until p<>0;
											q:=random(2);
           if q=0 then r:=p;
      pente[i]:=signe*r;
					end;
	{stockage de la position initiale}
 if nombreDAAgiter<>0 then
	begin
	with PositionParticuliere do
		begin
	EnsNumeros:=[];VientDeStocke:=false;
	Agitees:=PourAgiter[1];niveauControle:=1;
	for i:=2 to NombreDAAgiter do Agitees:=Agitees+' '+PourAgiter[i];
	CodeErreur:=0;
	ControleListeLibres(fig,Agitees,niveauControle,liste,Nbobj,CodeErreur);
	For i:=1 to NombreDAAgiter do EnsNumeros:=EnsNumeros+[Liste[i]];
	NbreNumeros:=NbObj;
	litCoef(fig,EnsNumeros,LesCR,NbreCR);
		end;
	end;
{fin du stockage}
k:=0;
	repeat
 if proximite then
 begin
 Ens:=[];
		PrepareUneAgitation(fig,PourAgiter,NombreDAAgiter,Amplitude,Ens,tendance,pente,alea,Rebond,RebondRef);
		if visible then
				 reconstruitEtRedessineAvecDescendants(fig,ens)
				 else
				 begin
					completeAvecDescendants(fig,ens);
					for i:=PremOC-1 to fig^.NbOC do if i in ens then construitObjet(fig,i);
				 end;

		k:=k+1;
  end;{prox}
  if (not proximite)and (ens<>[])then
  begin
   k:=k+1;
				 affecte;
     if visible then
				 reconstruitEtRedessineAvecDescendants(fig,ens)
				 else
				 begin
					completeAvecDescendants(fig,ens);
					for i:=PremOC-1 to fig^.NbOC do if i in ens then construitObjet(fig,i);
				 end;
  end;{not prox}
  {Pour ML}if (not proximite)and (ens=[])then
  begin
  k:=NbAffectation;
  end;{Pour ML}
  if (intervalleDeTemps<>0) then temporisation(IntervalleDeTemps);
	until( k>=NBAffectation);
end;
end;
end;{VarLoc}
dispose (VarLoc);
end;
{--------------------------------------------------------}
{--------------------------------------------------------------------}
 Procedure AnimFigJQFi(Fig:PfigureGeospace;Parametres:PAgit;
					 var Resultat:PBoolRes);
Type PVarLoc=^TVarLoc;

	TVarLoc=record
		agitees:shortString;
		CasContinu:TCasContinu;
		PourAgiter:TNAChaines;
		NumObj,NumFi,k,l,NbRE,n,NombreDeButs,NombreDAAgiter,NombredAgites,r,p,q,numero,decalage:byte;
		NiveauControle,NBObj,NBcoef:byte;
		liste:array250byte;
		codeErreur:word;
		NbFi:REELS3;
		Tab:Array40real;
		ObjetsAgites:ObjetsAagiter;
		a,b,Newval:real;
		Ens:byteSet;
		{Sortie:TAlea;}
		{ONSORT:boolean;}
		end;
Var VarLoc:PVarLoc;
		i:byte;

   {--------------------------------------------------------}
  procedure affecte(k:byte);
  var i,j,NombCR:byte;
  reel:real;
  bool1,bool2:boolean;
		begin
		with VarLoc^do begin
  for i:=1 to NombreDAgites do begin
  bool1:=false;bool2:=false;NombCR:=ObjetsAgites[i].nombreCR;
  for j:=1 to NombCR do
  begin
  if k<=ObjetsAgites[i].tailleAFF[j] then
    begin
		 numero:=ObjetsAgites[i].numeroOC;
     decalage:=ObjetsAgites[i].TableauCR[j];
     newVal:=ObjetsAgites[i].TableauAFF[j,k];
     with fig^ do cr[OC[numero].NuCR+decalage]:=newVal;
    end
    else
				if (((NombCR=3) and (bool1) and (bool2))or((NombCR=2)and bool1) or (NombCR=1))
				then ens:=ens-[objetsAgites[i].numeroOC] else
				if  not bool1 then bool1:=true else if not bool2 then bool2:=true;
  end;end;
		end;end;
		{------------------------------------------------------}
	{-----------------------------------------------------}
begin
	New(VarLoc);
	With VarLoc^ do begin
		With Parametres^ do begin
			With CasContinu do begin
				With Resultat^do begin
    if NbAffectation>50 then NBAffectation:=50;
{repérage des agités}k:=0;TestReussi:=true;
		DonneesAgitees(fig,Agites,PourAgiter,NombreDAAgiter);
		DonneesButs(fig,FI,Buts,NombreDeButs);
		if (NombreDAAgiter=ToutAgiter)or(NombreDAAgiter<>NombreDeButs) then
		 begin
   {info('Nombre d''objets libres différent du nombre de positions finales.','Animation impossible');}
			dispose(VarLoc);TestReussi:=false;exit;end;
  if (NbAffectation<=0)or(NbAffectation>255) then
		 begin
   {info('Le nombre de positions intermédiaires doit être entre 0, exclu, et 255.','Animation impossible');}
			dispose(VarLoc);TestReussi:=false;exit;end;
		Continu:=true;Diviseur:=NBaffectation;SensTri:=SensTrigo;
		{stockage de la position initiale}
 if nombreDAAgiter<>0 then
	begin
	with PositionParticuliere do
		begin
	EnsNumeros:=[];VientDeStocke:=false;
	Agitees:=PourAgiter[1];niveauControle:=1;
	for i:=2 to NombreDAAgiter do Agitees:=Agitees+' '+PourAgiter[i];
	CodeErreur:=0;
	ControleListeLibres(fig,Agitees,niveauControle,liste,Nbobj,CodeErreur);
	For i:=1 to NombreDAAgiter do EnsNumeros:=EnsNumeros+[Liste[i]];
	NbreNumeros:=NbObj;
	litCoef(fig,EnsNumeros,LesCR,NbreCR);
		end;
	end;
{fin du stockage}
		ConstruitLesAgites(fig,PourAgiter,NombreDAAgiter,Vitesse,ObjetsAgites,NombreDAgites,CasContinu,IntervalleDeTemps);
		if not continu then  begin info('Position finale incompatible avec le type d''objet libre.','Animation impossible');
    dispose(VarLoc);TestReussi:=false;exit;end;
    parametres^.intervalledetemps:=intervalledetemps;
		ens:=[];
		for i:=1 to NombreDAgites do {begin} Ens:=Ens+[objetsAgites[i].numeroOC];

			repeat
			k:=k+1;


				affecte(k);
				if visible then
				 reconstruitEtRedessineAvecDescendants(fig,ens)
				 else
				 begin
					completeAvecDescendants(fig,ens);
					for i:=PremOC-1 to fig^.NbOC do if i in ens then construitObjet(fig,i);
				 end;
				if (intervalleDeTemps<>0) then begin
				Temporisation(IntervalleDetemps);end;


			until (k>=NbAffectation)or (ens=[]);
				end;{Resultat}
			end;{CasContinu}
		end;{parametres}
	end;{VarLoc};dispose(VarLoc);
end;
{-------------------------------------------------------------}
(*
Procedure PrepareAtteintPosition(fig:PfigureGeospace;var resultat:PboolRes);
{cette procédure nettoie la PositionParticuliere récupérée par Stocke pour
une utilisation dans AtteintPosition}
Type PVarLoc=^TVarLoc;
	TVarLoc=record
		NumCR:byte;
		end;
Var VarLoc:PVarLoc;
		i,j:byte;

begin
	New(VarLoc);
	With VarLoc^do
		begin
		 With Fig^ do begin with Resultat^do begin with PositionParticuliere do
			begin
				NumCR:=1;
				For i:=PremOC-1 to NBOC do
				BEGIN
				if (i in EnsNumeros)and not(OC[i].code in EnsLibres) then
					begin
						EnsNumeros:=EnsNumeros-[i];NbreNumeros:=NbreNumeros-1;
						NbreCr:=NbreCR-OC[i].NoCR;
						For j:=NumCR to NbreCR do LesCr[j]:=LesCr[j+Oc[i].NoCR];
					end;
				if (i in EnsNumeros) and (OC[i].code in EnsLibres) then

					case OC[i].code of
						cm_PointLibre:begin
						numcr:=numCR+2;{on conserve le 1 et le 2}
						{nettoyage de la fin}
						NbreCr:=NbreCR-(Oc[i].NoCR-2);
						For j:=NumCR to Nbrecr do LesCr[j]:=LesCr[j+Oc[i].NoCR-2];
						{fin de la fin}
						end;
						cm_PointAcoordonneesEntieres,cm_PointDansCadre:begin
						{nettoyage du début}
						Nbrecr:=NbrecR-2;
						For j:=NumCR to NbreCr do LesCr[j]:=LesCr[j+2];
						{fin du début}
						numcr:=numCR+2;{on conserve le 3 et le 4}
						{nettoyage de la fin}
						NbreCr:=NbreCR-(Oc[i].NoCR-4);
						For j:=NumCR to Nbrecr do LesCr[j]:=LesCr[j+Oc[i].NoCR-4];
						{fin de la fin}
						end;
						cm_PointMobileSurSegment,cm_PointMobileSurDroite,cm_PointMobileSurDemiDroite,
						cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointAabscisseEntiere:
						begin
						{nettoyage du début}
						Nbrecr:=NbrecR-2;
						For j:=NumCR to NbreCr do LesCr[j]:=LesCr[j+2];
						{fin du début}
						numcr:=numCr+1;{on conserve le 3}
						{nettoyage de la fin}
						NbreCr:=NbreCR-(Oc[i].NoCR-3);
						For j:=NumCR to Nbrecr do LesCr[j]:=LesCr[j+Oc[i].NoCR-3];
						{fin de la fin}
						end;
						cm_VariableEntiere,cm_VariableReelle:
						begin
						{nettoyage du début}
						NbreCr:=NbrecR-3;
						For j:=NumCR to NbreCr do LesCr[j]:=LesCr[j+3];
						{fin du début}
						numCr:=NumCR+1;{on conserve le 4}
						{nettoyage de la fin}
						NbreCr:=NbreCR-(Oc[i].NoCR-4);
						For j:=NumCR to Nbrecr do LesCr[j]:=LesCr[j+Oc[i].NoCR-4];
						{fin de la fin}
						end;
						cm_VariableEntiereLibre,cm_VariableReelleLibre:
						begin
						numcr:=numCR+1;
						{nettoyage de la fin}
						NbreCr:=NbreCR-(Oc[i].NoCR-1);
						For j:=NumCR to Nbrecr do LesCr[j]:=LesCr[j+Oc[i].NoCR-1];
						{fin de la fin}
						end;
					end;{of case}
				END;
			end;end;end;{Position, Resultat, fig}
		end;{VarLoc}
	dispose(VarLoc);
end;
*)
{------------------------------------------------------------}
Procedure AtteintPosition(fig:PfigureGeospace;Parametres:PAgit;var Resultat:PBoolRes);
Type PVarLoc=^TVarLoc;
	TVarLoc=record
		PositionInitiale:TPosition;
		LesPositionsIntermediaires:TPositionsIntermediaires;
		end;
Var VarLoc:PVarLoc;
		i:byte;
{--------------------------------------------------------}
Procedure CreePositionsIntermediaires(PositionParticuliere,PositionInitiale:Tposition;NBAffect:byte;
						var LesPositionsIntermediaires:TPositionsIntermediaires);
var i,j:byte;
		Ecart:array40real;
begin
	for i:=1 to PositionParticuliere.NBreCR do
		begin
			Ecart[i]:=(PositionParticuliere.LesCR[i]-PositionInitiale.LesCR[i])/NBAffect;
		end;
	for i:=1 to NbAffect do
		begin
			For j:=1 to PositionParticuliere.NbreCR do
				begin
					LesPositionsIntermediaires[i,j]:=PositionInitiale.LesCR[j]+Ecart[j]*i;
				end;
		end;
end;
{----------------------------------------------------------}
begin
	New(VarLoc);
	With VarLoc^ do
		begin
			With Resultat^ do
			begin
   if PositionParticuliere.VientDeStocke then
    begin
     info('situation anormale','contacter AM Serfati, SVP');dispose(VarLoc);exit;
    end;
			{if PositionParticuliere.VientDeStocke then PrepareAtteintPosition(fig,Resultat);}
			with Parametres^do
				begin
					with positionParticuliere do
						begin
						 PositionInitiale.EnsNumeros:=EnsNumeros;PositionInitiale.PremierCoup:=PremierCoup;
						 PositionInitiale.VientDeStocke:=false;
						 PositionInitiale.LesCR:=LesCR;
						 PositionInitiale.NbreNumeros:=NbreNumeros;
						 PositionInitiale.NbreCR:=NBreCR;
						 if EnsNumeros<>[] then
						 litCoef(fig,EnsNumeros,PositionInitiale.LesCR,PositionInitiale.NbreCR)
						 else begin dispose(VarLoc);exit;end;
						 if (PremierCoup or not visible) then
						 begin
						 agite(fig,EnsNumeros,LesCR,Visible)
						 end
						 else
						 begin{non premiercoup et visible}
							CreePositionsIntermediaires(positionParticuliere,PositionInitiale,NbAffectation,LesPOsitionsIntermediaires);
							for i:=1 to NbAffectation do
								begin
									Agite(fig,EnsNumeros,LesPositionsIntermediaires[i],true);
									if (intervalleDeTemps<>0) then begin
									Temporisation(IntervalleDetemps);end;
								end;
						 end;{non premiercoup}
		PositionParticuliere.LesCR:=PositionInitiale.LesCR;
				end;
			end;
		end;{positionParticuliere,parametres,resultat}
	end;{VarLoc}; dispose(VarLoc);
end;
{____________________________________________________________________________}
begin
end.
