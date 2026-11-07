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
{SH 9 janv 00: codage RC par ¶
2 mars 00
PS le 11-01-2001 pour couleurs RVB}

unit EcritMath;

{$MODE Delphi}{$H-}{$P+}{portage : string = ShortString et chaînes ouvertes, comme les options H- et P+ du projet Delphi d'origine}

interface
uses LCLIntf, LCLType, LMessages,SysUtils,
  baseType,BaseProc,Destext,Arbana,Desexp, Types, WinCompat, SurfaceDessin;

Procedure PeindreFenEcritMath(hFenEcritMath:Hwnd;DC:TSurfaceDessin;Expression:Pchar;Couleur,IndicTaille:byte);stdcall;
Procedure PeindreFenEcritMathDansWord(hFenEcritMath:Hwnd;DC:TSurfaceDessin;Expression:Pchar;Couleur,IndicTaille:byte);stdcall;
Function HauteurExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;
Function AudessusExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;
Function AudessousExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;
Function LargeurExpression(Expression:Pchar;IndicTaille:byte):longint;stdcall;

implementation
const NbMaxCol=10;NbMaxLig=10;{taille max des matrices}

{--------------------------------------------------------------------------------------------------}
Function LargeurMatrice(Expression:Pchar):integer;
var NumeroLigne,NumeroColonne,FinColonne,NbColonnes,NbLignes:integer;
    E,E1,Exposant:string;MatriceChaines:Array[1..NbMaxLig,1..NbMaxCol]of string;
    LargeursColonnes,HauteursLignes:Array[1..NbMaxLig]of integer;
    Erreur:Boolean;  X,Y:real;audessus,audessous,longueur:integer;OKsyntax:boolean;
    Fermant:Char;

 function DelimiteurFermant:Char;
  begin
   case E[1]of
    '[':Result:=']';
    '(':Result:=')';
    '|':Result:='|';
   end;
  end;
 Procedure RemplitMatriceChaines;{comme son nom l'indique}
   var i,j:byte;
   begin
    if (Expression=NIL) or (Expression='') then EXIT;
    E:=string(Expression);
    Fermant:=DelimiteurFermant;delete(E,1,1);
    i:=Length(E);While (i>0)and(E[i]<>Fermant) do dec(i);
    if (i=0)or(i=Length(E)) then Exposant:='' else begin Exposant:=Copy(E,i+1,Length(E)-i);E:=Copy(E,1,i-1);end;
    If i=Length(E)then E:=Copy(E,1,i-1);If Exposant[1]='^' then delete(Exposant,1,1);
    NumeroLigne:=1;NumeroColonne:=1;
    repeat
      FinColonne:=Pos('‡',E); {marqueur de fin de colonne}
      if FinColonne>0 then  {ce n'est pas la dernière colonne}
       begin E1:=copy(E,1,FinColonne-1);Delete(E,1,FinColonne+length('‡')-1);end{portage UTF-8 : '‡' fait 3 octets}
      else E1:=E; {dernière colonne}
      NumeroLigne:=1;i:=1;
        Repeat
         i:=pos('†',E1);
         if i>0 then {fin d'élément de la colonne}
          begin MatriceChaines[NumeroLigne,NumeroColonne]:=copy(E1,1,i-1);{on prend de la tête à '†'}
          inc(NumeroLigne);if NumeroLigne>NbMaxLig then begin Erreur:=True;EXIT;end;
          delete(E1,1,i+length('†')-1);end; {on retire la tête y compris '† (portage UTF-8 : 3 octets)}
        until i=0;{plus de '†' dans E1}
        MatriceChaines[NumeroLigne,NumeroColonne]:=E1; {dernier élément: ce qui reste}
        if FinColonne>0 then inc(NumeroColonne);
        if NumeroColonne>nbMaxCol then begin Erreur:=True;EXIT;end;
    until FinColonne=0;
    NbLignes:=NumeroLigne;NbColonnes:=NumeroColonne;
   end;

  Procedure RemplitTableauxCadrages;
   var i,j:byte;
   begin
    for i:=1 to NbLignes do HauteursLignes[i]:=0;
    for j:=1 to NbColonnes do LargeursColonnes[j]:=0;
    for i:=1 to NbLignes do
     for j:=1 to NbColonnes do
      begin
       EncombrementExpG(MatriceChaines[i,j],Audessus,Audessous,Longueur,OkSyntax);
       if LargeursColonnes[j]<Longueur then LargeursColonnes[j]:=Longueur;
       if HauteursLignes[i]<Audessous-Audessus then HauteursLignes[i]:=Audessous-Audessus;
      end;
   end;
begin
 Erreur:=False;RemplitMatriceChaines;if Erreur then EXIT;
 RemplitTableauxCadrages;
 Result:=0;
 for NumeroColonne:=1 to NbColonnes do  Result:=Result+LargeursColonnes[NumeroColonne];
 if Exposant<>'' then
  begin EncombrementExpG(Exposant,Audessus,Audessous,Longueur,OkSyntax);Result:=Result+Longueur;end;
end;

{--------------------------------------------------------------------------------------------------}
Function HauteurMatrice(Expression:Pchar):integer;
var NumeroLigne,NumeroColonne,FinColonne,NbColonnes,NbLignes:integer;
    E,E1,Exposant:string;MatriceChaines:Array[1..NbMaxLig,1..NbMaxCol]of string;
    LargeursColonnes,HauteursLignes:Array[1..NbMaxLig]of integer;
    Erreur:Boolean;X,Y:real;Fermant:Char;audessus,audessous,longueur:integer;OKsyntax:boolean;

 function DelimiteurFermant:Char;
  begin
   case E[1]of
    '[':Result:=']';
    '(':Result:=')';
    '|':Result:='|';
   end;
  end;
 Procedure RemplitMatriceChaines;{comme son nom l'indique}
   var i,j:byte;
   begin
    E:=string(Expression);
    Fermant:=DelimiteurFermant;delete(E,1,1);
    i:=Length(E);While (i>0)and(E[i]<>Fermant) do dec(i);
    if (i=0)or(i=Length(E)) then Exposant:='' else begin Exposant:=Copy(E,i+1,Length(E)-i);E:=Copy(E,1,i-1);end;
    If i=Length(E)then E:=Copy(E,1,i-1);If Exposant[1]='^' then delete(Exposant,1,1);
    NumeroLigne:=1;NumeroColonne:=1;
    repeat
      FinColonne:=Pos('‡',E); {marqueur de fin de colonne}
      if FinColonne>0 then  {ce n'est pas la dernière colonne}
       begin E1:=copy(E,1,FinColonne-1);Delete(E,1,FinColonne+length('‡')-1);end{portage UTF-8 : '‡' fait 3 octets}
      else E1:=E; {dernière colonne}
      NumeroLigne:=1;i:=1;
        Repeat
         i:=pos('†',E1);
         if i>0 then {fin d'élément de la colonne}
          begin MatriceChaines[NumeroLigne,NumeroColonne]:=copy(E1,1,i-1);{on prend de la tête à '†'}
          inc(NumeroLigne);if NumeroLigne>NbMaxLig then begin Erreur:=True;EXIT;end;
          delete(E1,1,i+length('†')-1);end; {on retire la tête y compris '† (portage UTF-8 : 3 octets)}
        until i=0;{plus de '†' dans E1}
        MatriceChaines[NumeroLigne,NumeroColonne]:=E1; {dernier élément: ce qui reste}
        if FinColonne>0 then inc(NumeroColonne);
        if NumeroColonne>nbMaxCol then begin Erreur:=True;EXIT;end;
    until FinColonne=0;
    NbLignes:=NumeroLigne;NbColonnes:=NumeroColonne;
   end;

  Procedure RemplitTableauxCadrages;
   var i,j:byte;audessus,audessous,longueur:integer;OKsyntax:boolean;
   begin
    for i:=1 to NbLignes do HauteursLignes[i]:=0;
    for j:=1 to NbColonnes do LargeursColonnes[j]:=0;
    for i:=1 to NbLignes do
     for j:=1 to NbColonnes do
      begin
       EncombrementExpG(MatriceChaines[i,j],Audessus,Audessous,Longueur,OkSyntax);
       if LargeursColonnes[j]<Longueur then LargeursColonnes[j]:=Longueur;
       if HauteursLignes[i]<Audessous-Audessus then HauteursLignes[i]:=Audessous-Audessus;
      end;
   end;
begin
 Erreur:=False;RemplitMatriceChaines;if Erreur then EXIT;
 RemplitTableauxCadrages;
 Result:=0;
 for NumeroLigne:=1 to NbLignes do Result:=Result+HauteursLignes[NumeroLigne];
 if Exposant<>'' then
  begin EncombrementExpG(Exposant,Audessus,Audessous,Longueur,OkSyntax);Result:=Result-Audessus;end;
end;

{--------------------------------------------------------------------------------------------------}

Procedure EcritMatrice(hFenetre:hwnd;DC:TSurfaceDessin;Expression:Pchar;ht,vt:real;CouleurRVB:integer;Taille:FontTaille);
var NumeroLigne,NumeroColonne,FinColonne,NbColonnes,NbLignes,HauteurFenetre,HauteurMatrice:integer;
    E,E1,Exposant:string;MatriceChaines:Array[1..NbMaxLig,1..NbMaxCol]of string;
    LargeursColonnes,HauteursLignes,AudessusCommun:Array[1..NbMaxLig]of integer;
    Erreur:Boolean;X,Y,CorrectionHauteur:real;R:TRect;Fermant:Char;audessus,audessous,longueur:integer;OKsyntax:boolean;

procedure BarreVerticale(DC:TSurfaceDessin;x,y,Taille:real;col:integer);
{pour déterminants en ht,vt}
var oldBkMode:integer;
begin
	OldBkMode:=setbkMode(DC,transparent);
	SelectObject(DC,createPen(ps_solid,1,col));
	MoveTo(DC,round(x),round(y));LineTo(DC,round(x),round(y+Taille));
	deleteObject(selectObject(DC,GetStockObject(black_Pen)));
	setbkMode(DC,oldBkMode);
end;
 function DelimiteurFermant:Char;
  begin
   case E[1]of
    '[':Result:=']';
    '(':Result:=')';
    '|':Result:='|';
   end;
  end;
 Procedure RemplitMatriceChaines;{comme son nom l'indique}
   var i,j:byte;
   begin
    if (Expression=NIL) or (Expression='') then EXIT;
    E:=string(Expression);Fermant:=DelimiteurFermant;delete(E,1,1);
    i:=Length(E);While (i>0)and(E[i]<>Fermant) do dec(i);
    if (i=0)or(i=Length(E)) then Exposant:='' else begin Exposant:=Copy(E,i+1,Length(E)-i);E:=Copy(E,1,i-1);end;
    If i=Length(E)then E:=Copy(E,1,i-1);If Exposant[1]='^' then delete(Exposant,1,1);
    NumeroLigne:=1;NumeroColonne:=1;
    repeat
      FinColonne:=Pos('‡',E); {marqueur de fin de colonne}
      if FinColonne>0 then  {ce n'est pas la dernière colonne}
       begin E1:=copy(E,1,FinColonne-1);Delete(E,1,FinColonne+length('‡')-1);end{portage UTF-8 : '‡' fait 3 octets}
      else E1:=E; {dernière colonne}
      NumeroLigne:=1;i:=1;
        Repeat
         i:=pos('†',E1);
         if i>0 then {fin d'élément de la colonne}
          begin MatriceChaines[NumeroLigne,NumeroColonne]:=copy(E1,1,i-1);{on prend de la tête à '†'}
          inc(NumeroLigne);if NumeroLigne>NbMaxLig then begin Erreur:=True;EXIT;end;
          delete(E1,1,i+length('†')-1);end; {on retire la tête y compris '† (portage UTF-8 : 3 octets)}
        until i=0;{plus de '†' dans E1}
        MatriceChaines[NumeroLigne,NumeroColonne]:=E1; {dernier élément: ce qui reste}
        if FinColonne>0 then inc(NumeroColonne);
        if NumeroColonne>nbMaxCol then begin Erreur:=True;EXIT;end;
    until FinColonne=0;
    NbLignes:=NumeroLigne;NbColonnes:=NumeroColonne;
   end;

  Procedure RemplitTableauxCadrages;
   var i,j:byte;
   begin
    for i:=1 to NbLignes do begin HauteursLignes[i]:=0;AudessusCommun[i]:=0;end;
    for j:=1 to NbColonnes do LargeursColonnes[j]:=0;
    for i:=1 to NbLignes do
     for j:=1 to NbColonnes do
      begin
       EncombrementExpG(MatriceChaines[i,j],Audessus,Audessous,Longueur,OkSyntax);
       If AudessusCommun[i]>Audessus then AudessusCommun[i]:=Audessus;
       if LargeursColonnes[j]<Longueur then LargeursColonnes[j]:=Longueur;
       if HauteursLignes[i]<Audessous-Audessus then HauteursLignes[i]:=Audessous-Audessus;
      end;
   end;


var TypExp,TypTexte:FontType;
begin
TypExp:=gras;TypTexte:=normal;
 Erreur:=False;RemplitMatriceChaines;if Erreur then EXIT;
 RemplitTableauxCadrages;
 GetWindowRect(hFenetre,R);HauteurFenetre:=R.Bottom-R.Top;HauteurMatrice:=0;
 for NumeroLigne:=1 to NbLignes do HauteurMatrice:=HauteurMatrice+HauteursLignes[NumeroLigne];
 CorrectionHauteur:=HauteurFenetre/HauteurMatrice;
 X:=0;
  for NumeroColonne:=1 to NbColonnes do
   begin
     Y:=0;
     for NumeroLigne:=1 to NbLignes do
        begin
          ExpFormColExpColTxtTypExpTypTxtTaille(DC,MatriceChaines[NumeroLigne,NumeroColonne]
           ,ht+X/LargL,vt+(Y-AudessusCommun[NumeroLigne])*CorrectionHauteur/HautL,
					 CouleurRVB,CouleurRVB,TypExp,TypTexte,Taille);
          Y:=Y+HauteursLignes[NumeroLigne];
        end;
     X:=X+LargeursColonnes[NumeroColonne];
   end;
  if Exposant<>'' then begin  EncombrementExpG(Exposant,Audessus,Audessous,Longueur,OkSyntax);
   ExpFormColExpColTxtTypExpTypTxtTaille
		(DC,Exposant,ht+X/LargL,vt-Audessus/HautL,CouleurRVB,CouleurRVB,TypExp,TypTexte,Taille);
   Case Fermant of
    ']':begin CrochetOuvrant(DC,0,0,(R.Bottom-R.Top-1)/HautL,CouleurRVB);
        CrochetFermant(DC,(R.Right-R.Left-Longueur)/LargL-1.25,0,(R.Bottom-R.Top-1)/HautL,CouleurRVB);end;
    '|':begin BarreVerticale(DC,0,LargL/4,R.Bottom-R.Top-1,CouleurRVB);
          BarreVerticale(DC,R.Right-R.Left-LargL/4-Longueur,0,R.Bottom-R.Top-1,CouleurRVB);end;
    '(':;
     end;
    end
   else
   Case Fermant of
    ']':begin CrochetOuvrant(DC,0,0,(R.Bottom-R.Top-1)/HautL,CouleurRVB);
        CrochetFermant(DC,(R.Right-R.Left)/LargL-1.25,0,(R.Bottom-R.Top-1)/HautL,CouleurRVB);end;
    '|':begin BarreVerticale(DC,0,LargL/4,R.Bottom-R.Top-1,CouleurRVB);
          BarreVerticale(DC,R.Right-R.Left-LargL/4,0,R.Bottom-R.Top-1,CouleurRVB);end;
    '(':;
     end;

end;

{--------------------------------------------------------------------------------------------------}
Procedure AffecteHauLEtLargL(IndicTaille:byte);
begin
   IndicTaille:=19;
  Case IndicTaille mod 8 of
   1:begin HautL:=10;LargL:=7;end;{TailleNormale: police courrier 8}
   2:begin HautL:=15;LargL:=8;end;{TailleNormale: police courrier 10}
   3:begin HautL:=15;LargL:=10;end;{Taille12: police courrier Taille12, police Courrier 12}
   4:begin HautL:=18;LargL:=14;end;{TailleGrande: police courrier 12}
   Else begin HautL:=15;LargL:=10;end;{comme 3}
  end;
end;

{--------------------------------------------------------------------------------------------------}
Function HauteurExpression(Expression:Pchar;IndicTaille:byte):integer;stdcall;
 var audessus,audessous,longueur:integer;OKsyntax:boolean;
 begin result:=0;if (expression=nil) or (expression='') then exit;
  AffecteHauLEtLargL(IndicTaille);RetireLineFeedEtcTexte(Expression);
  If StrPos(Expression,#13)<>NIL then{si plusieurs lignes}
    Case Expression^ of
     '{':begin
          EncombrementTexteG(Expression+1,Audessus,Audessous,Longueur);{sauter l'accolade}
          Result:=Round(Audessous-Audessus);
         end;
     '[','|':Result:=HauteurMatrice(Expression);
     Else begin
           EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
           Result:=Round(Audessous-Audessus);
          end;
    end{case}
  Else begin{sur la ligne: destiné à être positionné en milieu absolu}
        EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
        Result:=Round(2*Max(Audessous,-Audessus));{équilibrer audessus et en dessous}
       end;
  If result<0 then Result:=0;
 end;

 Function AudessusExpression(Expression:Pchar;IndicTaille:byte):integer;stdcall;
 var audessus,audessous,longueur:integer;OKsyntax:boolean;
 begin result:=0;if (expression=nil) or (expression='') then exit;
  AffecteHauLEtLargL(IndicTaille);RetireLineFeedEtcTexte(Expression);
  If StrPos(Expression,#13)<>NIL then{si plusieurs lignes}
    Case Expression^ of
     '{':begin
          EncombrementTexteG(Expression+1,Audessus,Audessous,Longueur);{sauter l'accolade}
          Result:=Round(Audessus);
       end;
   '[','|':Result:=round(0.5*HauteurMatrice(Expression));
     Else begin
           EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
           Result:=Round(Audessus);
          end;
    end{case}
  Else begin{sur la ligne: destiné à être positionné en milieu absolu}
        EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
        Result:=Round(Audessus);
       end;
  If result>0 then Result:=0;
 end;

 Function AudessousExpression(Expression:Pchar;IndicTaille:byte):integer;stdcall;
 var audessus,audessous,longueur:integer;OKsyntax:boolean;
 begin result:=0;if (expression=nil) or (expression='') then exit;
  AffecteHauLEtLargL(IndicTaille);RetireLineFeedEtcTexte(Expression);
  If StrPos(Expression,#13)<>NIL then{si plusieurs lignes}
    Case Expression^ of
     '{':begin
          EncombrementTexteG(Expression+1,Audessus,Audessous,Longueur);{sauter l'accolade}
          Result:=Round(Audessous);
       end;
   '[','|':Result:=round(0.5*HauteurMatrice(Expression));
		 Else begin
		 beep;
           EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
           Result:=Round(Audessous);
          end;
    end{case}
  Else begin{sur une ligne: destiné à être positionné en milieu absolu}
        EncombrementTexteG(Expression,Audessus,Audessous,Longueur);
        Result:=Round(Audessous);
       end;
  If result<0 then Result:=0;
 end;

{--------------------------------------------------------------------------------------------------}
Function LargeurExpression(Expression:Pchar;IndicTaille:byte):integer;stdcall;
 var audessus,audessous,longueur:integer;OKsyntax,AvecAccolade:boolean;
 begin result:=0;if (expression=nil) or (expression='') then exit;
  AffecteHauLEtLargL(IndicTaille);RetireLineFeedEtcTexte(Expression);
  Case Expression^ of
   '{':begin
        EncombrementTexteG(Expression+1,Audessus,Audessous,Longueur);
        Result:=Longueur+LargL;
       end;
   '[','|':Result:=LargeurMatrice(Expression);
    Else begin
          EncombrementTexteG(Expression,Audessus,Audessous,Longueur);Result:=Longueur;
         end;
   end;
  If result<0 then Result:=0;
 end;
{--------------------------------------------------------------------------------------------------}
Procedure PeindreFenEcritMath(hFenEcritMath:Hwnd;DC:TSurfaceDessin;Expression:Pchar;Couleur,IndicTaille:byte);stdcall;
var  R:TRect;CorrigeHaut,Position:real;Taille:FontTaille;audessus,audessous,longueur:integer;
OKsyntax:boolean;TypExp,TypTexte:FontType;couleurRVB:integer;
 begin couleurRVB:=coulRVBdeNonRVB(couleur); TypTexte:=normal;
 if (expression=nil) or (expression='') then exit;
  Case IndicTaille mod 8 of  {à ajuster}
   1:begin HautL:=10;LargL:=7;Taille:=TaillePetite;corrigeHaut:=0.5;end;
   2:begin HautL:=15;LargL:=8;Taille:=TailleNormale;corrigeHaut:=0.5;end;
   3:begin HautL:=15;LargL:=10;Taille:=Taille12;corrigeHaut:=0.5;end;
   4:begin HautL:=18;LargL:=14;Taille:=TailleGrande;corrigeHaut:=0.5;end;
   Else begin HautL:=15;LargL:=10;Taille:=Taille12;corrigeHaut:=0.5;end;

  end;
  GetWindowRect(hFenEcritMath,R);
  {E:=StrPas(Expression);RetireLineFeedEtc(E);}
  Case IndicTaille div 8 of
   0:TypExp:=Gras; {par défaut}
   1:TypExp:=Italique;
   2:TypExp:=ItaliqueGras;
   3:TypExp:=Normal
  end;
  {Case E[1] of}
  Case Expression^ of
   '{':begin
        inc(Expression);
        EncomBrementTexteG(Expression,Audessus,Audessous,Longueur);
        Position:=(R.bottom-R.Top-Audessous+Audessus)/(2*HautL);
        Accolade(DC,0,Position,(Audessous-Audessus)/HautL,CouleurRVB);
        Position:=Position-Audessus/HautL;
        ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,Expression,1,Position,CouleurRVB,
         CouleurRVB,TypExp,Normal,Taille);
       end;
   '[':begin
        EcritMatrice(hFenEcritMath,DC,Expression,0,0,CouleurRVB,Taille);
       end;
   '|':begin
        EcritMatrice(hFenEcritMath,DC,Expression,0,0,CouleurRVB,Taille);
       end;
   Else
    begin
      If StrPos(Expression,#13)<>NIL then{si plusieurs lignes, traiter comme un système}
       begin
        EncomBrementTexteG(Expression,Audessus,Audessous,Longueur);
        Position:=(R.bottom-R.Top-Audessous+Audessus)/(2*HautL);
        Position:=Position-Audessus/HautL;
        if IndicTaille=1 then Position:=Position-0.35;
        ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,Expression,0,Position,CouleurRVB,CouleurRVB,TypExp,Normal,Taille);
       end
      else
       begin
          Position:=(R.bottom-R.Top)/(2*hautL);
          ExpFormColExpColTxtTypExpTypTxtTaille(DC,StrPas(Expression),0
						,Position-corrigeHaut,CouleurRVB,CouleurRVB,TypExp,TypTexte,Taille);
       end
    end
   end;
  end;
{--------------------------------------------------------------------------------------------------}
Procedure PeindreFenEcritMathDansWord(hFenEcritMath:Hwnd;DC:TSurfaceDessin;Expression:Pchar;Couleur,IndicTaille:byte);stdcall;
var  R:TRect;CorrigePourWord,Position:real;Taille:FontTaille;audessus,audessous,longueur:integer;
OKsyntax:boolean;E:string;TypExp:FontType;couleurRVB:integer;
 begin couleurRVB:=coulRVBdeNonRVB(couleur);
  Case IndicTaille mod 8 of  {à ajuster}
   1:begin HautL:=10;LargL:=7;Taille:=TaillePetite;CorrigePourWord:=0.9;end;
   2:begin HautL:=15;LargL:=8;Taille:=TailleNormale;CorrigePourWord:=1.2;end;
   3:begin HautL:=15;LargL:=10;Taille:=Taille12;CorrigePourWord:=1.2;end;
   4:begin HautL:=18;LargL:=14;Taille:=TailleGrande;CorrigePourWord:=1.2;end;
   Else begin HautL:=15;LargL:=10;Taille:=Taille12;CorrigePourWord:=1.2;end;

  end;
  GetWindowRect(hFenEcritMath,R);
  {E:=StrPas(Expression);RetireLineFeedEtc(E);}
  Case IndicTaille div 8 of
   0:TypExp:=Gras; {par défaut}
   1:TypExp:=Italique;
   2:TypExp:=ItaliqueGras;
   3:TypExp:=Normal
  end;
  Case Expression^ of
   '{':begin
        inc(Expression);
        EncomBrementTexteG(Expression,Audessus,Audessous,Longueur);
        Position:=(R.bottom-R.Top-Audessous+Audessus)/(2*HautL);
        Accolade(DC,0,Position,(Audessous-Audessus)/HautL,CouleurRVB);
        Position:=Position-Audessus/HautL;
        ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,Expression,1,Position,CouleurRVB,
         CouleurRVB,TypExp,Normal,Taille);
       end;
   '[':begin
        EcritMatrice(hFenEcritMath,DC,Expression,0,0,CouleurRVB,Taille);
       end;
   '|':begin
        EcritMatrice(hFenEcritMath,DC,Expression,0,0,CouleurRVB,Taille);
       end;
   Else
   begin
        EncomBrementTexteG(Expression,Audessus,Audessous,Longueur);
          {CorrigePourWord:=(R.Bottom-R.Top-Audessous+Audessus)/2;
          infonubox(CorrigePourWord ,' CorrigePourWord  ');
          Position:=(CorrigePourWord-Audessus)/HautL;}
          Position:=-CorrigePourWord*Audessus/HautL;
        ExpFormTexteColExpColTxtTypExpTypTxtTaille(DC,Expression,0,Position,CouleurRVB,
         CouleurRVB,TypExp,Normal,Taille);
         end
   end;
  end;
end.
