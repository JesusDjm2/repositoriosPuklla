/**
 * Buscador del panel de Kawsay (barra superior de todas sus vistas).
 * - Sugerencias en vivo agrupadas (áreas, temas, archivos, libros, videos, aportes).
 * - Teclado: "/" enfoca el buscador; ↑ ↓ recorren; Enter abre; Esc cierra.
 * - Sin JavaScript el formulario funciona igual (GET a la página de resultados).
 */
(function () {
    'use strict';

    var form = document.querySelector('[data-kab]');
    if (!form) return;

    var input = form.querySelector('input[name="q"]');
    var lista = form.querySelector('.kab-topbar__lista');
    var urlSugerencias = form.getAttribute('data-sugerencias');
    var peticion = null;
    var espera = null;
    var activo = -1;

    function abrir(si) {
        lista.hidden = !si;
        input.setAttribute('aria-expanded', si ? 'true' : 'false');
        if (!si) { activo = -1; input.removeAttribute('aria-activedescendant'); }
    }

    function opciones() { return lista.querySelectorAll('[role="option"]'); }

    function marcar(i) {
        var ops = opciones();
        if (!ops.length) return;
        activo = (i + ops.length) % ops.length;
        ops.forEach(function (o, j) { o.classList.toggle('is-activa', j === activo); o.setAttribute('aria-selected', j === activo ? 'true' : 'false'); });
        input.setAttribute('aria-activedescendant', ops[activo].id);
        ops[activo].scrollIntoView({ block: 'nearest' });
    }

    function el(tag, clase, texto) {
        var n = document.createElement(tag);
        if (clase) n.className = clase;
        if (texto != null) n.textContent = texto;
        return n;
    }

    function pintar(datos) {
        lista.innerHTML = '';
        if (!datos.grupos.length) {
            lista.appendChild(el('p', 'kab-topbar__nada', 'Sin resultados para «' + datos.q + '».'));
            abrir(true);
            return;
        }
        var n = 0;
        datos.grupos.forEach(function (g) {
            var titulo = el('p', 'kab-topbar__grupo');
            var ic = el('i', 'fa ' + g.icono); ic.setAttribute('aria-hidden', 'true');
            titulo.appendChild(ic);
            titulo.appendChild(document.createTextNode(' ' + g.label + ' '));
            titulo.appendChild(el('span', null, String(g.total)));
            lista.appendChild(titulo);
            g.items.forEach(function (item) {
                var a = el('a', 'kab-topbar__item');
                a.href = item.url;
                a.id = 'kab-op-' + (n++);
                a.setAttribute('role', 'option');
                a.setAttribute('aria-selected', 'false');
                a.appendChild(el('span', 'kab-topbar__item-titulo', item.titulo));
                a.appendChild(el('span', 'kab-topbar__item-detalle', item.detalle));
                lista.appendChild(a);
            });
        });
        var todos = el('a', 'kab-topbar__todos', 'Ver todos los resultados →');
        todos.href = datos.url;
        todos.id = 'kab-op-' + n;
        todos.setAttribute('role', 'option');
        lista.appendChild(todos);
        abrir(true);
    }

    function buscar() {
        var q = input.value.trim();
        if (q.length < 2) { abrir(false); return; }
        if (peticion) peticion.abort();
        peticion = new AbortController();
        form.classList.add('is-buscando');
        fetch(urlSugerencias + '?q=' + encodeURIComponent(q), {
            headers: { 'Accept': 'application/json', 'X-Requested-With': 'XMLHttpRequest' },
            signal: peticion.signal
        })
            .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
            .then(pintar)
            .catch(function (e) { if (e.name !== 'AbortError') abrir(false); })
            .finally(function () { form.classList.remove('is-buscando'); });
    }

    input.addEventListener('input', function () {
        clearTimeout(espera);
        espera = setTimeout(buscar, 220);
    });

    input.addEventListener('keydown', function (e) {
        if (e.key === 'ArrowDown') { e.preventDefault(); if (lista.hidden) buscar(); else marcar(activo + 1); }
        else if (e.key === 'ArrowUp') { e.preventDefault(); marcar(activo - 1); }
        else if (e.key === 'Escape') { abrir(false); }
        else if (e.key === 'Enter' && activo >= 0) {
            var op = opciones()[activo];
            if (op) { e.preventDefault(); window.location.href = op.href; }
        }
    });

    input.addEventListener('focus', function () { if (lista.children.length && input.value.trim().length >= 2) abrir(true); });

    document.addEventListener('click', function (e) { if (!form.contains(e.target)) abrir(false); });

    // Atajo "/" (como en GitHub o YouTube), salvo si ya se está escribiendo en otro campo.
    document.addEventListener('keydown', function (e) {
        if (e.key !== '/' || e.ctrlKey || e.metaKey || e.altKey) return;
        var t = e.target;
        if (t && (t.isContentEditable || /^(INPUT|TEXTAREA|SELECT)$/.test(t.tagName))) return;
        e.preventDefault();
        input.focus();
        input.select();
    });
})();
