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
{version du 28-11-2002}
unit GPexeclig;
interface

uses
	Windows, Messages, SysUtils, Dialogs,Graphics,
	 GCconst,GPconst,BaseType,GPType,GPExeTex,baseproc, Menus,GPfenRap,
	GPconstr,GPcharge,fenExpr,GPDesFig,GPEdit,GPPoste,gpmenu,gpatome,GPctexpr;

const
			PhraseActiverLaFigure='Activer la figure';
      PhraseAffecterProprieteTexteDeLaFigure='Affecter la propriété TexteDeLaFigure';
      PhraseAffecterToutesProprietesTexteDeLaFigure='Affecter toutes les propriétés TexteDeLaFigure';
			{Pour les français}PhraseFrancaisFR='Français';PhraseAnglaisFR='Anglais';
      	PhraseAllemandFR='Allemand';PhraseItalienFR='IT';
      {Pour les allemands}PhraseFrancaisDE='Französisch';PhraseAnglaisDE='Englisch';
      	PhraseAllemandDE='Deutsch';PhraseItalienDE='IT';
			{Pour les anglais}PhraseFrancaisEN='French';PhraseAnglaisEN='English';
      	PhraseAllemandEN='German';PhraseItalienEN='IT';
      {Pour les autres}PhraseFrancaisIT='FR';PhraseAnglaisIT='EN';
      	PhraseAllemandIT='DE';PhraseItalienIT='IT';
			PhrasePourDialogue='Dialog:';

