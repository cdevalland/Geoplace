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
{PS le 05-01-2003 pour l'utilisation systématique de
expformColExpColTxtTypExpTypTxtTaille qui sauve les DC
dans les écritures dans fenêtres}
{PS le 07-03-2001 pour le pré-traitement des ensembles
SH 1 avril 99}
{31 mai 99;16 sept 99}
{SH 9 janv 00: codage RC par ¶
SH 29 mars 00, accolade dans ExpformTexte
PS le 11-01-2001 pour couleurs RVB
SH 16-01-02
6-05-02; Chirac est élu par 80% des voix, mais pas la mienne
09-05-02 PS procedure copieDessinTexte
12-05-02 PS déplacement de copieDessinTexte dans GPatome pour que desexp reste en bout de chaine
parce qu'il est utilisé par fenexpr qui gère l'initialisation
de la table des variables partagees et qui doit être initialisée
avant les units qui l'utilisent, et qui donc ne doit pas utiliser des units
qui l'utilisent, même indirectement}
{$F+}
Unit Desexp;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

Interface
 Uses Arbana,Partiesr,LCLIntf, LCLType, LMessages,Destext,BaseType,BaseProc,SysUtils, Types, WinCompat, SurfaceDessin;

procedure expformTexte(DC:TSurfaceDessin;texte:Pchar;ht,vt:real);export;
{procedure ExpForm(DC:TSurfaceDessin;m:string;ht,vt:real);export;}
procedure ExpFormColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;m:string;ht,vt:real;var
					ColExp,ColTxt:integer;var TypExp,TypTxt:FontType;Taille:FontTaille);export;
procedure GEexpformTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					TypExp:FontType;colExp:integer);
{procedure ExpFormTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					var TypExp:FontType;var colExp:integer);export;}
procedure expformTexteColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;texte:Pchar;ht,vt:real;
ColExp,ColTxt:integer;TypExp,TypTxt:FontType;Taille:FontTaille);export;
{procedure ExpFormExterne(DC:TSurfaceDessin;m:string;ht,vt:real);
cette procédure est destinée à la DLL Jeriko mais peut-être que...
elle permet d'envoyer une chaine avec changement de type G pour gras S pour souligne
et d pour les deux}
procedure setSaveDCautorise(vraiOuFaux:boolean);export;
{apparemment il faut autoriser les SaveDC/restoreDC quand on dessine dans une fenêtre et
les interdire quand on dessine dans un metafile}

type PItemChaineMath=^TItemChaineMath;
		TItemChaineMath=object
		LongG,AudessusG,AudessousG:integer;
		{correspondant à l'encombrement de l'écriture de la chaîne}
		LaChaine:ANSIstring;
		{le texte proprement dit}
		constructor init(m:ANSIstring);
		Procedure Dessine(DC:TSurfaceDessin;x,y:real;ColExp,ColTexte:integer);
		end;

Implementation

