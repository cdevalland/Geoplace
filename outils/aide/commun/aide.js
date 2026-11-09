// Aide de Geoplan-Geospace : fenêtres surgissantes (définitions) et filtre de l'index.
// Sans JavaScript, un lien surgissant mène simplement à la page de la définition.
(function () {
  var bulle = null;

  function ferme() {
    if (bulle) { bulle.remove(); bulle = null; }
  }

  document.addEventListener('click', function (e) {
    var lien = e.target.closest('a.surgissant');
    if (!lien) {
      if (bulle && !bulle.contains(e.target)) ferme();
      return;
    }
    var reserve = document.getElementById('surgissants');
    if (!reserve) return;
    var source = reserve.querySelector('[data-page="' + lien.dataset.surgissant + '"]');
    if (!source) return;
    e.preventDefault();
    ferme();
    bulle = document.createElement('div');
    bulle.className = 'bulle';
    var bouton = document.createElement('button');
    bouton.className = 'fermer';
    bouton.textContent = '×';
    bouton.title = reserve.dataset.fermer || '';
    bouton.addEventListener('click', ferme);
    bulle.appendChild(bouton);
    var contenu = document.createElement('div');
    contenu.innerHTML = source.innerHTML;
    bulle.appendChild(contenu);
    document.body.appendChild(bulle);
    var r = lien.getBoundingClientRect();
    var x = Math.min(r.left + window.scrollX, window.scrollX + document.documentElement.clientWidth - bulle.offsetWidth - 16);
    bulle.style.left = Math.max(16, x) + 'px';
    bulle.style.top = (r.bottom + window.scrollY + 4) + 'px';
  });

  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') ferme();
  });

  var filtre = document.getElementById('filtre-index');
  if (filtre) {
    var simplifie = function (t) {
      return t.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase();
    };
    filtre.addEventListener('input', function () {
      var f = simplifie(filtre.value);
      document.querySelectorAll('ul.index > li').forEach(function (li) {
        li.hidden = f !== '' && simplifie(li.textContent).indexOf(f) < 0;
      });
    });
    filtre.focus();
  }
})();
