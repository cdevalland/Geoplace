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
{version delphi du 15-09-2002}
unit GEanobj;
interface
uses windows,GCconst,GEconst,baseProc,baseType,GEatome,GEensCm,GENumero,
	GEtype,GPbasCal,GEconstr,GEctExpr,GEctrl,GEfonction,GEmodele;

procedure AnalyseObjet(fig:PfigureGeospace;num:byte;var ch:shortString);
		export;
{function TexteExpression(fig:PfigureGeospace;NumEx:word;pourDessin:boolean):mot;
 déménagée dans GEctrl} {sans le ; final}
function phraseObjetSansAttributs(fig:PfigureGeospace;num:byte):ANSIstring;export;
function phraseObjet(fig:PfigureGeospace;num:byte):ANSIstring;export;
function ligneCreation(fig:PfigureGeospace;num:byte):string;
function ligneCreationSansSaut(fig:PfigureGeospace;num:byte):string;



implementation

function phraseRemplieSimpleAvecPhrase(phrase,donnees:shortString):string;
var i,nuBout,poBout:byte;donnee:shortString;
		diezeBout:chaine10;
begin nuBout:=0;
while donnees<>'' do begin inc(nuBout);
	diezeBout:='#'+chaine(nuBout);
	if NombreDoccurrences('#',phrase)=1 then begin
		donnee:=donnees;donnees:='';
	end else donnee:=isoleDonnee(donnees);
	poBout:=pos(diezeBout,phrase);
	while poBout>0 do begin delete(phrase,poBout,length(diezeBout));
		insert(donnee,phrase,poBout);poBout:=pos(diezeBout,phrase);end;
	end;