uses GCconst, LConvEncoding;
var saveDCautorise:boolean;

 Procedure EcritArbre(DC:TSurfaceDessin;F:ParbreExt;Decalage,LaLigne:real);

	procedure Ecrit(P:Arbre;Decalage:real);
	{dessine la formule de l'arbre P en P^.Colonne+Decalage, P^.Ligne
	de la racine aux feuilles}
	 var  par:byte;y,GetX,GetY:real;

	procedure EmessG1(m:string;x,y:real);
	 begin
		EmessG(DC,m,x,y);
	 end;
	procedure MoveTo1(x,y:real);
	 begin
		Moveto(DC,round(x),round(y));
		GetX:=x;GetY:=y;
	 end;
	procedure LineTo1(x,y:real);
	 begin
		LineTo(DC,round(x),round(y));
		GetX:=x;GetY:=y;
	 end;
	procedure Line1(x1,y1,x2,y2:real);
	 begin
		 MoveTo1(x1,y1);
		 LineTo1(x2,y2);
	 end;
	procedure PolyLine1(PPoints:Pointer;n:integer);
	 begin
		PolyLine(DC,PPoints^,n);
	 end;
	procedure parouv(x,y,a:real);
	{parenthèse ouvrante en x,y de hauteur a}
	var s:array [0..11] of integer;
	 begin
		s[0]:=round(x+0.8*largL);s[1]:=round(y);
		s[2]:=round(x+0.5*largL);s[3]:=round(y+a*0.2);
		s[4]:=round(x+0.4*largL);s[5]:=round(y+0.4*a);
		s[6]:=round(x+0.4*largL);s[7]:=round(y+0.6*a);
		s[8]:=round(x+0.5*largL);s[9]:=round(y+0.8*a);
		s[10]:=round(x+0.8*largL);s[11]:=round(y+a);
		PolyLine1(@s,6);
	 end;
	procedure parferm(x,y,a:real);
	var s:array [0..11] of integer;
	 begin
		s[0]:=round(x+0.2*largL);s[1]:=round(y);
		s[2]:=round(x+0.5*largL);s[3]:=round(y+a*0.2);
		s[4]:=round(x+0.6*largL);s[5]:=round(y+0.4*a);
		s[6]:=round(x+0.6*largL);s[7]:=round(y+0.6*a);
		s[8]:=round(x+0.5*largL);s[9]:=round(y+0.8*a);
		s[10]:=round(x+0.2*largL);s[11]:=round(y+a);
		PolyLine1(@s,6);
	 end;
	Procedure SigneSomme(x,y,a:real);
	 var s:array [0..15] of integer;
		begin
		 s[0]:=round(x+1.2*largL);s[1]:=round(y+0.2*largL);
		 s[2]:=round(x+largL);s[3]:=round(y);
		 s[4]:=round(x+0.8*largL);s[5]:=round(y);
		 s[6]:=round(x+0.6*largL);s[7]:=round(y+0.2*largL);
		 s[8]:=round(x+0.6*largL);s[9]:=round(y+a-0.2*largL);
		 s[10]:=round(x+0.4*largL);s[11]:=round(y+a);
		 s[12]:=round(x+0.2*largL);s[13]:=round(y+a);
		 s[14]:=round(x);s[15]:=round(y+a-0.2*largL);
		 PolyLine1(@s,8);
		end;
	Procedure SigneSigma(x,y,a:real);
	 var s:array [0..13] of integer;
		begin
		 s[0]:=round(x+2*largL);s[1]:=round(y+1);
		 s[2]:=round(x+2*largL);s[3]:=round(y);
		 s[4]:=round(x);s[5]:=round(y);
		 s[6]:=round(x+1.5*largL);s[7]:=round(y+a/2);
		 s[8]:=round(x);s[9]:=round(y+a);
		 s[10]:=round(x+2*largL);s[11]:=round(y+a);
		 s[12]:=round(x+2*largL);s[13]:=round(y+a-1);
		 PolyLine1(@s,7);
		end;
	Procedure SignePi(x,y,a:real);
	 begin
		Line1(x,y,x+2*largL,y);
		Line1(x+0.5*largL,y,x+0.5*largL,y+a);
		Line1(x+1.5*largL,y,x+1.5*largL,y+a);
	 end;
	Procedure Fleche(x1,y1,x2,y2:real);
	 begin
		Line1(x1,y1,x2,y2);
		Line1(x2-3,y2-2,x2,y2);
		line1(x2-3,y2+2,x2,y2);
	 end;
	Procedure Hat(x,y,L:real);
	 begin
		Line1(x,y,x+L/2,y-0.5*HautL);
		Line1(x+L,y,x+L/2,y-0.5*HautL);
	 end;
	Procedure Arc1(x,y,L:real);
	 begin
    Arc(DC,round(x),round(y-0.5*HautL),round(x+L),round(y+0.5*HautL)
    ,round(x+L),round(y-3),round(x),round(y-3));
	 end;
	Procedure Arcor(x,y,L:real);
	 begin
    Arc(DC,round(x),round(y-0.5*HautL),round(x+L),round(y+0.5*HautL)
    ,round(x+L),round(y-5),round(x),round(y-3));
		Line1(x+L-5,y-2,x+L,y-2);
		line1(x+L-1,y-7,x+L-1,y-2);
	 end;
	Procedure LettreA(x,y,a:real);
	 begin
		Line1(x,y+0.8*a,x+0.5*largL,y+0.2*a);
		LineTo1(x+largL,y+0.8*a);
		Line1(x+0.2*largL,y+0.6*a,x+0.8*largL,y+0.6*a);
	 end;
	procedure LettreC(x,y,a:real);
	{parenthèse ouvrante en x,y de hauteur a}
	var s:array [0..15] of integer;
	 begin
		s[0]:=round(x+0.9*largL);s[1]:=round(y+0.3*a);
		s[2]:=round(x+0.8*largL);s[3]:=round(y+0.2*a);
		s[4]:=round(x+0.2*largL);s[5]:=round(y+0.2*a);
		s[6]:=round(x);s[7]:=round(y+0.4*a);
		s[8]:=round(x);s[9]:=round(y+0.6*a);
		s[10]:=round(x+0.2*largL);s[11]:=round(y+0.8*a);
		s[12]:=round(x+0.8*largL);s[13]:=round(y+0.8*a);
		s[14]:=round(x+0.9*largL);s[15]:=round(y+0.7*a);
		PolyLine1(@s,8);
	 end;

	 procedure VaEn(x:real);
		begin
			Moveto1((Decalage+x)*largL,y);
		end;

	 procedure traceLettreC;
		begin
		 with P^ do
			 if Bas-Top>2.1 then
				 LettreC((Colonne+Decalage)*largL,y+Top*hautL,(Bas-Top)*hautL)
			 else
				 begin
					 VaEn(Colonne);
					 emessG1('C',GetX,GetY);
				 end;
			 VaEn(P^.Colonne+1);
		end;

	 procedure traceLettreA;
		begin
		 with P^ do
			 if Bas-Top>2.1 then
				 LettreA((Colonne+Decalage)*largL,y+Top*hautL,(Bas-Top)*hautL)
			 else
				 begin
					 VaEn(Colonne);
					 emessG1('A',GetX,GetY);
				 end;
			 VaEn(P^.Colonne+1);
		end;

	 procedure TracParOuv;
		begin
		 With P^ do
			 if Bas-Top>1.2 then
				 parouv((Colonne+Decalage)*largL,y+Top*hautL,(Bas-Top)*hautL)
			 else
				 begin
					 VaEn(Colonne);
					 emessG1('(',GetX,GetY);
				 end;
			 VaEn(P^.Colonne+1);
		end;

	 procedure TracParFerm;
		begin
			 VaEn(P^.Colonne+P^.Long-1);
		 With P^ do
			 if Bas-Top>1.2 then
				 parferm((Colonne+Long+Decalage-1)*largL,y+Top*hautL,(Bas-Top)*hautL)
			 else emessG1(')',GetX,GetY);
		end;

	 procedure traceinteg;
		begin
		 with P^ do
			SigneSomme((Colonne+Decalage+par)*largL,LaLigne*hautL+(BorneSup^.Ligne)*hautL
			,(BorneInf^.Ligne-BorneSup^.Ligne+0.5)*hautL);
		end;

	 procedure traceSigma;
		begin
		with P^ do
		 if Arg2<>NIL then
			SigneSigma((Colonne+Decalage+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-1)*largL
			,LaLigne*hautL+(Arg2^.Ligne+Arg2^.Bas+0.125)*hautL
			,(Bas-Top-Arg1^.Bas+Arg1^.Top-Arg2^.Bas+Arg2^.Top-0.375)*hautL)
			{Taille(ä)=taille(P)-taille(Arg1)-taille(Arg2)-0.375}
			else
			SigneSigma((Colonne+Decalage+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-1)*largL
			,y+Top*hautL
			,(Bas-Top-Arg1^.Bas+Arg1^.Top-0.375)*hautL);
		end;

	 procedure traceProd;
		begin
		with P^ do
		 if Arg2<>NIL then
			SignePi((Colonne+Decalage+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-1)*largL
			,LaLigne*hautL+(Arg2^.Ligne+Arg2^.Bas+0.125)*hautL
			,(Bas-Top-Arg1^.Bas+Arg1^.Top-Arg2^.Bas+Arg2^.Top-0.375)*hautL)
			{Taille(ä)=taille(P)-taille(Arg1)-taille(Arg2)}
			else
			SignePi((Colonne+Decalage+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-1)*largL
			,y+Top*hautL
			,(Bas-Top-Arg1^.Bas+Arg1^.Top-0.375)*hautL);
		end;

 procedure EcritChaine(m:string;x,y:real);
  begin Delete(m,1,1);Delete(m,Length(m),1);emessG1(m,x,y);end;

 procedure EcritVariable(Nom:string;x,y:real);
 {écrit les variables en mettant en indice les autres caractères autres que le 1°
 exception si ' ou "}
	begin
	 if majuscule(Nom)='PI' then begin emessG1(symb+'p',x,y);EXIT;end;
   if Nom[1]=Code_DebutChaine then begin EcritChaine(Nom,x,y);EXIT;end;
	 {portage UTF-8 : le premier caractère peut faire plusieurs octets ; on en efface tous sauf le
	  dernier, que le « Delete(Nom,1,1) » ci-dessous efface comme dans l'original}
	 if Nom[1]<>Symb then begin emessG1(copy(Nom,1,OctetsCar(Nom[1])),x,y);Delete(Nom,1,OctetsCar(Nom[1])-1);end
	 else begin emessG1(copy(Nom,1,1+OctetsCar(Nom[2])),x,y);Delete(Nom,1,OctetsCar(Nom[2]));end;
	 {variable en police Symbol}
	 if length(Nom)>1 then
		begin
		 Delete(Nom,1,1);x:=x+largL;
		 if Nom[1] in ['''','"'] then begin emessG1(Nom[1],x,y);delete(Nom,1,1);end;
		 emessG1(Nom,x,y+0.5*hautL);
		end;
	end;

 procedure EcritBipoint(Nom:Chaine10;x,y:real);
 {A,B donne AB avec les indices éventuels}
 var posVirgule:byte;
	begin
	 posVirgule:=pos(',',Nom);
	 EcritVariable(copy(Nom,1,posVirgule-1),x,y);
	 Delete(Nom,1,posVirgule);
	 EcritVariable(Nom,x+(posVirgule-1)*largL,y);
	end;

 procedure EcritVecteur(Nom:Chaine10;x,y:real);
 {u ou u1 ou A1,B1.. à améliorer à cause des primes indicés}
 var posVirgule:byte;
	begin
	 posVirgule:=pos(',',Nom);
	 if posVirgule=0 then EcritVariable(Nom,x,y) else EcritBipoint(Nom,x,y);
	end;

 procedure EcritFonction(Fcode:char;x,y:real);
 {écrit le symbole de fonction autre que pathologique (racine abs etc..)}
	var m:Chaine10;
	begin
	 if Fcode<chr(NbMaxFonctStandard) then
    begin m:=TableNomsFonctStandard[ord(Fcode)];emessG1(m,x,y);EXIT;end;
   m:=F^.TableNomsFonct[ord(Fcode)];
	 if m[1]<>Symb then emessG1(m[1],x,y)
	 else begin emessG1(copy(m,1,2),x,y);Delete(m,1,1);end;
	 {variable en police Symbol}
	 if length(m)>1 then
		begin
		 Delete(m,1,1);x:=x+largL;
		 if m[1] in ['''','"'] then begin emessG1(m[1],x,y);delete(m,1,1);end;
		 emessG1(m,x,y+0.5*hautL);
		end;
	end;

 procedure EcritCharSpecial(C:Char;x,y:real);
  begin
   case C of
    Code_InfEgal:emessG1(symb+#163,x,y);
    Code_SupEgal:emessG1(symb+#179,x,y);
    Code_NonEgal:emessG1(symb+#185,x,y);
		Code_Ou:emessG1(ChaineOu,x,y);
		Code_Et:emessG1(ChaineEt,x,y);
		Code_Non:emessG1(ChaineNon,x,y);
    Code_ProduitVectoriel:emessG1(symb+#217,x,y);
    {portage : les signes #$95 (produit scalaire •) et #$D7 (×) sont des octets Windows-1252 ;
     écrits tels quels, ils ne forment pas un caractère UTF-8 valide et s'affichent « ? »}
    Else if C>=#$80 then emessG1(CP1252ToUTF8(C),x,y)
    Else emessG1(C,x,y);
   end;
  end;

		begin
		par:=Ord(P^.Parenthese);
		y:=LaLigne*hautL+P^.Ligne*hautL;
		VaEn(P^.Colonne);
	 with P^ do
		CASE Opertyp OF
		 0:
			begin
			 If Parenthese then TracParOuv;
			 Case Signe of
				'/':
				 begin
					Line1((Colonne+Decalage+0.5+0.5*par)*largL,y+0.6*hautL,
						(Colonne+Decalage+Long-0.5-0.5*par)*largL,y+0.6*hautL);
					Ecrit(OperG,Decalage+(Long-OperG^.Long)/2-par);
					Ecrit(OperD,Decalage+(Long-OperD^.Long)/2-par);
				 end;
				'^',sp_Indice,'*':begin	Ecrit(OperG,Decalage);Ecrit(OperD,Decalage);end;
       '+','-',#$D7:begin Ecrit(OperG,Decalage);VaEn(Colonne+par+OperG^.Long+PetitEspace);
					EcritCharSpecial(Signe,GetX,GetY);Ecrit(OperD,Decalage); end;
				else begin Ecrit(OperG,Decalage);VaEn(Colonne+par+OperG^.Long+2*PetitEspace);
					EcritCharSpecial(Signe,GetX,GetY);Ecrit(OperD,Decalage);end;
				end;
			 if Parenthese then TracParFerm;
			end;

		1:
		 begin
			if Parenthese then TracParOuv;
			Case Fcode of
       CodeAbs:begin
                Line1((Colonne+Decalage+0.5+0.8*par)*largL,y+Top*hautL
                 ,(Colonne+Decalage+0.5+0.8*par)*largL,y+Bas*hautL);
                {1ø barre de la val abs}
                Line1((Colonne+Operand^.Long+Decalage+1.3+1.2*par)*largL,y+Top*hautL
                  ,(Colonne+Operand^.Long+Decalage+1.3+1.2*par)*largL,y+Bas*hautL)
                {2ø barre val abs}
               end;
			CodeSqrt:begin {voir si la barre n'est pas trop basse..}
                 Line1((Decalage+Colonne+par)*largL,y+Top*hautL+4
                  ,(Decalage+Colonne+0.25*(Bas-Top)+par)*largL,y+Bas*hautL);
                 Line1((Decalage+Colonne+0.25*(Bas-Top)+par)*largL,y+Bas*hautL
                  ,(Decalage+Colonne+0.5*(Bas-Top)+par)*largL,y+Top*hautL+4);
                 Line1((Decalage+Colonne+0.5*(Bas-Top)+par)*largL,y+Top*hautL+4
                  ,(Decalage+Colonne+0.5*(Bas-Top)+Operand^.Long+par)*largL,y+Top*hautL+4);
                 {fin du tracé du signe de la racine: la largeur de V est 0.5*(Bas-Top)}
               end;
			 CodeBar:begin
                 Line1((Decalage+Colonne+par)*largL,y+Top*hautL+2
                   ,(Decalage+Colonne+Long+par)*largL,y+Top*hautL+2);
               end;
			 CodeFleche:begin
                 Fleche((Decalage+Colonne+par)*largL,y+Top*hautL+2
                   ,(Decalage+Colonne+Long+par)*largL,y+Top*hautL+2);
               end;
			 CodeHat:Hat((Decalage+Colonne+par)*largL,y+(Operand^.Top)*hautL+3
              ,Operand^.Long*largL);
			 CodeArc:Arc1((Decalage+Colonne+par)*largL,y+(Operand^.Top)*hautL+3
              ,Operand^.Long*largL);
			 CodeArcor:Arcor((Decalage+Colonne+par)*largL,y+(Operand^.Top)*hautL+3
              ,Operand^.Long*largL);
			 CodeNorme:begin
                       Line1((Colonne+Decalage+0.3+0.8*par)*largL,y+Top*hautL
                        ,(Colonne+Decalage+0.3+0.8*par)*largL,y+Bas*hautL);
                       Line1((Colonne+Decalage+0.6+0.8*par)*largL,y+Top*hautL
                        ,(Colonne+Decalage+0.6+0.8*par)*largL,y+Bas*hautL);
                       {1° dble barre de la norme}
                       Line1((Colonne+Operand^.Long+Decalage+1.3+1.2*par)*largL,y+Top*hautL
                         ,(Colonne+Operand^.Long+Decalage+1.3+1.2*par)*largL,y+Bas*hautL);
                       Line1((Colonne+Operand^.Long+Decalage+1.6+1.2*par)*largL,y+Top*hautL
                         ,(Colonne+Operand^.Long+Decalage+1.6+1.2*par)*largL,y+Bas*hautL)
                       {2° dble barre norme}
                      end
			 else ecritFonction(Fcode,GetX,GetY)
			 {autres fonc: ex:cos}
       end;{of case}
      Ecrit(Operand,Decalage);
			if Parenthese then TracParFerm;
		 end;
		2:begin
          if CodeVariable=CodePourRien then EXIT;
					if Parenthese  then TracParOuv;
					ecritVariable(NomVarExt(F,CodeVariable),GetX,GetY);
					if Parenthese then TracParFerm;
				end;

		3:begin
					if Parenthese  then emessG1('('+chaineNb+')',GetX,GetY) else emessG1(chaineNb,GetX,GetY);
				end;
		4:
		 begin
			if Parenthese then TracParOuv;
			Case Sigun of
      '+','-',Code_Non:begin EcritCharSpecial(Sigun,GetX,GetY);ecrit(OperUn,Decalage+par);end;
				{si + ou - mettre,le mettre devant}
			'''':begin ecrit(OperUn,Decalage+par);Moveto1((Colonne+OperUn^.Long+Decalage+par)*largL,y+OperUn^.Top*hautL);
                 emessG1(Sigun,GetX,GetY);end;
				{si dérivée, signe ' derrière et en hautL}
			'!':begin ecrit(OperUn,Decalage+par);VaEn(Colonne+OperUn^.Long+par);emessG1(Sigun,GetX,GetY);end;
				{si factoriel signe ! derrière, sur la ligne}
			 end;
			if Parenthese then TracParFerm;
		 end;
		5:Ecrit(Bloc,Decalage);
		6:
		 case Fcode2 of
			CodeRacn:
			{racine nième}
			 begin
				if Parenthese then TracParOuv;
				Line1((par+Decalage+Colonne)*largL,y+(Operand2^.Top-0.25)*hautL
				,(par+Decalage+Colonne+0.5+Operand1^.Long/2)*largL,y+Bas*hautL);
				Line1((par+Decalage+Colonne+0.5+Operand1^.Long/2)*largL,y+Bas*hautL
				,(Decalage+Operand2^.Colonne)*largL,y+(Operand2^.Top-0.25)*hautL);
				Line1((Decalage+Operand2^.Colonne)*largL,y+(Operand2^.Top-0.25)*hautL
				 ,(Decalage+Operand2^.Colonne+Operand2^.Long)*largL
				 ,y+(Operand2^.Top-0.25)*hautL);
				{fin tracé racine}
				Ecrit(Operand1,Decalage);
				Ecrit(Operand2,Decalage);
				if Parenthese then TracParFerm;
			 end;
			CodeAngle:
			 begin
				{parentèses?????}
        Hat((Decalage+Operand1^.Colonne)*largL,y+(Top+1.2)*hautL,Long*LargL);
        (*
				Line1((Decalage+Operand1^.Colonne-0.5)*largL,y+(Top+0.75)*hautL
				,(Decalage+Operand2^.Colonne-0.5)*largL,y+(Top)*hautL);
				Line1((Decalage+Operand2^.Colonne-0.5)*largL,y+(Top)*hautL
				,(Decalage+Colonne+Long-0.5)*largL,y+(Top+0.75)*hautL);
        *)
				{VaEn(Colonne+1);}
				Ecrit(Operand1,Decalage);
				VaEn(Operand2^.Colonne-1);
				emessG1(',',GetX,GetY);
				Ecrit(Operand2,Decalage);
			end;
		 CodeAnp,CodeCnp:
			begin
				if Parenthese then TracParOuv;
        Decalage:=Decalage+par;
				if FCode=CodeAnp then TraceLettreA else TraceLettreC;
        Decalage:=Decalage-par;
				Ecrit(Operand1,Decalage);
				Ecrit(Operand2,Decalage);
				if Parenthese then TracParFerm;
			end;
			else
			{ex: Min, Max}
			 begin
				if Parenthese then TracParOuv;
        Decalage:=Decalage+par;
				ecritFonction(Fcode2,GetX,GetY);
				if Fcode2<chr(NbMaxFonctStandard) then Decalage:=Decalage+length(TableNomsFonctStandard[ord(Fcode2)])
        else Decalage:=Decalage+length(F^.TableNomsFonct[ord(Fcode2)]);
				TracParOuv;
				if Fcode2<chr(NbMaxFonctStandard) then Decalage:=Decalage-length(TableNomsFonctStandard[ord(Fcode2)])-par
        else Decalage:=Decalage-length(F^.TableNomsFonct[ord(Fcode2)])-par;
				Ecrit(Operand1,Decalage);
				VaEn(Operand2^.Colonne-1);
				emessG1(',',GetX,GetY);
				Ecrit(Operand2,Decalage);
        Decalage:=Decalage-par;
				TracParFerm;
        Decalage:=Decalage+par;
				if Parenthese then TracParFerm;
			end;
		 end;{case Fcode2}
		7:
		 begin
		 {sigma, pi}
			If Parenthese then TracParOuv;
			case Fcode3 of
			 CodeSigma:TraceSigma;
			 CodeProd:TraceProd;
			 CodeLim:
				begin
				 VaEn(Colonne+(Arg1^.Long+Arg2^.Long-1.5)/2);
				 {centrer le mot lim par rapport à ce qui est dessous}
				 emessG1('lim',GetX,GetY);
				 MoveTo1((Decalage+Arg1^.Colonne+1)*largL,LaLigne*hautL+Arg2^.Ligne*hautL);
         emessG1(symb+#174,GetX,GetY)
				end;
			else
			 begin
        Decalage:=Decalage+par;
				ecritFonction(Fcode3,GetX,GetY);
				Decalage:=Decalage+length(F^.TableNomsFonct[ord(Fcode3)]);
				TracParOuv;
				Decalage:=Decalage-length(F^.TableNomsFonct[ord(Fcode3)])-par;
				Ecrit(Arg1,Decalage);
				VaEn(Arg2^.Colonne-1);
				emessG1(',',GetX,GetY);
				Ecrit(Arg2,Decalage);
				VaEn(Arg3^.Colonne-1);
				emessG1(',',GetX,GetY);
				Ecrit(Arg3,Decalage);
        Decalage:=Decalage-par;
				TracParFerm;
        Decalage:=Decalage+par;
				if Parenthese then TracParFerm;
			end;
			end;
			Ecrit(Arg1,Decalage);
			Ecrit(Arg2,Decalage);
			Ecrit(Arg3,Decalage);
			If Parenthese then TracParFerm;
		 end;
		8:
		 begin
		 {intégrale}
			If Parenthese then TracParOuv;
			TraceInteg;
			Ecrit(BorneSup,Decalage);
			Ecrit(BorneInf,Decalage);
			Ecrit(Integrande,Decalage);
			VaEn(VarDinteg^.colonne-1);
			if VarDinteg^.Long>0 then emessG1('d',GetX,GetY);{si pas de varDinteg, pas de "d"}
			Ecrit(VarDinteg,Decalage);
			If Parenthese then TracParFerm;
		 end;
		9:begin
			 If Parenthese then TracParOuv;
			 EcritBipoint(nom,GetX,GetY);
			 If Parenthese then TracParFerm;
		  end;
		-1:
		 begin
			if Parenthese then TracParOuv;
			emessG1(Sigun1,GetX,GetY);
				{si + ou - mettre,le mettre devant}
			ecrit(OperUn1,Decalage+par);
			if Parenthese then TracParFerm;
		 end;

		-2:begin
			 If Parenthese then TracParOuv;
				Ecrit(OperG1,Decalage);
				if signe1<>Code_ProduitVectoriel then VaEn(Colonne+par+OperG1^.Long+PetitEspace)
				else VaEn(Colonne+par+OperG1^.Long+2*PetitEspace);
				EcritCharSpecial(Signe1,GetX,GetY);
				Ecrit(OperD1,Decalage);
			If Parenthese then TracParFerm;
			 end;
		-3:begin
			 If Parenthese then TracParOuv;
					EcritVecteur(nom,GetX,GetY);
					Fleche((Colonne+Decalage+par)*largL,y,
						(Colonne+Decalage+Long-par)*largL,y);
			If Parenthese then TracParFerm;
			 end;
		-4:
				 begin
			 If Parenthese then TracParOuv;
					Ecrit(OperScal,Decalage);
					Ecrit(OperVect,Decalage);
			If Parenthese then TracParFerm;
				 end;
		-5:Ecrit(BlocV,Decalage);
		-6:begin
			 If Parenthese then TracParOuv;
					 Line1((Colonne+Decalage+0.5+0.5*par)*largL,y+0.6*hautL,
						 (Colonne+Decalage+Long-0.5-0.5*par)*largL,y+0.6*hautL);
					 Ecrit(NumVect,Decalage+(Long-NumVect^.Long)/2-par);
					 Ecrit(DenomScal,Decalage+(Long-DenomScal^.Long)/2-par);
			If Parenthese then TracParFerm;
			 end;

		end; {of case Opertyp}
	end;
 begin
	Ecrit(F^.Arb,Decalage);
 end;

procedure OldExpFormTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
 var	TypExp:FontType;var colExp:integer);
{la taille est fournie; les parties expressions, cad les parties entre \, sont dessinées dans le
FontType TypExp et dans la couleur ColExp. Les autres sont écrites avec les
outils déterminés par le DC fourni par le programme appelant; pas de RETOURS-CHARIOT}
{1-04-99 changé les emess en emessStyle, permettant ainsi les chgt de styles ou couleurs}
{SH 16-01-02 pour que les modifications dues aux $ se pérpetuent: TypExp, ColExp, le TheLogFont et la couleur du Texte
du DC sont éventuellement modifiés}
var F:PArbreExt;ii:byte;h:real;m1:string;	OldLogFont:TLogFont;ColTxt:integer;
		OldBkMode:Integer;OkSyntax:boolean;OldTypeCourant,TypeCourant,TypeInitialDuTexte:FontType;
	procedure des;//dessine la supposée expression entre \; ne modifie pas le DC
	var j:integer;
	 begin
		New(F);F^.Expression:=copy(m1,1,ii-1);
		ArbredeCalculExt(F);
		if F^.NumeroErreur=0 then
		 begin//écrit l'expression entre / avec caractère format TypExp en couleur ColExp
			PreparePourDessin(F,ht+h,vt);
			if saveDCautorise then SaveDC(DC);
      OldLogFont:=TheLogFont;//Garer l'état du DC et de TheLogFont
			SelectFontTailleEtType(DC,Taille,TypExp);//On applique TypExp pour l'expression
			SelectObject(DC,getStockObject(Null_Brush));//pour les dessins dans les expressions
			SelectObject(DC,createPen(ps_Solid,1,GetTexteCoul(DC)));//idem
			EcritArbre(DC,F,0,vt);
			DeleteObject(SelectObject(DC,GetStockObject(SYSTEM_FONT)));
			DeleteObject(SelectObject(DC,GetStockObject(BLACK_PEN)));
			if saveDCautorise then RestoreDC(DC,-1);
      TheLogFont:=OldLogFont;//DC et TheLogFont restaurés
			h:=h+F^.Arb^.Long;
		end
	 else
		begin
			if pos(';',copy(m1,1,ii-1))=0 then j:=ii-1 else j:=pos(';',copy(m1,1,ii-1))-1;
			EmessStyle(DC,copy(m1,1,j),ht+h,vt,ColTxt,TypeCourant);
			h:=h+j;
		end;
	 LibereExt(F);
	 MoveTo(DC,round((ht+h)*largL),round(vt*hautL));
	end;

 begin
	OldBkMode:=setbkMode(DC,transparent);
	ColTxt:=GetTexteCoul(DC);//la couleur pour le texte hors expression, donné à l'entrée par le DC
	OkSyntax:=true;
	m1:=corrigeSiTrouveEnsemble(m,OkSyntax);{PS}
	h:=0;TypeCourant:=GetFontType;//le type pour le texte hors expression, donné à l'entrée par le DC
	repeat
	 ii:= pos('\',m1);
	 if ii>0 then begin OldTypeCourant:=TypeCourant;//mémoriser le type avant emessStyle
		emessStyle(DC,copy(m1,1,ii-1),ht+h,vt,ColTxt,TypeCourant);end//il y a une expression; on écrit ce qui la précède
	 //ColTxt et TypeCourant ont pu changer s'il y a des $ dans la chaîne  (ils sont passés en var)
	 else
		 begin
			OldTypeCourant:=TypeCourant;//mémoriser le type avant emessStyle
			emessStyle(DC,m1,ht+h,vt,ColTxt,TypeCourant);//écrire; si m1 contient des $, TypeCourant peut changer
			ColExp:=GetTexteCoul(DC);
			if (TypeCourant<>OldTypeCourant)or(pos('$m',m1)>0) then //il y a eu un chgt de style dans le texte par un $
				begin TypExp:=TypeCourant;SelectFontType(DC,TypeCourant);end;//Le style du texte (TypTxt) est transmis par le DC
			MoveTo(DC,round((ht+h+LengthSansTildaNiDollar(m1))*largL),round(vt*hautL));
			EXIT;//fin: plus de \
		 end;
	 If (TypeCourant<>OldTypeCourant)or(pos('$m',copy(m1,1,ii-1))>0) then TypExp:=TypeCourant;//par ex: si Typexp est normal au départ, après un $g, il devient gras
	 SelectFontType(DC,TypeCourant);//emessStyle n'agit pas sur TheLogFont; il faut donc la remettre en TypeCourant; Le style du texte (TypTxt) est transmis par le DC
	 //Ainsi, le texte et les expressions venant après des modifs de type par $ suivent-elles ces modifs
	 //Il est ainsi possible d'écrire deux expressions dans des styles différents comme 'normal \1/x\ puis $i italique \1/x\'
	 h:=h+LengthSansTildaNiDollar(copy(m1,1,ii-1));
	 delete(m1,1,ii);
	 ii:= pos('\',m1);
	 if ii>0 then des;//dessin de l'expression en TypeExp et ColExp; DC et TheLogFont inchangé
	 delete(m1,1,ii);
	until (m1='');
	setbkMode(DC,oldBkMode);
	ColExp:=GetTexteCoul(DC);
end;

procedure ExpFormTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;var TypExp:FontType;var colExp:integer);
{les parties expressions, cad les parties entre \, sont dessinées dans le
FontType TypExp et dans la couleur ColExp. Les autres sont écrites avec les
outils déterminés par le programme appelant; RETOURS-CHARIOT autorisés}
var	ii:byte;
		m1:string;
		audessus,audessous,longueur,vtt:real;
		OkSyntax:boolean;
 begin
	RetireLineFeedEtc(m);
	if pos(#13,m)=0 then begin OldExpFormTailleTypCol(DC,m,ht,vt,Taille,TypExp,colExp);EXIT;end;
	{si pas de retour-chariot, écrire puis sortir}
	m1:=m;
	ii:= pos(#13,m1);
	EncombrementExp(copy(m1,1,ii-1),audessus,audessous,longueur,OKsyntax);
	OldExpFormTailleTypCol(DC,copy(m1,1,ii-1),ht,vt,Taille,TypExp,colExp);
	delete(m1,1,ii);
	vtt:=vt+audessous;
	repeat
	 ii:= pos(#13,m1);
	 if ii=0 then
		 begin
			EncombrementExp(m1,audessus,audessous,longueur,OKsyntax);
			vtt:=vtt-audessus;
			OldExpFormTailleTypCol(DC,m1,ht,vtt,Taille,TypExp,colExp);
			m1:='';
		 end
	 else
		begin
		 EncombrementExp(copy(m1,1,ii-1),audessus,audessous,longueur,OKsyntax);
		 vtt:=vtt-audessus;
		 OldExpFormTailleTypCol(DC,copy(m1,1,ii-1),ht,vtt,Taille,TypExp,colExp);
		 delete(m1,1,ii);
		 vtt:=vtt+audessous;
		end;
	until (m1='');
 end;


procedure ExpForm(DC:TSurfaceDessin;m:string;ht,vt:real);//TailleNormale, FonType: normal, couleur: celle du DC
var TypExp:FontType;ColExp:integer;
 begin TypExp:=Normal;ColExp:=GetTexteCoul(DC);
	ExpFormTailleTypCol(DC,m,ht,vt,TailleNormale,TypExp,ColExp);
 end;

procedure ExpFormColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;m:string;ht,vt:real;var
					ColExp,ColTxt:integer;var TypExp,TypTxt:FontType;Taille:FontTaille);
{ColExp, TypExp: couleur et FontType pour les expressions.
 ColTxt et TypTxt pour les parties en texte}
 //utilisé par EcritMath par l'intermédiaire de expformTexteColExpColTxtTypExpTypTxtTaille
 begin
	if saveDCautorise then SaveDC(DC);
	SelectFontTailleEtType(DC,Taille,TypTxt);//le type du texte hors expression est affectée au DC; il est ainsi transmis
	SetTexteCoul(DC,ColTxt);//la couleur du texte hors expression est affectée au DC; il est ainsi transmis
	ExpFormTailleTypCol(DC,m,ht,vt,Taille,TypExp,colExp);
	ColTxt:=GetTexteCoul(DC);TypTxt:=GetFontType;//récupération des variables pour le texte hors expression
	{les variable pour les expressions sont renvoyées par TypExp et ColExp}
	DeleteObject(SelectObject(DC,GetStockObject(SYSTEM_FONT)));
	if saveDCautorise then RestoreDC(DC,-1);
 end;

procedure expformTexte(DC:TSurfaceDessin;texte:Pchar;ht,vt:real);//TailleNormale, FonType: normal, couleur: celle du DC
{pour un Pchar et non une String; utilise Expform}
var ligne:string;audessus,audessous,longueur,BordHaut:real;
OkSyntax,entreeTrouvee,CommenceParAccolade:boolean; copie:Pchar;
begin if saveDCautorise then SaveDC(DC);
copie:=strnew(texte);texte:=copie;{texte pointe sur la copie}
CommenceParAccolade:=(texte^='{');
if CommenceParAccolade then begin ht:=ht+1;inc(texte)end;
ligne:=isoleLigne(texte);
expform(DC,ligne,ht,vt);
encombrementExp(ligne,audessus,audessous,longueur,OkSyntax);
BordHaut:=vt+audessus;vt:=vt+audessous;
repeat entreeTrouvee:=false;
	while texte^ in [#13,#10,#0] do
	 begin {portage UTF-8 : '¶' (2 octets) est déjà changé en #13#10 par isoleLigne}
		if texte^=#13 then if entreeTrouvee then vt:=vt+1 else entreeTrouvee:=true;;
		if texte^=#0 then break;
		inc(texte);
	 end;
	if texte^=#0 then break;
	ligne:=isoleLigne(texte);
	encombrementExp(ligne,audessus,audessous,longueur,OkSyntax);
	vt:=vt-audessus;
	expform(DC,ligne,ht,vt);
  vt:=vt+audessous;
until false;
if CommenceParAccolade then Accolade(DC,ht-1,BordHaut,vt-BordHaut,GetTexteCoul(DC));
strdispose(copie);
if saveDCautorise then RestoreDC(DC,-1);
end;

procedure expformTexteColExpColTxtTypExpTypTxtTaille(DC:TSurfaceDessin;texte:Pchar;ht,vt:real;
ColExp,ColTxt:integer;TypExp,TypTxt:FontType;Taille:FontTaille);
//Utilisé par EcritMath quand Expression a plusieurs lignes
{mettre l'accolade comme dans ExpformTexte}
var ligne:string;audessus,audessous,longueur:real;OkSyntax,entreeTrouvee:boolean;
begin  ligne:=isoleLigne(texte);
ExpFormColExpColTxtTypExpTypTxtTaille(DC,ligne,ht,vt,ColExp,ColTxt,TypExp,TypTxt,Taille);
encombrementExp(ligne,audessus,audessous,longueur,OkSyntax);
vt:=vt+audessous;
repeat entreeTrouvee:=false;
	while texte^ in [#13,#10,#0] do begin {portage UTF-8 : '¶' (2 octets) est déjà changé en #13#10 par isoleLigne}
		if texte^=#13 then if entreeTrouvee then vt:=vt+1 else entreeTrouvee:=true;;
		if texte^=#0 then exit;
		inc(texte);end;
	ligne:=isoleLigne(texte);
	encombrementExp(ligne,audessus,audessous,longueur,OkSyntax);
	vt:=vt-audessus;
	ExpFormColExpColTxtTypExpTypTxtTaille(DC,ligne,ht,vt,ColExp,ColTxt,TypExp,TypTxt,Taille);
	vt:=vt+audessous;
until false;
end;

(*procedure expformTexte(DC:TSurfaceDessin;texte:Pchar;ht,vt:real);//TailleNormale, normal, noir
begin ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,texte,ht,vt,
	noirFR,noirFR,normal,normal,tailleNormale);end;*)

procedure GEexpformTailleTypCol(DC:TSurfaceDessin;m:string;ht,vt:real;Taille:FontTaille;
					TypExp:FontType;colExp:integer);
begin ExpFormColExpColTxtTypExpTypTxtTaille(DC,m,ht,vt,ColExp,ColExp,
	TypExp,TypExp,Taille);end;
{-----------------------------------------------------------------}

Constructor TItemChaineMath.Init(m:ANSIstring);
 begin
	LaChaine:=m+#0;
	EncombrementTexteG(@LaChaine[1],AudessusG,AudessousG,LongG);
 end;
{-----------------------------------------------------------------}
Procedure TItemChaineMath.Dessine(DC:TSurfaceDessin;x,y:real;ColExp,ColTexte:integer);
var TypExp,TypTexte:FontType;
 begin TypExp:=Gras;TypTexte:=Normal;ExpFormTexteColExpColTxtTypExpTypTxtTaille
 (DC,@LaChaine[1],x/larg,y/haut,ColExp,ColTexte,TypExp,TypTexte,TailleNormale); end;
{-----------------------------------------------------------------}
procedure setSaveDCautorise(vraiOuFaux:boolean);
begin saveDCAutorise:=vraiOuFaux;end;
{-----------------------------------------------------------------}
initialization
saveDCautorise:=true;setfontTailleEtType(tailleNormale,normal);
 end.