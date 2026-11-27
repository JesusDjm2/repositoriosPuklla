/**
 * Panel de estadísticas (admin): gráfico de líneas en SVG, sin librerías.
 * - Un solo eje: visitas, descargas y reproducciones son la misma unidad (veces).
 * - Línea guía + tooltip al pasar el mouse o tocar; flechas ← → con el teclado.
 * - Etiqueta directa al final de cada línea (además de la leyenda) y la tabla
 *   de datos debajo: el color nunca es la única forma de identificar la serie.
 * - Colores por CSS (.est-serie--*), así el modo oscuro los cambia solo.
 * Los selects del ranking se envían solos al cambiar (data-est-autoenviar).
 */
(function () {
    'use strict';

    document.querySelectorAll('[data-est-autoenviar]').forEach(function (sel) {
        sel.addEventListener('change', function () { sel.form.submit(); });
    });

    var lienzo = document.querySelector('[data-est-grafico]');
    if (!lienzo) return;

    var datos;
    try { datos = JSON.parse(lienzo.getAttribute('data-serie')); } catch (e) { return; }

    var claves = Object.keys(datos.series);
    var n = datos.etiquetas.length;
    var NS = 'http://www.w3.org/2000/svg';
    var fmt = new Intl.NumberFormat('en-US'); // 1,234 como en Perú
    var activo = -1;

    function nodo(tag, attrs, padre) {
        var el = document.createElementNS(NS, tag);
        Object.keys(attrs || {}).forEach(function (k) { el.setAttribute(k, attrs[k]); });
        if (padre) padre.appendChild(el);
        return el;
    }

    /** Eje "redondo" pegado al dato: paso de 1·2·2,5·5 ×10ⁿ y el tope justo encima del máximo. */
    function escala(max) {
        if (max <= 4) return { tope: 4, paso: 1 };
        var bruto = max / 4;
        var mag = Math.pow(10, Math.floor(Math.log10(bruto)));
        var paso = [1, 2, 2.5, 5, 10].map(function (m) { return m * mag; }).find(function (p) { return p >= bruto; });
        return { tope: Math.ceil(max / paso) * paso, paso: paso };
    }

    var tooltip = document.createElement('div');
    tooltip.className = 'est-tooltip';
    tooltip.hidden = true;
    lienzo.appendChild(tooltip);

    function dibujar() {
        var viejo = lienzo.querySelector('svg');
        if (viejo) viejo.remove();

        var ancho = Math.max(lienzo.clientWidth, 280);
        var alto = ancho < 560 ? 220 : 280;
        var m = { arriba: 12, derecha: ancho < 560 ? 16 : 120, abajo: 28, izquierda: 44 };
        var w = ancho - m.izquierda - m.derecha;
        var h = alto - m.arriba - m.abajo;

        var max = 0;
        claves.forEach(function (k) { datos.series[k].forEach(function (v) { if (v > max) max = v; }); });
        var esc = escala(max);

        var x = function (i) { return m.izquierda + (n === 1 ? w / 2 : (i * w) / (n - 1)); };
        var y = function (v) { return m.arriba + h - (v / esc.tope) * h; };

        var svg = nodo('svg', { width: ancho, height: alto, viewBox: '0 0 ' + ancho + ' ' + alto, class: 'est-svg', 'aria-hidden': 'true', focusable: 'false' });

        // Rejilla y eje Y (recesivos)
        for (var t = 0; t <= esc.tope + 0.0001; t += esc.paso) {
            nodo('line', { x1: m.izquierda, x2: m.izquierda + w, y1: y(t), y2: y(t), class: t === 0 ? 'est-eje' : 'est-rejilla' }, svg);
            var et = nodo('text', { x: m.izquierda - 8, y: y(t) + 4, 'text-anchor': 'end', class: 'est-texto-eje' }, svg);
            et.textContent = fmt.format(t);
        }

        // Etiquetas del eje X: unas 6, sin amontonar
        var cada = Math.max(1, Math.ceil(n / (ancho < 560 ? 4 : 7)));
        datos.etiquetas.forEach(function (et, i) {
            if (i % cada !== 0 && i !== n - 1) return;
            if (i !== n - 1 && n - 1 - i < cada / 2) return; // no pisar la última
            var tx = nodo('text', { x: x(i), y: alto - 8, 'text-anchor': i === 0 ? 'start' : (i === n - 1 ? 'end' : 'middle'), class: 'est-texto-eje' }, svg);
            tx.textContent = et;
        });

        // Líneas (2px) con punto final
        var finales = [];
        claves.forEach(function (k) {
            var d = datos.series[k].map(function (v, i) { return (i ? 'L' : 'M') + x(i).toFixed(1) + ' ' + y(v).toFixed(1); }).join(' ');
            nodo('path', { d: d, class: 'est-linea est-serie--' + k }, svg);
            var ultimo = datos.series[k][n - 1];
            nodo('circle', { cx: x(n - 1), cy: y(ultimo), r: 4, class: 'est-punto est-serie--' + k }, svg);
            finales.push({ k: k, y: y(ultimo), v: ultimo });
        });

        // Etiquetas directas al final (solo si hay espacio a la derecha), sin chocar
        if (m.derecha > 60) {
            finales.sort(function (a, b) { return a.y - b.y; });
            for (var j = 1; j < finales.length; j++) {
                if (finales[j].y - finales[j - 1].y < 15) finales[j].y = finales[j - 1].y + 15;
            }
            finales.forEach(function (f) {
                var tl = nodo('text', { x: m.izquierda + w + 10, y: f.y + 4, class: 'est-etiqueta-final' }, svg);
                tl.textContent = datos.nombres[f.k] + ' ' + fmt.format(f.v);
            });
        }

        // Capa de interacción: línea guía + puntos del índice activo
        var guia = nodo('line', { y1: m.arriba, y2: m.arriba + h, class: 'est-guia', visibility: 'hidden' }, svg);
        var marcas = claves.map(function (k) { return nodo('circle', { r: 5, class: 'est-marca est-serie--' + k, visibility: 'hidden' }, svg); });
        var zona = nodo('rect', { x: m.izquierda, y: m.arriba, width: w, height: h, class: 'est-zona' }, svg);

        function mostrar(i) {
            if (i < 0 || i >= n) { ocultar(); return; }
            activo = i;
            guia.setAttribute('x1', x(i)); guia.setAttribute('x2', x(i));
            guia.setAttribute('visibility', 'visible');
            marcas.forEach(function (c, idx) {
                c.setAttribute('cx', x(i)); c.setAttribute('cy', y(datos.series[claves[idx]][i]));
                c.setAttribute('visibility', 'visible');
            });
            tooltip.innerHTML = '';
            var titulo = document.createElement('strong');
            titulo.textContent = datos.etiquetas[i];
            tooltip.appendChild(titulo);
            claves.forEach(function (k) {
                var fila = document.createElement('span');
                fila.className = 'est-tooltip__fila';
                var marca = document.createElement('i');
                marca.className = 'est-leyenda__marca est-serie--' + k;
                fila.appendChild(marca);
                fila.appendChild(document.createTextNode(datos.nombres[k] + ': '));
                var b = document.createElement('b');
                b.textContent = fmt.format(datos.series[k][i]);
                fila.appendChild(b);
                tooltip.appendChild(fila);
            });
            tooltip.hidden = false;
            var izq = x(i) + 12;
            if (izq + tooltip.offsetWidth > ancho) izq = x(i) - tooltip.offsetWidth - 12;
            tooltip.style.left = Math.max(0, izq) + 'px';
            tooltip.style.top = m.arriba + 'px';
        }

        function ocultar() {
            activo = -1;
            guia.setAttribute('visibility', 'hidden');
            marcas.forEach(function (c) { c.setAttribute('visibility', 'hidden'); });
            tooltip.hidden = true;
        }

        function indicePorEvento(e) {
            var r = svg.getBoundingClientRect();
            var px = (e.touches ? e.touches[0].clientX : e.clientX) - r.left;
            return Math.round(((px - m.izquierda) / w) * (n - 1));
        }

        zona.addEventListener('mousemove', function (e) { mostrar(indicePorEvento(e)); });
        zona.addEventListener('mouseleave', ocultar);
        zona.addEventListener('touchstart', function (e) { mostrar(indicePorEvento(e)); }, { passive: true });
        zona.addEventListener('touchmove', function (e) { mostrar(indicePorEvento(e)); }, { passive: true });

        lienzo.insertBefore(svg, tooltip);
        lienzo._mostrar = mostrar;
        lienzo._ocultar = ocultar;
    }

    // Teclado: el lienzo es enfocable; ← → recorren los días/meses.
    lienzo.tabIndex = 0;
    lienzo.addEventListener('keydown', function (e) {
        if (e.key === 'ArrowRight' || e.key === 'ArrowLeft') {
            e.preventDefault();
            var i = activo < 0 ? n - 1 : activo + (e.key === 'ArrowRight' ? 1 : -1);
            lienzo._mostrar(Math.min(n - 1, Math.max(0, i)));
        } else if (e.key === 'Escape') {
            lienzo._ocultar();
        }
    });
    lienzo.addEventListener('blur', function () { lienzo._ocultar(); });

    dibujar();
    var espera;
    window.addEventListener('resize', function () { clearTimeout(espera); espera = setTimeout(dibujar, 150); });
})();
