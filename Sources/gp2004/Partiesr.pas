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
{version delphi du 12-12-2001}
unit Partiesr;
Interface
uses basetype,baseproc,arbana,evana;

const err_Aincorrect=71;
      err_Bincorrect=72;
      err_crochetAinclusDansB=73;
      err_crochetBinclusDansA=74;
      err_crochetAucuneInclusion=75;
      err_AinclusDansB=76;
      err_BinclusDansA=77;
      err_aucuneInclusion=78;
      err_simplifiable=79;
      finesseMin=1E-6;

      {symbUnion=#212;
      symbVide=#146;
      symbInter=#128;
      symbInfini=#190;}

type coupure=record
         formule:string[20];
         valnum:real;
         vcoupure:boolean;
         vzonsuiv:boolean;
         end;
      partieR=record
         NbCp:0..15;
         vzone1:boolean;
         Cp:array[1..15] of coupure;
         end;
var style,     {vrai au depart,  ]-inf,2[U]2,+inf[ s'‚crit alors R -{2}
    ReductionObligatoire,{vrai au depart} EnsembleReductible,
    BornesOrdonneesObligatoire,{vrai au depart} BornesOrdonnees:boolean; {vrais au depart}
    ListeDesVariablesAutorisees,  {[] au depart}
    ListeDesVariablesLues:charSet;
    degaucheadroite,dedroiteagauche:set of 0..15;
{0 U,U  1 ï,U  2 -,U  3 D,U  4 U,ï  5 ï,ï  6 -,ï  7 D,ï  8 U,-  9 ï,-  10 -,- }
{11 D,-  12 U,D  13 ï,D  14 -,D  15 D,D        a l'initialisation             }
{ degaucheadroite=[0,5,15,1,9,13]  UU,ïï,DD, ïU,ï-,ïD                         }
{ dedroiteagauche=[4,6,7]  Uï,-ï,Dï  les autres cas sont ambigus (parentheser)}
     finesse:real;{0.00001 à l'initialisation}
                 vide:partieR;
     {pour traduire}
function corrigeSiTrouveEnsemble(cha:string;var OkSyntaxe:boolean):string;
procedure codpartR(cha:string;var A:partieR); {code (en reduisant)}
function ensembleReduitDe(cha:shortString):shortString;{analyse et réduit}
     {pour calculer}
 procedure complemC(A:partieR;var B:partieR);
 procedure interC(A,B:partieR;var C:partieR);
 procedure unionC(A,B:partieR;var C:partieR);
 procedure diffC(A,B:partieR;var C:partieR);
 procedure diffsymC(A,B:partieR;var C:partieR);
 procedure ouvreC(A:partieR;var ouvertDeA:partieR);
 procedure fermeC(A:partieR;var fermeDeA:partieR);
 procedure bornesC(A:partieR;var bornesDeA:partieR);
function NombreDeBornes(cha:string):integer; {si codee: A.NbCp}
function borneNumero(i:integer;cha:string):string;
 {si codee: A.Cp[i].valnum donne la valeur numerique}
 {A.Cp[i].formule donne la chaine. Rajouter des slash si à dessiner (expform)}
 function inclusC(A,B:partieR):boolean;
function egale(cha,chb:string):boolean;
 function egaleC(A,B:partieR):boolean;
function appartientR(x:real;cha:string):boolean;
 function appartientRC(x:real;A:partieR):boolean;
function appartient(chx,cha:string):boolean;
 function appartientC(chx:mot;A:partieR):boolean;
procedure ChercheElement(cha:string;var existe:boolean;var x:real;var chx:string;bornesouhaitee:boolean);
 procedure ChercheElementC(A:partieR;var existe:boolean;var x:real;var chx:string;borneSouhaitee:boolean);
function elementde(cha:string;borneSouhaitee:boolean):string;
 function elementDeC(A:partieR;borneSouhaitee:boolean):string;
function errcroc(cha,chb:string):boolean;
 function errcrocC(A,B:partieR):boolean;
function errsens(cha,chb:string):boolean;
 function errsensC(A,B:partieR):boolean;
function BornesEgales(cha,chb:string):boolean;
 function bornesEgalesC(A,B:partieR):boolean;
function ReponseImprecise(solution,reponse:string;ht,vt,marge:real):boolean;

function FonCar(A:partieR;marge,x:real):integer;
function FonCarSM(A:partieR;x:real):integer;

function testeEgaliteEnsembles(chA,chB:shortString;tolerance:byte):byte;export;
function conditionAppartenance(nomVar:chaine10;chaineEnsemble:shortString):shortString;
function ensembleSimplifiable(chA:shortString):integer;
{---------------------------------------------------------------------------}
Implementation
const  nombmaxcoup:integer=15;
      lmaxexpr:integer=15;

var zero:coupure;

    i,numerr,poserr,dessusautorise,dessousautorise:integer;
    eleve:boolean;
    variableRefusee:char;
{----------------------------------------------------------------------------}
procedure prepareEnsemblePourCalcul(var cha:shortString);
{retire les antislash et les espaces,remplace vide, inter et inf par des symboles}
begin retireCaracteres(cha,[' ','\']);remplace(cha,'vide','Æ');
remplace(cha,'inf','¥');remplace(cha,'inter','Ç');
remplace(cha,'[-¥',']-¥');remplace(cha,'+¥]','+¥[');end;
{----------------------------------------------------------------------------}
procedure prepareEnsemblePourDessin(var cha:shortString;var OkSyntaxe:boolean);
{retire les antislash et les espaces, en met autour de chaque expression,
remplace vide, inf , U, inter par des codes acceptés par desexp}
var i:integer;po:byte;chb:shortString;dehors:boolean;c:char;A:partieR;
begin
chb:=cha;prepareEnsemblePourCalcul(chb);numErr:=0;codPartR(chB,A);
if numErr<>0 then OkSyntaxe:=false;
if not OkSyntaxe then begin {on remet comme ç'était}cha:='\'+cha+'\';exit;end;
retireCaracteres(cha,[' ','\']);remplace(cha,'inf','~¥ ');
remplace(cha,'inter',' ~Ç ');remplace(cha,'vide','~Æ');
chb:='';dehors:=true;
for i:=1 to length(cha) do begin c:=cha[i];
  case c of
  	'{','}','[',']':begin if dehors then chb:=chb+c+'\' else chb:=chb+'\'+c;
      dehors:=not dehors;end;
    ',':chb:=chb+'\,\';
    ';':chb:=chb+'\;\';
    'U':if dehors then chb:=chb+' ~È ' else chb:=chb+c;
    '-':if dehors then chb:=chb+' -' else chb:=chb+c;
    else chb:=chb+c;end;
  end;
while pos('\+~¥ \',chb)<>0 do begin
  po:=pos('\+~¥ \',chb);delete(chb,po+5,1);delete(chb,po,1);end;
while pos('\-~¥ \',chb)<>0 do begin
  po:=pos('\-~¥ \',chb);delete(chb,po+5,1);delete(chb,po,1);end;
cha:=chb;end;
{---------------------------------------------------------------------------}
procedure corrigeSiEnsemble(var bout:shortString;var OkSyntaxe:boolean);
begin if (pos('vide',bout)>0)or(pos('[',bout)>0)or(pos(']',bout)>0)or(pos('}',bout)>0)
	then prepareEnsemblePourDessin(bout,OkSyntaxe) else bout:='\'+bout+'\';end;
{---------------------------------------------------------------------------}
function corrigeSiTrouveEnsemble(cha:string;var OkSyntaxe:boolean):string;
var chb,bout:shortString;po1,po2:byte;
begin result:=cha;
if (cha='')or((pos('[',cha)=0)and(pos(']',cha)=0)and(pos('{',cha)=0)and(pos('}',cha)=0)and
  (pos('vide',cha)=0)or(pos('\',cha)=0)) then exit;
{balayer la chaine en recherchant les bouts susceptibles d'être des ensembles}
{corriger ces bouts et les réinsérer après correction}
chb:='';
while cha<>'' do begin
  po1:=pos('\',cha);
  if po1=0 then begin {on récupère ce qui est après le dernier antislash}
  	chb:=chb+cha;result:=chb;exit;end;
  if po1>1 then begin {on récupère la partie avant l'antislash}
  	chb:=chb+copy(cha,1,po1-1);delete(cha,1,po1-1);end;
  delete(cha,1,1);{on retire l'antislash initial}
  po2:=pos('\',cha);
  if po2=0 then exit;{il y a un nombre impair d'antislash donc une erreur}
  if po2>1 then begin {on corrige l'expression si c'est un ensemble, et on récupère}
  	bout:=copy(cha,1,po2-1);corrigeSiEnsemble(bout,OkSyntaxe);chb:=chb+bout;
    delete(cha,1,po2-1);end;
  delete(cha,1,1);{on retire l'antislash final}
  end;
result:=chb;
end;
{---------------------------------------------------------------------------}
procedure reduct(var A:partieR);
var i,j:integer;
begin
  with A do begin
    while ((vzone1=Cp[1].vcoupure) and (vzone1=Cp[1].vzonsuiv))
    and (NbCp>0) do begin
      dec(NbCp);
      for i:=1 to NbCp do Cp[i]:=Cp[i+1];
    end;
    i:=1;
    while i<NbCp do begin
      while (i<NbCp)and(Cp[i].vzonsuiv=Cp[i+1].vcoupure)
      and (Cp[i].vzonsuiv=Cp[i+1].vzonsuiv) do begin
        dec(NbCp);
        for j:=i+1 to NbCp do Cp[j]:=Cp[j+1];
      end;
      inc(i);
    end;
    for i:=NbCp+1 to nombmaxcoup do Cp[i]:=zero;
  end;
end;
{-----------------------------------------------------------------------------}
procedure complemcode(var A:partieR);
var i:integer;
begin  A.vzone1:=not A.vzone1;
  for i:=1 to A.NbCp do with A.Cp[i] do begin
   vcoupure:=not vcoupure;vzonsuiv:=not vzonsuiv;end;
end;
{-----------------------------------------------------------------------------}
procedure complemC(A:partieR;var B:partieR);
begin complemcode(A);B:=A;end;
{-----------------------------------------------------------------------------}
procedure interC(A,B:partieR;var C:partieR);
var vzonpreA,vzonpreB:boolean;
    nca,ncb,ncc,i:integer;
begin
  C:=vide;
  nca:=1;ncb:=1;ncc:=0;
  C.vzone1:=A.vzone1 and B.vzone1;
  vzonpreA:=A.vzone1;vzonpreB:=B.vzone1;
  while (nca<=A.NbCp) and (ncb<=B.NbCp) do begin
    inc(ncc);
    if abs(A.Cp[nca].valnum-B.Cp[ncb].valnum)<finesse then begin
      C.Cp[ncc]:=A.Cp[nca];
      C.Cp[ncc].vcoupure:=A.Cp[nca].vcoupure and B.Cp[ncb].vcoupure;
      C.Cp[ncc].vzonsuiv:=A.Cp[nca].vzonsuiv and B.Cp[ncb].vzonsuiv;
      vzonpreA:=A.Cp[nca].vzonsuiv;
      vzonpreB:=B.Cp[ncb].vzonsuiv;
      inc(nca);inc(ncb);EnsembleReductible:=true;
    end
    else begin
      if B.Cp[ncb].valnum<A.Cp[nca].valnum then begin
        C.Cp[ncc]:=B.Cp[ncb];
        C.Cp[ncc].vcoupure:=B.Cp[ncb].vcoupure and vzonpreA;
        C.Cp[ncc].vzonsuiv:=B.Cp[ncb].vzonsuiv and vzonpreA;
        vzonpreB:=B.Cp[ncb].vzonsuiv;
        inc(ncb);
      end
      else begin
      C.Cp[ncc]:=A.Cp[nca];
      C.Cp[ncc].vcoupure:=A.Cp[nca].vcoupure and vzonpreB;
      C.Cp[ncc].vzonsuiv:=A.Cp[nca].vzonsuiv and vzonpreB;
      vzonpreA:=A.Cp[nca].vzonsuiv;
      inc(nca);
      end;
    end;
  end;{while}
  if (nca>A.NbCp) and vzonpreA then begin
    for i:=ncb to B.NbCp do begin
      inc(ncc);
      C.Cp[ncc]:=B.Cp[i];
    end;
  end
  else begin
    if (ncb>B.NbCp) and vzonpreB  then begin
      for i:=nca to A.NbCp do begin
        inc(ncc);C.Cp[ncc]:=A.Cp[i];end;
    end;
  end;
  C.NbCp:=ncc;reduct(C);
  if C.NbCp<A.NbCp+B.NbCp then EnsembleReductible:=true;
end;
{-----------------------------------------------------------------------------}
procedure unionC(A,B:partieR;var C:partieR);
var vzonpreA,vzonpreB:boolean;
    nca,ncb,ncc,i:integer;
begin
  C:=vide;
  nca:=1;ncb:=1;ncc:=0;
  C.vzone1:=A.vzone1 or B.vzone1;
  vzonpreA:=A.vzone1;vzonpreB:=B.vzone1;
  while (nca<=A.NbCp) and (ncb<=B.NbCp) do begin
    inc(ncc);
    if abs(A.Cp[nca].valnum-B.Cp[ncb].valnum)<finesse then begin
      C.Cp[ncc]:=A.Cp[nca];
      C.Cp[ncc].vcoupure:=A.Cp[nca].vcoupure or B.Cp[ncb].vcoupure;
      C.Cp[ncc].vzonsuiv:=A.Cp[nca].vzonsuiv or B.Cp[ncb].vzonsuiv;
      if (vzonpreA=vzonpreB) or C.Cp[ncc].vcoupure or
      (A.Cp[nca].vzonsuiv=B.Cp[ncb].vzonsuiv) then EnsembleReductible:=true;
      vzonpreA:=A.Cp[nca].vzonsuiv;
      vzonpreB:=B.Cp[ncb].vzonsuiv;
      inc(nca);inc(ncb);end
    else begin if A.Cp[nca].valnum<B.Cp[ncb].valnum then begin
        C.Cp[ncc]:=A.Cp[nca];
        C.Cp[ncc].vcoupure:=A.Cp[nca].vcoupure or vzonpreB;
        C.Cp[ncc].vzonsuiv:=A.Cp[nca].vzonsuiv or vzonpreB;
        vzonpreA:=A.Cp[nca].vzonsuiv;
        inc(nca);
      end
      else begin
        C.Cp[ncc]:=B.Cp[ncb];
        C.Cp[ncc].vcoupure:=B.Cp[ncb].vcoupure or vzonpreA;
        C.Cp[ncc].vzonsuiv:=B.Cp[ncb].vzonsuiv or vzonpreA;
        vzonpreB:=B.Cp[ncb].vzonsuiv;
        inc(ncb);
      end;
    end;
  end;
  if (nca>A.NbCp)and vzonPreA and(ncb<B.NbCp) then ensembleReductible:=true else
  if (ncb>B.NbCp)and vzonPreB and(nca<A.NbCp) then ensembleReductible:=true else
  if (nca>A.NbCp) and not vzonpreA then begin
    for i:=ncb to B.NbCp do begin
      inc(ncc);
      C.Cp[ncc]:=B.Cp[i];
    end;
  end
  else begin
    if (ncb>B.NbCp) and not vzonpreB then begin
      for i:=nca to A.NbCp do begin
        inc(ncc);C.Cp[ncc]:=A.Cp[i];end;
    end;
  end;
  C.NbCp:=ncc;reduct(C);
  if C.NbCp<ncc then EnsembleReductible:=true;
end;
{----------------------------------------------------------------------------}
procedure diffC(A,B:partieR;var C:partieR);
begin complemcode(B);interC(A,B,C);end;
{----------------------------------------------------------------------------}
procedure diffsymC(A,B:partieR;var C:partieR);
begin unionC(A,B,C);interC(A,B,B);diffC(C,B,C);end;
{---------------------------------------------------------------------------}
procedure retireblancslash(var cha:string);
var i:integer;chb:string;
begin chb:='';for i:=1 to length(cha) do
      if (cha[i]<>'\')and(cha[i]<>' ') then chb:=chb+cha[i];cha:=chb;end;
{----------------------------------------------------------------------------}
procedure codpartR(cha:string;var A:partieR);
var G,D:partieR;ch:string;
    ncoup,posop,typop:integer;
                 {--------------------------------------------}
  procedure codintervalle;

  var   vcoupinf,vcoupsup:boolean; {inclusion des bornes de l'intervalle}
        typint,lnexpr,lch,i:integer; {typint=1 pour des valeurs isolees,
                               2 en general,  3 pour ]-ì,..   4 pour ..,+ì[}
        d,expr:mot;  {expr expression evaluee par calcul, lnexpr sa longueur}
        coupe:coupure;  { remplie par calcul     lch longueur de ch}
        C,E:partieR;

  procedure calcul;
  var m:mot;i:byte;
      listvar:charset;
      Oksyntax,nonAmbigu,OkCalcul:boolean;
      dessus,dessous,lr,resul:real;
  begin
    expr:=copy(ch,1,lnexpr);
    if pos('ì',expr)>0 then begin numerr:=20;inc(poserr,pos('ì',expr)-1);exit;end;
    if pos(',',expr)>0 then begin numerr:=12;exit;end;
    if expr='' then begin numerr:=9;exit;end;
    if lnexpr>lmaxexpr then begin numerr:=14;exit;end;
    if eleve then begin
      m:=etoilise(expr);
      if ListVar<>[] then begin
        ListeDesVariablesLues:=ListeDesVariablesLues+ListVar;
        if eleve and not(listvar<=ListeDesVariablesAutorisees) then begin
           numerr:=8;listVar:=ListVar-ListeDesVariablesAutorisees;
           i:=0;repeat inc(i) until chr(i) in listVar;
           variableRefusee:=chr(i);exit;end;end;
      CheckSyntax(expr,OkSyntax,NonAmbigu);
      if not NonAmbigu then begin numerr:=5;exit;end;
      if not OkSyntax then begin numerr:=4;exit;end;
      end;
    evaluate(expr,resul,OkSyntax,Okcalcul);
    if not Okcalcul then begin numerr:=6;exit;end;
    coupe:=zero;coupe.formule:=expr;coupe.valnum:=resul;
  end;
     {-------------------------------------}

  begin vcoupinf:=true;vcoupsup:=true;
       {-------recherche de la nature de l'intervalle ch ----}
    lch:=length(ch);typint:=0;d:=copy(ch,1,1);
    if d='{' then typint:=1;
    if d='[' then begin typint:=2;vcoupinf:=true;end;
    if d=']' then begin typint:=2;vcoupinf:=false;end;
    if copy(ch,1,4)={-inf}']-¥,' then typint:=3;
    d:=copy(ch,lch,1);
    case typint of
    2: if d=']' then vcoupsup:=true else begin
      vcoupsup:=false;
      if pos(',+¥['{+inf},ch)>0 then typint:=4;
      end;
    3: if d=']' then vcoupsup:=true else vcoupsup:=false;
    end;
     {------------codage de l'intervalle (ch donne A) ------------}
    A:=vide;delete(ch,1,1);dec(lch);inc(poserr);
    if pos('U',ch)>0 then begin numerr:=23;inc(poserr,pos('U',ch)-1);exit;end;
    if pos('Ç'{inter},ch)>0 then begin numerr:=21;inc(poserr,pos('Ç',ch)-1);exit;end;
    if pos('Æ'{vide},ch)>0 then begin numerr:=22;inc(poserr,pos('Æ',ch)-1);exit;end;
    case typint of
    1: begin       {valeur(s) isolee(s)}
          repeat begin
            C:=vide;
            if pos(',',ch)>0 then lnexpr:=pos(',',ch)-1 else lnexpr:=lch-1;
            calcul;
            if numerr>0 then exit;
            C.NbCp:=1;coupe.vcoupure:=true;C.Cp[1]:=coupe;
            unionC(A,C,E);A:=E;
            inc(poserr,lnexpr+1);dec(lch,lnexpr+1);
            delete(ch,1,lnexpr+1);
          end;
          until ch='';
       end;
    2: begin     {intervalle fini}
          if pos(',',ch)=0 then begin numerr:=3;exit;end;
          lnexpr:=pos(',',ch)-1;
          calcul;
          if numerr>0 then exit;
          A.NbCp:=2;
          coupe.vcoupure:=vcoupinf;coupe.vzonsuiv:=true;
          A.Cp[1]:=coupe;
          inc(poserr,lnexpr+1);dec(lch,lnexpr+1);
          delete(ch,1,lnexpr+1);
          lnexpr:=lch-1;
          calcul;
          if numerr>0 then exit;
          {prévoir ici le cas de deux bornes confondues}
          if abs(coupe.valnum-A.Cp[1].valnum)<1E-10 then begin
            if not A.Cp[1].vcoupure{crochet initial ouvert}
            	or (d<>']') then begin numErr:=13;exit;end;
            A.NbCp:=1;inc(poserr,lnexpr+1);typint:=1;
            A.CP[1].vZonSuiv:=false;exit;end;
          {fin du cas de 2 bornes confondues}
          if coupe.valnum<(A.Cp[1].valnum+finesse) then
            if eleve and bornesOrdonneesObligatoire then begin
            numerr:=13;;exit;end
            else begin A.Cp[2]:=A.Cp[1];A.Cp[2].vzonsuiv:=false;
                  coupe.vzonsuiv:=true;coupe.vcoupure:=vcoupsup;
                       A.Cp[1]:=coupe;inc(poserr,lnexpr+1);exit;end;
          coupe.vcoupure:=vcoupsup;
          A.Cp[2]:=coupe;
          inc(poserr,lnexpr+1);
      end;
     3: begin   {intervalle infini cote negatif}
          delete(ch,1,3);dec(lch,3);inc(poserr,3);
          lnexpr:=lch-1;
          calcul;
          if numerr>0 then exit;
          A.NbCp:=1;A.vzone1:=true;coupe.vcoupure:=vcoupsup;
          A.Cp[1]:=coupe;
          inc(poserr,lnexpr+1);
       end;
    4: begin   {intervalle infini cote positif}
          lnexpr:=lch-4;
          calcul;
          if numerr>0 then exit;
          A.NbCp:=1;coupe.vcoupure:=vcoupinf;coupe.vzonsuiv:=true;
          A.Cp[1]:=coupe;
          inc(poserr,lch);
      end;
    end;
  end;
  {-------------------------------------------------------------------------}
  procedure analyse(cha:string;var posop,typop:integer);
  var i,niv,p1,p2,lch,posop2,typop2,codeuxop:integer;
  begin  lch:=length(cha);
    case cha[1] of         {recherche du premier bloc}
      #200:begin analyse(copy(cha,2,lch-1),posop,typop);
                     if numerr>0 then begin inc(poserr);exit;end;
                     inc(posop);end;
      '(':begin i:=0;niv:=0;repeat inc(i);if cha[i]='(' then inc(niv);
                                          if cha[i]=')' then dec(niv);
                            until (niv=0)or(i=lch);
                    if niv>0 then begin numerr:=16;inc(poserr,i);exit;end;
                    posop:=i+1;end;
      '{':begin if pos('}',cha)=0 then begin numerr:=17;exit;end;
                posop:=pos('}',cha)+1;end;
      '[',']':begin p1:=pos('[',copy(cha,2,lch-1));
                    p2:=pos(']',copy(cha,2,lch-1));
                 if (p1=0)and(p2=0) then begin numerr:=18;poserr:=poserr+lch;exit;end;
                 if p1=0 then posop:=p2+2 else if p2=0 then posop:=p1+2 else
                 if p1<p2 then posop:=p1+2 else posop:=p2+2;end;
      'Æ','R':posop:=2;
    else begin numerr:=1;exit;end;
    end;
    if posop>lch then begin typop:=4;exit;end;   {bloc unique}
    case cha[posop] of       {recherche de l'operation}
      'U':typop:=0;
      {symbInter}'Ç':typop:=1;
      '-':typop:=2;
      {diffSym}#127:typop:=3;
    else begin numerr:=2;inc(poserr,posop-1);exit;end;
    end;
    analyse(copy(cha,posop+1,lch-posop),posop2,typop2);
    if numerr>0 then begin inc(poserr,posop);exit;end;
    if typop2=4 then exit;                {une seule operation}
    codeuxop:=typop+4*typop2;             {recherche priorite}
    if codeuxop in degaucheadroite then begin
                    typop:=typop2;inc(posop,posop2);exit;end;
    if codeuxop in dedroiteagauche then exit;
    numerr:=19;inc(poserr,posop);     {a parentheser}
  end;
{----------------------------------------------------------------------------}
begin                {partie principale de codpartR}

  A:=vide;retireblancslash(cha);
  while pos(';',cha)>0 do begin insert(',',cha,pos(';',cha));
                                 delete(cha,pos(';',cha),1);end;
  numerr:=0;analyse(cha,posop,typop);if numerr>0 then exit;
  if typop<4 then begin
       codpartR(copy(cha,1,posop-1),G);
       if numerr>0 then exit;
       inc(poserr);codpartR(copy(cha,posop+1,length(cha)-posop),D);
       if numerr>0 then exit;
       case typop of
       0:unionC(G,D,A);        1:interC(G,D,A);
       2:diffC(G,D,A);         3:diffsymC(G,D,A);
       end;
    exit;end;
  case cha[1] of
  '(':begin inc(poserr);codpartR(copy(cha,2,length(cha)-2),A);
            if numerr>0 then exit;
            inc(poserr);exit;end;
  {#200:begin inc(poserr);codpartR(copy(cha,2,length(cha)-1),A);
            complemcode(A);exit;end;}
  'Æ'{symbVide}:begin;inc(poserr);exit;end;
  'R':begin A.vzone1:=true;inc(poserr);exit;end;
  '[',']':begin
          if cha=']-¥,+¥[' then begin A.vzone1:=true;inc(poserr,7);exit;end;
          ch:=cha;codintervalle;if numerr>0 then exit;end;
  '{':begin ch:=cha;codintervalle;if numerr>0 then exit;end;
  end;
end;

{----------------------------------------------------------------------------}
function chpartR(A:partieR):string;
var ch:string;
    nca,typrec:integer;

begin with A do begin
if NbCp=0 then if vzone1 then ch:='R' else ch:='vide'
    else begin
      if vzone1 then begin ch:=']-inf,';nca:=0;typrec:=2;end
      else begin
        nca:=1;
        with Cp[1] do begin
          if not vzonsuiv then begin ch:='{'+formule;typrec:=1;end
          else begin
            typrec:=2;
            if vcoupure then ch:='['+formule+',' else ch:=']'+formule+',';
          end;
        end;
      end;
      while nca<NbCp do begin
        inc(nca);
        with Cp[nca] do begin
          case typrec of
          1:begin if not vzonsuiv then ch:=ch+','+formule
                  else begin typrec:=2;
                    if vcoupure then ch:=ch+'}U['+formule+','
                                else ch:=ch+'}U]'+formule+',';end;
            end;
          2:begin if vzonsuiv then begin ch:=ch+formule+'[U]'+formule+',';end
                  else begin typrec:=3;
                  if vcoupure then ch:=ch+formule+']' else ch:=ch+formule+'[';
                  end;
            end;
          3:begin if not vzonsuiv then begin ch:=ch+'U{'+formule;typrec:=1;end
                  else begin typrec:=2;
                    if vcoupure then ch:=ch+'U['+formule+','
                    else ch:=ch+'U]'+formule+',';
                  end;
            end;
          end;{case}
        end; {with}
      end; {vhile}
      case typrec of
      1: ch:=ch+'}';
      2: ch:=ch+'+inf[';
      end;
  end; {else du cas general}
  {prepare(ch);}result:=ch;
end;end;
{-----------------------------------------------------------------------------}
function ensembleReduitDe(cha:shortString):shortString;
var A:partieR;
begin numErr:=0;prepareEnsemblePourCalcul(cha);codpartR(cha,A);
if numerr=0 then result:=chpartR(A) else result:='';end;
{----------------------------------------------------------------------------}
function FonCar(A:partieR;marge,x:real):integer;
var i:integer;app:boolean;
begin with A do begin
if (NbCp=0) or (x<Cp[1].valnum) then app:=vzone1
else if x>Cp[NbCp].valnum then app:=Cp[NbCp].vzonsuiv
else begin i:=1;while x>Cp[i].valnum do inc(i);
      if Cp[i].valnum-x<marge then app:=Cp[i].vcoupure
      else app:=Cp[i-1].vzonsuiv;end;
if app then Foncar:=1 else Foncar:=0;end;end;
{----------------------------------------------------------------------------}
function FonCarSM(A:partieR;x:real):integer;
var i:integer;app:boolean;
begin with A do begin
if (NbCp=0) or (x<Cp[1].valnum) then app:=vzone1
else if x>Cp[NbCp].valnum then app:=Cp[NbCp].vzonsuiv
else begin i:=1;while x>Cp[i].valnum do inc(i);
   app:=Cp[i-1].vzonsuiv;end;
if app then FoncarSM:=1 else FoncarSM:=0;end;end;
{----------------------------------------------------------------------------}
procedure ouvreC(A:partieR;var ouvertDeA:partieR);
var i:byte;
begin for i:=1 to A.NbCp do A.Cp[i].vcoupure:=false;reduct(A);ouvertDeA:=A;end;
{---------------------------------------------------------------------------}
procedure fermeC(A:partieR;var fermeDeA:partieR);
var i:byte;
begin for i:=1 to A.NbCp do A.Cp[i].vcoupure:=true;reduct(A);fermeDeA:=A;end;
{---------------------------------------------------------------------------}
procedure bornesC(A:partieR;var bornesDeA:partieR);
var i:byte;
begin A.vzone1:=false;
for i:=1 to A.NbCp do begin A.Cp[i].vzonsuiv:=false;A.Cp[i].vcoupure:=true;end;
  bornesDeA:=A;end;
{---------------------------------------------------------------------------}
function NombreDeBornes(cha:string):integer;
var A:partieR; begin codPartR(cha,A);NombreDeBornes:=A.NbCp;end;
{---------------------------------------------------------------------------}
function borneNumero(i:integer;cha:string):string;
var A:partieR;
begin codpartR(cha,A);if i>A.NbCp then borneNumero:='' else
           borneNumero:=A.Cp[i].formule;end;
{---------------------------------------------------------------------------}
function inclusC(A,B:partieR):boolean;
begin diffC(A,B,A);inclusC:=not A.vzone1 and (A.NbCp=0);end;
{---------------------------------------------------------------------------}
function egaleC(A,B:partieR):boolean;
var egalite:boolean;i:integer;
begin egalite:=(A.NbCp=B.NbCp)and(A.vzone1=B.vzone1);i:=1;
while egalite and (i<=A.NbCp) do begin
  egalite:=(abs(A.Cp[i].valnum-B.Cp[i].valnum)<finesse)
           and(A.Cp[i].vcoupure=B.Cp[i].vcoupure)
           and(A.Cp[i].vzonsuiv=B.Cp[i].vzonsuiv);inc(i);end;
egaleC:=egalite;end;
{---------------------------------------------------------------------------}
function egale(cha,chb:string):boolean;
var A,B:partieR;
begin codpartR(cha,A);codpartR(chb,B);egale:=egaleC(A,B);end;
{---------------------------------------------------------------------------}
function appartientRC(x:real;A:partieR):boolean;
var i:integer;app:boolean;
begin with A do begin
if (NbCp=0) or (x<Cp[1].valnum-finesse) then app:=vzone1
else if x>Cp[NbCp].valnum+finesse then app:=Cp[NbCp].vzonsuiv
else begin i:=1;while x>Cp[i].valnum+finesse do inc(i);
      if abs(x-Cp[i].valnum)<finesse then app:=Cp[i].vcoupure
      else app:=Cp[i-1].vzonsuiv;end;
appartientRC:=app;end;end;
{--------------------------------------------------------------------------}
function appartientR(x:real;cha:string):boolean;
var A:partieR; begin codpartR(cha,A);appartientR:=appartientRC(x,A);end;
{--------------------------------------------------------------------------}
function appartientC(chx:mot;A:partieR):boolean;
var  Oksyntax,OkCalcul:boolean;x:real;
begin evaluate(chx,x,OkSyntax,Okcalcul);
 appartientC:=OkSyntax and OkCalcul and appartientRC(x,A);end;
{---------------------------------------------------------------------------}
function appartient(chx,cha:string):boolean;
var  A:partieR; begin codpartR(cha,A);appartient:=appartientC(chx,A);end;
{---------------------------------------------------------------------------}
procedure ChercheElementC(A:partieR;var existe:boolean;var x:real;var chx:string;borneSouhaitee:boolean);
var trouve:boolean;pas,mi,ma:real;i,imin,imax:integer;
begin with A do begin
if NbCp=0 then begin existe:=vzone1;
  if existe then begin x:=random(100);chx:=chaine(x);end
   else begin x:=0;chx:='VIDE';end;exit;end;
existe:=true;
if borneSouhaitee then begin i:=0;
  repeat inc(i) until (i>NbCp)or Cp[i].vcoupure;
  if i<=NbCp then begin x:=Cp[i].valnum;chx:=Cp[i].formule;exit;end;end;
if vzone1 then begin
  x:=intReal(Cp[1].valnum)-1-random(20);chx:=chaine(x);exit;end;
if Cp[NbCp].vzonsuiv then begin
  x:=int(Cp[NbCp].valnum)+1+random(20);chx:=chaine(x);exit;end;
imin:=0;repeat inc(imin) until Cp[imin].vzonsuiv or (imin=NbCp);
if imin=NbCp then begin
   i:=1+random(NbCp);x:=Cp[i].valnum;chx:=Cp[i].formule;exit;end;
imax:=NbCp;repeat dec(imax) until Cp[imax].vzonSuiv;
trouve:=false;pas:=1;
repeat
  for i:=imin to imax do
  if Cp[i].vzonsuiv then begin
    mi:=intReal(Cp[i].valnum*pas+0.1);ma:=intReal(Cp[i+1].valnum*pas-0.1);
    if mi<ma then begin
      x:=(mi+intReal(random*(ma-mi-1))+1)/pas;chx:=chaine(x);exit;end;
  end;
  pas:=pas*10;
until trouve;
end;end;
{--------------------------------------------------------------------------}
procedure ChercheElement(cha:string;var existe:boolean;var x:real;var chx:string;borneSouhaitee:boolean);
var A:partieR;
begin codpartR(cha,A);chercheElementC(A,existe,x,chx,borneSouhaitee);end;
{--------------------------------------------------------------------------}
function elementDeC(A:partieR;borneSouhaitee:boolean):string;
var existe:boolean;x:real;chx:string;
begin chercheElementC(A,existe,x,chx,borneSouhaitee);elementDeC:=chx;end;
{--------------------------------------------------------------------------}
function elementde(cha:string;borneSouhaitee:boolean):string;
var A:partieR;
begin codpartR(cha,A);elementde:=elementDeC(A,borneSouhaitee);end;
{--------------------------------------------------------------------------}
function errcrocC(A,B:partieR):boolean;
var oui:boolean;i:integer;
begin oui:=(A.NbCp=B.NbCp) and (A.vzone1=B.vzone1);i:=1;
while oui and (i<=A.NbCp) do begin
  oui:=(abs(A.Cp[i].valnum-B.Cp[i].valnum)<finesse)
        and (A.Cp[i].vzonsuiv=B.Cp[i].vzonsuiv)
        {and (A.Cp[i].vcoupure=not B.Cp[i].vcoupure)};inc(i);end;
errCrocC:=oui;end;
{---------------------------------------------------------------------------}
function errcroc(cha,chb:string):boolean;
var A,B:partieR;
begin codpartR(cha,A);codpartR(chb,B);errcroc:=errcrocC(A,B);end;
{---------------------------------------------------------------------------}
function errsensC(A,B:partieR):boolean;
var oui:boolean;i:integer;
begin oui:=(A.NbCp=B.NbCp) and (A.vzone1= not B.vzone1);i:=1;
while oui and (i<=A.NbCp) do begin
  oui:=(abs(A.Cp[i].valnum-B.Cp[i].valnum)<finesse)
        and (A.Cp[i].vzonsuiv=not B.Cp[i].vzonsuiv)
        and (A.Cp[i].vcoupure=B.Cp[i].vcoupure);inc(i);end;
errsensC:=oui;end;
{---------------------------------------------------------------------------}
function errsens(cha,chb:string):boolean;
var A,B:partieR;
begin codpartR(cha,A);codpartR(chb,B);errsens:=errsensC(A,B);end;
{---------------------------------------------------------------------------}
function bornesEgalesC(A,B:partieR):boolean;
var oui:boolean;i:integer;
begin oui:=(A.NbCp=B.NbCp);i:=1;
while oui and (i<=A.NbCp) do begin
  oui:=(abs(A.Cp[i].valnum-B.Cp[i].valnum)<finesse);inc(i);end;
bornesEgalesC:=oui;end;
{---------------------------------------------------------------------------}
function BornesEgales(cha,chb:string):boolean;
var A,B:partieR;
begin codpartR(cha,A);codpartR(chb,B);bornesEgales:=bornesEgalesC(A,B);end;
{-----------------------------------------------------------------}
function ReponseImprecise(solution,reponse:string;ht,vt,marge:real):boolean;
var stockFinesse:real;imprecis:boolean;
begin
stockFinesse:=Finesse;Finesse:=marge;
imprecis:=egale(solution,reponse);ReponseImprecise:=imprecis;
Finesse:=stockFinesse;
end;
{-----------------------------------------------------------------}
function testeEgaliteEnsembles(chA,chB:shortString;tolerance:byte):byte;
var A,B:partieR;
begin prepareEnsemblePourCalcul(chA);prepareEnsemblePourCalcul(chB);
numerr:=0;if tolerance=0 then finesse:=1E-5 else finesse:=tolerance/100;
codpartR(cha,A);if numerr>0 then begin result:=err_Aincorrect;finesse:=finesseMin;exit;end;
codpartR(chb,B);if numerr>0 then begin result:=err_Bincorrect;finesse:=finesseMin;exit;end;
if egaleC(A,B) then begin result:=0;finesse:=finesseMin;exit;end;
if errCrocC(A,B) then begin
  if inclusC(A,B) then begin result:=err_crochetAinclusDansB;finesse:=finesseMin;exit;end;
  if inclusC(B,A) then begin result:=err_crochetBinclusDansA;finesse:=finesseMin;exit;end;
	result:=err_crochetAucuneInclusion;finesse:=finesseMin;exit;end;
if inclusC(A,B) then begin result:=err_AinclusDansB;finesse:=finesseMin;exit;end;
if inclusC(B,A) then begin result:=err_BinclusDansA;finesse:=finesseMin;exit;end;
result:=err_aucuneInclusion;finesse:=finesseMin;
end;
{-----------------------------------------------------------------}
function conditionAppartenance(nomVar:chaine10;chaineEnsemble:shortString):shortString;
var A:partieR;ch:string; nca,typrec:integer;
begin with A do begin numerr:=0;prepareEnsemblePourCalcul(chaineEnsemble);
codPartR(chaineEnsemble,A);
if numerr>0 then begin result:='???';exit;end;
if NbCp=0 {R ou vide}then begin if vzone1 then ch:='1>0' else ch:='1<0';end
else if NbCp=1 {intervalle semi-infini ou valeur isolée ou tout sauf valeur isolée}
	then with Cp[1] do begin
  if Vzone1 then begin
  	if Vcoupure then ch:=nomVar+'<='+formule
    else if VzonSuiv then ch:=nomVar+'<>'+formule
    else ch:=nomVar+'<'+formule;
    end
  else if VzonSuiv then begin if Vcoupure then ch:=nomVar+'>='+formule else ch:=nomVar+'>'+formule;end
  else ch:=nomVar+'='+formule;
  end
else if (NbCp=2)and(not Vzone1)and(Cp[1].VzonSuiv)and(not Cp[2].VzonSuiv) then begin
  {intervalle fini unique}
  ch:=Cp[1].formule+'<';if Cp[1].Vcoupure then ch:=ch+'=';
  ch:=ch+nomVar+'<';if Cp[2].Vcoupure then ch:=ch+'=';
  ch:=ch+Cp[2].formule;
  end
else begin ch:='';{réunions de conditions}
      if vzone1 then begin ch:='('+nomVar;nca:=0;typrec:=2;end
      else begin
        nca:=1;
        with Cp[1] do begin
          if not vzonsuiv then begin ch:='('+nomVar+'='+formule;typrec:=1;end
          else begin
            typrec:=2;
            if vcoupure then ch:='('+formule+'<='+nomVar else ch:='('+formule+'<'+nomVar;
          end;
        end;
      end;
      while nca<NbCp do begin
        inc(nca);
        with Cp[nca] do begin
          case typrec of
          1:begin if not vzonsuiv then ch:=ch+')ou('+nomVar+'='+formule
                  else begin typrec:=2;
                    if vcoupure then ch:=ch+')ou('+formule+'<='+nomVar
                                else ch:=ch+')ou('+formule+'<'+nomVar;end;
            end;
          2:begin if vzonsuiv then begin ch:=ch+'<'+formule+')ou('+formule+'<'+nomVar;end
                  else begin typrec:=3;
                  if vcoupure then ch:=ch+'<='+formule+')' else ch:=ch+'<'+formule+')';
                  end;
            end;
          3:begin if not vzonsuiv then begin ch:=ch+'ou('+nomVar+'='+formule;typrec:=1;end
                  else begin typrec:=2;
                    if vcoupure then ch:=ch+'ou('+formule+'<='+nomVar
                    else ch:=ch+'ou('+formule+'<'+nomVar;
                  end;
            end;
          end;{case}
        end; {with}
      end; {vhile}
      case typrec of
      1: ch:=ch+')';
      2: ch:=ch+')';
      end;
  end; {else du cas general}
result:=ch;
end;end;
{-----------------------------------------------------------------}
function ensembleSimplifiable(chA:shortString):integer;
var A:partieR;
begin prepareEnsemblePourCalcul(chA);numErr:=0;ensembleReductible:=false;codPartR(chA,A);
if numErr<>0 then result:=err_Aincorrect
else if ensembleReductible then result:=err_simplifiable
else result:=0;
end;
{-----------------------------------------------------------------}
initialization
  zero.formule:='';zero.valnum:=0;zero.vcoupure:=false;zero.vzonsuiv:=false;
  vide.NbCp:=0;vide.vzone1:=false;finesse:=1E-5;
  for i:=1 to nombmaxcoup do vide.Cp[i]:=zero;
  style:=true;ReductionObligatoire:=true;eleve:=false;
  bornesOrdonneesObligatoire:=false;
  ListeDesVariablesAutorisees:=[];
  degaucheadroite:=[0,5,15,1,9,13];dedroiteagauche:=[4,6,7];
  numerr:=0;poserr:=0;
end.