phraseRemplieSimpleavecPhrase:=phrase;end;
{-----------------------------------------------------------------}
function phraseRemplieSimplepourDessin(numPhrase:word;donnees:string;casEnBoucle:boolean):ANSIstring;
var phrase:ANSIstring;
begin phrase:=phraseRemplieSimple(numPhrase,donnees);
{if (numPhrase=phrRapPolaire)or(numPhrase=phrRapPolaireUL) then begin
	poBout:=pos('rho',phrase);delete(phrase,poBout,3);
	insert('\~r;s:~r\',phrase,pobout);end;}
if casEnBoucle then phrase:=phrase+' ('+phraseDeNumero(motEnBoucle)+')';
phraseRemplieSimplePourDessin:=phrase;end;
{-----------------------------------------------------------------}
procedure decoupePhraseDessinable(var phrase:ANSIstring);
var po,poEspace,longueur,longueurAvantEspace:integer;
		profPar:integer;c:char;
begin po:=1;longueur:=0;poEspace:=0;profPar:=0;longueurAvantEspace:=0;
while po<length(phrase) do begin c:=phrase[po];case c of
	';':begin repeat inc(po) until (phrase[po]='\')or(po=length(phrase));
		inc(po);end;
	'\':inc(po);
	' ':begin if profPar=0 then begin
			poEspace:=po;longueurAvantEspace:=longueur;end;
		inc(po);inc(longueur);end;
	else begin inc(po);inc(longueur);
		if c='(' then inc(profPar) else if c=')' then dec(profPar);
		if (longueur>77)and(poEspace>0) then begin{on coupe}
			insert(#13+' ',phrase,poEspace);inc(po,2);
			poEspace:=0;dec(longueur,longueurAvantEspace-2);
			{info(chaine(longueur),'longueur après coupure');}
		end;end;
end{of case};
end;end;
{-----------------------------------------------------------------}
function TexteExpressionFonction(fig:PfigureGeospace;numEx:word;
				 pourDessin,casTeta:boolean;NbVarMu:byte):string;
{expression seulement}
{numEx: n° de l'expression de la fonction à écrire}
var i,po,num:byte;texte1,texte2,ls,lf:shortString;c,ci,cj:char;var1:chaine10;j:word;
  var2,var3:char;premNonMu:char;{première lettre B ou C ou D non variable muette}
begin texte1:='';texte2:='';
with fig^,Ex[NumEx] do if EXnoCH>0 then
	for j:=ExNuCh to ExNuCh+ExNoCh-1 do texte1:=texte1+CHEX[j];
{texte1 est le texte de la fonction où les var sont codées et la var muette en tête}
if pourDessin then remplacePetit2(texte1);
lf:='';
with fig^,Ex[NumEx] do begin premNonMu:='B';
	var1:=texte1[1];if casTeta and pourDessin then var1:='~q';
	delete(texte1,1,1);ls:=var1+',';{la var muette, qui n'a qu'un car}
  if NbVarMu>1 then begin var2:=texte1[1];delete(texte1,1,1);ls:=ls+var2+',';
  	premNonMu:='C';end;
  if NbVarMu>2 then begin var3:=texte1[1];delete(texte1,1,1);ls:=ls+var3+',';
  	premNonMu:='D';end;
	if ExnoBC=0 then texte2:=texte1 {fonction constante ex f(x)=3+sqrt(2)}
	else  {il y a au moins un antécédent} begin
		if pourDessin then begin {rajouteDist}
			po:=1;
			while po<length(texte1) do begin
				ci:=texte1[po];cj:=texte1[po+1];
				if (ci in [premNonMu..'Z'])and(cj in [premNonMu..'Z'])
					and(OC[BC[ExnuBC+ord(ci)-(62+NbVarMu)]].genre=ge_point)
					and(OC[BC[ExnuBC+ord(cj)-(62+NbVarMu)]].genre=ge_point) then begin
					delete(texte1,po,2);
					insert('dist('+ci+','+cj+')',texte1,po);end;
			inc(po);end;
		end;
		if pourDessin then for i:=1 to BC[EXnuBC+1] do begin
		 {récolte des noms des antécédents pour le dessin}
			num:=BC[EXnuBC+2+i];case OC[num].genre of
        ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables:lf:=lf+nomOc(num)+',';
				ge_scalaire,ge_suite:ls:=ls+nomOc(num)+',';end;end;
		for i:=1 to length(texte1) do begin c:=texte1[i];
      if not(c in ['A'..'Z']) then texte2:=texte2+c
			else if c<premNonMu then case c of
				'A':texte2:=texte2+var1;
				'B':texte2:=texte2+var2;
				'C':texte2:=texte2+var3;
				end
			else {parametre} begin num:=BC[ExnuBC+ord(c)-(62+NbVarMu)];
						 {numéro de l'antécédent correspondant à la lettre}
					texte2:=texte2+nomOc(num);{remplacer la lettre par le nom de l'antécédent}
					if pourDessin and (OC[num].genre=ge_suite) then
						texte2:=texte2+sp_indice;
					end;
			end;{for}
		end;{cas général}
	end;
if pourDessin then begin parentheseTermeSuite(texte2);
	if ls<>'' then Delete(ls,length(ls),1); {retirer la virgule à la fin}
	if lf<>'' then Delete(lf,length(lf),1); {retirer la virgule à la fin}
	if ls<>'' then begin texte2:=texte2+#255+'s:'+ls;
			if lf<>'' then texte2:=texte2+#255+'f:'+lf;end
		else if lf<>'' then texte2:=texte2+#255+'f:'+lf;
	texte2:='\'+texte2+'\';
	end;
texteExpressionFonction:=texte2+';';
end;
{-----------------------------------------------------------------}
function TexteExpressionTermeDindiceN(fig:PfigureGeospace;numObj:byte;
				 pourDessin,pourModifierDupliquer:boolean):string;
{égalité du type U(n)=...}
{numEx: n° de l'expression de la fonction à écrire}
var i,po,num:byte;texte1,texte2,ls,lf:shortString;c,ci,cj:char;nomObj:chaine10;
	j:word;NbVarMu:byte;
	premNonMu:char;{première lettre B ou C ou D non variable muette}
begin texte1:='';texte2:='';
with fig^,OC[numObj],Ex[NuEx+1] do if EXnoCH>0 then
	for j:=ExNuCh to ExNuCh+ExNoCh-1 do texte1:=texte1+CHEX[j];
{texte1 est le texte codées et la var muette en tête}
if pourDessin then remplacePetit2(texte1);
lf:='';
with fig^,OC[numObj],Ex[NuEx+1] do begin
	nomObj:=nomOC(numObj);
	ls:='n,'+nomObj;{n et U}
	if pourDessin then nomObj:=nomObj+sp_indice;
	case code of
		cm_suiteNonRecurrente:NbVarMu:=1;
		cm_suiteRecurrenteDordre1:NbVarMu:=2;
		cm_suiteRecurrenteDordre2:NbVarMu:=3;
                else NbVarMu:=0;
		end;
	premNonMu:='A';inc(premNonMu,NbVarMu);
	if ExnoBC=0 then texte2:=texte1 {fonction constante ex f(x)=3+sqrt(2)}
	else  {il y a au moins un antécédent} begin
		if pourDessin then begin {rajouteDist}
			po:=1;
			while po<length(texte1) do begin
				ci:=texte1[po];cj:=texte1[po+1];
				if (ci in [premNonMu..'Z'])and(cj in [premNonMu..'Z'])
					and(OC[BC[ExnuBC+ord(ci)-(62+NbVarMu)]].genre=ge_point)
					and(OC[BC[ExnuBC+ord(cj)-(62+NbVarMu)]].genre=ge_point) then begin
					delete(texte1,po,2);
					insert('dist('+ci+','+cj+')',texte1,po);end;
			inc(po);end;
		end;
		if pourDessin then for i:=1 to BC[EXnuBC+1] do begin
		 {récolte des noms des antécédents pour le dessin}
			num:=BC[EXnuBC+2+i];case OC[num].genre of
				ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables:lf:=lf+nomOc(num)+',';
				ge_scalaire,ge_suite:ls:=ls+','+nomOc(num);end;end;
		for i:=1 to length(texte1) do begin c:=texte1[i];
			if not(c in ['A'..'Z']) then texte2:=texte2+c
			else if c<premNonMu then case c of
				'A':texte2:=texte2+'n';
				'B':texte2:=texte2+nomObj+'(n-1)';
				'C':texte2:=texte2+nomObj+'(n-2)';
				end
			else {parametre} begin num:=BC[ExnuBC+ord(c)-(62+nbVarMu)];
				{numéro de l'antécédent correspondant à la lettre}
				texte2:=texte2+nomOc(num);{remplacer la lettre par le nom de l'antécédent}
				if pourDessin and (OC[num].genre=ge_suite) then
					texte2:=texte2+sp_indice;
				end;
		end;{for}
	end;{cas général}
	if not pourModifierDupliquer then
		texte2:=nomObj+'(n)='+texte2;{on remet U(n)= devant}
	end;{with fig^}
if pourDessin then begin parentheseTermeSuite(texte2);
	if lf<>'' then Delete(lf,length(lf),1); {retirer la virgule à la fin}
	if ls<>'' then begin texte2:=texte2+#255+'s:'+ls;
			if lf<>'' then texte2:=texte2+#255+'f:'+lf;end
		else if lf<>'' then texte2:=texte2+#255+'f:'+lf;
	texte2:='\'+texte2+'\';
	end;
texteExpressionTermeDindiceN:=texte2+';';
end;
{-----------------------------------------------------------------}

function TexteEquationDroite(fig:PfigureGeospace;numEx:word;pourDessin:boolean):string;
{convient aussi pour les demi-plans}
var i,num,po:byte;texte1,texte2,ls,lf:shortString;c,ci,cj:char;j:word;
begin with fig^,Ex[NumEx] do begin
 texte1:='';texte2:='';
if EXnoCH>0 then for j:=ExNuCh to ExNuCh+ExNoCh-1 do texte1:=texte1+CHEX[j];
ls:='X,Y,';lf:='';
if pourDessin then remplacePetit2(texte1);
if pourDessin then begin {rajouteDist}
			po:=1;
			while po<length(texte1) do begin
				ci:=texte1[po];cj:=texte1[po+1];
				if (ci in ['C'..'Z'])and(cj in ['C'..'Z'])
					and(OC[BC[ExnuBC+1+ord(ci)-65]].genre=ge_point)
					and(OC[BC[ExnuBC+1+ord(cj)-65]].genre=ge_point) then begin
					delete(texte1,po,2);
					insert('dist('+ci+','+cj+')',texte1,po);end;
			inc(po);end;
		end;
if pourDessin then for i:=1 to BC[EXnuBC+1] do begin
		 {récolte des noms des antécédents pour le dessin}
			num:=BC[EXnuBC+2+i];case OC[num].genre of
				ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables:lf:=lf+nomOc(num)+',';
				ge_scalaire,ge_suite:ls:=ls+nomOc(num)+',';end;end;
for i:=1 to length(texte1) do begin c:=texte1[i];
	case c of
		'A':texte2:=texte2+'X';
		'B':texte2:=texte2+'Y';
		'C'..'Z':begin num:=BC[ExnuBC+1+ord(c)-65];
			 {numéro de l'antécédent correspondant à la lettre}
			 texte2:=texte2+nomOc(num);
				{remplacer la lettre par le nom de l'antécédent}
			 if pourDessin and (OC[num].genre=ge_suite) then
						texte2:=texte2+sp_indice;
		 end
		 else texte2:=texte2+c;
	end;{case c of}
end;
if pourDessin then begin parentheseTermeSuite(texte2);
	if ls<>'' then Delete(ls,length(ls),1); {retirer la virgule à la fin}
	if lf<>'' then Delete(lf,length(lf),1); {retirer la virgule à la fin}
	texte2:=texte2+#255+'s:'+ls;
	if lf<>'' then texte2:=texte2+#255+'f:'+lf;
	texte2:='\'+texte2+'\';
	end;
texteEquationDroite:=texte2+';';
end;end;
{-----------------------------------------------------------------}
function TexteEquationPlan(fig:PfigureGeospace;numEx:word;pourDessin:boolean):string;
var i,num,po:byte;texte1,texte2,ls,lf:shortString;c,ci,cj:char;j:word;
begin with fig^,Ex[NumEx] do begin
 texte1:='';texte2:='';
if EXnoCH>0 then for j:=ExNuCh to ExNuCh+ExNoCh-1 do texte1:=texte1+CHEX[j];
ls:='X,Y,Z,';lf:='';
if pourDessin then remplacePetit2(texte1);
if pourDessin then begin {rajouteDist}
			po:=1;
			while po<length(texte1) do begin
				ci:=texte1[po];cj:=texte1[po+1];
				if (ci in ['D'..'Z'])and(cj in ['D'..'Z'])
					and(OC[BC[ExnuBC+ord(ci)-65]].genre=ge_point)
					and(OC[BC[ExnuBC+ord(cj)-65]].genre=ge_point) then begin
					delete(texte1,po,2);
					insert('dist('+ci+','+cj+')',texte1,po);end;
			inc(po);end;
		end;
if pourDessin then for i:=1 to BC[EXnuBC+1] do begin
		 {récolte des noms des antécédents pour le dessin}
			num:=BC[EXnuBC+2+i];case OC[num].genre of
				ge_fonction,ge_fonctionA2variables,ge_fonctionA3variables:lf:=lf+nomOc(num)+',';
				ge_scalaire,ge_suite:ls:=ls+nomOc(num)+',';end;end;
for i:=1 to length(texte1) do begin c:=texte1[i];
	case c of
		'A':texte2:=texte2+'X';
		'B':texte2:=texte2+'Y';
		'C':texte2:=texte2+'Z';
		'D'..'Z':begin num:=BC[ExnuBC+ord(c)-65];
			 {numéro de l'antécédent correspondant à la lettre}
			 texte2:=texte2+nomOc(num);
				{remplacer la lettre par le nom de l'antécédent}
			 if pourDessin and (OC[num].genre=ge_suite) then
						texte2:=texte2+sp_indice;
		 end
		 else texte2:=texte2+c;
	end;{case c of}
end;
if pourDessin then begin parentheseTermeSuite(texte2);
	if ls<>'' then Delete(ls,length(ls),1); {retirer la virgule à la fin}
	if lf<>'' then Delete(lf,length(lf),1); {retirer la virgule à la fin}
	texte2:=texte2+#255+'s:'+ls;
	if lf<>'' then texte2:=texte2+#255+'f:'+lf;
	texte2:='\'+texte2+'\';
	end;
texteEquationPlan:=texte2+';';
end;end;
{-----------------------------------------------------------------}
function nomAvecFrere(fig:PfigureGeospace;num:byte):chaine10;
{pour compléter intersection double dans modifierDupliquer}
var i:byte;
begin with fig^ do begin
for i:=premOC to NbOC do if (i<>num)and(OC[i].code=OC[num].code)
	and(AN1(num)=AN1(i))and(AN2(num)=AN2(i))and not OC[i].accesInterdit
	and(OC[i].sensPositif Xor OC[num].sensPositif) then begin
	if OC[num].sensPositif then nomAvecFrere:=nomOC(num)+nomOC(i)
		else nomAvecFrere:=nomOC(i)+nomOC(num);
	exit;end;
nomAvecFrere:=nomOC(num);
end;end;
{-----------------------------------------------------------------}
procedure AnalyseObjetGeneral(fig:PfigureGeospace;num:byte;var ch:shortString;
					pourDessin,pourModifierDupliquer:boolean;var casEnBoucle:boolean);
var i,NbObj,numRelEX,numAN:byte;

	function no(n:byte):chaine10;  begin no:=fig^.nomOCavecVec(n);end;

	function noS(n:byte):mot; {cas d'un identificateur à écrire seul}
	begin if not pourDessin then noS:=no(n) else
		if (fig^.OC[n].genre=ge_vecteur)or(n in [numox,numoy,numoz,numoxy,numoyz,numozx])
		 then noS:='\'+no(n)+'\'
		else noS:='\'+no(n)+#255+'s:'+no(n)+'\';end;

	function noR(n1:byte):mot;{n1 est relatif à OC[num]}
	begin with fig^,OC[num] do noR:=noS(AN[nuAN+n1-1]);end;

	function noUL:mot;
	begin with fig^,OC[num] do noUL:=noS(nuUL)+';';end;

	function no2R(n1,n2:byte):mot;{n1 et n2 sont relatifs à OC[num]}
	begin no2R:=noR(n1)+noR(n2);end;

	function no3R(n1,n2,n3:byte):mot;{n1, n2 et n3 sont relatifs à OC[num]}
	begin no3R:=noR(n1)+noR(n2)+noR(n3);end;

	function noP(n1:byte):mot;{n1 est relatif à OC[num]}
	begin noP:=noR(n1)+';';end;

	function noV(n1:byte):mot;{n1 est relatif à OC[num]}
	begin noV:=noR(n1)+', ';end;

	function no2P(n1,n2:byte):mot;{n1 et n2 sont relatifs à OC[num]}
	begin no2P:=no2R(n1,n2)+';';end;

	function noSg(n1,n2:byte):mot;{n1 et n2 sont relatifs à OC[num]}
	begin with fig^,OC[num] do if AN[nuAN+n2-1]=0 then noSg:=noP(n1)
	else if pourModifierDupliquer then noSg:=no2P(n1,n2)
	else noSg:='['+no2R(n1,n2)+'];';end;

	function no3P(n1,n2,n3:byte):mot;{n1, n2 et n3 sont relatifs à OC[num]}
	begin no3P:=no3R(n1,n2,n3)+';';end;

	function nomDr(n1,n2:byte):mot;{n1 et n2 sont relatifs à OC[num]}
	begin with fig^,OC[num] do if AN[nuAN+n2-1]=0 then nomDr:=noP(n1)
	else if pourModifierDupliquer then nomDr:=no2P(n1,n2)
	else nomDr:='('+no2R(n1,n2)+');';end;

	function nomDdr(n1,n2:byte):mot;{n1 et n2 sont relatifs à OC[num]}
	begin with fig^,OC[num] do if AN[nuAN+n2-1]=0 then nomDdr:=noP(n1)
	else if pourModifierDupliquer then nomDdr:=no2P(n1,n2)
	else nomDdr:='['+no2R(n1,n2)+');';end;

	function nomPl(n1:byte):mot;{n1 est relatif à OC[num]}
	begin with fig^,OC[num] do if AN[nuAN+n1]=0 then nomPl:=noP(n1)
	else nomPl:=no3P(n1,n1+1,n1+2);end;

	function varMu(n1:byte):char;
	begin with fig^,OC[num],Ex[NuEX+n1-1] do VarMu:=CHEX[ExNuCh];end;
  function varMu2(n1:byte):char;
	begin with fig^,OC[num],Ex[NuEX+n1-1] do VarMu2:=CHEX[ExNuCh+1];end;
  function varMu3(n1:byte):char;
	begin with fig^,OC[num],Ex[NuEX+n1-1] do VarMu3:=CHEX[ExNuCh+2];end;
  function varMuS(n1:byte):chaine10;  begin if pourDessin then
	varMuS:='\'+varMu(n1)+'\;' else varMuS:=varMu(n1)+';';end;
  function varMuS2(n1:byte):chaine10;  begin if pourDessin then
	varMuS2:='\'+varMu2(n1)+'\;' else varMuS2:=varMu2(n1)+';';end;
  function varMuS3(n1:byte):chaine10;  begin if pourDessin then
	varMuS3:='\'+varMu3(n1)+'\;' else varMuS3:=varMu3(n1)+';';end;

	 function noUA:chaine10;
	begin  with fig^,OC[num] do
		if enDegres then noUA:=phraseDeNumero(MotDegre)+';'
		else noUA:=PhrasedeNumero(MotRadian)+';';
	end;

	function no1ou2:chaine10;{pour intersections doubles}
	var c:char;
	begin if fig^.OC[num].sensPositif then c:='1' else c:='2';
	if pourDessin then no1ou2:='\'+c+'\;'
	else if pourModifierDupliquer then no1ou2:=''
	else no1ou2:=c+';';end;

	function tex(n1:byte):string;{relatif à OC[num]}
	begin with fig^,OC[num] do tex:=texteExpression(fig,nuEX+n1-1,pourDessin);end;
	function texP(n1:byte):string;	begin texP:=tex(n1)+';';end;
	function texV(n1:byte):string;	begin texV:=tex(n1)+', ';end;
	function texBornes(n1:byte):string;
	begin if pourModifierDupliquer then texBornes:=tex(n1)+'  '+texP(n1+1)
	else texBornes:=tex(n1)+','+texP(n1+1);end;
	function texF(n1:byte):string;  begin with fig^,OC[num] do
	texF:=texteExpressionFonction(fig,nuEX+n1-1,pourDessin,false,1);end;
  function texF2(n1:byte):string;  begin with fig^,OC[num] do
	texF2:=texteExpressionFonction(fig,nuEX+n1-1,pourDessin,false,2);end;
  function texF3(n1:byte):string;  begin with fig^,OC[num] do
	texF3:=texteExpressionFonction(fig,nuEX+n1-1,pourDessin,false,3);end;
	function texFCasTeta(n1:byte):string;  begin with fig^,OC[num] do
	texFCasTeta:=texteExpressionFonction(fig,nuEX+n1-1,pourDessin,true,1);end;

	function noRavecCrochets(n1:byte):mot;{n1 est relatif à OC[num]}
	begin with fig^ do begin n1:=AN[OC[num].nuAN+n1-1];{n1 devient absolu}
	case OC[n1].code of
		cm_Droites2pts:noRavecCrochets:='('+noS(AN1(n1))+noS(AN2(n1))+')';
		cm_DemiDroites:noRavecCrochets:='['+noS(AN1(n1))+noS(AN2(n1))+')';
		cm_segments:noRavecCrochets:='['+noS(AN1(n1))+noS(AN2(n1))+']';
		else noRavecCrochets:=noS(n1);end;end;end;

	function  ListePoints(n1,n2:byte):string;
	{antécédents de n1 à n2 (relatif) de OC[num], entassés à la suite}
	var i:integer;ch:string;
	begin with fig^,OC[num] do begin ch:='';
	for i:=n1 to n2 do ch:=ch+nomOC(AN[nuAN+i-1]);
		if pourDessin then begin ch:='\'+ch+#255+'s:';
			for i:=n1 to n2 do ch:=ch+nomOC(AN[nuAN+i-1])+',';
			ch[length(ch)]:='\';end;
	ListePoints:=ch;end;end;

	function  ListeAnte(n1,n2:byte):string;
	{antécédents de n1 à n2 (relatif) de OC[num], séparés par des virgules}
	var i:integer;Liste:string;
	begin Liste:=noRavecCrochets(n1);
	for i:=n1+1 to n2 do Liste:=Liste+', '+noRavecCrochets(i);
	if pourDessin and (length(liste)>150) then begin pourDessin:=false;
		Liste:=noRavecCrochets(n1);
		for i:=n1+1 to n2 do Liste:=Liste+', '+noRavecCrochets(i);
		pourDessin:=true;end;
	ListeAnte:=Liste+';';end;

 function listePointsAnte:string;{pour polyèdre ou polygone enveloppe}
	{points entassés, les autre séparés par des virgules}
	var num1,num2:byte;ch:string;
	begin with fig^,OC[num] do begin num1:=1;ch:='';
	repeat num2:=num1;
		while (num2<noAN)and(OC[AN[nuAN+num2-1]].genre=ge_point)
			and(OC[AN[nuAN+num2]].genre=ge_point) do inc(num2);
		if num2>num1 then ch:=ch+ListePoints(num1,num2) else ch:=ch+noR(num1);
		{info(ch+' '+chaine(num1)++' '+chaine(num2),'');}
		if num2<noAN then begin ch:=ch+', ';num1:=num2+1;
		end else begin ch:=ch+';';ListePointsAnte:=ch;exit;end;
	until num2>noAN;
	end;end;

 function noTouche:chaine10;
  begin with fig^.OC[num] do if pourDessin then noTouche:='\'+nomDeTouche+'\;'
		else noTouche:=nomDeTouche+';';end;

begin with fig^ do with OC[num] do begin ch:='';
if not pourDessin and (num<=NbOCpreDef) then begin case num of
  numRxyz:begin ch:=phraseDeNumero(phrRapRepereRxyz);
		Remplace(ch,'#1','Rxyz');end;
	numUxyz:begin ch:=phraseDeNumero(phrRapUnite);
		Remplace(ch,'#1','Uxyz');Remplace(ch,'#2','Rxyz');end;
	numTime:begin ch:=phraseDeNumero(phrRapTime);Remplace(ch,'#1','time');end;
	numveci:begin ch:=phraseDeNumero(phrRapVecteuri);
		Remplace(ch,'#1','vec(i)');Remplace(ch,'#2','Rxyz');end;
	numvecj:begin ch:=phraseDeNumero(phrRapVecteurj);
		Remplace(ch,'#1','vec(j)');Remplace(ch,'#2','Rxyz');end;
	numveck:begin ch:=phraseDeNumero(phrRapVecteurk);
		Remplace(ch,'#1','vec(k)');Remplace(ch,'#2','Rxyz');end;
	numo:begin ch:=phraseDeNumero(phrRapPointo);
		Remplace(ch,'#1','o');Remplace(ch,'#2','Rxyz');end;
	numox:begin ch:=phraseDeNumero(phrRapDroiteox);
		Remplace(ch,'#1','ox');Remplace(ch,'#2','Rxyz');end;
	numoy:begin ch:=phraseDeNumero(phrRapDroiteoy);
		Remplace(ch,'#1','oy');Remplace(ch,'#2','Rxyz');end;
	numoz:begin ch:=phraseDeNumero(phrRapDroiteoz);
		Remplace(ch,'#1','oz');Remplace(ch,'#2','Rxyz');end;
	numoxy:begin ch:=phraseDeNumero(phrRapPlanRepere);
		Remplace(ch,'#4','oxy');Remplace(ch,'#1','o');
		Remplace(ch,'#2','vec(i)');Remplace(ch,'#3','vec(j)');end;
	numoyz:begin ch:=phraseDeNumero(phrRapPlanRepere);
		Remplace(ch,'#4','oyz');Remplace(ch,'#1','o');
		Remplace(ch,'#2','vec(j)');Remplace(ch,'#3','vec(k)');end;
	numozx:begin ch:=phraseDeNumero(phrRapPlanRepere);
		Remplace(ch,'#4','ozx');Remplace(ch,'#1','o');
		Remplace(ch,'#2','vec(k)');Remplace(ch,'#3','vec(i)');end;
  end;
  exit;end;
casEnBoucle:=pourDessin and pilotableEnBoucle and enBoucle;
if numodele<>0 then with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do begin
	if pourModifierDupliquer then begin
		for i:=1 to NbPseudosAntecedents do case genreAntecedent[i] of
			ge_scalaire,ge_vecteur:ch:=ch+texP(numRel[i]);
			ge_droite:ch:=ch+nomDr(numRel[i],numRel[i]+1);
      ge_plan:ch:=ch+nomPl(numRel[i]);
			else ch:=ch+noP(numRel[i]);
			end;
		ch:=ch+noS(num);
	end else begin for i:=1 to length(repartition) do
		case repartition[i] of
		';':ch:=ch+';';
		#1..#9:begin numAN:=byte(repartition[i]);
			if numAN=NbPseudosAntecedents+1 then ch:=ch+noS(num)
			else case genreAntecedent[numAN] of
				ge_scalaire,ge_vecteur:ch:=ch+tex(numRel[numAN]);
				ge_droite:begin ch:=ch+nomDr(numRel[numAN],numRel[numAN]+1);
					delete(ch,length(ch),1);{on retire ;}end;
        ge_plan:begin ch:=ch+nomPl(numRel[numAN]);
					delete(ch,length(ch),1);{on retire ;}end;
			else ch:=ch+noR(numRel[numAN]);end;end;
		end;
		end;
	exit;
end;
case code of
{analyse des points}
	cm_PointMobileSurSegment,cm_Milieu:ch:=noSg(1,2);{segment}
	cm_pointMobileDansPlan:ch:=nomPl(1);{plan}
	cm_PointMobileSurDroite,cm_pointAabscisseEntiere:ch:=nomDR(1,2);{droite}
	cm_PointMobileSurDemiDroite:ch:=nomDdr(1,2);{demi-droite}
	cm_PointMobileSurCercle,cm_PointMobileSurArc,cm_pointLibreSurSphere,
	cm_PointACoordonneesEntieres,cm_CentreCerclePredefini
		:ch:=noP(1);{antécédent unique}
	cm_pointLibreDansPolygone:ch:=noP(1);{polygone}
	cm_PointRepereSurDroite:ch:=nomDr(1,2)+TexP(1);{droite;abscisse}
	cm_PointRepereEspace:ch:=noP(1)+texP(1)+texP(2)+texP(3);{repère;coordonnées}
	cm_PointRepereDansPlan:ch:=nomPl(1)+texP(1)+texP(2);{plan repéré;abscisse;ordonnée}
	cm_barycentre:begin for i:=1 to noAN do begin ch:=ch+'('+noR(i)+','+tex(i)+')';
		if i<noAN then ch:=ch+' ';end;ch:=ch+';';end;
	cm_PointRepereSurDemiDroite:ch:=noUL+nomDdr(1,2)+texP(1);{UL;demi-droite;abscisse}
	cm_InterDroites:ch:=nomDr(1,2)+nomDr(3,4);
	cm_InterDroitePlan:ch:=nomDr(1,2)+nomPl(3);
	cm_InterDC2pts:ch:=no1ou2+nomDr(1,2)+noP(3);{1 ou 2;droite;cercle}
	cm_InterCC2pts:ch:=no1ou2+noP(1)+noP(2);{1 ou 2;cercles}
	cm_InterDC1pt:ch:=nomDr(1,2)+noP(3)+noP(4);{droite;cercle;point connu}
	cm_InterCC1pt:ch:=noP(1)+noP(2)+noP(3);{cercles;point connu}
	cm_InterDroitesphere2pts:ch:=no1ou2+nomDr(1,2)+noP(3);{1 ou 2;droite;sphère}
	cm_InterDroiteSphere1pt:ch:=nomDr(1,2)+noP(3)+noP(4);{droite;sphère;point connu}
	cm_CentreDeGravite,cm_CentreCercleInscrit,cm_CentreCercleCirconscrit,
	cm_Orthocentre:ch:=no3P(1,2,3);{triangle}
	cm_ParPredefinie:ch:=noP(2)+noP(1);{transformation;antécédent}
	cm_ParTranslation:ch:=texP(1)+noP(1);{vecteur;antécédent}
	cm_ParTranslationPointImage:ch:=noP(2)+noP(3)+noP(1);
		{pointt;image de ce point;antécédent}
	cm_ParSymetrieCentrale:ch:=noP(2)+noP(1);{centre;antécédent}
	cm_ParSymetrieAxiale,cm_ParProjectionOrthogonaleSurDroite:
		ch:=nomDR(2,3)+noP(1);{droite;antécédent}
	cm_ParSymetriePlane,cm_ParProjectionOrthogonaleSurPlan:
		ch:=nomPl(2)+noP(1);{plan;antécédent}
	cm_ParHomRapport:ch:=noP(2)+texP(1)+noP(1);{centre;rapport;antécédent}
	cm_ParHomImage:ch:=noP(2)+noP(3)+noP(4)+noP(1);
		{centre;antécédent donné;son image;antécédent du point à créer}
	cm_ParRotationAxeAngle:ch:=noUA+nomDr(2,3)+texP(1)+noP(1);{UA;axe;angle;antécédent}
  cm_ParProjectionSurPlanParallelementADroite:ch:=nomPl(2)+nomDR(5,6)+noP(1);{Plan;droite;antécédent}
{analyse des cercles}
	cm_CerPlanCentrePoint:ch:=nomPl(1)+noP(4)+noP(5);{plan;centre;point du cercle}
	cm_cerAxePoint:ch:=nomDR(1,2)+nop(3);{axe;point du cercle}
	cm_CerCirconscrit,cm_CerInscrit:ch:=no3P(1,2,3);{triangle}
	cm_CerPlanCentreRayon:ch:=noUL+nomPl(1)+noP(4)+texP(1);{UL;plan;centre;rayon}
	cm_interPlanSphere:ch:=noP(1)+nomPl(2);{sphere;plan}
	cm_cercleInterSpheres:ch:=noP(1)+noP(2);{spheres}
{analyse des arcs}
	cm_ArcAxeOrigineExtremite:ch:=nomDR(1,2)+noP(3)+noP(4);{axe;origine;extrémité}
{analyse des courbes}
	cm_CourbeLieu:ch:=noP(2)+noP(1)+texP(1);{pilote;pt piloté;nb de points}
	cm_courbeParametree:ch:=noP(1){repère}+varMuS(4){paramètre}
		+texF(4){abscisse}+texF(5){ordonnee}+texF(6){côte}+texBornes(1){bornes}
		+texP(3){découpage};
	cm_grapheFonction:ch:=nomPl(1){plan muni d'un repère}
		+texF(4){expression de la fonction}	+texBornes(1){bornes}+texP(3){découpage};
{analyse des maillages}
  cm_grapheFonctionA2variables:ch:=noP(1){repère}+noP(2){fonction à 2 variables}
    +texBornes(3){bornes variable 1}+texP(1){nombre de valeurs 1}
    +texBornes(5){bornes variable 2}+texP(2){nombre de valeurs 2};
  cm_lieuA2pilotes:ch:=noP(1){pilote 1}+texP(1){nombre de valeurs 1}
  +noP(2){pilote 2}+texP(2){nombre de valeurs 2}+noP(3){pt piloté};
{analyse des objets opacifiables}
	cm_polyedreConvexe,cm_PolygoneConvexeParSommets:ch:=listePoints(1,noAN)+';';
	cm_polyedreEnveloppe,cm_polygoneEnveloppe:begin ch:=listePointsAnte;
		if pourDessin and(length(ch)>200) then begin pourDessin:=false;
			ch:=listePointsAnte;pourDessin:=true;end;end;
	cm_InterPolyedreDemiEspace:ch:=nomPl(1)+noP(4)+noP(5);{plan;point;polyedre}
	cm_InterPolyedres:ch:=noP(1)+noP(2);{les 2 polyedres}
	cm_polyedreImage:ch:=noP(1)+noP(2);{polyèdre antécédent;transformation}
	cm_prismeRegulier,cm_pyramideReguliere:ch:=noUL+nomDr(1,2)+texP(1)+noP(3)+texP(2);
		{UL;axe;hauteur;sommet de la base;nombre de côtés}
	cm_polygoneRegulier:ch:=nomDr(1,2)+noP(3)+texP(1);{axe;sommet;nombre de côtés}
	cm_sectionPlanPolyedre:ch:=noP(1)+nomPl(2);{polyèdre;plan}
	cm_polygoneImage:ch:=noP(1)+noP(2);{polygone antécédent;transformation}
	cm_SphereCentreRayon:ch:=noUL+noP(1)+texP(1);{UL;centre;rayon}
	cm_patronPolyedre:ch:=noP(1)+texP(1);{polyedre;coefficient d'ouverture}
	cm_cylindreAxeRayon:ch:=noUL+noSg(1,2)+texP(1);{segment axial;rayon}
	cm_cone:ch:=noUL+noP(1)+noP(2)+texP(1);{sommet;centre de la base;rayon}
	cm_troncDeCone:ch:=noUL+noP(1)+texP(1)+noP(2)+texP(2);{centre;rayon;centre;rayon}
	cm_calotteSpherique:ch:=nomPl(1)+noP(4)+noP(5);{plan;point;sphère}
{analyse des plans}
cm_planParallele:ch:=noP(1)+nomPl(2);
cm_planPerpendiculaire:ch:=noP(1)+nomDr(2,3);
cm_planMediateur:ch:=noSg(1,2);{segment}
cm_planEquation:ch:=noP(1)+TexteEquationPlan(fig,EX1(num),pourDessin);
cm_planParalleleA2droites:ch:=noP(1)+nomDr(2,3)+nomDr(4,5);{point;droite1;droite2}
cm_planNommeTroisPoints:ch:=no3P(1,2,3);
cm_planPointDroite:ch:=noP(1)+nomDr(2,3);
cm_planDeuxDroites:ch:=nomDr(1,2)+nomDr(3,4);
		{repère;équation}
cm_planRepere:ch:=noP(1)+texP(1)+texP(2);{origine;vecteur 1;vecteur 2}
{analyse des segments, demi-droites et droites}
	cm_Segments:ch:='['+noR(1)+noR(2)+']';{point 1 point 2}
	cm_DemiDroites:ch:='['+noR(1)+noR(2)+')';{point 1 point 2}
	cm_Droites2pts:ch:='('+noR(1)+noR(2)+')';{point 1 point 2}
	cm_Parallele,cm_droitePerpendiculaireAdroite:ch:=noP(3)+nomDR(1,2);{point;droite}
	cm_droitePerpendiculaireAplan:ch:=noP(4)+nomPl(1);{point;plan}
	cm_droiteInterPlans:ch:=nomPl(1)+nomPl(4);{plans n1n2n3 et n4n5n6}
	cm_DroiteVecteurDirecteur:ch:=noP(1)+texP(1);{point;vecteur directeur}
	cm_Bissectrice:ch:=no3P(1,2,3);{angle 3 points, sommet en 2}
	cm_DroiteImage:ch:=nomDR(1,2)+noP(3);{droite;transformation}
	cm_DroiteAvecRepere:ch:=noP(1)+texP(1)+texP(2)+texbornes(3);
	cm_DroiteNommeeDeuxPoints:ch:=no2P(1,2);
  cm_DemiDroiteNommee:ch:=noP(1)+noP(2);{origine;autre point}
  cm_SegmentNomme:ch:=no2P(1,2);{extrémités deux points}
	{origine;vecteur;pas de graduation;bornes}
{analyse des repères, vecteurs, unités de longueur}
	cm_Repere:ch:=noP(1)+texP(1)+texP(2)+texP(3);
		 {origine;vecteur 1;vecteur 2;vecteur 3}
	cm_UniteDeLongueur:ch:=texP(1);{expression vectorielle}
	cm_CalculVectoriel:ch:=texP(1);{expression vectorielle}
	cm_VecteurRepere:ch:=noP(1)+texP(1)+texP(2)+texP(3);{repère;coordonnées}

{analyse des scalaires}
	cm_CalculAlgebrique:ch:=texP(1);{expression algébrique}
	cm_VariableEntiere,cm_VariableReelle:ch:=texBornes(1);{bornes}
	
	cm_CalDistancePointDroite:ch:=noUL+noP(1)+nomDR(2,3);{UL;point;droite}
	cm_CalRayonCercle:ch:=noUL+noP(1);{UL;cercle}
	cm_CalAireTriangle:ch:=noUL+no3P(1,2,3);{UL;triangle}
	cm_CalAireConvexe:ch:=noUL+noP(1);{UL;convexe}
	cm_CalVolumeSolide:ch:=noUL+noP(1);{UA;solide}
	cm_CalAngleGeometrique:ch:=noUA+no3P(1,2,3);{UA;angle défini par 3 pts, sommet en 2}
	cm_CalAbscissePointSurDroite:ch:=noP(1)+nomDr(2,3);{point;droite repérée ou 2 pts}
	cm_CalAbscissePointEspace,cm_CalOrdonneePointEspace,
		cm_CalCotePointEspace:ch:=noP(1)+noP(2);{repère;point}
	cm_CalAbscisseVecteur,cm_CalOrdonneeVecteur,cm_CalCoteVecteur:ch:=noP(1)+texP(1);
										 {repère;vecteur}
	cm_CalDistancePointPlan:ch:=noUL+noP(1)+nomPl(2);{UL;point;plan}
	cm_perimetrePolygone:ch:=noUL+noP(1);{UL;polygone}
	cm_FonctionNumerique:ch:=VarMuS(1)+texF(1);
		{variable muette;expression de la fonction}
  cm_FonctionExpression2var:ch:=VarMuS(1)+VarMuS2(1)+texF2(1);
  cm_FonctionExpression3var:ch:=VarMuS(1)+VarMuS2(1)+VarMuS3(1)+texF3(1);  
  cm_fonctionDefinieParValeurs:begin with PblocFonction(blocFonctions)^,
  	PobjetFonctionDefinieParValeurs(objetFonction[nuFonction])^ do
    if avecInterpolation then ch:=phraseDeNumero(motAvec) else ch:=phraseDeNumero(motSans);
    ch:=ch+';';end;  
	cm_suiteNonRecurrente:ch:=texP(1){indice initial}
		+texteExpressionTermeDindiceN(fig,num,pourdessin,pourModifierDupliquer);
	cm_suiteRecurrenteDordre1:ch:=texP(1){indice initial}
		+texP(3){premier terme}
		+texteExpressionTermeDindiceN(fig,num,pourdessin,pourModifierDupliquer);
	cm_suiteRecurrenteDordre2:ch:=texP(1){indice initial}
		+texP(3){premier terme}+texP(4){deuxième terme}
		+texteExpressionTermeDindiceN(fig,num,pourdessin,pourModifierDupliquer);
  cm_indicePremierNul:ch:=noP(1);{suite}  
{analyse des transformations}
	cm_Translation:ch:=texP(1);{vecteur}
	cm_TranslationPointImage:ch:=noP(1)+noP(2);{point;image}
	cm_Composee:ch:=noP(1)+noP(2);{transfo 1;transfo 2}
	cm_SymetrieCentrale:ch:=noP(1);{centre}
	cm_SymetrieAxiale:ch:=nomDr(1,2);{axe}
	cm_SymetriePlane:ch:=nomPl(1);{plan}
	cm_HomothetieDefinieParRapport:ch:=noP(1)+texP(1);{centre;rapport}
	cm_HomothetieDefinieParImage:ch:=noP(1)+noP(2)+noP(3);{centre;antécédent;son image}
	cm_RotAngleNum:ch:=noUA+nomDr(1,2)+texP(1);{UA;axe;expression angulaire}
	cm_RotAxePointImage:ch:=nomDr(1,2)+nop(3)+noP(4);{axe;point;image}
{analyse des affichages}
	cm_F9scalaireDejaDefini:ch:=noP(1)+texP(1);{scalaire;nb de décimales}
	cm_affichageLongueurSegment:ch:=noUL+noSg(1,2)+texP(1);{UL;segment;nb de décimales}
	cm_F9coordonneesPoint:ch:=noP(1)+noP(2)+texP(1);{repère;point;nb de décimales}
	cm_AffichageEquationPlan:ch:=noP(1)+nomPl(2)+texP(1);{repère;plan;nb de décimales}
  cm_affichageTexte:begin ch:=alias(num);
		if pourDessin then prepareTextePourDessinRappels(fig,ch);
		metDieze255PourPointVirgule(ch);ch:=ch+';';end;
{analyse des commandes}
	cm_ComDessin,cm_ComDessinParEtapes,cm_ComAleatoire,cm_ComTrace,cm_ComPosition,
		cm_ComTraceAlaDemande:ch:=ListeAnte(1,noAN)+noTouche;
	cm_ComCreationIterative:ch:=ListeAnte(1,nuPC)
		+ListeAnte(nuPC+1,nuPC+(noAN-nuPC) div 2)
		+ListeAnte(nuPC+1+(noAN-nuPC) div 2,noAN)+noTouche;
	cm_ComAffectation:begin NbObj:=(NoAN+noEX) div 2;
		ch:=ListeAnte(1,NbObj);numAN:=NbObj;numRelEx:=0;
		for i:=1 to NbObj do if OC[AN[nuAN+i-1]].genre=ge_point then begin
			inc(numAN);ch:=ch+noV(numAN);end
			else begin inc(numRelEX);ch:=ch+texV(numRElEX);end;
		delete(ch,length(ch)-1,2);{enlève le dernier ', '}
		ch:=ch+';'+noTouche;end;
	cm_comSelection:ch:=noP(1)+noTouche;
	cm_comRepetition:ch:=ListeAnte(1,noAN)+texP(1)+texP(2)+noTouche;
	cm_comNettoyageTraces,cm_comVueMemorisee:ch:=noTouche;
	cm_comPlanDeFace:ch:=nomPl(1)+texP(1)+noTouche;
	cm_comRotationRelative:ch:=noUA+texP(1)+texP(2)+noTouche;
	cm_comRotationAbsolue:ch:=noUA+texP(1)+texP(2)+texP(3)+texP(4)+noTouche;
	cm_comProjectionOblique:ch:=texP(1)+texP(2)+noTouche;
  cm_comTableauDeValeurs:begin for i:=1 to noAN do begin ch:=ch+'('+noR(i)+','+tex(i+3)+')';
			if i<noAN then ch:=ch+' ';end;
  	ch:=ch+';'+texP(1)+texP(2)+texP(3)+noTouche;;end;
	end;{of case code}
case code of
	cm_InterDC2pts,cm_InterCC2pts:if pourModifierDupliquer then ch:=ch+nomAvecFrere(fig,num)
		else ch:=ch+noS(num);
	cm_Segments,cm_DemiDroites,cm_Droites2pts:;
	else ch:=ch+noS(num);
	end;
if (code in ensCmAvecUniteDeLongueurPossible) and (nuUL<>0)
	then ch:=ch+';'+noS(nuUL);
casEnBoucle:=pourDessin and(code in ensCmPilotablesEnBoucle)and enBoucle;
end;end;
{-----------------------------------------------------------------}
procedure AnalyseObjet(fig:PfigureGeospace;num:byte;var ch:shortString);
var casEnBoucle:boolean;
begin analyseObjetGeneral(fig,num,ch,false,true,casEnBoucle);end;
{-----------------------------------------------------------------}
function phraseObjetSansAttributs(fig:PfigureGeospace;num:byte):ANSIstring;
var i:integer;donnees:shortString;m:ANSIstring;numPhrase:word;casEnBoucle:boolean;
begin with fig^,OC[num] do begin
case num of
	numRxyz:begin m:=phraseDeNumero(phrRapRepereRxyz);
		RemplaceANSI(m,'#1','\Rxyz;s:Rxyz\');end;
	numUxyz:begin m:=phraseDeNumero(phrRapUnite);
		RemplaceANSI(m,'#1','\Uxyz;s:Uxyz\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numTime:begin m:=phraseDeNumero(phrRapTime);RemplaceANSI(m,'#1','\time;s:time\');end;
	numveci:begin m:=phraseDeNumero(phrRapVecteuri);
		RemplaceANSI(m,'#1','\vec(i)\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numvecj:begin m:=phraseDeNumero(phrRapVecteurj);
		RemplaceANSI(m,'#1','\vec(j)\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numveck:begin m:=phraseDeNumero(phrRapVecteurk);
		RemplaceANSI(m,'#1','\vec(k)\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numo:begin m:=phraseDeNumero(phrRapPointo);
		RemplaceANSI(m,'#1','\o\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numox:begin m:=phraseDeNumero(phrRapDroiteox);
		RemplaceANSI(m,'#1','\ox\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numoy:begin m:=phraseDeNumero(phrRapDroiteoy);
		RemplaceANSI(m,'#1','\oy\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numoz:begin m:=phraseDeNumero(phrRapDroiteoz);
		RemplaceANSI(m,'#1','\oz\');RemplaceANSI(m,'#2','\Rxyz;s:Rxyz\');end;
	numoxy:begin m:=phraseDeNumero(phrRapPlanRepere);
		RemplaceANSI(m,'#4','\oxy\');RemplaceANSI(m,'#1','\o\');
		RemplaceANSI(m,'#2','\vec(i)\');RemplaceANSI(m,'#3','\vec(j)\');end;
	numoyz:begin m:=phraseDeNumero(phrRapPlanRepere);
		RemplaceANSI(m,'#4','\oyz\');RemplaceANSI(m,'#1','\o\');
		RemplaceANSI(m,'#2','\vec(j)\');RemplaceANSI(m,'#3','\vec(k)\');end;
	numozx:begin m:=phraseDeNumero(phrRapPlanRepere);
		RemplaceANSI(m,'#4','\ozx\');RemplaceANSI(m,'#1','\o\');
		RemplaceANSI(m,'#2','\vec(k)\');RemplaceANSI(m,'#3','\vec(i)\');end;
	else if rappelLimite and
		not(code in [cm_Segments,cm_DemiDroites,cm_Droites2pts]) then
		begin m:='\'+nomOCavecVec(num);
			if genre<>ge_vecteur then m:=m+';s:'+nomOCavecVec(num);
			m:=m+'\ '+phraseDeNumero(numeroMotGenre(genre));
	end else begin analyseObjetGeneral(fig,num,donnees,true,false,casEnBoucle);
		if nuModele=0 then begin with fig^.OC[num] do numPhrase:=numeroPhrRap(code,nuUL<>0);
			m:=phraseRemplieSimplePourDessin(numPhrase,donnees,casEnBoucle);
    end else with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do
			m:=phraseRemplieSimpleAvecPhrase(phraseModele,donnees);
	for i:=1 to length(m) do if m[i]=#255 then m[i]:=';';{on remet les ;}
	if length(m)>100 then decoupePhraseDessinable(m);
	end;end;{of case}
phraseObjetSansAttributs:=m;
end;end;
{-----------------------------------------------------------------}
function phraseObjet(fig:PfigureGeospace;num:byte):ANSIstring;
var m:ANSIstring;
begin m:=phraseObjetSansAttributs(fig,num);
with fig^.OC[num] do begin if bloque then m:=m+' (*)';if HS then m:='xx '+m;end;
phraseObjet:=m;end;
{-----------------------------------------------------------------}
function ligneCreation(fig:PfigureGeospace;num:byte):string;
var donnees:shortString;numPhrase:word;casEnBoucle:boolean;
begin analyseObjetGeneral(fig,num,donnees,false,false,casEnBoucle);
with fig^,OC[num] do if numodele=0 then
	ligneCreation:=phraseRemplie(numeroPhrRap(code,nuUL<>0),donnees,0)
else with PblocModeles(FigureMere^.blocModeles)^,modele[numodele]^ do
	ligneCreation:=#13#10+phraseRemplieSimpleAvecPhrase(phraseModele,donnees);
end;
{-----------------------------------------------------------------}
function ligneCreationSansSaut(fig:PfigureGeospace;num:byte):string;
var donnees:shortString;casEnBoucle:boolean;
begin analyseObjetGeneral(fig,num,donnees,false,false,casEnBoucle);
if num>NbOCpreDef then with fig^,OC[num] do if numodele=0 then
	donnees:=phraseRemplie(numeroPhrRap(code,nuUL<>0){+incPhrase},donnees,0)
else with PblocModeles(figureMere^.blocModeles)^,modele[numodele]^ do
	donnees:=phraseRemplieSimpleAvecPhrase(phraseModele,donnees);
if pos(#13#10,donnees)=1 then delete(donnees,1,2);
result:=donnees;{incPhrase:=0;}
end;
{retirer les accolades ci-dessus si intégration du cas des graphes de fonctions définies par valeur}
{-----------------------------------------------------------------}
begin end.