{Les 3 procédures ci-dessous font immédiatement une copie du Pchar reçu en provenance de
Visual Basic pour ne pas être accusées d'ingérence dans une zone mémoire appartenant
à une autre application}
Procedure GPExecuteLigneFigEtRedessine(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;
procedure GPExecuterTexte(NumeroFig:SmallInt;Texte:PChar);stdcall;
Procedure GPExecuteLigneFig(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;
procedure GPInputBoxExecuteLigne(NumeroFig:SmallInt);

implementation

uses GPBase,GPFenFig,GPfenmer,teCanvas;
procedure GPExecuterTexte(NumeroFig:SmallInt;Texte:PChar);stdcall;
var numFig:integer;ligneErreur:integer;reussi:boolean;copie:Pchar;
begin numFig:=numeroFig;copie:=strnew(texte);
if existeFigureDeNumero(numFig) then
ReCreeFigureDapresTexte(TableDesFigures[NumeroFig],copie,reussi,ligneErreur,false);
strdispose(copie);end;
{-----------------------------------------------------------------}
procedure executeParagraphe(numFig:integer;copie:Pchar;Aredessiner:boolean);
var posPrecedent,posDansTexte:Pchar;codeErreur:word;ligne:string;
		nouveau:boolean;NumeroLigne:integer;i:byte;
	function isoleLigne(var posDansTexte:Pchar):string;
	{à la sortie, posDansTexte pointe sur la fin de la ligne
		et non le début de la ligne suivante}
	var finLigne:pchar;c:char;ligneL:shortString;
	begin repeat
		while posDansTexte^ in [#13,#10,#9,#0,' '] do begin
			if posDanstexte^=#0 then begin isoleLigne:='';exit;end;
			inc(posDansTexte);end;
		finLigne:=posDansTexte;
		repeat inc(finLigne) until finLigne^ in [#13,#10,#0];
		dec(finLigne);while finLigne^=' ' do dec(finLigne);inc(finLigne);
		c:=finLigne^;finLigne^:=#0;
		if finLigne=posDansTexte then LigneL:='' else LigneL:=strpas(posdansTexte);
		finLigne^:=c;posDansTexte:=finLigne;
		if ligneL[1]='%' then inc(numeroLigne);
	until ligneL[1]<>'%';
	if pos('%',ligneL)>0 then begin ligneL:=copy(ligneL,1,pos('%',ligneL)-1);
		while ligneL[length(ligneL)] in [#9,' '] do dec(ligneL[0]);end;
	isoleLigne:=ligneL;end;

begin if TableDesFigures[numFig]=nil then exit;
with TableDesFigures[numFig]^ do begin executionDeParagrapheProgrammeurEnCours:=true;
posDansTexte:=copie;codeErreur:=0;numeroLigne:=1;
repeat
	while posDansTexte^ in [#13,#10,#0,' '] do begin
		if posDansTexte^=#13 then inc(numeroLigne);
		if posDanstexte^=#0 then begin
			if codeErreur<er_lim then numeroLigne:=0;
			executionDeParagrapheProgrammeurEnCours:=false;
			if ensFonctionsDefiniesParValeurModifiees<>[] then begin
        completeAvecDescendants(TableDesFigures[numFig],ensFonctionsDefiniesParValeurModifiees);
				for i:=premOC to NbOC do if i in ensFonctionsDefiniesParValeurModifiees then
        	construitObjet(TableDesFigures[numFig],i);
        ensFonctionsDefiniesParValeurModifiees:=[];
      	end;
      if import then newBlocImport(TableDesFigures[numFig]);
      if Aredessiner {and codeErreur<er_lim} then redessineBrutal(TableDesFigures[numFig]);
			actualiserTexteSelonFig(numFig,true);
			exit;
		end;
		inc(posDansTexte);
	end;
	posPrecedent:=posDansTexte;
	ligne:=isoleLigne(posDansTexte);
	if ligne<>'' then codeErreur:=executeLigneTexteFigure(TableDesFigures[numFig],ligne,false,1);
	if codeErreur>er_lim then info(ligne,phraseDeNumero(er_phraseIncorrecte));
until codeErreur>er_lim;
if codeErreur=0 then numeroLigne:=0;
executionDeParagrapheProgrammeurEnCours:=false;
ensFonctionsDefiniesParValeurModifiees:=[];
end;end;
{-----------------------------------------------------------------}
Procedure GPExecuteLigneFigEtRedessine(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;
var TexteMessage,TexteWParam,TexteLParam,LigneString:string;copie:Pchar;
	i,Code,ligneErreur,lang:integer;reussi:boolean;imageDeFond:Tpicture;
  ChaineCherchee:array[0..255]of char;posDansTexte:Pchar;
begin
if (TableDesFigures[NumeroFig]=NIL) or (LigneOuTexte=NIL) then EXIT;
copie:=strnew(ligneOuTexte);
lang:=GPlangueTexteFigure(copie);{si non nul, figure Geoplan}
if lang<>0 then begin {copie contient donc le texte de la figure}
	ReCreeFigureDapresTexte(TableDesFigures[NumeroFig],copie,reussi,ligneErreur,false);
	strDispose(copie);EXIT;
	end;
posDansTexte:=copie;
{A partir d'ici, ce n'est pas un texte de figure intégral
La langue en cours doit être respectée}
    if strPos(copie,PhraseActiverLaFigure)<>NIL then begin
		 with TableDesFigures[NumeroFig]^ do if not figureDeGeoplace then  begin
      if fenetre=tableDesVariablesPartagees^.fenetreDelphiVisible then
        begin windows.setActiveWindow(fenetre);
        tabGPfenFig[numeroFig].repaint;end
			else if (fenetre=fenetreControle) then
			GPmontreFenetreDelphi(numeroFig);
      end;
			strdispose(copie);
			EXIT;
		 end;
		if (strPos(copie,'BitMap=')<>NIL)or(strPos(copie,'Image=')<>NIL) then
		with TableDesFigures[NumeroFig]^ do
		 begin
			LigneString:=StrPas(StrPos(copie,'=')+1);NomFichierImage:=LigneString;
			{on prend ce qui est derrière "BitMap=" comme nom du fichier image}
      {NomBitMap:='D:\essaiOcx\ExempHTML\Bmp\Nautile1.bmp';}
      if NomFichierImage<>'' then
       begin
				imageDeFond:= TPicture.Create;
        try imageDeFond.LoadFromFile(NomFichierImage)
					except begin imageDeFond.free;imageDeFond:=nil;
						info(PhraseDeNumero(MotEditWndsChargementImpossible)+':'+#13#10+NomFichierImage
              ,PhraseDeNumero(MotEditWndsErreur));NomFichierImage:='';end;
			 end;
      if (nomFichierImage<>'') then begin
      	if bitmapDeFond=nil then bitmapDeFond:=Tbitmap.create;
  			bitmapDeFond.Height:=imageDeFond.height;bitmapDeFond.Width:=imageDeFond.Width;
    		bitmapDeFond.Canvas.draw(0,0,imageDeFond.graphic);end;
      imageDeFond.free;  
      RedessineBrutal(TableDesFigures[NumeroFig]);
			EXIT;
		 end;end;
		if strPos(copie,PhraseAffecterProprieteTexteDeLaFigure)<>NIL then
		 begin
			 {Pour affecter la propriété "TexteDeLaFigure"; utile dans Word}
      if not TableDesFigures[NumeroFig]^.FigureDeGeoplace then
			SendMessage(TableDesFigures[NumeroFig]^.FenetreControle,WM_KEYUP,BasePourKeyUp+4,0);
			strDispose(copie);EXIT;
     end;
		if strPos(copie,PhraseAffecterToutesProprietesTexteDeLaFigure)<>NIL then
		 begin
			 {Boucle pour affecter les propriétés "TexteDeLaFigure"; utile dans Word}
				For i:=1 to NumeroFigMax do
				 if (TableDesFigures[i]<>Nil)and not TableDesFigures[i]^.FigureDeGeoplace then
				 SendMessage(TableDesFigures[i]^.FenetreControle,WM_KEYUP,BasePourKeyUp+4,0);
			strDispose(copie);EXIT;
		 end;
		if (strPos(copie,PhraseFrancaisFR)<>NIL)or(strPos(copie,PhraseFrancaisDE)<>NIL)or(strPos(copie,PhraseFrancaisEN)<>NIL) then    {Pour la langue}
		 begin strDispose(copie);if GPtableDEsVariablesPartagees^.LangueEnCours=Francais then exit;
      GPappliqueLangue(Francais);
			EXIT;
		 end;
		if (strPos(copie,PhraseAnglaisFR)<>NIL)or(strPos(copie,PhraseAnglaisDE)<>NIL)
    	or(strPos(copie,PhraseAnglaisEN)<>nil)or(strPos(copie,PhraseAnglaisIT)<>NIL) then    {Pour la langue}
		 begin strDispose(copie);if GPtableDEsVariablesPartagees^.LangueEnCours=Anglais then exit;
      GPappliqueLangue(Anglais);
			EXIT;
		 end;
		if (strPos(copie,PhraseAllemandFR)<>NIL)or(strPos(copie,PhraseAllemandDE)<>NIL)
    	or(strPos(copie,PhraseAllemandEN)<>nil)or(strPos(copie,PhraseAllemandIT)<>NIL) then   {Pour la langue}
		 begin  strDispose(copie);if GPtableDEsVariablesPartagees^.LangueEnCours=Allemand then exit;
      GPappliqueLangue(Allemand);
			EXIT;
		 end;
		if strPos(copie,PhrasePourDialogue)<>NIL then
		 begin
			 {N° d'Item de menu après "Dialog:"}
			 LigneString:=StrPas(copie);TexteMessage:='';
			 i:=Pos(PhrasePourDialogue,LigneString);
			 if i>0 then
				begin i:=i+length(PhrasePourDialogue);
				 While (i<=Length(LigneString))do begin TexteMessage:=TexteMessage+LigneString[i];inc(i);end;
				 TraiteMessageCommande(TableDesFigures[NumeroFig],cmParNomRationnel(retireblanc(TexteMessage)),0)
				end;
			 strDispose(copie);EXIT;
		 end;
		{cas de la vraie ligne à exécuter}
		executeParagraphe(numeroFig,copie,true);strDispose(copie);exit;
	end;
{-----------------------------------------------------------------}
Procedure GPExecuteLigneFig(NumeroFig:SmallInt;LigneOuTexte:PChar);stdcall;
var copie:Pchar;
begin copie:=strnew(ligneOuTexte);executeParagraphe(NumeroFig,copie,false);
strdispose(copie);end;
{-----------------------------------------------------------------}
procedure GPInputBoxExecuteLigne(NumeroFig:SmallInt);
var S:array[0..255]of char;
begin
 StrPCopy(S,InputBox('Execution directe','Ligne à exécuter',PhraseAnglaisFR));
 GPExecuteLigneFigEtRedessine(NumeroFig,S);
end;
{-----------------------------------------------------------------}

begin end.
