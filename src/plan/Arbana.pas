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
{$F+} {PS le 06-04-2004}
Unit Arbana;
{à faire: EXPRESSIONS AVEC DES SYMBOLES DE FONCTION SANS LISTE DE VAR}
{3 avril 99:plus de variables globales}
{SH 3 juin 99: version compatible Delphi..
14 juin 99;16 sept 99}
{SH 9 janv 00: codage RC par ¶
25 janv 00 (mon anniversaire) Syntax en Stdcall
28 mars 00 ~»
26 sept 00 PS le 15-11-00 pour espace ligne 2045
PS le 8-05-2002 ajout d'une copie de Pchar dans encombrementTexteG}

Interface
Uses Windows,BaseType,Baseproc,DesText,SysUtils;

const
Code_SupEgal=#242;Code_InfEgal=#243;Code_et=#244;Code_ou=#245;Code_non=#246;Code_NonEgal=#247;
Code_Vecteur=#248;Code_DebutChaine=#249;Code_FinChaine=#250;{code pour « et » encadrant chaîne traitée comme un scalaire}
Code_ProduitVectoriel=#251;{§ est codé #251 car ord(§)=167, dans la zone pour coder des fonctions}
ChaineEt='et';ChaineOu='ou';ChaineNon='non';
CodePourRien=#254;{pour coder les arguments vides}

NbMaxSymboles=14;
TableSymboles:Array[1..NbMaxSymboles]of string=('>=','<=','<>',ChaineEt,ChaineOu,ChaineNon
      ,'infini','inf','pi','vecteur','vec','rac','²','§');
TableCodesSymboles:Array[1..NbMaxSymboles]of string=(Code_SupEgal,Code_InfEgal,Code_NonEgal
    ,Code_et,Code_ou,Code_non,symb+#165,symb+#165,symb+'p',Code_Vecteur,Code_Vecteur,'sqrt','^2',Code_ProduitVectoriel);

 CodeArcCosh=#0; CodeArcSinh=#1; CodeArcTanh=#2;
CodeArcCos=#3; CodeArcSin=#4; CodeArcTan=#5; CodeMin=#6; CodeMax=#7; CodeAbs=#8;
CodeCosh=#9;CodeSinh=#10; CodeTanh=#11;CodeCos=#12;CodeSin=#13; CodeTan=#14;
CodeExp=#15;CodeIntegr=#16; CodeInt=#17; CodeLn=#18;
 CodeAnp=#19; CodeCnp=#20; CodeSqrt=#21;CodeMu=#22; CodeNorme=#23; CodeAngle=#24;
 CodeRacn=#25;CodeDist=#26;CodeSigma=#27;CodeProd=#28;CodeLim=#29;CodeBar=#30;
 CodeFleche=#31;CodeHat=#32;CodeArcor=#33;CodeArc=#34;
 codeArg=#35;codeRe=#36;codeIm=#37;codeConj=#38;
 {CodeArcCos=#0; CodeArcSin=#1; CodeArcTan=#2; CodeMin=#3; CodeMax=#4; CodeAbs=#5;
 CodeCos=#6;CodeSin=#7; CodeTan=#8; CodeExp=#9;CodeIntegr=#10; CodeInt=#11; CodeLn=#12;
 CodeAnp=#13; CodeCnp=#14; CodeSqrt=#15;CodeMu=#16; CodeNorme=#17; CodeAngle=#18;
 CodeRacn=#19;CodeDist=#20;CodeSigma=#21;CodeProd=#22;CodeLim=#23;CodeBar=#24;
 CodeFleche=#25;CodeHat=#26;CodeArcor=#27;CodeArc=#28;
 codeArg=29;codeRe=30;codeIm=31;codeConj=32;}
{codage des noms de fonctions par le caractère de code ASCI leur indice dans le tableau +128}
TableNomsFonctStandard:Array[0..NbMaxFonctStandard-1] of String=
  ('arccosh','arcsinh','arctanh','arccos','arcsin','arctan','min','max','abs',
  'cosh','sinh','tanh','cos','sin','tan','exp','integrale',
  'int','ln','anp','cnp','sqrt','µ','norm','angle','root','dist','sigma','prod','lim',
  'bar','fleche','hat','arcor','arc','arg','re','im','conj');
 { ('arccos','arcsin','arctan','min','max','abs','cos','sin','tan','exp','integrale',
  'int','ln','anp','cnp','sqrt','µ','norm','angle','root','dist','sigma','prod','lim',
  'bar','fleche','hat','arcor','arc','arg','re','im','conj');}
PetitEspace=0.1;
var
 Suite:array['A'..'z'] of function(n:integer):real;{pour evana}
 (*
 fonc:function(x:real):real;
 AvecLesEtoiles,Deparenthesage:boolean;
 {true: expressions dessinées avec étoiles écrites}
 LaLigne:real;
 Errno:-4..200;
 {n° erreur de syntaxe}
 *)
function LengthSansTildaNiDollar(m:string):integer;
Procedure RetireLineFeedEtc(var E:string);
Procedure RetireLineFeedEtcTexte(var P:pchar);

Procedure CheckSyntax(m:string;var Oksyntax,NonAmbigu:boolean);export;
Procedure ArbredeCalculExt(F:PArbreExt);export;{Construit l'Arbre de F}
procedure LibereExt(F:PArbreExt);export;
function NomVarExt(F:PArbreExt;CodeVariable:Char):String;
function Etoilise(expr:string):string; {ajoute * pour marquer le produit; chaine déja codée}
procedure PreparePourDessin(F:PArbreExt;ht,vt:real);
procedure EncombrementG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);export;
procedure Encombrement(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);export;
procedure EncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);export;
procedure EncombrementExp(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);export;
function Syntax(Expression:PChar):smallint;stdcall;
procedure EncomBrementTexteG(texte:Pchar;var yHaut,yBas,xLong:integer);export;
Function ListeDesVariables(E:Pchar):LongInt;stdcall;

implementation

uses partiesR;{PS}

Procedure RetireLineFeedEtc(var E:string);
{retire les #10 et remplace ¶ par #13}
var i:integer;
begin
 while pos(#10,E)>0 do delete(E,pos(#10,E),1);
 For i:=1 to length(E) do if E[i]='¶' then E[i]:=#13;
end;

Procedure RetireLineFeedEtcTexte(var P:pchar);
{retire les #10 et remplace ¶ par #13 pour un Pchar}
var i:integer;Q:Pchar;
begin
 Repeat
  Q:=StrPos(P,#10);
  if Q<>NIL then for i:=0 to StrLen(Q)-1 do  (Q+i)^:=(Q+i+1)^;
 until StrPos(P,#10)=NIL;
 For i:=0 to StrLen(P)-1 do if (P+i)^='¶' then (P+i)^:=#13;
end;

function LengthSansTildaNiDollar(m:string):integer;
var copie:string;
 begin
  copie:=m;
  while pos('~',copie)>0 do delete(copie,pos('~',copie),1);
  while pos('$',copie)>0 do delete(copie,pos('$',copie),2);
	LengthSansTildaNiDollar:=length(copie);
 end;

procedure minusculise(var texte:string);
var i:byte;
begin for i:=1 to length(texte) do if (texte[i]>='A')and(texte[i]<='Z') then
inc(texte[i],32);end;

procedure CamoufleSymbolesEtRetireBlancs(var texte:string);
{remplace les noms de fonctions par leur code: car de #0 à #31}
var i,j,niveau:integer;morceau:string;
 begin
  i:=1;niveau:=0;{niveau dans les chaînes}
  repeat
   case texte[i]of
    ' ':if niveau=0 then begin delete(texte,i,1);dec(i);end; {retire blanc sauf dans les chaines}
    SymboleDebutChaine:begin texte[i]:=Code_DebutChaine;inc(niveau);end;
    SymboleFinChaine:begin if (i>0) and (texte[i-1]<>symb) then texte[i]:=Code_FinChaine;dec(niveau);end;
    {la groupement ~» signifie le car 187 en symbol}
    else
     if niveau=0 then  {ne pas toucher aux chaines}
      begin
        for j:=1 to NbMaxSymboles do
         begin
          morceau:=copy(texte,i,length(TableSymboles[j]));minusculise(morceau);
					if (morceau=TableSymboles[j])then
           begin
           delete(texte,i,length(TableSymboles[j]));
           insert(TableCodesSymboles[j],texte,i);break;
           end;
         end;
      end;
    end;{case}
    inc(i);
   until i>length(texte);
 end;

function Etoilise(expr:string):string; {ajoute * pour marquer le produit; chaine déja codée}
var i:byte;ci,cj:char;
begin i:=1;
while i<length(expr) do
 begin
	if expr[i]in [Code_Vecteur,CodeDist] then repeat inc(i) until (i>length(expr))or(expr[i]=')'); {saute l'argument}
  if i<length(expr) then
   begin
	  ci:=expr[i];
		cj:=expr[i+1];
	  if ((ci in ['0'..'9',')'])and(cj in [#0..#31,#128..#180,'(',Code_Vecteur]))
    {chiffre suivi de variable (#0..#31), fonction (#128..#180), parenthèse ou vecteur}
    or ((ci in [#0..#31,')','!'])and(cj in ['0'..'9',#0..#31,#128..#180,'(',Code_Vecteur]))
    {variable (#0..#31) suivie de chiffre, variable (#0..#31), fonction (#128..#180) parenthèse ou vect}
		  then begin inc(i);Insert('*',expr,i);end;
   end;
	inc(i);
 end;
etoilise:=expr;
end;

{-----------------------------------------------------------------}
function NomVarExt(F:PArbreExt;CodeVariable:Char):String;
 begin
	NomVarExt:=F^.TableNomsVar[ord(CodeVariable)];
 end;

Procedure RangeNomVarExt(NomVar:String;F:PArbreExt);
{Construit la table des noms de variables en les rangeant par longueur croissante
 afin de chercher dans la formule d'abord les noms longs}
 var i,j:byte;
 begin
		for i:=0 to NbMaxVar do if F^.TableNomsVar[i]=NomVar then EXIT;
		i:=0;
		While length(F^.TableNomsVar[i])>length(NomVar) do inc(i);
		{chercher le numero du 1° nom plus court dans la table}
		for j:=NbMaxVar-1 downto i do F^.TableNomsVar[j+1]:=F^.TableNomsVar[j];
		{décaler de 1 tous les noms à partir de i}
		F^.TableNomsVar[i]:=NomVar;
		{mettre NomVar en i}
 end;

Procedure InitNomsVarEtFonc(var texte:string;F:PArbreExt);
var i,j,niveau:integer;
 begin
	for i:=NbMaxFonctStandard to NbMaxFonct do F^.TableNomsFonct[i]:='';
	for i:=0 to NbMaxVar do F^.TableNomsVar[i]:='';
	F^.TableNomsVar[0]:=symb+'p';
  i:=1;niveau:=0;j:=0;
  repeat {range les chaines entre «» comme var numériques}
   case texte[i] of
    Code_DebutChaine:begin if niveau=0 then j:=i;inc(niveau);end;
    Code_FinChaine:begin dec(niveau);
      if niveau=0 then RangeNomVarExt(copy(texte,j,i-j+1),F);end;
   end;
   inc(i);
  until i>length(texte);
end;

 Procedure RangeNomFonctExt(NomFonct:String;F:PArbreExt);
{Complète la table des noms de fonctions en les rangeant par longueur croissante
 afin de chercher dans la formule d'abord les noms longs}
 var i,j:byte;
 begin
	if F^.TableNomsFonct[NbMaxFOnct]<>'' then EXIT;
	if F^.TableNomsFonct[NbMaxFOnctStandard]='' then F^.TableNomsFonct[NbMaxFOnctStandard]:=NomFonct
	else
	 begin
		for i:=NbMaxFonctStandard to NbMaxFonct do if F^.TableNomsFonct[i]=NomFonct then EXIT;
		i:=NbMaxFonctStandard-1;
		repeat inc(i) until length(F^.TableNomsFonct[i])<=length(NomFonct);
		{chercher le numero du 1° nom plus court dans la table}
		for j:=NbMaxFonct-1 downto i do F^.TableNomsFonct[j+1]:=F^.TableNomsFonct[j];
		{décaler de 1 tous les noms à partir de i}
		F^.TableNomsFonct[i]:=NomFonct;
		{mettre NomFonct en i}
	 end;
 end;

procedure CamoufleNomsDeFonctionsExt(var texte:string;F:PArbreExt);
{remplace les noms de fonctions par leur code: car de #128 à #180}
var i,j,niveau:integer;morceau:string;
 begin
  i:=1;niveau:=0;
  repeat
   case texte[i]of
    Code_DebutChaine:inc(niveau);
    Code_FinChaine:dec(niveau);
    else
     if niveau=0 then
      begin
        for j:=0 to NbMaxFonctStandard-1 do
         begin
          morceau:=copy(texte,i,length(TableNomsFonctStandard [j])+1);minusculise(morceau);
          if (morceau=TableNomsFonctStandard[j]+'(')then
           begin {morceau: bout de texte débutant en i et de longueur la fn std d'indice j}
           delete(texte,i,length(TableNomsFonctStandard[j]));
           insert(chr(j+128),texte,i);break;
           end;
         end;
        for j:=NbMaxFonctStandard to NbMaxFonct do
        begin
         if (F^.TableNomsFonct[j]='')then break;
         if (copy(texte,i,length(F^.TableNomsFonct [j]))=F^.TableNomsFonct[j])then
         begin
           delete(texte,i,length(F^.TableNomsFonct[j]));
           insert(chr(j+128),texte,i);break;
         end;
        end;
      end;
    end;
    inc(i);
   until i>length(texte);
 end;

procedure RangeNomsVarEtCamoufleNomsFonctions(var texte:string;F:PArbreExt);
(*Recherche le suffixe ;f: ou ;s: indiquant les listes de fns ou de var scalaires*)
 var copie,ListeFonct,ListeVar:string;posi:byte;indicSuffixeVide:boolean;

 procedure SuffixeVide;
 var i,j,niveau:integer;
 begin
  indicSuffixeVide:=true;
  CamoufleNomsDeFonctionsExt(texte,F);
  i:=1;niveau:=0;
  repeat
   if Ord(texte[i])=Ord(CodeDist)+128 then
    begin if niveau=0 then repeat inc(i) until (i>Length(texte))or(texte[i]=')')end
   else
   begin
    case texte[i]of
     Code_Vecteur:if niveau=0 then repeat inc(i) until (i>Length(texte))or(texte[i]=')');
     Code_DebutChaine:inc(niveau);
     Code_FinChaine:dec(niveau);
     'A'..'Z','a'..'z',symb:if niveau=0 then if texte[i]=symb then begin RangeNomVarExt(symb+texte[i+1],F);inc(i);end
                            else RangeNomVarExt(texte[i],F);
    end;
    end;
    inc(i);
   until i>length(texte);
 end;

 procedure SuffixeVarScal;begin delete(copie,1,3);ListeVar:=copie;end;

 procedure SuffixeFonct;begin delete(copie,1,3);ListeFonct:=copie;end;

 procedure SuffixeComplet;
	var poss,posf:byte;
	begin
	 posf:=pos(';f:',copie);poss:=pos(';s:',copie);
	 if poss>posf then
		begin
		 delete(copie,posf,3); (*retire ;f: *)
		 ListeFonct:=copy(copie,posf,poss-posf-3);
		 delete(copie,posf,poss-posf);
		 ListeVar:=copy(copie,posf,length(copie)-posf+1);
		end
	 else
		begin
		 delete(copie,poss,3); (*retire ;s: *)
		 ListeVar:=copy(copie,poss,posf-poss-3);
		 delete(copie,poss,posf-poss);
		 ListeFonct:=copy(copie,poss,length(copie)-poss+1);
		end
	end;

begin
 ListeFonct:='';ListeVar:='';indicSuffixeVide:=False;
 copie:=texte;
 while pos(Code_FinChaine,copie)>0 do {retire tout jusqu'au dernier » inclus}
  delete(copie,1,pos(Code_FinChaine,copie));
 if pos(';',copie)>0 then
  begin
   delete(copie,1,pos(';',copie)-1); {retire tout avant le 1° ;}
   texte:=copy(texte,1,length(texte)-length(copie));
  end;
 If pos(';',copie)=0 then SuffixeVide
 else if pos(';f:',copie)=0 then begin if pos(';s:',copie)>0 then SuffixeVarScal end
			else if pos(';s:',copie)=0 then SuffixeFonct
					 else SuffixeComplet;
 while ListeFonct<>'' do
	begin
	 posi:=pos(',',ListeFonct);
	 if posi=0 then begin RangeNomFonctExt(ListeFonct,F);ListeFonct:='';end
	 else begin RangeNomFonctExt(copy(ListeFonct,1,posi-1),F);Delete(ListeFonct,1,posi);end;
	end;
 while ListeVar<>'' do
	begin
	 posi:=pos(',',ListeVar);
	 if posi=0 then begin RangeNomVarExt(ListeVar,F);ListeVar:='';end
	 else begin RangeNomVarExt(copy(ListeVar,1,posi-1),F);Delete(ListeVar,1,posi);end;
	end;
  if not indicSuffixeVide then CamoufleNomsDeFonctionsExt(texte,F);{déjà fait si indicSuffixeVide}
 end;

procedure CamoufleNomsDeVariablesExt(var texte:string;F:PArbreExt);
{remplace les noms de variables par leur code: car de #0 à #31}
var i,j:integer;morceau:string;
 begin
  i:=1;
  repeat
     for j:=0 to nbMaxVar do
      begin
       if (F^.TableNomsVar[j]='')then break;
       morceau:=copy(texte,i,length(F^.TableNomsVar[j]));
       if morceau=F^.TableNomsVar[j] then
       begin
        delete(texte,i,length(F^.TableNomsVar[j]));
        insert(chr(j),texte,i);break;
       end;
      end;
   inc(i);
  until i>length(texte);
 end;

procedure Libere(P:Arbre);
{supprime la variable dynamique arbre P}
 begin
 if P<>NIL then
 With P^ do
	begin
	 CASE Opertyp OF
		0:begin Libere(OperG);Libere(OperD);end;
		1:Libere(Operand);
		4:Libere(OperUn);
		5:Libere(Bloc);
		6:begin Libere(Operand1);Libere(Operand2);end;
		7:begin Libere(Arg1);Libere(Arg2);Libere(Arg3);end;
		8:begin Libere(BorneInf);Libere(BorneSup);Libere(Integrande);Libere(VarDInteg);end;
	 -6:begin Libere(NumVect); Libere(DenomScal); end;
	 -5:Libere(BlocV);
	 -4:begin Libere(OperVect);Libere(OperScal);end;
	 -2:begin Libere(OperG1);Libere(OperD1);end;
	 -1:Libere(OperUn1);
	 end;
	 Dispose(P);
	end;
 end;

procedure typise(var P:arbre;typ:integer);
 begin P^.Parenthese:=false;P^.FacteurGauche:=false;P^.Opertyp:=typ;P^.Bool:=false;end;

function GenZero(SigneOperation:char;P1,P2:Arbre):Arbre;
{joint P1 et P2: cas opération binaire entre scalaires}
var P:Arbre;
begin
 NEW(P);typise(P,0);
 P^.Signe:=SigneOperation;P^.OperG:=P1;P^.OperD:=P2;
 if SigneOperation in ['<','>','=',Code_InfEgal,Code_SupEgal,Code_NonEgal,Code_Et,Code_Ou]
 then P^.Bool:=true else P^.Bool:=false;
 GenZero:=P;
end;

function GenUn(CodeFonction:char;P1:Arbre):Arbre;
{fonction}
var P:Arbre;
begin
 NEW(P);typise(P,1);
 P^.Fcode:=CodeFonction;P^.Operand:=P1;GenUn:=P;
end;

function GenDeux(CodeVariable:char):Arbre;
{variable scalaire}
var P:Arbre;
begin
 NEW(P);typise(P,2);
 P^.CodeVariable:=CodeVariable;GenDeux:=P;
end;

function GenTrois(U:Chaine10):Arbre;
{nombre}
var P:Arbre;
begin NEW(P);typise(P,3);P^.ChaineNb:=U;GenTrois:=P;end;

function GenQuatre(SigneOperation:char;T:Arbre):Arbre;
{opération unaire}
var P:Arbre;
begin NEW(P);typise(P,4);P^.Sigun:=SigneOperation;P^.OperUn:=T;
if SigneOperation=Code_Non then P^.Bool:=true else P^.Bool:=false;
GenQuatre:=P;end;

function GenCinq(T:Arbre):Arbre;
{expression scalaire entre ()}
var P:Arbre;
begin NEW(P);typise(P,5);P^.Parenthese:=False;P^.Bloc:=T;
P^.Bool:=T^.Bool;GenCinq:=P;end;

function GenSix(CodeFonction:char;T1,T2:arbre):Arbre;
{fonc de 2 var}
var P:Arbre;
begin
 New(P);typise(P,6);
 P^.Fcode2:=CodeFonction;P^.Operand1:=T1;P^.Operand2:=T2;GenSix:=P;
end;

function GenSept(CodeFonction:char;T1,T2,T3:arbre):Arbre;
var P:Arbre;
{fonc de 3 var}
begin
 New(P);typise(P,7);
 P^.Fcode3:=CodeFonction;P^.Arg1:=T1;P^.Arg2:=T2;P^.Arg3:=T3;GenSept:=P;
end;

function GenHuit(CodeFonction:char;T1,T2,T3,T4:arbre):Arbre;
{fonc de 4 var}
var P:Arbre;
begin
 New(P);typise(P,8);
 P^.Fcode4:=CodeFonction;P^.BorneInf:=T1;P^.BorneSup:=T2;P^.Integrande:=T3;P^.VarDinteg:=T4;
 GenHuit:=P;
end;

function GenNeuf(NomDeBipoint:Chaine10):Arbre;
{variable vectorielle}
var P:Arbre;
begin
 NEW(P);typise(P,9);
 P^.Nom:=NomDeBipoint;GenNeuf:=P;
end;

function GenMoinsUn(C:char;T:Arbre):Arbre;
{+ ou - un vecteur}
var P:Arbre;
begin NEW(P);typise(P,-1);P^.Sigun1:=C;P^.OperUn1:=T;GenMoinsUn:=P;end;

function GenMoinsDeux(Signe:char;P1,P2:Arbre):Arbre;
{somme ou différence de vecteurs ou produit vectoriel}
var P:Arbre;
begin
 NEW(P);typise(P,-2);
P^.Signe1:=Signe;P^.OperG1:=P1;P^.OperD1:=P2;GenMoinsDeux:=P;
end;

function GenMoinsTrois(NomDeVecteur:Chaine10):Arbre;
{variable vectorielle}
var P:Arbre;
begin
 NEW(P);typise(P,-3);
 P^.Nom:=NomDeVecteur;GenMoinsTrois:=P;
end;

function GenMoinsQuatre(P1,P2:Arbre):Arbre;
{joint P1 et P2: cas scalaire suivi de vect ou vect sur scal}
var P:Arbre;
begin
 NEW(P);typise(P,-4);
P^.OperScal:=P1;P^.OperVect:=P2;GenMoinsQuatre:=P;
end;

function GenMoinsCinq(T:Arbre):Arbre;
{expr entre ()}
var P:Arbre;
begin NEW(P);typise(P,-5);P^.Parenthese:=False;P^.BlocV:=T;GenMoinsCinq:=P;end;

function GenMoinsSix(P1,P2:Arbre):Arbre;
{joint P1 et P2: cas vect sur scal}
var P:Arbre;
begin
 NEW(P);typise(P,-6);
P^.NumVect:=P1;P^.DenomScal:=P2;GenMoinsSix:=P;
end;
{=================================================================================================}
Procedure ArbredeCalculExt(F:PArbreExt);
{transf S en arbre}
 const npile=50;
 var
  S:string;
	Pile:array[1..npile] of Arbre;
	sp,
	{niv de la pile}
	ind:byte;
	{pos courante dans la chaine à analyser}
	YesSyntax,
	{indicateurs de quotient,produit ou puissance: pour l'ambiguïté}
	scalaire:boolean;

 procedure Preparation(F:PArbreExt;var OKSyntax:boolean);
 var  NiveauDeParenthese:integer;i:byte;
 begin
  F^.NumeroErreur:=0;{n° de l'erreur à 0 au début}
  CamoufleSymbolesEtRetireBlancs(S);
  InitNomsVarEtFonc(S,F);
	RangeNomsVarEtCamoufleNomsFonctions(S,F);
	CamoufleNomsdeVariablesExt(S,F);
	S:=Etoilise(S);
  OKSyntax:=(F^.NumeroErreur=0);if not OKSyntax then EXIT;
	NiveauDeParenthese:=0;
	for i:=1 to length(S) do
	 begin
		{vérifie parenthésage}
		if S[i]='(' then inc(NiveauDeParenthese)
		else if S[i]=')' then dec(NiveauDeParenthese);
	 end;
	if NiveauDeParenthese<>0 then
	 begin
		OKSyntax:=false;
		F^.NumeroErreur:=1;
		{Erreur de parenthésage}
	 end
	else
	 begin
		S:=S+#255;
		if length(S)=1 then
		 begin
			OKSyntax:=FALSE;
			F^.NumeroErreur:=2
			{Erreur chaine vide}
		 end
		else
		 begin
			OKSyntax:=TRUE;
			F^.NumeroErreur:=0
		 end;
	 end;
	for i:=1 to npile do Pile[i]:=NIL;
	{init Pile}
	ind:=0;
	SP:=0;
 end;

 procedure Erreur(i:integer);
	begin
	 if YesSyntax then
		begin
		 YesSyntax:=FALSE;
		 F^.NumeroErreur:=i;
		end;
	end;

 procedure Lirenb(S:string;var N:byte;var U:Chaine10);
 {Renvoie dans U la chaine numérique à partir de S[N]
 ne prend pas les blancs en queue; Pt décimal et non virgule}
 var pt,i:byte;
 begin
	pt:=0;
	{compteur de pts décimaux}
	i:=N;
	while S[i+1] IN (['0'..'9','.']) DO
	 begin
		inc(i);
		if S[i]='.' then inc(pt);
	 end;
	if i-N>14 then Erreur(3)
	{écriture de nb trop longue}
	else U:=copy(S,N,i-N+1);
	N:=i;
	if pt>1 then Erreur(4);
	{plus d'un pt décimal}
 end;


 procedure EMPILE(P:Arbre);
 begin inc(sp);Pile[SP]:=P;end;

 procedure DEPILE(var P:Arbre);
 begin P:=Pile[SP];dec(sp);end;

 procedure EXPRESSION;FORWARD;
 procedure RELATION;FORWARD;


 procedure FACT;
 var
	Ufact:Chaine10;
	CodeFonction:char;
	T,T1,T2,T3:Arbre;

 procedure F;
 {cas d'une fonc}
 var par:boolean;
 begin
	CodeFonction:=chr(ord(S[ind])-128);
	inc(ind);
	par:= S[ind]='(';
	if not par
	 then Erreur(6)
	 {ex: cosx}
	else
	 begin
		case CodeFonction of
		 CodeMu:
		 {fonction µ:Arg une rel}
			begin
				expression;Relation;
				if YesSyntax then
				 begin
					DEPILE(T);
					if not(T^.Bool)then Erreur(7);
					 {il faut une rel sinon erreur}
					EMPILE(GenUn(CodeFonction,T))
				 end;
			end;
		 CodeRacn,CodeMin,CodeMax,CodeAnp,codeCnp:
			begin
			 EXPRESSION;
			 if YesSyntax then
				begin
         inc(ind);
				 if S[ind]<>',' then Erreur(8)
				 {le 1° et le 2° arg de Min etc doivent être séparés par une virgule}
         else EXPRESSION;
         if YesSyntax then
					begin
           DEPILE(T1);DEPILE(T2);
           if T1^.Bool or T2^.Bool then Erreur(31);
					 EMPILE(GenSix(CodeFonction,T2,T1));
					end;
        end;
			 end;

		 CodeAngle:
			begin
			 EXPRESSION;
       if YesSyntax then
        begin
         inc(ind);
         if S[ind]<>',' then Erreur(8)
				 {le 1° et le 2° arg de Angle etc doivent être séparés par une virgule}
         else EXPRESSION;
         if YesSyntax then
					begin
					 DEPILE(T1);DEPILE(T);
           {if T1^.Bool or T^.Bool then Erreur(32);
					 if (T1^.OperTyp<0) and (T^.OperTyp<0) then} EMPILE(GenSix(CodeFonction,T,T1))
           {else erreur(15);}
          end;
				end;
			 end;

		 CodeSigma,CodeProd,CodeLim:
      begin
       if(CodeFonction=CodeSigma)or(CodeFonction=CodeProd)
        then begin EXPRESSION;RELATION;end
			 {ex:pour permettre n>0 en bas du sigma ou du PI}
       else EXPRESSION;{limite: var}
       if YesSyntax then
				begin
         inc(ind);
				 if S[ind]<>','then Erreur(8)
				 else if S[ind+1]=','then
								begin
								 if(CodeFonction=CodeSigma)or(CodeFonction=CodeProd)then EMPILE(GenDeux(CodePourRien))
								 {rien en haut du sigma ou du PI}
                 else Erreur(9);
                end
              else begin if (CodeFonction=CodeSigma)or(CodeFonction=CodeProd)
                  then begin EXPRESSION;RELATION;end else EXPRESSION end;
              {exemple sigma de n=1 à n=10...}
         if YesSyntax then
         inc(ind);
         if S[ind]<>',' then Erreur(8)
         else EXPRESSION;
				 if YesSyntax then
          begin
					 DEPILE(T);DEPILE(T2);Depile(T1);
           if T^.Bool then Erreur(33);
           EMPILE(GenSept(CodeFonction,T1,T2,T))
          end;
				end;
			 end;
		 CodeIntegr:{intégrale}
      begin if S[ind+1]=',' then EMPILE(GenDeux(CodePourRien)){pas de borneinf}
      else
       EXPRESSION;RELATION;{borne inf}
			 if YesSyntax then
				begin
				 inc(ind);
				 if S[ind]<>',' then Erreur(8)
				 else if S[ind+1]=',' then EMPILE(GenDeux(CodePourRien)){pas de bornesup}
					else EXPRESSION;{borne Sup}
				 if YesSyntax then
				 inc(ind);
				 if S[ind]<>',' then Erreur(8)
         else if S[ind+1]=',' then EMPILE(GenDeux(CodePourRien)){pas de fonction}
				  else EXPRESSION;{Intégrande}
				 if YesSyntax then
				 inc(ind);
				 if S[ind]<>',' then Erreur(8)
         else if S[ind+1]=')' then EMPILE(GenDeux(CodePourRien)){pas de variable}
				  else EXPRESSION;{var d'intégration}
				 if YesSyntax then
					begin
					 DEPILE(T3);DEPILE(T2);DEPILE(T1);Depile(T);
           if T2^.Bool or T1^.Bool or T^.Bool then Erreur(34);
					 EMPILE(GenHuit(CodeFonction,T,T1,T2,T3))
					end;
				end;
			 end;
     CodeDist:begin
               inc(ind);{pointe sur le 1° car du nom du vecteur}
               UFact:=S[ind];
               while S[ind+1]<>')' do begin inc(ind);Ufact:=Ufact+S[ind];end;
               {pointe sur la )}
               EMPILE(GenNeuf(Ufact));
              end;
		 else {fonction numérique ordinaire à 1, 2 ou 3 var}
			begin
			 EXPRESSION;{1° argument}
			 if YesSyntax then
				begin
         if S[ind+1]=')' then {un seul argument: fonction d'une variable}
          begin
				   DEPILE(T);
           if T^.Bool then Erreur(30);
				   if  (CodeFonction<>CodeNorme) and (T^.Opertyp<0) then begin erreur(-1);EXIT;end;
				   EMPILE(GenUn(CodeFonction,T));
           inc(ind);EXIT;{on sort}
          end;
         inc(ind);
         if  S[ind]=',' then{au lieu de ), on rencontre une virgule}
           begin
            EXPRESSION;{deuxième argument}
            if YesSyntax then{le 2° arg a une syntaxe correcte}
             begin
              inc(ind);
		          if S[ind]=')' then{fonction de 2 variables}
               begin
                DEPILE(T1);DEPILE(T2);
					      EMPILE(GenSix(CodeFonction,T2,T1));
                EXIT;{on sort}
               end;
              if  S[ind]=',' then{au lieu de ), on rencontre de nouveau une virgule}
                begin
                 EXPRESSION;{troisième argument}
                 if YesSyntax then{le 3° arg a une syntaxe correcte}
                  begin
                   inc(ind);
                   if S[ind]=')' then{fonction de 3 variables}
                    begin
                     DEPILE(T1);DEPILE(T2);DEPILE(T3);
                     EMPILE(GenSept(CodeFonction,T3,T2,T1));
                     EXIT;{on sort}
                    end else begin erreur(33);EXIT;end{pas de parenthèse finale}
                  end else begin erreur(34);EXIT;end{le 3° arg a une syntaxe incorrecte}
                end else begin erreur(35);EXIT;end{ni ) ni , après le 2° arg}
             end else begin erreur(34);EXIT;end{le 2° arg a une syntaxe incorrecte}
				   end else begin erreur(35);EXIT;end{ni ) ni , après le 1° arg}
			  end else begin erreur(34);EXIT;end{le 1° arg a une syntaxe incorrecte}
		  end;{du else du case FonctionCode}
     end; {case CodeFonction}
		inc(ind);
		if S[ind]<>')' then Erreur(10);
		{fin de parenthésage Arg fonc}
    end;
   end;

 procedure V;
 {cas d'une var}
 var CodeVariable:char;
 begin
	CodeVariable:=S[ind];
	 case S[ind+1] of
		'''':
		{prime de dérivée après l'identificateur ex: u'}
		 begin
			EMPILE(GenQuatre('''',GenDeux(CodeVariable)));
			inc(ind);
			while S[ind+1]='''' do
			{dérivée seconde etc...}
			 begin
				Depile(T);
				EMPILE(GenQuatre('''',T));
        inc(ind);
       end;
		 end;
     '!':
		 {factoriel après identificateur ex: n!}
			begin
			 EMPILE(GenQuatre('!',GenDeux(CodeVariable)));
       inc(ind);
      end;
		 else EMPILE(GenDeux(CodeVariable))
		 {op unaire autre que dérivation ou factoriel}
		end;
 end;

 procedure E;
 {expr entre parenth}
 var par:boolean;
 begin
	par:= S[ind]='(';
	if par then
	 begin
		EXPRESSION;RELATION;
		if YesSyntax then
		 begin
			DEPILE(T);
			if T^.OperTyp>=0 then EMPILE(GenCinq(T)) else EMPILE(GenMoinsCinq(T));
			inc(ind);
			if S[ind]<>')' then Erreur(11);
			{vérif. fermeture de la )}
      if T^.OperTyp>=0 then {si scalaire entre parenthèses}
			 case S[ind+1] of
			  '!':
			  {factoriel après la ) ex: (n+1)!}
				 begin
				  Depile(T);
				  EMPILE(GenQuatre('!',T));
				  inc(ind);
				 end;
			  '''':while S[ind+1]='''' do
			  {prime de dérivée après une expr entre () ex: (sin(x))' ou (u+v)'}
				 begin
				  DEPILE(T);
				  EMPILE(GenQuatre('''',T));
				  inc(ind);
				 end;
			 end;
		 end
    end
	else Erreur(12);
 end;

procedure VectElem;
{actuellement pas de vérif sur le nom: c'est ce qui est entre le parenthèses}
 var nom:Chaine10;
 begin
	inc(ind);
  if S[ind]<>'(' then begin erreur(57);EXIT;end;
	inc(ind);{pointe sur le 1° car du nom du vecteur}
	nom:=S[ind];
	inc(ind);
	while S[ind]<>')' do begin nom:=nom+S[ind];inc(ind);end;
	{pointe sur la )}
	EMPILE(GenMoinsTrois(nom));
	scalaire:=false;
 end;

 procedure N;
	begin
		 LIRENB(S,ind,Ufact);
		 {nb?}
		if S[ind+1] = '!' then
		{factoriel après le nb ex: 5!}
			begin
			 EMPILE(GenQuatre('!',GenTrois(Ufact)));
			 inc(ind);
			end
		 else EMPILE(GenTrois(Ufact));
	end;

 {corps proc FACT}
 begin
	inc(ind);
  case S[ind] of
   #128..#180:F;{code pour une fonction}
	 #0..#31:V; {code pour une variable}
	 '0'..'9':N;
	 '(':E;
	 Code_Vecteur:VectElem;
	 else Erreur(121);
  end;
 end;

 procedure SFACT(var puiss:boolean);
 var
	C:char;
	T1,T2:Arbre;
 begin
	C:=S[ind+1];
	if (C='^') or (C='_') then
	 begin
		if puiss then erreur(14);
		{ambigu si a^b^c}
		puiss:=true;
		ind:=ind+1;
		FACT;
		if YesSyntax then
		 begin
			DEPILE(T2);DEPILE(T1);
      if T1^.Bool or T2^.Bool then Erreur(29);
			if (T2^.OperTyp>=0) and (T1^.Opertyp>=0)
			or (T1^.OperTyp<0) and (T2^.OperTyp=3) and (T2^.ChaineNb='2') then EMPILE(GenZero(C,T1,T2))
					 else Erreur(-2);
      SFACT(puiss);
     end
   end;
 end;

 procedure FACTEUR;
 var puiss1:boolean;
 begin
	puiss1:=false;FACT;if YesSyntax then SFACT(puiss1);
 end;

 procedure SF(var prod,quot:boolean);
 var
  C:char;
  T1,T2:Arbre;
 begin
	C:=S[ind+1];
	if (C='*') OR (C='/') or (C='&') or (C=Code_ProduitVectoriel) then
   begin
    if quot and ((C='/') or (C='*')) then erreur(14);
    {ambigu si  a/b/c   ou si  a/b*c }
		prod:= C='*';
    quot:= C='/';
    ind:=ind+1;
    FACTEUR;
    if YesSyntax then
     begin
      DEPILE(T2);DEPILE(T1);
			if(T2^.OperTyp>=0)and(T1^.Opertyp>=0)and((C='*')or(C='/'))then EMPILE(GenZero(C,T1,T2))
      {produit de scalaires avec étoile explicite ou quotient de scalaires}
			else if (T2^.OperTyp<0) and (T1^.Opertyp<0) and (C='&') then EMPILE(GenZero('•',T1,T2))
					 {produit scalaire d'expr vect}
					 else if (T2^.OperTyp<0) and (T1^.Opertyp>=0) and (C='*')
						then EMPILE(GenMoinsQuatre(T1,T2))
            {produit d'un scalaire par une expr vect}
					 else if (T1^.OperTyp<0) and (T2^.Opertyp>=0) and (C='/') then EMPILE(GenMoinsSix(T1,T2))
           {quotient d'une expr vect par un scalaire}
           else if (T2^.OperTyp<0) and (T1^.Opertyp<0) and (C=Code_ProduitVectoriel) then EMPILE(GenMoinsDeux(C,T1,T2))
           {produit vectoriel}
					 else Erreur(-3);
			SF(prod,quot);
     end;
   end;
 end;

 procedure TERM;
 var prod,quot:boolean;
 begin
	prod:=false;quot:=false;FACTEUR;if YesSyntax then SF(prod,quot);
 end;

 procedure ST;
 var
  T1,T2:Arbre;
  C:char;
 begin
	C:=S[ind+1];
  if(C='+')OR(C='-')then
   begin
		ind:=ind+1;
    TERM;
    if YesSyntax then
     begin
      DEPILE(T2);DEPILE(T1);
			if (T2^.OperTyp>=0) and (T1^.Opertyp>=0) then EMPILE(GenZero(C,T1,T2))
			else if (T2^.OperTyp<0) and (T1^.Opertyp<0) then EMPILE(GenMoinsDeux(C,T1,T2))
           else Erreur(-4);
			ST;
     end;
   end;
 end;

 procedure EXPRESSION;
 var
	C:char;
  T:Arbre;
 begin
	C:=S[ind+1];
  if ((C='+') OR (C='-')) then
   begin
    ind:=ind+1;
    TERM;
    if YesSyntax then
     begin
      DEPILE(T);
			if T^.Opertyp>=0 then EMPILE(GenQuatre(C,T))
      else EMPILE(GenMoinsUn(C,T));
      ST;
		 end;
   end
  else
   begin
    TERM;if YesSyntax then ST;
   end;
 end;

 procedure RELATION;
 var
  C:char;
  T1,T2:Arbre;
 begin
	C:=S[ind+1];
  if (C='=') or (C='<') or (C='>') or (C=Code_InfEgal) or (C=Code_SupEgal) or (C=Code_NonEgal) then
   begin
    inc(ind);
    EXPRESSION;
    if YesSyntax then
     begin
      DEPILE(T2);DEPILE(T1);
			if (T2^.OperTyp*T1^.Opertyp<0) or (T2^.OperTyp<0) and (T1^.Opertyp<0) and (C<>'=') then Erreur(-4);
			{pas de relation mixte scalaire-vecteur ni d'inégalité entre vecteurs}
			EMPILE(GenZero(C,T1,T2));
      RELATION;
     end;
   end;
  if (C=Code_OU) or (C=Code_ET) then
   begin
    inc(ind);
    EXPRESSION;RELATION;
    if YesSyntax then
     begin
      DEPILE(T2);DEPILE(T1);
      if not(T1^.Bool and T2^.Bool)then Erreur(28);
			EMPILE(GenZero(C,T1,T2));
      RELATION;
     end;
   end;
  if (C=Code_NON)then
   begin
    inc(ind);
    EXPRESSION;
    if YesSyntax then
     begin
      DEPILE(T1);
      if not(T1^.Bool)then Erreur(29);
			EMPILE(GenQuatre(C,T1));
      RELATION;
     end;
   end;
 end;

 (*function ArbredeCalcul*)
 begin
  S:=F^.Expression;
  F^.Arb:=NIL;
  PREPARATION(F,YesSyntax);
  if YesSyntax then
   begin
		Expression;
    Relation;inc(ind);
		if S[ind] <>#255 then Erreur(17);
		if YesSyntax then F^.Arb:=Pile[1]
    else while sp<>0 do begin libere(Pile[sp]);dec(sp);end;
   end;
 end;
{*************************************************************************************************}

procedure LibereExt(F:PArbreExt);
 begin
  Libere(F^.Arb);
  Dispose(F);
  F:=NIL;
 end;

Procedure CheckSyntax(m:string;var Oksyntax,NonAmbigu:boolean);
 var F:PArbreExt;
 begin
  New(F);F^.Expression:=m;
  ArbredeCalculExt(F);
  OkSyntax:=(F^.NumeroErreur=0);
  NonAmbigu:=(F^.NumeroErreur<>-1);
	LibereExt(F);
 end;


procedure MarqueFacteurGauche(P:Arbre);
{met l'étiquette FacteurGauche à true si le noeud est
facteur gauche d'un produit: pour parenthéser}
begin
with P^ do
 Case Opertyp of
  0:
   begin
		if Signe = '*' then
     begin
      OperG^.FacteurGauche:=true;
      OperD^.FacteurGauche:=FacteurGauche;
     end;
    MarqueFacteurGauche(OperG);
    MarqueFacteurGauche(OperD);
   end;
  1:MarqueFacteurGauche(Operand);
  4:
   begin
    OperUn^.FacteurGauche:=FacteurGauche;
    MarqueFacteurGauche(OperUn);
   end;
  5:
   begin
    Bloc^.FacteurGauche:=FacteurGauche;
    {transmettre au bloc}
    MarqueFacteurGauche(Bloc);
   end;
   7:
    begin
     MarqueFacteurGauche(Arg1);
     MarqueFacteurGauche(Arg2);
     MarqueFacteurGauche(Arg3);
    end;
   8:
    begin
     MarqueFacteurGauche(BorneSup);
     MarqueFacteurGauche(BorneInf);
     MarqueFacteurGauche(Integrande);
     MarqueFacteurGauche(VarDinteg);
    end;
 end;
end;

function CommenceParNombre(p:arbre):boolean;
{true si l'écriture déparenthésée de P commence par un nb}
 begin
  case P^.Opertyp of
   0:
    case P^.Signe of
     '^':if (P^.OperG^.Opertyp in [3,9]) then CommenceParNombre:=true
     {puissance d'un nombre ou d'une distance}
         else CommenceParNombre:=false;
		 '*':CommenceParNombre:=CommenceParNombre(P^.OperG);
     else CommenceParNombre:=false;
    end;
   3,9:CommenceParNombre:=true;
   {nombre ou distance}
   5:CommenceParNombre:=CommenceParNombre(P^.Bloc);
   else CommenceParNombre:=false;
  end;
 end;

function FinitParNombre(p:arbre):boolean;
 begin
  case P^.Opertyp of
	 0:if P^.Signe = '*' then FinitParNombre:=FinitParNombre(P^.OperD)
     else FinitParNombre:=false;
   3,9:FinitParNombre:=true;
   {nombre ou distance}
   4:FinitParNombre:=FinitParNombre(P^.OperUn);
   5:FinitParNombre:=FinitParNombre(P^.Bloc);
   else FinitParNombre:=false;
  end;
 end;

procedure Parenthesage(P:Arbre);
{Affecte etiquettes Parenthese et r‚tablit * entre 2 nb c“te … c“te aprŠs d‚parenth‚sage}
 begin
 With P^ do
  CASE Opertyp OF
   0:
	 begin
   Case Signe of
		'*':
     begin
      if (OperG^.Opertyp=5) and ((OperG^.Bloc^.Opertyp=0)
       and (OperG^.Bloc^.Signe in ['+','-'])
      {cas de (A+B)C ou (A-B)C}
      or (OperG^.Bloc^.Opertyp=4))
      {cas de (+A)B ou de (-A)B}
			then OperG^.Parenthese:=true;

			if (OperD^.Opertyp=5) and (OperD^.Bloc^.Opertyp=0)
       and (OperD^.Bloc^.Signe in ['+','-'])
      {cas de a(A+B) ou a(A-B)}
			 or (OperD^.Opertyp=5) and (OperD^.Bloc^.Opertyp=4)
      {cas de a(+B) ou a(-B)}
       then OperD^.Parenthese:=true;

       if FinitParNombre(OperG) and CommenceParNombre(OperD)
        then Signe:='×';
       {ex (a5*4)(3b) ne doit pas donner a5*43b mais a5*4*3b}
		 end;
		'•':
     begin
			if (OperG^.Opertyp=-5) then OperG^.Parenthese:=true;
			if (OperD^.Opertyp=-5) then OperD^.Parenthese:=true;
		 end;
		'/':begin OperG^.Parenthese:=false;OperD^.Parenthese:=false;end;
    '^','_':
     begin
			if (OperG^.Opertyp=1) and not (OperG^.Fcode in [CodeAbs,CodeNorme])
      {écrire (cosx)^y et non cosx^y}
			 or (OperG^.Opertyp=0)
			 or (OperG^.Opertyp=4)
			 or (OperG^.Opertyp=5)
			 or (OperG^.Opertyp=6)
			 or (OperG^.Opertyp=7)
			 or (OperG^.Opertyp=8)
			 or (OperG^.Opertyp=-6)
			 or (OperG^.Opertyp=-5)
			 or (OperG^.Opertyp=-4)
			 or (OperG^.Opertyp=-2)
			 or (OperG^.Opertyp=-1) then OperG^.Parenthese:=true;

      if (OperD^.Opertyp=5) and (OperD^.Bloc^.Opertyp=0)
       and (OperD^.Bloc^.Signe in ['^','_']) then OperD^.Parenthese:=true
      {a^b^c interprété comme a^(b^c); conf ambiguité}
      else OperD^.Parenthese:=false;
     end;
    '+','-':
     begin
			if (OperD^.Opertyp=5) and ((OperD^.Bloc^.Opertyp=4)
			{cas de a±(±B)}
				or (OperD^.Bloc^.Opertyp=0) and (OperD^.Bloc^.Signe in ['-','+']))
       then OperD^.Parenthese:=true;
     end;
    end;{case Signe}
    Parenthesage(OperG);Parenthesage(OperD);
   end;
   1:
    begin
		 if not (Fcode in [CodeAbs,CodeSqrt,CodeNorme,CodeBar,CodeFleche,CodeHat,CodeArcor,CodeArc]) then
      begin
       if FacteurGauche then Parenthese:=true;
			 Operand^.Parenthese:=False;
       {parenthese autour de la fonct. si facteurGauche mais pas abs ou rac: ex (cosx)t}
       if (Operand^.Opertyp=0) and (Operand^.Signe<>'/')
				or (Operand^.Opertyp in [1,4..8])
				or (Fcode in [CodeInt,CodeExp {PS rajout ci-dessous}
        ,CodeArcCosh,CodeArcSinh,CodeArcTanh,CodeArcCos,CodeArcSin,CodeArcTan,CodeCosh
        ,CodeSinh,CodeTanh,CodeCos,CodeSin,CodeTan,CodeLn,codeArg,codeRe,codeIm
        ]+[chr(NbMaxFonctStandard)..chr(NbMaxFonct)])
				then Operand^.parenthese:=true;
       {pas de parenth si l'Arg est une var, une rac ou un quot
			 mais parenth si somme, prod fonc etc.. On parenthese exp,int et les fonctions perso}
      end
     else Operand^.Parenthese:=false;
     Parenthesage(Operand);
    end;
   4:
    begin
     if (OperUn^.Opertyp=5)
     then OperUn^.Parenthese:=true;
     {garder la parenth si bloc ex: -(a+b) ou (u+v)' ou +(-x)}
     Parenthesage(OperUn);
    end;
   5:
    begin
     Bloc^.Parenthese:=Parenthese;
		 Parenthese:=false;
     {transmettre au bloc,ne pas marquer P, pour que Long=Bloc^.Long}
     if(Bloc^.Opertyp=5)or(Bloc^.Bool)then Bloc^.Parenthese:=true;
     {cas des doubles (): ex ((a+b))}
     Parenthesage(Bloc);
    end;
   6:
    begin
     if FacteurGauche then Parenthese:=true;
     Parenthesage(Operand1);
     Parenthesage(Operand2);
    end;
   7:
    begin
     if FacteurGauche then Parenthese:=true;
     Parenthesage(Arg1);
     Parenthesage(Arg2);
     Parenthesage(Arg3);
    end;
   8:
    begin
     if (BorneSup^.Opertyp=2) and (BorneSup^.CodeVariable=CodePourRien)
     and (BorneInf^.Opertyp=2) and (BorneInf^.CodeVariable=CodePourRien)
     and (Integrande^.Opertyp=2) and (Integrande^.CodeVariable=CodePourRien)
     and (VarDinteg^.Opertyp=2) and (VarDinteg^.CodeVariable=CodePourRien)
      then Parenthese:=false {simple signe somme}
     else begin
     if FacteurGauche then Parenthese:=true;
     Parenthesage(BorneSup);
     Parenthesage(BorneInf);
     Parenthesage(Integrande);
     Parenthesage(VarDinteg); end;
    end;
  -1:Parenthesage(OperUn1);
  -2:begin
     Parenthesage(OperG1);Parenthesage(OperD1);
     end;
	-4:
		 begin
			if (OperScal^.Opertyp=5) and (OperScal^.Bloc^.Opertyp=0)
			 and (OperScal^.Bloc^.Signe in ['+','-'])
      {cas de (A+B)vec}
			then OperScal^.Parenthese:=true;
			if (OperVect^.Opertyp=-5)
      {cas de a(vec+vec)}
			 then OperVect^.Parenthese:=true;
       Parenthesage(OperScal);Parenthesage(OperVect);
		 end;
	-5:
    begin
     BlocV^.Parenthese:=Parenthese;
		 Parenthese:=false;
     {transmettre au bloc,ne pas marquer P, pour que Long=Bloc^.Long}
     if(BlocV^.Opertyp=-5)then BlocV^.Parenthese:=true;
     {cas des doubles ()}
     Parenthesage(BlocV);
    end;
	-6:
		 begin
			NumVect^.Parenthese:=false;
			DenomScal^.Parenthese:=false;
       Parenthesage(NumVect);Parenthesage(DenomScal);
		 end;
	end;
 end;

Procedure MesureChaine(m:string;var Top,Bas,Long:real);
var OkSyntax:boolean;Audessus,Audessous,Longueur:integer;
begin
 Delete(m,1,1);Delete(m,Length(m),1);
 (*
 EncombrementExpG(m,Audessus,Audessous,Longueur,OkSyntax); {Récursion !!}
 top:=Audessus/HautL;Bas:=Audessous/HautL;Long:=Longueur/LargL;
 *)
 Long:=LengthSansTildaNiDollar(m);
end;

procedure MesureVariableExt(F:PArbreExt;Code:char;var Top,Bas,Long:real);
var m:String;nbsymb:byte;
 begin
  if Code=CodePourRien then begin top:=0;bas:=0;Long:=0;exit;end;
	Top:=0;bas:=1;nbsymb:=0;m:=NomVarExt(F,Code);
	while pos(symb,m)>0 do begin inc(nbsymb);delete(m,pos(symb,m),1);end;
  {compte le nombre de symb dans le nom}
	m:=NomVarExt(F,Code);if majuscule(m)='PI' then begin bas:=1;Long:=1;EXIT;end;
  if m[1]=Code_DebutChaine then begin MesureChaine(m,Top,Bas,Long);EXIT;end;
	if (length(m)=1) or (length(m)=2) and (m[1]=symb) then begin Long:=1;end
	 else if not (m[2] in ['''','"']) then begin Long:=length(m)-nbsymb;Bas:=1.5;end
		else if length(m)=2 then begin Long:=2;end {cas A' ou A"}
		 else begin Long:=length(m)-1;Bas:=1.5;end; {cas A'1 }
 end;

procedure MesureBipoint(Nom:Chaine10;var Top,Bas,Long:real);
{2 noms de points séparés par une virgule}
var NomOrigine,NomExtremite:chaine10;posvirg:byte;
 begin
	Top:=0;Long:=Length(nom)-1;Bas:=1;
	{retirer 1 à la longueur car il y a une virgule qu'on écrira pas}
	if ((length(nom)=3) and (nom[2]=',')) then  EXIT;
  posVirg:=pos(',',Nom);
  NomOrigine:=Copy(Nom,1,posVirg-1);NomExtremite:=Copy(Nom,posVirg+1,Length(Nom)-PosVirg);
	{nom à une lettre ou 2 lettres séparées par une virgule}
	If ((length(NomOrigine)=1)or(length(NomOrigine)=2)and((NomOrigine[2]='''')or(NomOrigine[2]='"')))
  {si le premier nom est une lettre ou une lettre primée ou secondée}
  and ((length(NomExtremite)=1)or(length(NomExtremite)=2) and ((NomExtremite[2]='''')or(NomExtremite[2]='"')))then
  {et s'il en est de même pour le second, alors ne rien faire}
   else Bas:=1.5;
  {sinon il y aura un indice car un des noms est à rallonge}
 end;

procedure MesureVecteur(Nom:Chaine10;var Top,Bas,Long:real);
{un identificateur ou 2 séparés par une virgule}
 begin
	Top:=-0.2;Long:=Length(nom)-Ord(pos(',',nom)>0);
	{retirer 1 à la longueur s'il y a une virgule}
	if (length(nom)=1) or ((length(nom)=3) and (nom[2]=',')) then  Bas:=1
	{nom à une lettre ou 2 lettres séparées par une virgule}
		else Bas:=1.5;
 end;

procedure MesureFonctionExt(F:PArbreExt;Fcode:char;var Top,Bas,Long:real);
var m:String;NumeroFonction:byte;
 begin NumeroFonction:=ord(Fcode);
  if NumeroFonction<NbMaxFonctStandard then
   begin
    m:=TableNomsFonctStandard[NumeroFonction];
    case FCode of
     CodeSqrt:begin Long:=0.5*(Bas-Top);EXIT;end;
     CodeBar,CodeFleche,CodeHat,CodeArcor,CodeArc:begin long:=0;EXIT;end;
     CodeAbs,CodeNorme:begin Long:=2;EXIT;end;
     else begin Long:=length(m);EXIT;end;
    end
   end
  else
    begin
	   m:=F^.TableNomsFonct[NumeroFonction];
	   while pos(symb,m)>0 do delete(m,pos(symb,m),1);
		if length(m)=1 then begin Long:=1;Bas:=1;end
		 else if not (m[2] in ['''','"']) then begin Long:=length(m);Bas:=1.5;end
			else if length(m)=2 then begin Long:=2;Bas:=1;end
			 else begin Long:=length(m)-1;Bas:=1.5;end;
	 end
 end;

function LongueurFonct(F:PArbreExt;Fcode:char):real;
 var Top,Bas,Long:real;
 begin
	MesureFonctionExt(F,Fcode,Top,Bas,Long);
	LongueurFonct:=Long;
 end;


procedure LHB(F:PArbreExt;P:Arbre);
{Calcule les étiquettes Top, Bas et Long pour chaque noeud
de l'arbre P, des feuilles à la racine; Pour un car ordinaire, Top=0, Bas=1}
 begin
 With P^ do
	CASE Opertyp OF
	 0:
		begin
		 LHB(F,OperG);LHB(F,OperD);
		 Case Signe of
		 '/':
			begin
			 Long:=Max(OperG^.Long,OperD^.Long)+1;
			 {longueur du trait de Fraction}
			 Top:=OperG^.Top-OperG^.Bas+0.4;
			 {numérateur}
			 Bas:=OperD^.Bas-OperD^.Top+0.65;
			 {dénominateur}
			end;
		 '^':
			begin
			 Long:=OperG^.Long+OperD^.Long;
			 {on n'écrit pas le signe ^}
			 Top:=OperG^.Top+OperD^.Top-OperD^.Bas+0.5;
			 {=Operg^.Top-taille(exposant)+0.5}
			 Bas:=OperG^.Bas;
			end;
		 sp_Indice:
			begin
			{un indice}
			 Long:=OperG^.Long+OperD^.Long;
			 {on n'‚crit pas le signe sp_Indice}
			 Top:=OperG^.Top;
			 Bas:=OperG^.Bas-OperD^.Top+OperD^.Bas-0.5;
			 {=OperG^.Bas+taille(indice)-0.5};
			end;
		 else
			begin
       case Signe of
       '+','-','•','×':Long:=OperG^.Long+OperD^.Long+1+2*PetitEspace;{petit esp. avant signe et après}
       '*':Long:=OperG^.Long+OperD^.Long+PetitEspace;{pas de signe de mult: petit espace}
       '^':Long:=OperG^.Long+OperD^.Long;{pas d'espace entre}
       Code_Ou:Long:=OperG^.Long+OperD^.Long+length(ChaineOu)+4*PetitEspace;{2 petit esp avant et 2 après}
       Code_Et:Long:=OperG^.Long+OperD^.Long+length(ChaineEt)+4*PetitEspace;{idem}
			 '=','>','<',Code_InfEgal,Code_SupEgal,Code_NonEgal:Long:=OperG^.Long+OperD^.Long+1+4*PetitEspace;
       end;
 			 Top:=Min(OperG^.Top,OperD^.Top);
			 Bas:=Max(OperG^.Bas,OperD^.Bas);
			end;
		 end;
		end;
	1:
	 begin
		LHB(F,Operand);Top:=Operand^.Top;Bas:=Operand^.Bas;
		MesureFonctionExt(F,Fcode,Top,Bas,Long);
		Long:=Long+Operand^.Long+PetitEspace;
    case FCode of
      CodeSqrt:begin Top:=Operand^.Top-0.25;Bas:=Operand^.Bas;end;
      CodeAbs:begin Top:=Operand^.Top-0.125;Bas:=Operand^.Bas+0.125;end;
         {les barres de abs doivent dépasser pour imbrication}
      CodeBar,CodeFleche:begin Long:=Operand^.Long;Top:=Operand^.Top-0.125;Bas:=Operand^.Bas;end;
      CodeHat,CodeArcor,CodeArc:begin Long:=Operand^.Long;Top:=Operand^.Top-1;Bas:=Operand^.Bas;end;
      else begin Top:=Min(Top,Operand^.Top);Bas:=Max(Bas,Operand^.Bas);end;
      end;
	 end;
	2:begin
		 MesureVariableExt(F,CodeVariable,Top,Bas,Long);
	 end;

	3:begin
		Top:=0;
		Bas:=1;
		Long:=Length(chaineNb);
	 end;
	4:
	 begin
		LHB(F,OperUn);
		Top:=OperUn^.Top;
		Bas:=OperUn^.Bas;
		if Sigun<>Code_Non then Long:=Length(Sigun)+OperUn^.Long
    else Long:=Length(ChaineNon)+OperUn^.Long+0.5;
	 end;
	5:begin
		 LHB(F,Bloc);
		 Top:=Bloc^.Top;
		 Bas:=Bloc^.Bas;
		 Long:=Bloc^.Long;
		end;
	6:
   begin
    LHB(F,Operand1);LHB(F,Operand2);
    case Fcode2 of
		 CodeRacn:
			begin
			 Top:=Operand2^.Top+Operand1^.Top-Operand1^.Bas+0.5;
			 {… cause de l'exposant}
			 Bas:=Operand2^.Bas;
			 Long:=Operand1^.Long+Operand2^.Long+1.5;
			end;
		 CodeAngle:
			begin
       Long:=1+Operand1^.Long+Operand2^.Long;
			 Top:=Min(Operand1^.Top,Operand2^.Top)-1.2;
       Bas:=Max(Operand1^.Bas,Operand2^.Bas);
			end;
		 CodeAnp,CodeCnp:
			begin
			 Long:=1+Max(Operand1^.Long,Operand2^.Long);
			 Top:=Operand2^.Top-Operand2^.Bas+0.5;
			 Bas:=Operand1^.Bas-Operand1^.Top+0.5;
			end;
		 else {autre fonction numérique de 2 var}
			begin
			 MesureFonctionExt(F,Fcode2,Top,Bas,Long);
			 Long:=Long+3+Operand1^.Long+Operand2^.Long;
			 Top:=Min(Top,Min(Operand1^.Top,Operand2^.Top));
			 Bas:=Max(Bas,Max(Operand1^.Bas,Operand2^.Bas));
			end;
		end;{case Fcode2}
	 end;
	7:begin
		 LHB(F,Arg1);
		 LHB(F,Arg2);
		 LHB(F,Arg3);
		 Case Fcode3 of
			CodeSigma,CodeProd:
			 begin
				Top:=Arg2^.Top-Arg2^.Bas+Arg3^.Top-0.25;
				{=Top de Arg3-taille(Arg2)-0.5}
				if Arg2=NIL then Top:=Arg3^.Top;
				{pas de borne sup}
				Bas:=Arg1^.Bas-Arg1^.Top+Arg3^.Bas+0.25;
				{=Bas de Arg3+taille(Arg1)}
				Long:=Max(Max(Max(Max(Arg1^.Long,Arg2^.Long)/2,1)+1+1+Arg3^.Long,Arg1^.Long),Arg2^.Long);
			 end;
			CodeLim:
			 begin
				Top:=Arg3^.Top;
				Bas:=Max(Arg3^.Bas,1+Max(Arg1^.Bas-Arg1^.Top,Arg2^.Bas-Arg2^.Top));
				{ce qui est sous 'lim' commence … 1 sous}
				Long:=Arg1^.Long+Arg2^.Long+2+Arg3^.Long;
			 end;
		  else {fonction numérique de 3 var}
       begin
        MesureFonctionExt(F,Fcode3,Top,Bas,Long);
        Long:=Long+4+Arg1^.Long+Arg2^.Long+Arg3^.Long;
        Top:=Min(Top,Min(Arg3^.Top,Min(Arg1^.Top,Arg2^.Top)));
        Bas:=Max(Bas,Max(Arg3^.Bas,Max(Arg1^.Bas,Arg2^.Bas)));
       end;
		 end;{Case Fcode3}
    end;
	8:begin
		 LHB(F,BorneInf);
		 LHB(F,BorneSup);
		 LHB(F,Integrande);
		 LHB(F,VarDinteg);
		 Top:=BorneSup^.Top-BorneSup^.Bas+Min(Integrande^.Top,VarDinteg^.Top)-0.5;
		 {=Top f(x)dx - taille(BorneSup)-0.5}
		 Bas:=Borneinf^.Bas-BorneInf^.Top+Max(Integrande^.Bas,VarDinteg^.Bas)+0.5;
		 {Bas de f(x)dx + taille(BorneInf)+0.5}
		 Long:=Max(Max(Integrande^.Long+2.5+VarDinteg^.Long,1.5+BorneSup^.Long),1+BorneInf^.Long);
     If  BorneInf^.Long+BorneSup^.Long+Integrande^.Long+VarDinteg^.Long=0 then
      begin Long:=1;Top:=-1;Bas:=1.5;end;{arbitraire: pour un simple signe somme}
		end;
	9:begin
		MesureBipoint(Nom,Top,Bas,Long);
	 end;
	-1:begin
		LHB(F,OperUn1);
		Top:=OperUn1^.Top;
		Bas:=OperUn1^.Bas;
		Long:=Length(Sigun1)+OperUn1^.Long;
	 end;

	-2:begin
			LHB(F,OperG1);LHB(F,OperD1);
			Long:=OperG1^.Long+OperD1^.Long + 1+2*PetitEspace;
      {quart d'espace autour du signe d'opération}
      if signe1=Code_ProduitVectoriel then Long:=Long+2*PetitEspace;
      {plus écarté si produit vectoriel car le signe est gros (police symbol)}
			Top:=Min(OperG1^.Top,OperD1^.Top);
			Bas:=Max(OperG1^.Bas,OperD1^.Bas);
		 end;
	-3:
	 begin
		MesureVecteur(Nom,Top,Bas,Long);
	 end;
	-4:begin
			LHB(F,OperScal);LHB(F,OperVect);
			Long:=OperScal^.Long+OperVect^.Long+PetitEspace;
			Top:=Min(OperScal^.Top,OperVect^.Top);
			Bas:=Max(OperScal^.Bas,OperVect^.Bas);
		 end;
	-5:begin
		 LHB(F,BlocV);
		 Top:=BlocV^.Top;
		 Bas:=BlocV^.Bas;
		 Long:=BlocV^.Long;
		end;
	-6:begin
			LHB(F,NumVect);LHB(F,DenomScal);
			Long:=Max(NumVect^.Long,DenomScal^.Long)+1;
			{longueur du trait de Fraction}
			Top:=NumVect^.Top-NumVect^.Bas;
			{num‚rateur}
			Bas:=DenomScal^.Bas-DenomScal^.Top+0.65;
			{dénominateur}
		 end;

	end;

	if P^.Parenthese then P^.Long:=P^.Long+2;
	{si parenthèsé, augmenter la longueur de 2}
	if P^.Parenthese then
	 begin P^.Top:=P^.Top-0.05;P^.Bas:=P^.Bas+0.05;end;
	{ajustement de la taille des parenthèses suivant le niveau de parenthèsage}
end;


procedure Lignage(P:Arbre);
{calcule les étiquettes Lignes de la racine aux feuilles}
 begin
	With P^ do
  CASE Opertyp OF
   0:
    begin
		 Case Signe of
      '/':
       begin
        OperG^.Ligne:=Ligne+Top-OperG^.Top;
				OperD^.Ligne:=Ligne+Bas-OperD^.Bas;
       end;
      '^':
       begin
        OperG^.Ligne:=Ligne;
        OperD^.Ligne:=Ligne+Top-OperD^.Top;
       end;
      sp_Indice:
       begin
        OperG^.Ligne:=Ligne;
        OperD^.Ligne:=Ligne+Bas-OperD^.Bas;
       end;
			else
       begin
				OperG^.Ligne:=Ligne;
				OperD^.Ligne:=Ligne;
       end;
			end;
     Lignage(OperG);Lignage(OperD);
		end;
   1:
    begin
     Operand^.Ligne:=Ligne;
		 Lignage(Operand);
    end;
   4:
    begin
     OperUn^.Ligne:=Ligne;
		 Lignage(OperUn);
    end;
	 5:
    begin
     Bloc^.Ligne:=Ligne;
     Lignage(Bloc);
    end;
	 6:
		begin
		 case FCode2 of
		 CodeRacn:
			begin
			 Operand1^.Ligne:=Ligne+Top-Operand1^.Top;
			 Operand2^.Ligne:=Ligne;
			end;
		 CodeAnp,CodeCnp:
			begin
				Operand1^.Ligne:=Ligne+Bas-Operand1^.Bas;
				Operand2^.Ligne:=Ligne+Top-Operand2^.Top;
			end;
		 else
			begin
				Operand1^.Ligne:=Ligne;
				Operand2^.Ligne:=Ligne;
			end;
		 end;
		 Lignage(Operand1);Lignage(Operand2);
		end;
	 7:
		begin
		 case Fcode3 of
			CodeSigma,CodeProd:
			 begin
				Arg2^.Ligne:=Ligne+Top-Arg2^.Top;
        Arg1^.Ligne:=Ligne+Bas-Arg1^.Bas;
        Arg3^.Ligne:=Ligne;
       end;
			CodeLim:
       begin
        Arg1^.Ligne:=Ligne-Min(Arg1^.Top,Arg2^.Top)+0.75;
        {=0.75+Top de ce qui est sous 'lim':un peu collé dessous}
        Arg2^.Ligne:=Arg1^.Ligne;
        Arg3^.Ligne:=Ligne;
       end;
      else
       begin
         Arg1^.Ligne:=Ligne;
         Arg2^.Ligne:=Ligne;
         Arg3^.Ligne:=Ligne;
       end;
     end;
     Lignage(Arg1);
     Lignage(Arg2);
		 Lignage(Arg3);
		end;
   8:
    begin
     BorneSup^.Ligne:=Ligne+Top-BorneSup^.Top;
		 BorneInf^.Ligne:=Ligne+Bas-BorneInf^.Bas;
     Integrande^.Ligne:=Ligne;
     VarDinteg^.Ligne:=Ligne;
		 Lignage(BorneSup);
		 Lignage(BorneInf);
		 Lignage(Integrande);
     Lignage(VarDinteg);
    end;
	 -1:
    begin
     OperUn1^.Ligne:=Ligne;
		 Lignage(OperUn1);
    end;
	 -2:begin
			 OperG1^.Ligne:=Ligne;
			 OperD1^.Ligne:=Ligne;
			 Lignage(OperG1);Lignage(OperD1);
			end;
	 -4:begin
        OperScal^.Ligne:=Ligne;
        OperVect^.Ligne:=Ligne;
		 		Lignage(OperScal);Lignage(OperVect);
			 end;
	 -5:
    begin
     BlocV^.Ligne:=Ligne;
     Lignage(BlocV);
    end;
	 -6:begin
			 NumVect^.Ligne:=Ligne-NumVect^.Bas+0.4;{bricolage!!}
			 DenomScal^.Ligne:=Ligne+Bas-DenomScal^.Bas;
			 Lignage(NumVect);Lignage(DenomScal);
			end;

	end;
 end;

procedure Colonnage(F:PArbreExt;P:Arbre);
{calcule les ‚tiquettes Colonne de la racine aux feuilles}
var par:byte;
	begin
	par:=Ord(P^.Parenthese);
	{1 si parenth,0 sinon}
	With P^ do
	CASE Opertyp OF
	 0:
		begin
		 OperG^.Colonne:=Colonne+par;
		 Case Signe of
       '+','-','•','×':OperD^.Colonne:=Colonne+OperG^.Long+1+2*PetitEspace;
       '*':OperD^.Colonne:=Colonne+OperG^.Long+PetitEspace;
       '/':OperD^.Colonne:=Colonne;
       '^','_':OperD^.Colonne:=Colonne+OperG^.Long;
       Code_Ou:OperD^.Colonne:=Colonne+OperG^.Long+length(ChaineOu)+4*PetitEspace;
       Code_Et:OperD^.Colonne:=Colonne+OperG^.Long+length(ChaineEt)+4*PetitEspace;
       '=','>','<',Code_InfEgal,Code_SupEgal,Code_NonEgal:OperD^.Colonne:=Colonne+OperG^.Long+1+4*PetitEspace;
		 end;
		 OperD^.Colonne:=OperD^.Colonne+par;
		 Colonnage(F,OperG);Colonnage(F,OperD);
		end;
	 1:
		begin
     case FCode of
      CodeSqrt:Operand^.Colonne:=Colonne+0.5*(Bas-Top)+PetitEspace;
			CodeBar,CodeFleche,CodeHat,CodeArcor,CodeArc:Operand^.Colonne:=Colonne;
			CodeAbs,CodeNorme:Operand^.Colonne:=Colonne+1;
			else Operand^.Colonne:=Colonne+LongueurFonct(F,Fcode)+PetitEspace;
      end;
     Operand^.Colonne:=Operand^.Colonne+par;
     Colonnage(F,Operand);
		end;
   4:
    begin
     case Sigun of
     '+','-':OperUn^.Colonne:=Colonne+Length(Sigun);
     Code_Non:OperUn^.Colonne:=Colonne+Length(ChaineNon)+0.5;
      else OperUn^.Colonne:=Colonne;
     end;
     Colonnage(F,OperUn);
    end;
	 5:
    begin
     Bloc^.Colonne:=Colonne;
     Colonnage(F,Bloc);
    end;
	 6:
    begin
     case Fcode2 of
			CodeRacn:
			 begin
				Operand1^.Colonne:=Colonne+par+0.5;
				{Operand1^.Colonne:=Operand1^.Colonne+par;}
				Operand2^.Colonne:=Colonne+Operand1^.Long+par+1;
			 end;
		 CodeAngle:
			 begin
				Operand1^.Colonne:=Colonne+par;
				Operand2^.Colonne:=Operand1^.Colonne+Operand1^.Long+1;
			 end;
		 CodeAnp,CodeCnp:
			begin
				Operand1^.Colonne:=Colonne+par+1;
				Operand2^.Colonne:=Operand1^.Colonne;
			end;
			else
			 begin
				Operand1^.Colonne:=Colonne+longueurFonct(F,Fcode2)+par+1;
				Operand2^.Colonne:=Operand1^.Colonne+Operand1^.Long+1;
			 end;
		 end;{case Fcode2}
		 Colonnage(F,Operand1);Colonnage(F,Operand2);
    end;
   7:
    begin
     Case Fcode3 of
      CodeSigma,CodeProd:
       begin
        Arg1^.Colonne:=Colonne+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-Arg1^.Long/2;
				if Arg2<>NIL then Arg2^.Colonne:=Colonne+par+Max(Max(Arg1^.Long,Arg2^.Long)/2,1)-Arg2^.Long/2;
        Arg3^.Colonne:=Colonne+par+2+Max(Max(Arg1^.Long,Arg2^.Long)/2,1);
       end;
      CodeLim:
       begin
        Arg1^.Colonne:=Colonne+par;
        Arg2^.Colonne:=Colonne+Arg1^.Long+1.5+par;
				Arg3^.Colonne:=Colonne+Arg1^.Long+Arg2^.Long+2+par;
       end;
			else
			 begin
				Arg1^.Colonne:=Colonne+longueurFonct(F,Fcode3)+par+1;
				Arg2^.Colonne:=Arg1^.Colonne+Arg1^.Long+1;
				Arg3^.Colonne:=Arg2^.Colonne+Arg2^.Long+1;
			 end;
     end;
		 Colonnage(F,Arg1);
		 Colonnage(F,Arg2);
     Colonnage(F,Arg3);
    end;
   8:
    begin
     BorneSup^.Colonne:=Colonne+1.5+par;
     BorneInf^.Colonne:=Colonne+1+par;
     Integrande^.Colonne:=Colonne+1.5+par;
		 VarDinteg^.Colonne:=Integrande^.Colonne+Integrande^.Long+1+par;
     Colonnage(F,BorneSup);
     Colonnage(F,BorneInf);
     Colonnage(F,Integrande);
     Colonnage(F,VarDinteg);
    end;
	 -1:
		begin
		 OperUn1^.Colonne:=Colonne+Length(Sigun1);
		 Colonnage(F,OperUn1);
    end;
	-2:begin
			OperG1^.Colonne:=Colonne+par;
      OperD1^.Colonne:=Colonne+OperG1^.Long+1+2*PetitEspace;
      if signe1=Code_ProduitVectoriel then OperD1^.Colonne:=OperD1^.Colonne+2*PetitEspace;
      {plus écarté si produit vectoriel car le signe est gros (police symbol)}
			OperD1^.Colonne:=OperD1^.Colonne+par;
			Colonnage(F,OperG1);Colonnage(F,OperD1);
		 end;
	-4:begin
			OperScal^.Colonne:=Colonne+par;
			OperVect^.Colonne:=Colonne+OperScal^.Long+PetitEspace;
     	OperVect^.Colonne:=OperVect^.Colonne+par;
		 	Colonnage(F,OperScal);Colonnage(F,OperVect);
		 end;
	 -5:
    begin
     BlocV^.Colonne:=Colonne;
     Colonnage(F,BlocV);
    end;
	-6:begin
			NumVect^.Colonne:=Colonne+par;
      DenomScal^.Colonne:=Colonne+par;
			Colonnage(F,NumVect);Colonnage(F,DenomScal);
		 end;

  end;{case Opertyp}
end;

procedure PreparePourDessin(F:PArbreExt;ht,vt:real);
		begin
     MarqueFacteurGauche(F^.Arb);
     Parenthesage(F^.Arb);
     F^.Arb^.Top:=0;F^.Arb^.Bas:=0;F^.Arb^.Long:=0;
     LHB(F,F^.Arb);
		 F^.Arb^.Ligne:=0;
     F^.Arb^.Colonne:=ht;
     Lignage(F^.Arb);
     Colonnage(F,F^.Arb);
		end;

Function ListeDesVariables(E:Pchar):LongInt;stdcall;
{Pour FM:renvoie un handle sur la liste des var de E:expression numérique "simple",
variables à une lettre, sans indice ni prime..}
var F:PArbreExt;OKSyntax:boolean;Liste:String;
    Buffer:Array[0..255]of char;i:byte;htxt:LongInt;
begin
  New(F);F^.Expression:=StrPas(E);
	ArbredeCalculExt(F);
	OKSyntax:= (F^.NumeroErreur=0);
    i:=0;Liste:='';
  If OkSyntax then
    While (i<NbMaxVar) and (F^.TableNomsVar[i]<>'') do
     begin if F^.TableNomsVar[i]<>'~p' then Liste:=Liste+F^.TableNomsVar[i]+';';inc(i);end
  else Liste:='Erreur';
  LibereExt(F);
  htxt:=GlobalAlloc(GMEM_FIXED,255);
  strPcopy(GlobalLock(htxt),Liste);
  result:=htxt;
end;

procedure EncombrementG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);
{pour une expression}
 var F:PArbreExt;
 begin
  New(F);F^.Expression:=m;
	ArbredeCalculExt(F);
	OKSyntax:= (F^.NumeroErreur=0);
	if OkSyntax then
		begin
		 MarqueFacteurGauche(F^.Arb);
		 Parenthesage(F^.Arb);
		 F^.Arb^.Top:=0;F^.Arb^.Bas:=0;F^.Arb^.Long:=0;
		 LHB(F,F^.Arb);
		 yHaut:=round(F^.Arb^.Top*hautL);
		 xLong:=round(F^.Arb^.Long*largL);
		 yBas:=round(F^.Arb^.Bas*hautL);
	 end
  else  {si syntaxe incorrecte, on prend la chaîne sans les \}
   begin
		 yHaut:=round(0);
		 xLong:=round(length(m)*largL);
		 yBas:=round(hautL);
   end;
	LibereExt(F);
 end;

procedure OldEncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);
{pour une chaîne contenant éventuellement des expressions entre \}
var ii:byte;m1:string;

	procedure enc;
	var odesus,odesous,long:integer;
	 begin
		EncombrementG(copy(m1,1,ii-1),odesus,odesous,long,OkSyntax);
		{if OkSyntax then}
		 begin
			yHaut:=round(Min(yHaut,odesus));
			yBas:=round(Max(yBas,odesous));
			xLong:=round(xLong+long);
		end;
	end;

 begin
	xLong:=0;yHaut:=0;yBas:=hautL;
	if (m='') or (m=#13) then begin xLong:=1;EXIT;end;
	m1:=corrigeSiTrouveEnsemble(m,OkSyntax);{PS}
	repeat
	 ii:= pos('\',m1);
	 if ii=0 then
		 begin
			xLong:=xLong+largL*LengthSansTildaNiDollar(m1);
			EXIT;
		 end;
	 xLong:=xLong+LengthSansTildaNiDollar(copy(m1,1,ii-1))*largL;
	 delete(m1,1,ii);
   ii:= pos('\',m1);
	 if ii>0 then enc;
   delete(m1,1,ii);
	until (m1='');
end;

procedure Encombrement(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);
	var odesus,odesous,long:integer;
 begin
	EncombrementG(m,odesus,odesous,long,OkSyntax);
	audessus:=odesus/hautL;
	audessous:=odesous/hautL;
	longueur:=long/largL
 end;

procedure EncombrementExpG(m:string;var yHaut,yBas,xLong:integer;var OKsyntax:boolean);
{pour une chaîne contenant éventuellement des expressions entre \ et des Retours-chariot}
var	ii:byte;m1:string;    yH,yB,xL:integer;
 begin
  RetireLineFeedEtc(m);
  if pos(#13,m)=0 then begin OldEncombrementExpG(m,yHaut,yBas,xLong,OKsyntax);EXIT;end;
	m1:=m;
	ii:= pos(#13,m1);
	OldEncombrementExpG(copy(m1,1,ii-1),yHaut,yBas,xLong,OKsyntax);
	delete(m1,1,ii);
	repeat
	 ii:= pos(#13,m1);
	 if ii=0 then
     begin
			OldEncombrementExpG(m1,yH,yB,xL,OKsyntax);
      xLong:=Round(Max(xLong,xL));
      yBas:=yBas-yH+yB;
      m1:='';
		 end
   else
    begin
		 OldEncombrementExpG(copy(m1,1,ii-1),yH,yB,xL,OKsyntax);
     xLong:=Round(Max(xLong,xL));
     yBas:=yBas-yH+yB;
	   delete(m1,1,ii);
    end;
	until (m1='');
end;

procedure EncombrementExp(m:string;var audessus,audessous,longueur:real;var OKsyntax:boolean);
	var odesus,odesous,long:integer;
 begin
	EncombrementExpG(m,odesus,odesous,long,OkSyntax);
	audessus:=odesus/hautL;
	audessous:=odesous/hautL;
	longueur:=long/largL
 end;

procedure EncomBrementTexteG(texte:Pchar;var yHaut,yBas,xLong:integer);
var ligne:string;LocalSyntax,OkSyntax:boolean;yH,yB,xL:integer;entreeTrouvee:boolean;
  copie:Pchar;
begin copie:=strnew(texte);texte:=copie;{texte pointe sur la copie}
ligne:=isoleLigne(texte);
OldEncombrementExpG(ligne,yHaut,yBas,xLong,OkSyntax);
repeat entreeTrouvee:=false;
	while texte^ in [#13,#10,#0,'¶'] do begin
		//if texte^='¶' then texte^:=#13;
		if texte^ in [#13,'¶'] then if entreeTrouvee then yBas:=yBas+haut else entreeTrouvee:=true;
		if texte^=#0 then begin strdispose(copie);exit;end;
		inc(texte);end;
	ligne:=isoleLigne(texte);
  OldEncombrementExpG(ligne,yH,yB,xL,LocalSyntax);
  OkSyntax:=OkSyntax and LocalSyntax;
  if xL>xLong then xLong:=xL;
  ybas:=yBas-yH+yB;
until false;
strdispose(copie);
end;

function Syntax(Expression:PChar):smallint;stdcall;
{0 si syntax erronnée}
var OkSyntax,NonAmbigu:boolean;
 function isoleExpr(var posDansTexte:Pchar):string;
{à la sortie, posDansTexte pointe après le 2° \}
  var Expr:pchar;
  begin
   If posDansTexte^=#0 then begin result:='';EXIT;end;{expression vide}
   if posDansTexte^<>'\'then repeat inc(posDansTexte) until posDansTexte^ in ['\',#0];
   If posDansTexte^=#0 then EXIT;{pas de \} 
   inc(posDansTexte);
   Expr:=posDansTexte;{DebutExpr pointe après le 1° \}
   repeat inc(posDansTexte) until posDansTexte^ in ['\',#0];
   if posDansTexte^='\' then
    begin posDansTexte^:=#0;result:=StrPas(Expr);inc(posDansTexte);end
   else result:=''; {un seul \}
 end;
begin
  OkSyntax:=(Expression^<>#0);{true si l'expression est non vide}
   Repeat
   if StrPos(Expression,'\')<>NIL then {s'il y a un \}
    checksyntax(isoleExpr(Expression),OkSyntax,NonAmbigu);
   until not OkSyntax or (Expression^=#0);
	If OkSyntax then Syntax:=-1 else Syntax:=0;{-1=True pour VB}
end;


begin
end.
