/**
 * Estadísticas: cuenta una reproducción cuando alguien pulsa "play" en un audio o
 * video de Radio / Sisipedia (o EESP). Escucha el evento en toda la página, así
 * sirve para cualquier reproductor sin tocar cada vista.
 * El servidor decide qué elemento es (ReproduccionController) y cuenta una vez
 * por persona; aquí solo se evita mandar dos veces lo mismo en la misma página.
 */
(function () {
    'use strict';

    var meta = document.querySelector('meta[name="csrf-token"]');
    var destino = document.querySelector('meta[name="reproduccion-url"]');
    var url = destino && destino.getAttribute('content');
    if (!meta || !url) return;

    // Solo reproductores que se cuentan aquí (Kawsay ya cuenta los suyos aparte).
    var CONTABLES = /\/(sisipedia\/(audio|video)\/|canciones\/\d+\/stream|videos\/\d+\/stream)/;
    var enviados = {};

    document.addEventListener('play', function (e) {
        var el = e.target;
        if (!el || (el.tagName !== 'AUDIO' && el.tagName !== 'VIDEO')) return;
        var src = el.currentSrc || el.src || '';
        if (!CONTABLES.test(src) || enviados[src]) return;
        enviados[src] = true;

        var datos = new FormData();
        datos.append('src', src);
        datos.append('_token', meta.getAttribute('content'));
        try {
            fetch(url, { method: 'POST', body: datos, credentials: 'same-origin', keepalive: true }).catch(function () {});
        } catch (err) { /* sin conexión: no pasa nada */ }
    }, true); // "play" no burbujea: se escucha en la fase de captura
})();
