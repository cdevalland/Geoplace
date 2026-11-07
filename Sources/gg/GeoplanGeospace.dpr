program GeoplanGeospace;
uses Forms,
  Windows,
  Messages,
  GfenPrin in 'GfenPrin.pas',
  Gfenetre in 'Gfenetre.pas' {FenetreFigureGeoplace},
  GPEimpor in 'GPEimpor.pas',
  Preferences in 'Preferences.pas' {FenetrePreferences},
  baseProc in 'baseProc.pas',
  BaseType in 'basetype.pas',
  gcconst in 'GCconst.pas';
{$R *.RES}
var nomFic:string;i:integer;suff:string;
begin enregistreProprieteGeoplace('Parametre','');
SetLastError(NO_ERROR);CreateMutex (nil, False, 'Geoplan-Geospace');
if GetLastError = ERROR_ALREADY_EXISTS then begin
  SetLastError(NO_ERROR);
  nomFic:=paramstr(1);
  if nomFic<>'' then for i:=2 to paramCount do nomFic:=nomFic+' '+paramStr(i);
  if nomFic<>'' then suff:=majuscule(copy(nomFic,length(nomFic)-3,4)) else suff:='';
  if (suff='.G2W')or(suff='.G3W') then begin enregistreProprieteGeoplace('Parametre',NomFic);
    postMessage(round(valeur(litProprieteGeoplace('Fenetre'))),
  		wm_user+wm_GeoplaceAGeoplaceDejaOuvert,0,0);
    exit;end;
  if litProprieteGeoplace('MultiLancement')='Non' then begin postMessage
  	(round(valeur(litProprieteGeoplace('Fenetre'))),wm_user+wm_GeoplaceAGeoplaceDejaOuvert,0,0);
    exit;end;
	end;
Application.Initialize;
Application.CreateForm(TFenetrePrincipale, FenetrePrincipale);
  Application.Run;end.
