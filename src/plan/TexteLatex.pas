{ TexteLatex : traduit en LaTeX les noms et les textes que Géoplan écrit dans une figure
  (export TikZ, voir ExportTikz).

  Un texte de Géoplan contient :
  - des expressions entre \ et \ : elles sont analysées par ArbredeCalculExt (Arbana), comme pour
    le dessin (Desexp), et l'arbre obtenu est écrit en LaTeX au lieu d'être tracé ;
  - des codes $x de couleur et de style, voir emessGStyle (Destext) ;
  - ~x : caractère x de la police Symbol ;
  - des changements de ligne (#13, ¶ ou $$).

  Seules des commandes du LaTeX de base et de xcolor (chargé par TikZ) sont utilisées. }
unit TexteLatex;

{$mode delphi}{$H+}

interface

type
  { nom de couleur xcolor d'une couleur RVB ; fourni par ExportTikz, qui déclare les couleurs }
  TNomCouleur = function(Couleur: Integer): string of object;

// nom d'un point : A, A', A1 donnent $A$, $A'$, $A_{1}$
function NomLatex(const Nom: string): string;
{ texte d'une étiquette ou d'un affichage ; les lignes sont séparées par \\ }
function TexteGeoplanEnLatex(const Texte: string; Couleur: Integer; NomCouleur: TNomCouleur): string;

implementation

uses
  SysUtils, LazUTF8, BaseType, Arbana, Destext, Partiesr;

type
  TTraduction = record
    Code: Cardinal;
    Latex: string;{en mode mathématique}
  end;

const
  { caractères de la police Symbol, convertis en Unicode par SymboleEnUnicode, et signes usuels }
  Traductions: array[0..121] of TTraduction = (
    (Code: $0391; Latex: '\mathrm{A}'), (Code: $0392; Latex: '\mathrm{B}'),
    (Code: $03A7; Latex: '\mathrm{X}'), (Code: $0394; Latex: '\Delta'),
    (Code: $0395; Latex: '\mathrm{E}'), (Code: $03A6; Latex: '\Phi'),
    (Code: $0393; Latex: '\Gamma'), (Code: $0397; Latex: '\mathrm{H}'),
    (Code: $0399; Latex: '\mathrm{I}'), (Code: $03D1; Latex: '\vartheta'),
    (Code: $039A; Latex: '\mathrm{K}'), (Code: $039B; Latex: '\Lambda'),
    (Code: $039C; Latex: '\mathrm{M}'), (Code: $039D; Latex: '\mathrm{N}'),
    (Code: $039F; Latex: '\mathrm{O}'), (Code: $03A0; Latex: '\Pi'),
    (Code: $0398; Latex: '\Theta'), (Code: $03A1; Latex: '\mathrm{P}'),
    (Code: $03A3; Latex: '\Sigma'), (Code: $03A4; Latex: '\mathrm{T}'),
    (Code: $03A5; Latex: '\Upsilon'), (Code: $03C2; Latex: '\varsigma'),
    (Code: $03A9; Latex: '\Omega'), (Code: $039E; Latex: '\Xi'),
    (Code: $03A8; Latex: '\Psi'), (Code: $0396; Latex: '\mathrm{Z}'),
    (Code: $03B1; Latex: '\alpha'), (Code: $03B2; Latex: '\beta'),
    (Code: $03C7; Latex: '\chi'), (Code: $03B4; Latex: '\delta'),
    (Code: $03B5; Latex: '\varepsilon'), (Code: $03C6; Latex: '\varphi'),
    (Code: $03B3; Latex: '\gamma'), (Code: $03B7; Latex: '\eta'),
    (Code: $03B9; Latex: '\iota'), (Code: $03D5; Latex: '\phi'),
    (Code: $03BA; Latex: '\kappa'), (Code: $03BB; Latex: '\lambda'),
    (Code: $03BC; Latex: '\mu'), (Code: $00B5; Latex: '\mu'),
    (Code: $03BD; Latex: '\nu'), (Code: $03BF; Latex: 'o'),
    (Code: $03C0; Latex: '\pi'), (Code: $03B8; Latex: '\theta'),
    (Code: $03C1; Latex: '\rho'), (Code: $03C3; Latex: '\sigma'),
    (Code: $03C4; Latex: '\tau'), (Code: $03C5; Latex: '\upsilon'),
    (Code: $03D6; Latex: '\varpi'), (Code: $03C9; Latex: '\omega'),
    (Code: $03BE; Latex: '\xi'), (Code: $03C8; Latex: '\psi'),
    (Code: $03B6; Latex: '\zeta'), (Code: $03D2; Latex: '\Upsilon'),
    (Code: $2200; Latex: '\forall'), (Code: $2203; Latex: '\exists'),
    (Code: $220B; Latex: '\ni'), (Code: $2217; Latex: '\ast'),
    (Code: $2212; Latex: '-'), (Code: $2245; Latex: '\cong'),
    (Code: $22A5; Latex: '\perp'), (Code: $223C; Latex: '\sim'),
    (Code: $2032; Latex: '{}'''), (Code: $2033; Latex: '{}'''''),
    (Code: $2264; Latex: '\leq'), (Code: $2265; Latex: '\geq'),
    (Code: $2044; Latex: '/'), (Code: $221E; Latex: '\infty'),
    (Code: $0192; Latex: 'f'), (Code: $2663; Latex: '\clubsuit'),
    (Code: $2666; Latex: '\diamondsuit'), (Code: $2665; Latex: '\heartsuit'),
    (Code: $2660; Latex: '\spadesuit'), (Code: $2194; Latex: '\leftrightarrow'),
    (Code: $2190; Latex: '\leftarrow'), (Code: $2191; Latex: '\uparrow'),
    (Code: $2192; Latex: '\rightarrow'), (Code: $2193; Latex: '\downarrow'),
    (Code: $00B0; Latex: '{}^{\circ}'), (Code: $00B1; Latex: '\pm'),
    (Code: $00D7; Latex: '\times'), (Code: $221D; Latex: '\propto'),
    (Code: $2202; Latex: '\partial'), (Code: $2022; Latex: '\bullet'),
    (Code: $00F7; Latex: '\div'), (Code: $2260; Latex: '\neq'),
    (Code: $2261; Latex: '\equiv'), (Code: $2248; Latex: '\approx'),
    (Code: $2026; Latex: '\ldots'), (Code: $2135; Latex: '\aleph'),
    (Code: $2111; Latex: '\Im'), (Code: $211C; Latex: '\Re'),
    (Code: $2118; Latex: '\wp'), (Code: $2297; Latex: '\otimes'),
    (Code: $2295; Latex: '\oplus'), (Code: $2205; Latex: '\emptyset'),
    (Code: $2229; Latex: '\cap'), (Code: $222A; Latex: '\cup'),
    (Code: $2283; Latex: '\supset'), (Code: $2287; Latex: '\supseteq'),
    (Code: $2284; Latex: '\not\subset'), (Code: $2282; Latex: '\subset'),
    (Code: $2286; Latex: '\subseteq'), (Code: $2208; Latex: '\in'),
    (Code: $2209; Latex: '\notin'), (Code: $2220; Latex: '\angle'),
    (Code: $2207; Latex: '\nabla'), (Code: $220F; Latex: '\prod'),
    (Code: $221A; Latex: '\surd'), (Code: $22C5; Latex: '\cdot'),
    (Code: $00AC; Latex: '\neg'), (Code: $2227; Latex: '\wedge'),
    (Code: $2228; Latex: '\vee'), (Code: $21D4; Latex: '\Leftrightarrow'),
    (Code: $21D0; Latex: '\Leftarrow'), (Code: $21D1; Latex: '\Uparrow'),
    (Code: $21D2; Latex: '\Rightarrow'), (Code: $21D3; Latex: '\Downarrow'),
    (Code: $25CA; Latex: '\diamond'), (Code: $00B2; Latex: '{}^{2}'),
    (Code: $00B3; Latex: '{}^{3}'), (Code: $2211; Latex: '\sum'));

{ traduction d'un caractère UTF-8, '' s'il n'est pas dans la table }
function Traduit(const Car: string): string;
var
  Code: Cardinal;
  n, i: Integer;
begin
  Result := '';
  if Length(Car) < 2 then Exit;
  Code := UTF8CodepointToUnicode(PChar(Car), n);
  case Code of
    $2329: Exit('\langle');
    $232A: Exit('\rangle');
    $222B: Exit('\int');
    $2234: Exit('\ldotp\cdot\ldotp');
  end;
  for i := Low(Traductions) to High(Traductions) do
    if Traductions[i].Code = Code then Exit(Traductions[i].Latex);
end;

{ ajoute un morceau de formule ; une commande (\pi) doit être séparée de la lettre qui la suit }
procedure Ajoute(var S: string; const Bout: string);
var
  i: Integer;
begin
  if Bout = '' then Exit;
  if (S <> '') and (Bout[1] in ['a'..'z', 'A'..'Z']) and (S[Length(S)] in ['a'..'z', 'A'..'Z']) then
  begin
    i := Length(S);
    while (i > 0) and (S[i] in ['a'..'z', 'A'..'Z']) do Dec(i);
    if (i > 0) and (S[i] = '\') then S := S + ' ';
  end;
  S := S + Bout;
end;

{ caractère suivant de S (rang i en octets, avancé) ; Symbole : précédé de ~, converti en Unicode }
function Suivant(const S: string; var i: Integer; out Symbole: Boolean): string;
var
  n: Integer;
begin
  Symbole := (S[i] = Symb) and (i < Length(S));
  if Symbole then Inc(i);
  n := OctetsCar(S[i]);
  Result := Copy(S, i, n);
  Inc(i, n);
  if Symbole then Result := SymboleEnUnicode(Result);
end;

function EchappeTexte(const Car: string): string; forward;

{ suite de caractères en mode mathématique }
function Maths(const S: string): string;
var
  i: Integer;
  Car, T: string;
  Symbole: Boolean;
begin
  Result := '';
  i := 1;
  while i <= Length(S) do
  begin
    Car := Suivant(S, i, Symbole);
    T := Traduit(Car);
    if T = '' then
      if Length(Car) > 1 then T := '\mbox{' + Car + '}'
      else
        case Car[1] of
          '{', '}', '%', '#', '&', '$', '_': T := '\' + Car;
          '\': T := '\backslash';
          '^': T := '\hat{}';
          '~': T := '\sim';
          '"': T := '''''';
          ' ': T := '\ ';
        else T := Car;
        end;
    Ajoute(Result, T);
  end;
end;

{ caractère en mode texte }
function EchappeTexte(const Car: string): string;
begin
  Result := Traduit(Car);
  if Result <> '' then Exit('$' + Result + '$');
  Result := Car;
  if Length(Car) = 1 then
    case Car[1] of
      '{', '}', '%', '#', '&', '$', '_': Result := '\' + Car;
      '\': Result := '\textbackslash{}';
      '^': Result := '\textasciicircum{}';
      '~': Result := '\textasciitilde{}';
      '<', '>', '|', '=', '+', '*': Result := '$' + Car + '$';
      '"': Result := '\textquotedbl{}';
    end;
  if Result = '\textquotedbl{}' then Result := '{''''}';{\textquotedbl n'existe pas en codage OT1}
end;

function TexteEchappe(const S: string): string;
var
  i: Integer;
  Car: string;
  Symbole: Boolean;
begin
  Result := '';
  i := 1;
  while i <= Length(S) do
  begin
    Car := Suivant(S, i, Symbole);
    { LaTeX ne garde ni un blanc répété, ni un blanc au bord }
    if (Car = ' ') and ((Result = '') or (Result[Length(Result)] = ' ') or (i > Length(S))) then
      Result := Result + '\ '
    else if (Car = '-') and (i <= Length(S)) and (S[i] in ['0'..'9']) then Result := Result + '$-$'
    else Result := Result + EchappeTexte(Car);
  end;
  Result := StringReplace(Result, '$$', '', [rfReplaceAll]);{deux signes qui se suivent}
end;

{ identificateur : première lettre, primes, puis le reste en indice, comme EcritVariable (Desexp) }
function NomMaths(const Nom: string): string;
var
  i: Integer;
  Symbole: Boolean;
begin
  Result := '';
  if Nom = '' then Exit;
  if SameText(Nom, 'pi') then Exit('\pi');
  if Nom[1] = Code_DebutChaine then Exit('\mbox{' + TexteEchappe(Copy(Nom, 2, Length(Nom) - 2)) + '}');
  i := 1;
  Suivant(Nom, i, Symbole);
  Result := Maths(Copy(Nom, 1, i - 1));
  while (i <= Length(Nom)) and (Nom[i] in ['''', '"']) do
  begin
    if Nom[i] = '"' then Result := Result + '''''' else Result := Result + '''';
    Inc(i);
  end;
  if i <= Length(Nom) then Result := Result + '_{' + Maths(Copy(Nom, i, MaxInt)) + '}';
end;

function NomLatex(const Nom: string): string;
begin
  Result := '$' + NomMaths(Nom) + '$';
end;

{ ---------- expressions ---------- }

function Haute(const S: string): Boolean;{contenu plus haut qu'une ligne}
begin
  Result := (Pos('\frac', S) > 0) or (Pos('\sum', S) > 0) or (Pos('\prod', S) > 0) or (Pos('\int', S) > 0);
end;

function EntreParentheses(const S: string): string;
begin
  if Haute(S) then Result := '\left(' + S + '\right)' else Result := '(' + S + ')';
end;

{ deux noms séparés par une virgule (bipoint) ou un seul nom }
function Bipoint(const Nom: string): string;
var
  v: Integer;
begin
  v := Pos(',', Nom);
  if v = 0 then Exit(NomMaths(Nom));
  Result := NomMaths(Copy(Nom, 1, v - 1));
  Ajoute(Result, NomMaths(Copy(Nom, v + 1, MaxInt)));
end;

function SigneMaths(C: Char): string;
begin
  case C of
    Code_InfEgal: Result := '\leq ';
    Code_SupEgal: Result := '\geq ';
    Code_NonEgal: Result := '\neq ';
    Code_Ou: Result := '\mbox{ ' + ChaineOu + ' }';
    Code_Et: Result := '\mbox{ ' + ChaineEt + ' }';
    Code_Non: Result := '\mbox{' + ChaineNon + ' }';
    Code_ProduitVectoriel: Result := '\wedge ';
    #$D7: Result := '\times ';
    #$95: Result := '\cdot ';
  else Result := Maths(C);
  end;
end;

function FonctionMaths(F: PArbreExt; Code: Char): string;
const
  { fonctions qui ont leur commande LaTeX }
  Connues = ',arccos,arcsin,arctan,min,max,cosh,sinh,tanh,cos,sin,tan,exp,ln,arg,';
var
  Nom: string;
begin
  if Ord(Code) >= NbMaxFonctStandard then Exit(NomMaths(F^.TableNomsFonct[Ord(Code)]));
  Nom := TableNomsFonctStandard[Ord(Code)];
  if Code = CodeMu then Result := '\mu '
  else if Pos(',' + Nom + ',', Connues) > 0 then Result := '\' + Nom + ' '
  else Result := '\mathrm{' + Nom + '}';
end;

{ écrit en LaTeX la formule de l'arbre P ; suit le cas par cas de EcritArbre (Desexp) }
function Formule(F: PArbreExt; P: Arbre): string;

  function E(Q: Arbre): string;
  begin
    if Q = nil then Result := '' else Result := Formule(F, Q);
  end;

  function Juxtapose(const G, D: string): string;
  begin
    Result := G;
    if (D <> '') and (D[1] in ['0'..'9']) and (G <> '') then Result := Result + '\times ' + D
    else Ajoute(Result, D);
  end;

  function Barre(const Symbole, S: string): string;{|S| ou ||S||}
  begin
    Result := '\left' + Symbole + ' ' + S + '\right' + Symbole + ' ';
  end;

begin
  Result := '';
  case P^.Opertyp of
    0:
      case P^.Signe of
        '/': Result := '\frac{' + E(P^.OperG) + '}{' + E(P^.OperD) + '}';
        '^': Result := '{' + E(P^.OperG) + '}^{' + E(P^.OperD) + '}';
        sp_Indice: Result := '{' + E(P^.OperG) + '}_{' + E(P^.OperD) + '}';
        '*': Result := Juxtapose(E(P^.OperG), E(P^.OperD));
      else
        Result := E(P^.OperG);
        Ajoute(Result, SigneMaths(P^.Signe));
        Ajoute(Result, E(P^.OperD));
      end;
    1:
      case P^.Fcode of
        CodeAbs: Result := Barre('|', E(P^.Operand));
        CodeNorme: Result := Barre('\|', E(P^.Operand));
        CodeSqrt: Result := '\sqrt{' + E(P^.Operand) + '}';
        CodeBar, codeConj: Result := '\overline{' + E(P^.Operand) + '}';
        CodeFleche: Result := '\overrightarrow{' + E(P^.Operand) + '}';
        CodeHat: Result := '\widehat{' + E(P^.Operand) + '}';
        CodeArc, CodeArcor: Result := '\stackrel{\frown}{' + E(P^.Operand) + '}';
      else
        Result := FonctionMaths(F, P^.Fcode);
        Ajoute(Result, E(P^.Operand));
      end;
    2:
      begin
        if P^.CodeVariable = CodePourRien then Exit;
        Result := NomMaths(NomVarExt(F, P^.CodeVariable));
      end;
    3: Result := P^.ChaineNb;
    4:
      case P^.Sigun of
        '''': Result := '{' + E(P^.OperUn) + '}''';
        '!': Result := E(P^.OperUn) + '!';
      else
        Result := SigneMaths(P^.Sigun);
        Ajoute(Result, E(P^.OperUn));
      end;
    5: Exit(E(P^.Bloc));
    6:
      case P^.Fcode2 of
        CodeRacn: Result := '\sqrt[' + E(P^.Operand1) + ']{' + E(P^.Operand2) + '}';
        CodeAngle: Exit('\widehat{' + E(P^.Operand1) + ',' + E(P^.Operand2) + '}');
        CodeAnp: Result := 'A_{' + E(P^.Operand1) + '}^{' + E(P^.Operand2) + '}';
        CodeCnp: Result := 'C_{' + E(P^.Operand1) + '}^{' + E(P^.Operand2) + '}';
      else
        Result := FonctionMaths(F, P^.Fcode2) +
          EntreParentheses(E(P^.Operand1) + ',' + E(P^.Operand2));
      end;
    7:
      case P^.Fcode3 of
        CodeSigma, CodeProd:
          begin
            if P^.Fcode3 = CodeSigma then Result := '\sum' else Result := '\prod';
            Result := Result + '_{' + E(P^.Arg1) + '}';
            if E(P^.Arg2) <> '' then Result := Result + '^{' + E(P^.Arg2) + '}';
            Result := Result + ' ' + E(P^.Arg3);
          end;
        CodeLim: Result := '\lim_{' + E(P^.Arg1) + '\rightarrow ' + E(P^.Arg2) + '} ' + E(P^.Arg3);
      else
        Result := FonctionMaths(F, P^.Fcode3) +
          EntreParentheses(E(P^.Arg1) + ',' + E(P^.Arg2) + ',' + E(P^.Arg3));
      end;
    8:
      begin
        Result := '\int';
        if E(P^.BorneInf) <> '' then Result := Result + '_{' + E(P^.BorneInf) + '}';
        if E(P^.BorneSup) <> '' then Result := Result + '^{' + E(P^.BorneSup) + '}';
        Result := Result + ' ' + E(P^.Integrande);
        if E(P^.VarDinteg) <> '' then
        begin
          Result := Result + '\,\mathrm{d}';
          Ajoute(Result, E(P^.VarDinteg));
        end;
      end;
    9: Result := Bipoint(P^.NomDeBipoints);
    -1:
      begin
        Result := SigneMaths(P^.Sigun1);
        Ajoute(Result, E(P^.OperUn1));
      end;
    -2:
      begin
        Result := E(P^.OperG1);
        Ajoute(Result, SigneMaths(P^.Signe1));
        Ajoute(Result, E(P^.OperD1));
      end;
    -3:
      if Pos(',', P^.nom) > 0 then Result := '\overrightarrow{' + Bipoint(P^.nom) + '}'
      else Result := '\vec{' + NomMaths(P^.nom) + '}';
    -4: Result := Juxtapose(E(P^.OperScal), E(P^.OperVect));
    -5: Exit(E(P^.BlocV));
    -6: Result := '\frac{' + E(P^.NumVect) + '}{' + E(P^.DenomScal) + '}';
  end;
  if P^.Parenthese then Result := EntreParentheses(Result);
end;

{ expression entre \ et \ ; si elle est incorrecte, Géoplan l'écrit telle quelle, sans suffixe }
function ExpressionLatex(const S: string; out Formule_: Boolean): string;
var
  F: PArbreExt;
begin
  New(F);
  F^.Expression := S;
  ArbredeCalculExt(F);
  Formule_ := F^.NumeroErreur = 0;
  if Formule_ then
  begin
    PreparePourDessin(F, 0, 0);{place les parenthèses}
    Result := Formule(F, F^.Arb);
  end
  else if Pos(';', S) > 0 then Result := Copy(S, 1, Pos(';', S) - 1)
  else Result := S;
  LibereExt(F);
end;

{ ---------- textes ---------- }

function EstUnNom(const S: string): Boolean;{une lettre suivie de primes et de chiffres}
var
  i: Integer;
begin
  Result := (S <> '') and (S[1] in ['A'..'Z', 'a'..'z']);
  for i := 2 to Length(S) do Result := Result and (S[i] in ['0'..'9', '''', '"']);
end;

function TexteGeoplanEnLatex(const Texte: string; Couleur: Integer; NomCouleur: TNomCouleur): string;
var
  CouleurCourante: Integer;
  Gras_, Italique_, Souligne_, SautDemande: Boolean;

  { applique la couleur et le style en cours }
  function Habille(const S: string; Mathematique: Boolean): string;
  begin
    Result := S;
    if S = '' then Exit;
    if Mathematique then
    begin
      Result := '$' + S + '$';
      if Gras_ then Result := '{\boldmath' + Result + '}';
    end
    else
    begin
      if Gras_ then Result := '\textbf{' + Result + '}';
      if Italique_ then Result := '\textit{' + Result + '}';
    end;
    if Souligne_ then Result := '\underline{' + Result + '}';
    if CouleurCourante <> Couleur then
      Result := '\textcolor{' + NomCouleur(CouleurCourante) + '}{' + Result + '}';
  end;

  procedure Style(G, I, S: Boolean);
  begin
    Gras_ := G; Italique_ := I; Souligne_ := S;
  end;

  function Bout(S: string): string;{hors expression, avec les codes $x}
  var
    j: Integer;
  begin
    Result := '';
    repeat
      j := Pos('$', S);
      if j = 0 then Exit(Result + Habille(TexteEchappe(S), False));
      Result := Result + Habille(TexteEchappe(Copy(S, 1, j - 1)), False);
      if j = Length(S) then Exit;
      case S[j + 1] of
        '$': Result := Result + '\\ ';
        'N', 'm': Style(False, False, False);
        'i': Style(False, True, False);
        'g': Style(True, False, False);
        'J': Style(True, True, False);
        'S': Style(False, False, True);
        'I': Style(False, True, True);
        'G': Style(True, False, True);
        'n': CouleurCourante := NoirFR;
        'b': CouleurCourante := BlancCR;
        'k': CouleurCourante := BleuCR;
        'K': CouleurCourante := BleuFR;
        'v': CouleurCourante := VertCR;
        'V': CouleurCourante := VertFR;
        'y': CouleurCourante := JauneCR;
        'Y': CouleurCourante := JauneFR;
        'c': CouleurCourante := CielCR;
        'C': CouleurCourante := CielFR;
        'r': CouleurCourante := RougeCR;
        'R': CouleurCourante := RougeFR;
        'p': CouleurCourante := RoseCR;
        'P': CouleurCourante := RoseFR;
        'q': CouleurCourante := GrisCR;
        'Q': CouleurCourante := GrisFR;
      end;
      Delete(S, 1, j + 1);
    until False;
  end;

  function Ligne(S: string): string;
  var
    i: Integer;
    Correct, EstFormule: Boolean;
    T: string;
  begin
    Result := '';
    Correct := True;
    S := corrigeSiTrouveEnsemble(S, Correct);{intervalles et ensembles}
    repeat
      i := Pos('\', S);
      if i = 0 then Exit(Result + Bout(S));
      Result := Result + Bout(Copy(S, 1, i - 1));
      Delete(S, 1, i);
      i := Pos('\', S);
      if i = 0 then Exit(Result + Bout(S));
      if i > 1 then
      begin
        T := ExpressionLatex(Copy(S, 1, i - 1), EstFormule);
        if EstFormule then Result := Result + Habille(T, True)
        else Result := Result + Bout(T);
      end;
      Delete(S, 1, i);
    until S = '';
  end;

var
  Reste: string;
  i: Integer;
begin
  Result := '';
  if EstUnNom(Texte) then Exit(NomLatex(Texte));
  CouleurCourante := Couleur;
  Style(False, False, False);
  Reste := StringReplace(Texte, #10, '', [rfReplaceAll]);
  Reste := StringReplace(Reste, '¶', #13, [rfReplaceAll]);
  SautDemande := False;
  while Reste <> '' do
  begin
    i := Pos(#13, Reste);
    if i = 0 then i := Length(Reste) + 1;
    if SautDemande then Result := Result + '\\ ';
    SautDemande := True;
    Result := Result + Ligne(Copy(Reste, 1, i - 1));
    Delete(Reste, 1, i);
  end;
end;

end.
