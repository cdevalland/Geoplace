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
pris connaissance de la licence CeCILL, et que vous en avez accepté les termes
termes.}
Unit EVANA;  {6 Fév 92}{SH 15 Fév 95}{SH 17 Fév 95}{1° avril 95}
{evaluation de chaines et arbres; variables en tableau: Valeurde[NumeroVar(<Nom>)]
correction 5-12-5 OKsyntax dans evaluate}
{PS 19-10-2002 pour conseils Delphi}
Interface
Uses BaseType,BaseProc,Arbana;

var  varder:char; {variable de dérivation}
     OverFlow:integer;
     ValeurDe:array['A'..'z']of real;
 {Valeurs des var}
const
      MinReal      = 1e-37;
      MaxReal      = 1e37;
  Procedure ArbreDeriveeExt(F:PArbreExt;var D:ParbreExt;variable:Chaine10);
{calcule l'arbre de la d‚riv‚e de F par rapport … variable}

procedure AffecteVariable(F:PArbreExt;variable:chaine10;Valeur:real);
{affecte à valeur la variable de F nommée "variable". L'affectation se
fait en donnant la valeur à l'élément idoine de F^.ValeursDesVariables}

function ValeurVariable(F:PArbreExt;variable:chaine10):real;
{récupère, dans F^.ValeurdesVariables la valeur de la variable de nom "variable"}

procedure EvalueArbreExt(F:PArbreExt;var resul:real;var Okcalcul:boolean);
{calcule la valeur de l'arbre F; les valeurs des variables
sont dans le tableau F^.ValeursDesVariables. On peut les changer avec la
procedure AffecteVariable}

procedure evaluate(Formule:string;var resul:real;var Oksyntax,Okcalcul:boolean);export;
{evalue la chaîne Formule; ici les valeurs des variables sont prises dans le
tableau ValeurDe}


FUNCTION AddReal(X,Y:REAL):REAL;
FUNCTION SubReal(X,Y:REAL):REAL;
FUNCTION MultReal(X,Y:REAL):REAL;
FUNCTION DivReal(X,Y:REAL):REAL;
FUNCTION RAC(X:REAL):REAL;
FUNCTION PuissReal(X,Y:REAL):REAL;{x puissance y}
Function INTREAL(x:real):real;
{opérations reprogrammées avec la var OverFlow}

implementation

function CodeVar(P:PArbreExt;NomVariable:Chaine10):Char;
{renvoie le n° de la variable dont le nom est NomVariable; ce n° est
celui de la chaîne NomVariable dans le tableau des variables (char à partir de #0}
 var i:byte;
 begin result:=' ';
  i:=0;
  while (i<=NbMaxVar) and (P^.TableNomsVar[i]<>NomVariable)do inc(i);
  if i<=NbMaxVar then CodeVar:=chr(i) else P^.NumeroErreur:=29;
 end;

procedure AffecteVariable(F:PArbreExt;variable:chaine10;Valeur:real);
 begin if F<>NIL then F^.ValeursdesVariables[ord(CodeVar(F,variable))]:=Valeur
       else ValeurDe[Variable[1]]:=valeur;end;
function ValeurVariable(F:PArbreExt;variable:chaine10):real;
 begin if F<>NIL then ValeurVariable:=F^.ValeursdesVariables[ord(CodeVar(F,variable))]
       else ValeurVariable:=ValeurDe[Variable[1]];end;


function G0(C:char;P1,P2:Arbre):Arbre;
{joint P1 et P2: cas operation binaire}
var  P: Arbre;
begin
  NEW(P);
  P^.Opertyp:=0;
  P^.SIGNE:=C;
  P^.OPERG:=P1;
  P^.OPERD:=P2;
  G0:=P;
end;



function G1(NF:Char;P1:Arbre):Arbre;
{une fonction}
var  P: Arbre;
begin
  NEW(P);
  P^.Opertyp:=1;
  P^.Fcode:=NF;
  P^.Operand:=P1;
  G1:=P;
end;


function G3(U:chaine10):Arbre;
{un nombre}
var  P:Arbre;
begin
  NEW(P);
  P^.Opertyp:=3;
  P^.ChaineNb:=U;
  G3:=P;
end;



function G4(C:char;T:Arbre):Arbre;
{operateur unaire}
var
  P:Arbre;
begin
  NEW(P);
  P^.Opertyp:=4;
  P^.Sigun:=C;
  P^.OPERUN:=T;
  G4:=P;
end;


function G5(T:Arbre):Arbre;
{une expr entre crochets ou ()}
var
  P:Arbre;
begin
  NEW(P);
  P^.Opertyp:=5;
  P^.BLOC:=T;
  G5:=P;
end;

function AD(F:arbre):Arbre;
{fabrique l'arbre dérivée AD de l'arbre de calcul F; variable varder}
 begin
  AD:=NIL;
  case F^.Opertyp of
    0:case F^.signe of
        '+','-': AD:=G0(F^.signe,AD(F^.operg),AD(F^.operd));
        '*','ù': AD:=G0('+',G0('*',AD(F^.operg),F^.operd)
                      ,G0('*',F^.operg,AD(F^.operd)));
         '/': AD:=G0('/'
              ,G0('-',G0('*',AD(F^.operg),F^.operd)
                          ,G0('*',F^.operg,AD(F^.operd)))
              ,G0('*',F^.operd,F^.operd));
          '^':begin
                   case F^.operd^.opertyp=3 of
                     true: AD:=G0('*'
                           ,F^.operd
                           ,G0('*'
                               ,G0('^'
                                   ,F^.operg
                                   ,G3(Chaine(Valeur(F^.operd^.ChaineNb)-1)))
                           ,AD(F^.operg)));
                     false:AD:=AD(G1(CodeExp,G0('*',F^.Operd,G1(Codeln,F^.operg))));
                   end;
                end;
        else AD:=G3('0');
      end;{case signe}
    1: CASE F^.FCODE OF
           CodeAbs:begin
                  AD:=G0('*',AD(F^.operand),G0('/',G1(CodeAbs,F^.Operand),F^.operand));
                end;
           CodeCos:begin
                    AD:=G0('*'
                    ,G4('-',G1(CodeSin,F^.operand))
                    ,AD(F^.operand));
                 end;
           CodeExp:begin
                    AD:=G0('*',G1(CodeExp,F^.operand),AD(F^.operand));
                 end;
           CodeInt,CodeMu:AD:=G0('*',F,G3('0'));
           CodeLn:begin
                 AD:=G0('/',AD(F^.operand)
                         ,G0('*',G5(G0('>',F^.operand,G3('0')))
                                  ,F^.operand));
               end;
           CodeSin:begin
                    AD:=G0('*',G1(CodeCos,F^.operand),AD(F^.operand));
                 end;
           CodeSqrt,CodeRacn:begin
                     AD:=G0('/',AD(F^.operand),G0('*',G3('2'),F));
                 end;
           CodeTan:begin
                     AD:=G0('*',G0('+',G3('1'),G0('^',F,G3('2')))
                     ,AD(F^.operand));
                end;
           CodeArctan:begin
                     AD:=G0('/',AD(F^.operand),G0('+',G3('1'),G0('*',F^.Operand,F^.Operand)));
                   end;
           CodeArcsin:begin
                     AD:=G0('/',AD(F^.operand),G1(CodeSqrt,G0('-',G3('1'),G0('*',F^.Operand,F^.Operand))));
                   end;
           CodeArccos:begin
                     AD:=G4('-',G0('/',AD(F^.operand),G1(CodeSqrt,G0('-',G3('1'),G0('*',F^.Operand,F^.Operand)))));
                   end;
         END;{case F^.code}
       2:if F^.CodeVariable=varder then AD:=G3('1') else AD:=G3('0');
       3:AD:=G3('0');
       4:AD:=G4(F^.sigun,AD(F^.operun));
       5:AD:=G5(AD(F^.Bloc));
       6:case F^.Fcode2 of
            CodeRacn:AD:=G0('*',G0('/',G3('1'),F^.Operand1)
                        ,G0('/',G0('*',AD(F^.Operand2),F),F^.Operand2));
            {l'exposant est supposé constant...}
            CodeMax:AD:=G0('+',
                            G0('*',AD(F^.Operand1),G1(CodeMu,G0('ò',F^.Operand1,F^.Operand2)))
                            ,G0('*',AD(F^.Operand2),G1(CodeMu,G0('>',F^.Operand2,F^.Operand1))));
            {Max(u,v)=u*µ(u>=v)+v*µ(v>u), d'où la dérivée puisque µ'=0}
            CodeMin:AD:=G0('+',
                            G0('*',AD(F^.Operand1),G1(CodeMu,G0('ó',F^.Operand1,F^.Operand2)))
                            ,G0('*',AD(F^.Operand2),G1(CodeMu,G0('<',F^.Operand2,F^.Operand1))));
            end;
       END;
  end;{case opertyp}

  Procedure ArbreDeriveeExt(F:PArbreExt;var D:ParbreExt;variable:Chaine10);
  var i:byte;
   begin
     varder:=CodeVar(F,variable);
     D^.Arb:=AD(F^.Arb);
     for i:=0 to NbMaxVar do D^.TableNomsVar[i]:=F^.TableNomsVar[i];
     for i:=NbMaxFonctStandard+1 to NbMaxFonct do D^.TableNomsFonct[i]:=F^.TableNomsFonct[i];
     for i:=0 to NbMaxVar do D^.ValeursDesVariables[i]:=F^.ValeursDesVariables[i];
   end;

FUNCTION AddReal(X,Y:REAL):REAL;
BEGIN  result:=0;
  if overflow<>0 then exit;
      IF X>=0
        THEN
          IF Y>MaxReal-X
            THEN
              BEGIN
                AddReal:=0;
                Overflow:=1;
              END
            ELSE AddReal:=X+Y
        ELSE
          IF Y<-MaxReal-X
            THEN
              BEGIN
                AddReal:=0;
                Overflow:=1;
              END
            ELSE AddReal:=X+Y
END;


FUNCTION SubReal(X,Y:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  SubReal:=AddReal(X,-Y);
END;


FUNCTION MultReal(X,Y:REAL):REAL;
BEGIN  result:=0;
  if overflow<>0 then exit;
      IF  (ABS(X)<=1) OR (ABS(Y)<=1)
        THEN MultReal:=X*Y
        ELSE
          IF ABS(Y)>=1/Abs(X)*MaxReal
            THEN
              BEGIN
                Overflow:=2;
                MultReal:=0;
              END
            ELSE MultReal:=X*Y
END;


FUNCTION DivReal(X,Y:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
      IF ABS(Y)>=1
        THEN DivReal:=X/Y
        ELSE
          IF ABS(X)>=ABS(Y)*MaxReal
            THEN
              BEGIN
                Overflow:=3;
                DivReal:=0;
              END
            ELSE DivReal:=X/Y
END;



FUNCTION Fast_SQRT(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  Fast_SQRT:=SQRT(X)
END;


FUNCTION RAC(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
      IF X>=0
        THEN RAC:=Fast_SQRT(X)
        ELSE
          BEGIN
            Overflow:=5;
            RAC:=0;
          END
END;


FUNCTION Fast_LN(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  Fast_LN:=LN(X)
END;


FUNCTION LN(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
      IF X>MinReal
        THEN LN:=Fast_LN(X)
        ELSE
          BEGIN
            Overflow:=6;
            LN:=0;
          END
END;


FUNCTION Fast_EXP(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  Fast_EXP:=EXP(X)
END;


FUNCTION EXP(X:REAL):REAL;
BEGIN  result:=0;
      if overflow<>0 then exit;
      IF X>=Fast_LN(MaxReal)
        THEN
          BEGIN
            Overflow:=7;
            EXP:=0;
          END
        ELSE
          IF X>=Fast_LN(MinReal)
            THEN EXP:=Fast_EXP(X)
            ELSE EXP:=0;
END;


FUNCTION Tan(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  Tan:=DivReal(SIN(X),COS(X));
  IF Overflow<>0 THEN Overflow:=14;
END;

FUNCTION ATAN(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
  ATAN:=ARCTAN(X)
END;

FUNCTION ARCSIN(X:REAL):REAL;FORWARD;

FUNCTION ARCCOS(X:REAL):REAL;
BEGIN result:=0;
  if overflow<>0 then exit;
      IF ABS(X)<0.7
        THEN
          BEGIN
            ARCCOS:=pi/2-ARCSIN(X);
            IF Overflow<>0 THEN Overflow:=9;
          END
        ELSE
          IF X>0
            THEN
              IF X<=1
                THEN ARCCOS:=ARCTAN((Fast_SQRT(1/X/X-1)))
                ELSE
                  BEGIN
                    Overflow:=9;
                    ARCCOS:=0;
                  END
            ELSE ARCCOS:=pi-ARCCOS(-X)
END;

FUNCTION ARCSIN;
BEGIN result:=0;
  if overflow<>0 then exit;
      IF ABS(X)>0.7
        THEN
          BEGIN
            ARCSIN:=pi/2-ARCCOS(X);
            IF Overflow<>0 THEN Overflow:=10;
          END
        ELSE ARCSIN:=ARCTAN(X/Fast_SQRT(1-X*X))
END;

FUNCTION Puiss(X:REAL;N:INTEGER):REAL;
VAR
  P    : REAL;
  I    : INTEGER;

 function MoinsPuissancen:real;
  begin
   if N mod 2 =0 then MoinsPuissancen:=1 else MoinsPuissancen:=-1;
  end;
BEGIN result:=0;
  if overflow<>0 then exit;
			IF (N=0) or (X=1)
			 THEN PUISS:=1
			ELSE
				if X=-1 then PUISS:=MoinsPuissancen
				Else
          IF N>0
            THEN
              BEGIN
                P:=1;
                FOR I:=1 TO N DO P:=MultReal(P,X);
                PUISS:=P;
								IF Overflow<>0 THEN
								 begin
									if x>0 then Puiss:=EXP(MultReal(N,LN(abs(X))))
									else Puiss:=MoinsPuissancen*EXP(MultReal(N,LN(abs(X))));
									if OverFlow<>0 then Overflow:=15;
								 end;
              END
            ELSE PUISS:=DivReal(1,PUISS(X,-N))
END;


FUNCTION PuissReal(X,Y:REAL):REAL;{x puissance y}
BEGIN result:=0;
  if (abs(X)<MinReal) and (abs(y)<MinReal) then Overflow:=15;
  if overflow<>0 then exit;
				IF (Y=INT(Y))
          THEN PuissReal:=Puiss(X,TRUNC(Y))
          ELSE if (y>0) and (abs(x)<MinReal) then PuissReal:=0
               else PuissReal:=EXP(MultReal(Y,LN(X)));
        IF Overflow<>0 THEN Overflow:=15;
END;

FUNCTION RACINEN(NIEME,X:REAL):REAL;
 function IMPAIRE(U:REAL):BOOLEAN;
   begin
      IMPAIRE:=((TRUNC(U) MOD 2)=1);
   end;
 BEGIN result:=0;
  if overflow<>0 then exit;
  IF (NIEME=INT(NIEME)) AND (NIEME>0)  THEN  {si nième entier>0}
      IF X>=0 THEN RACINEN:=PUISSREAL(X,1/NIEME)
      ELSE IF IMPAIRE(NIEME) THEN
              RACINEN:=-PUISSREAL(-X,1/NIEME)
           ELSE OverFlow:=16;
 END;


Function INTREAL(x:real):real;
{la fonction INT de Pascal n'est pas la vraie partie entière}
begin result:=0;
 if overflow<>0 then exit;
 if x>=0 then INTREAL:=INT(x)
 else
 case int(x)=x of
	true:INTREAL:=x;
	false:INTREAL:=SUBREAL(INT(x),1);
 end;
end;

Function Factorielle(n:integer):real;
 begin result:=0;
  if overflow<>0 then exit;
  if n<0 then OverFlow:=102
  else if n=0 then Factorielle:=1
       else Factorielle:=MultReal(n,Factorielle(n-1));
 end;

(*FIN DU MODULE de reprogrammation des opérations et fonctions*)

procedure EvalueArbreExt(F:PArbreExt;var resul:real;var Okcalcul:boolean);
  Function ValRel(Rar:arbre):boolean;forward;

  FUNCTION VALEXPR(Fa:arbre):REAL;
   BEGIN result:=0;
   if overflow<>0 then exit;
   With Fa^ do
    CASE OPERTYP OF
      0: BEGIN
           CASE SIGNE OF
             '+': ValExpr:=AddReal(ValExpr(OPERG),
                                      ValExpr(OPERD));
             '-': ValExpr:=SubReal(ValExpr(OPERG),
                                      ValExpr(OPERD));
             '*','ù': ValExpr:=MultReal(ValExpr(OPERG),
                                       ValExpr(OPERD));
             '/': ValExpr:=DivReal(ValExpr(OPERG),
                                      ValExpr(OPERD));
             '^': BEGIN
                    ValExpr:=PuissReal(ValExpr(OPERG),ValExpr(OPERD));
                  END;
             #25: ValExpr:=Suite[Operg^.CodeVariable](trunc(ValExpr(OPERD)));
             Else if ValRel(Fa) then ValExpr:=1 else ValExpr:=0;
           END
         END;

      1: BEGIN
           CASE FCODE OF
             CodeAbs: ValExpr:=ABS(ValExpr(OPERAND));
             CodeCos: ValExpr:=COS(ValExpr(OPERAND));
             CodeExp: ValExpr:=EXP(ValExpr(OPERAND));
						 CodeInt: ValExpr:=INTREAL(ValExpr(OPERAND));
             CodeLn:  ValExpr:=LN(ValExpr(OPERAND));
             CodeSin: ValExpr:=SIN(ValExpr(OPERAND)) ;
             CodeSqrt: ValExpr:=RAC(ValExpr(OPERAND));
             CodeTan: ValExpr:=Tan(ValExpr(OPERAND));
             CodeArctan: ValExpr:=Atan(ValExpr(OPERAND));
             CodeArcsin: ValExpr:=Arcsin(ValExpr(OPERAND));
             CodeArccos: ValExpr:=Arccos(ValExpr(OPERAND));
             CodeMu: ValExpr:=ValExpr(operand);
             {Codefonc:ValExpr:=Fonc(ValExpr(OPerand));}
           END
         END;

      2: ValExpr:=F^.ValeursdesVariables[Ord(CodeVARIABLE)];
      3: ValExpr:=Valeur(ChaineNb);

      4:case SIGUN of
         '+':ValExpr:=ValExpr(OPERUN);
         '-':ValExpr:=-ValExpr(OPERUN);
         '!':ValExpr:=Factorielle(trunc(ValExpr(Operun)));
         '''':ValExpr:=ValExpr(AD(Operun));
        end;
      5:
          case (Bloc^.Opertyp=0) and (Bloc^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=',Code_NonEgal]) of
           true:
            begin
                case ValRel(Bloc) of
                  true:Valexpr:=1;
                  false:Valexpr:=0;
                end;
            end;
           false:ValExpr:=ValExpr(Bloc);
          end;

      6:
           case Fcode2 of
                CodeRacn:Valexpr:=RACINEN(Valexpr(Operand1),Valexpr(Operand2));
                CodeMax:Valexpr:=Max(Valexpr(Operand1),Valexpr(Operand2));
                CodeMin:Valexpr:=Min(Valexpr(Operand1),Valexpr(Operand2));
           end;
      else OverFlow:=101;
    END;{case Opertup}
   END; {valexpr}

  Function ValRel(Rar:arbre):boolean;
  {evaluation des relation en boolean}
   begin result:=true;
   With Rar^ do
    case signe of
      '<':if (Operg^.Opertyp=0) and  (Operg^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=']) then
           {cas de  A<B<C par ex}
            case Operg^.signe of
               '<':Valrel:=(Valexpr(Operg^.Operd) < Valexpr(Operd)) and Valrel(Operg);
               '>':Valrel:=(Valexpr(Operg^.Operd) > Valexpr(Operd)) and Valrel(Operg);
               Code_InfEgal:Valrel:=(Valexpr(Operg^.Operd) <= Valexpr(Operd)) and Valrel(Operg);
               Code_SupEgal:Valrel:=(Valexpr(Operg^.Operd) >= Valexpr(Operd)) and Valrel(Operg);
               '=':Valrel:=(Valexpr(Operg^.Operd) = Valexpr(Operd)) and Valrel(Operg);
             end {case Operg^.signe}
          else                         {cas de A<B}
               Valrel:=(Valexpr(Operg) < Valexpr(Operd));
      '>':if (Operg^.Opertyp=0) and  (Operg^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=']) then
           {cas de  A>B>C par ex}
            case Operg^.signe of
               '<':Valrel:=(Valexpr(Operg^.Operd) < Valexpr(Operd)) and Valrel(Operg);
               '>':Valrel:=(Valexpr(Operg^.Operd) > Valexpr(Operd)) and Valrel(Operg);
               Code_InfEgal:Valrel:=(Valexpr(Operg^.Operd) <= Valexpr(Operd)) and Valrel(Operg);
               Code_SupEgal:Valrel:=(Valexpr(Operg^.Operd) >= Valexpr(Operd)) and Valrel(Operg);
               '=':Valrel:=(Valexpr(Operg^.Operd) = Valexpr(Operd)) and Valrel(Operg);
             end {case Operg^.signe}
          else                         {cas de A>B}
               Valrel:=(Valexpr(Operg) > Valexpr(Operd));
      Code_InfEgal:if (Operg^.Opertyp=0) and  (Operg^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=']) then
           {cas de  A<B<=C par ex}
            case Operg^.signe of
               '<':Valrel:=(Valexpr(Operg^.Operd) < Valexpr(Operd)) and Valrel(Operg);
               '>':Valrel:=(Valexpr(Operg^.Operd) > Valexpr(Operd)) and Valrel(Operg);
               Code_InfEgal:Valrel:=(Valexpr(Operg^.Operd) <= Valexpr(Operd)) and Valrel(Operg);
               Code_SupEgal:Valrel:=(Valexpr(Operg^.Operd) >= Valexpr(Operd)) and Valrel(Operg);
               '=':Valrel:=(Valexpr(Operg^.Operd) = Valexpr(Operd)) and Valrel(Operg);
             end {case Operg^.signe}
          else                         {cas de AóB}
               Valrel:=(Valexpr(Operg) <= Valexpr(Operd));
      Code_SupEgal:if (Operg^.Opertyp=0) and  (Operg^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=']) then
           {cas de  A>BòC par ex}
            case Operg^.signe of
               '<':Valrel:=(Valexpr(Operg^.Operd) < Valexpr(Operd)) and Valrel(Operg);
               '>':Valrel:=(Valexpr(Operg^.Operd) > Valexpr(Operd)) and Valrel(Operg);
               Code_InfEgal:Valrel:=(Valexpr(Operg^.Operd) <= Valexpr(Operd)) and Valrel(Operg);
               Code_SupEgal:Valrel:=(Valexpr(Operg^.Operd) >= Valexpr(Operd)) and Valrel(Operg);
               '=':Valrel:=(Valexpr(Operg^.Operd) = Valexpr(Operd)) and Valrel(Operg);
             end {case Operg^.signe}
          else                         {cas de AòB}
               Valrel:=(Valexpr(Operg) >= Valexpr(Operd));
      '=':if (Operg^.Opertyp=0) and  (Operg^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=']) then
           {cas de  A<B=C par ex}
            case Operg^.signe of
               '<':Valrel:=(Valexpr(Operg^.Operd) < Valexpr(Operd)) and Valrel(Operg);
               '>':Valrel:=(Valexpr(Operg^.Operd) > Valexpr(Operd)) and Valrel(Operg);
               Code_InfEgal:Valrel:=(Valexpr(Operg^.Operd) <= Valexpr(Operd)) and Valrel(Operg);
               Code_SupEgal:Valrel:=(Valexpr(Operg^.Operd) >= Valexpr(Operd)) and Valrel(Operg);
               '=':Valrel:=(abs(Valexpr(Operg^.Operd) - Valexpr(Operd))<1e-10) and Valrel(Operg);
             end {case Operg^.signe}
          else                         {cas de A=B}
               Valrel:=abs(Valexpr(Operg) - Valexpr(Operd))<1e-10;
      Code_NonEgal: Valrel:=abs(Valexpr(Operg) - Valexpr(Operd))>1e-10;
    end; {case signe}
  end;

begin
  Overflow:=0;
  F^.ValeursDesVariables[Ord(CodeVar(F,symb+'p'))]:=PI;
  case (F^.Arb^.Opertyp=0) and (F^.Arb^.signe in ['<','>',Code_InfEgal,Code_SupEgal,'=',Code_NonEgal]) of
   true:
    begin    {type casting du pointeur Fa: si relation alors...}
        case ValRel(F^.Arb) of
          true:resul:=1;
          false:resul:=0;
        end;
    end;
   false:resul:=ValExpr(F^.Arb);
  end;
  OkCalcul:=(Overflow=0);
end;

procedure evaluate(Formule:string;var resul:real;var Oksyntax,Okcalcul:boolean);
{évalue une chaîne ne contenant que des variables à une lettre dont les valeurs
sont dans le tableau ValeurDe}
 var F:PArbreExt;i:byte;S:String[10];
  begin
    F:=New(PArbreExt);F^.Expression:=Formule;
    ArbredeCalculExt(F);
    OKSyntax:=(F^.NumeroErreur=0);
    if OKsyntax then
     begin
      i:=1;
      While (F^.TableNomsVar[i]<>'') and (i<=NbMaxVar) do
       begin
        S:=F^.TableNomsVar[i];
        F^.ValeursDesVariables[i]:=ValeurDe[S[1]];
        {affecte les variables à partir de 1 avec ValeurDe}
        inc(i);
       end;
      EvalueArbreExt(F,resul,Okcalcul);
     end;
    LibereExt(F);
  end;
begin end.
