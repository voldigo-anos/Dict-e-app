/* ============================================================
   DICTÉE — Édition Christus
   Bouton « À propos » flottant + feuille présentant le créateur.
   Ce module est indépendant du reste de l'application.
   ============================================================ */
(function () {
  const IC_INFO = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M12 8h.01"/><path d="M11.5 11.5h1v5h-1z"/></svg>';
  const IC_WA = '<svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2a10 10 0 0 0-8.6 15.1L2 22l5.1-1.3A10 10 0 1 0 12 2zm0 2a8 8 0 0 1 0 16 8 8 0 0 1-4.1-1.1l-.5-.3-2.6.7.7-2.5-.3-.5A8 8 0 0 1 12 4zm-3 3.6c-.2 0-.5.1-.7.4-.3.3-.9.9-.9 2s.8 2.3.9 2.5c.1.2 1.7 2.8 4.3 3.8 2.1.8 2.6.7 3 .6.5-.1 1.6-.6 1.8-1.3.2-.6.2-1.2.2-1.3-.1-.1-.3-.2-.6-.3l-1.8-.9c-.3-.1-.5-.1-.7.1l-.9 1.1c-.1.2-.3.2-.5.1a6.5 6.5 0 0 1-3.3-2.9c-.1-.3 0-.4.1-.6l.6-.7c.2-.2.2-.4.1-.6l-.9-2c-.2-.5-.4-.5-.6-.5z"/></svg>';
  const IC_MAIL = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="3"/><path d="m4 7 8 6 8-6"/></svg>';

  const btn = document.createElement('button');
  btn.type = 'button';
  btn.className = 'aboutFab';
  btn.setAttribute('aria-label', 'À propos du créateur');
  btn.innerHTML = IC_INFO;

  const scrim = document.createElement('div');
  scrim.className = 'scrim';
  scrim.hidden = true;
  scrim.innerHTML = '<div class="sheetUp" role="dialog" aria-label="À propos de Dictée"><div class="aboutCard">' +
    '<div class="aboutAvatar">C</div>' +
    '<h3>Tinsou Christ <span style="color:var(--ink)">alias Christus</span></h3>' +
    '<p class="aboutSchool">Élève en Terminale A2 (TLE A2)<br>Collège Catholique Notre Dame de Toute Grâce (CCA)</p>' +
    '<p class="aboutQuote">« J\u2019ai créé <b>Dictée</b> pour aider mes petits et grands frères et sœurs de la classe de troisième (3e) à s\u2019exercer. »</p>' +
    '<div class="aboutBtns">' +
    '<a class="wa" href="https://wa.me/2250546841168" target="_blank" rel="noopener">' + IC_WA + 'WhatsApp</a>' +
    '<a class="gm" href="mailto:voldigoanos295@gmail.com">' + IC_MAIL + 'Gmail</a>' +
    '</div>' +
    '<p class="aboutFoot">Dictée · version 1.0 · édition Christus</p>' +
    '</div></div>';

  const sheet = () => scrim.querySelector('.sheetUp');
  const close = () => { scrim.hidden = true; };
  btn.addEventListener('click', () => { scrim.hidden = false; });
  scrim.addEventListener('click', e => { if (!sheet().contains(e.target)) close(); });
  document.addEventListener('keydown', e => { if (e.key === 'Escape') close(); });

  document.body.appendChild(btn);
  document.body.appendChild(scrim);
})();
