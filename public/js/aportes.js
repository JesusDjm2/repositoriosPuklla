/**
 * Aportes de la comunidad — Sisipedia / Radio Pukllasunchis.
 *
 * - Formulario compacto (sisichakuna.partials.aporte-form): lista de archivos con su
 *   peso, aviso para datos móviles, envío con barra de progreso real y errores sin
 *   recargar. Sin este script el formulario se envía normal (mejora progresiva).
 * - Botón "Compartir" (data-ap-share): menú nativo del celular o copia el enlace.
 * - Resaltar el aporte de la URL (#aporte-ID).
 * - Ampliar imágenes de los aportes en un modal (nunca iframe).
 * - Confirmación en formularios con data-confirmar (p. ej. "Reportar").
 *
 * JavaScript sencillo (sin dependencias) pensado para celulares modestos.
 */
(function () {
    'use strict';

    var MB = 1048576;
    // Mismos límites que AportacionController::maxKbPorTipo() (en MB).
    var LIMITES = { imagen: 10, pdf: 100, doc: 100, audio: 150, video: 300 };
    var EXT = {
        imagen: ['jpg', 'jpeg', 'png', 'webp', 'gif'],
        pdf: ['pdf'],
        doc: ['doc', 'docx'],
        audio: ['mp3', 'wav', 'ogg', 'mpeg'],
        video: ['mp4', 'webm', 'mov', 'm4v']
    };
    var ICONO = { imagen: 'fa-image', pdf: 'fa-file-pdf', doc: 'fa-file-word', audio: 'fa-music', video: 'fa-video' };
    var NOMBRE_TIPO = { imagen: 'fotos', pdf: 'PDF', doc: 'Word', audio: 'audios', video: 'videos' };
    // A partir de este total se avisa que con datos móviles puede tardar.
    var AVISO_DATOS_MB = 25;

    function tipoDe(archivo) {
        var ext = (archivo.name.split('.').pop() || '').toLowerCase();
        for (var t in EXT) {
            if (EXT[t].indexOf(ext) !== -1) return t;
        }
        return null;
    }

    function mb(bytes) {
        var n = bytes / MB;
        return (n < 10 ? n.toFixed(1) : Math.round(n)) + ' MB';
    }

    function el(tag, clase, texto) {
        var n = document.createElement(tag);
        if (clase) n.className = clase;
        if (texto != null) n.textContent = texto;
        return n;
    }

    /* ── Formulario de aportes ─────────────────────────────────────────── */

    function iniciarFormulario(form) {
        var input = form.querySelector('[data-apf-file]');
        var lista = form.querySelector('[data-apf-lista]');
        var peso = form.querySelector('[data-apf-peso]');
        var drop = form.querySelector('[data-apf-drop]');
        var cajaErrores = form.querySelector('[data-apf-errores]');
        var listaErrores = form.querySelector('[data-apf-errores-lista]');
        var progreso = form.querySelector('[data-apf-progreso]');
        var barra = form.querySelector('[data-apf-barra]');
        var barraWrap = barra ? barra.parentNode : null;
        var progresoTexto = form.querySelector('[data-apf-progreso-texto]');
        var boton = form.querySelector('[data-apf-enviar]');
        var botonTexto = form.querySelector('[data-apf-enviar-texto]');
        var subiendo = false;

        function mostrarErrores(mensajes) {
            listaErrores.innerHTML = '';
            mensajes.forEach(function (m) { listaErrores.appendChild(el('li', null, m)); });
            cajaErrores.hidden = mensajes.length === 0;
            if (mensajes.length) {
                cajaErrores.scrollIntoView({ behavior: 'smooth', block: 'center' });
                cajaErrores.focus({ preventScroll: true });
            }
        }

        // Lista de archivos elegidos, con su peso y si superan el límite de su tipo.
        function pintarArchivos() {
            var archivos = Array.prototype.slice.call(input.files || []);
            lista.innerHTML = '';
            lista.hidden = archivos.length === 0;
            peso.hidden = archivos.length === 0;
            if (!archivos.length) return;

            var total = 0;
            var problemas = 0;
            archivos.forEach(function (a) {
                var tipo = tipoDe(a);
                var excede = tipo && a.size > LIMITES[tipo] * MB;
                total += a.size;
                if (!tipo || excede) problemas++;

                var li = el('li', 'apf__item' + (!tipo || excede ? ' is-error' : ''));
                var ic = el('i', 'fa ' + (ICONO[tipo] || 'fa-file') + ' apf__item-icon');
                ic.setAttribute('aria-hidden', 'true');
                li.appendChild(ic);
                li.appendChild(el('span', 'apf__item-nombre', a.name));
                li.appendChild(el('span', 'apf__item-peso', mb(a.size)));
                if (!tipo) li.appendChild(el('span', 'apf__item-aviso', 'Tipo de archivo no permitido'));
                else if (excede) li.appendChild(el('span', 'apf__item-aviso', 'Máximo ' + LIMITES[tipo] + ' MB para ' + NOMBRE_TIPO[tipo]));
                lista.appendChild(li);
            });

            var texto = archivos.length + (archivos.length === 1 ? ' archivo' : ' archivos') + ' · ' + mb(total) + ' en total.';
            if (archivos.length > 20) texto += ' Puedes subir hasta 20 por aporte.';
            else if (problemas) texto += ' Quita o cambia los archivos marcados en rojo.';
            else if (total > AVISO_DATOS_MB * MB) texto += ' Con datos móviles puede tardar varios minutos: no cierres esta página mientras se sube.';
            peso.textContent = texto;
            peso.classList.toggle('is-error', problemas > 0 || archivos.length > 20);
        }

        if (input) {
            input.addEventListener('change', pintarArchivos);
            // Resalte al arrastrar archivos sobre la zona (computadoras).
            ['dragenter', 'dragover'].forEach(function (ev) {
                drop.addEventListener(ev, function (e) { e.preventDefault(); drop.classList.add('is-dragover'); });
            });
            ['dragleave', 'drop'].forEach(function (ev) {
                drop.addEventListener(ev, function (e) { e.preventDefault(); drop.classList.remove('is-dragover'); });
            });
            drop.addEventListener('drop', function (e) {
                if (e.dataTransfer && e.dataTransfer.files.length) {
                    input.files = e.dataTransfer.files;
                    pintarArchivos();
                }
            });
        }

        function estadoEnvio(activo) {
            subiendo = activo;
            boton.disabled = activo;
            botonTexto.textContent = activo ? 'Publicando…' : 'Publicar mi aporte';
            progreso.hidden = !activo;
        }

        function avanzar(pct, texto) {
            barra.style.width = pct + '%';
            barraWrap.setAttribute('aria-valuenow', String(pct));
            progresoTexto.textContent = texto;
        }

        // Envío con XMLHttpRequest: fetch() no informa el progreso de subida.
        form.addEventListener('submit', function (e) {
            if (!window.FormData || !window.XMLHttpRequest) return; // envío normal
            e.preventDefault();
            if (subiendo) return;

            var datos = new FormData(form);
            var conArchivos = input && input.files && input.files.length > 0;
            var xhr = new XMLHttpRequest();
            xhr.open('POST', form.action);
            xhr.setRequestHeader('Accept', 'application/json');
            xhr.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

            xhr.upload.addEventListener('progress', function (ev) {
                if (!ev.lengthComputable) return;
                var pct = Math.min(99, Math.round(ev.loaded / ev.total * 100));
                avanzar(pct, conArchivos
                    ? 'Subiendo ' + pct + '% · ' + mb(ev.loaded) + ' de ' + mb(ev.total)
                    : 'Enviando…');
            });

            xhr.addEventListener('load', function () {
                var res = {};
                try { res = JSON.parse(xhr.responseText); } catch (err) { /* respuesta no JSON */ }

                if (xhr.status >= 200 && xhr.status < 300 && res.redirect) {
                    avanzar(100, '¡Listo! Abriendo tu aporte…');
                    subiendo = false;
                    window.location.assign(res.redirect);
                    return;
                }
                estadoEnvio(false);
                if (xhr.status === 422 && res.errors) {
                    var mensajes = [];
                    Object.keys(res.errors).forEach(function (k) { mensajes = mensajes.concat(res.errors[k]); });
                    mostrarErrores(mensajes);
                } else if (xhr.status === 413) {
                    mostrarErrores(['Los archivos juntos pesan demasiado. Envía menos archivos o compártelos en dos aportes.']);
                } else if (xhr.status === 429) {
                    mostrarErrores(['Hiciste muchos envíos seguidos. Espera un minuto y vuelve a intentarlo.']);
                } else if (xhr.status === 419) {
                    mostrarErrores(['La página estuvo abierta mucho tiempo. Recárgala y vuelve a enviar tu aporte.']);
                } else {
                    mostrarErrores(['No se pudo publicar tu aporte (error ' + xhr.status + '). Vuelve a intentarlo en unos minutos.']);
                }
            });

            xhr.addEventListener('error', function () {
                estadoEnvio(false);
                mostrarErrores(['Se cortó la conexión mientras se enviaba. Revisa tu internet y vuelve a intentarlo.']);
            });

            mostrarErrores([]);
            estadoEnvio(true);
            avanzar(0, conArchivos ? 'Preparando la subida…' : 'Enviando…');
            xhr.send(datos);
        });

        // Avisar si intenta salir mientras se suben los archivos.
        window.addEventListener('beforeunload', function (e) {
            if (!subiendo) return;
            e.preventDefault();
            e.returnValue = '';
        });

        // Para poder llevar el foco a la caja de errores (lectores de pantalla).
        cajaErrores.setAttribute('tabindex', '-1');
    }

    /* ── Compartir un aporte ───────────────────────────────────────────── */

    document.addEventListener('click', function (e) {
        var btn = e.target.closest('[data-ap-share]');
        if (!btn) return;
        e.preventDefault();
        var url = btn.getAttribute('data-ap-share');
        var titulo = btn.getAttribute('data-ap-title') || document.title;
        var lbl = btn.querySelector('.sisi-ap__lbl');
        var avisar = function (txt) {
            if (!lbl) return;
            var antes = lbl.textContent;
            lbl.textContent = txt;
            setTimeout(function () { lbl.textContent = antes; }, 2000);
        };
        if (navigator.share) {
            navigator.share({ title: titulo, url: url }).catch(function () {});
        } else if (navigator.clipboard) {
            navigator.clipboard.writeText(url).then(
                function () { avisar('¡Enlace copiado!'); },
                function () { window.prompt('Copia este enlace:', url); }
            );
        } else {
            window.prompt('Copia este enlace:', url);
        }
    });

    /* ── Confirmación simple (data-confirmar en un <form>) ─────────────── */

    document.addEventListener('submit', function (e) {
        var msg = e.target.getAttribute && e.target.getAttribute('data-confirmar');
        if (msg && !window.confirm(msg)) e.preventDefault();
    }, true);

    /* ── Resaltar el aporte de la URL (#aporte-ID) ─────────────────────── */

    function destacar() {
        var m = /^#aporte-(\d+)$/.exec(location.hash);
        if (!m) return;
        var caja = document.getElementById('aporte-' + m[1]);
        if (!caja) return;
        var tarjeta = caja.querySelector('.sisi-ap') || caja;
        tarjeta.classList.remove('is-destacado');
        void tarjeta.offsetWidth; // reinicia la animación
        tarjeta.classList.add('is-destacado');
        var reducir = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        caja.scrollIntoView({ behavior: reducir ? 'auto' : 'smooth', block: 'center' });
    }

    /* ── Imágenes de aportes y del tema: miniatura → modal ─────────────── */

    document.addEventListener('click', function (e) {
        var t = e.target.closest('.sisipedia-img-preview-trigger');
        if (!t) return;
        var modal = document.getElementById('sisipediaDetalleImageModal');
        if (!modal || !window.bootstrap) return;
        e.preventDefault();
        document.getElementById('sisipediaDetalleImageModalImg').src = t.getAttribute('data-full-url');
        document.getElementById('sisipediaDetalleImageModalImg').alt = t.getAttribute('data-nombre') || '';
        document.getElementById('sisipediaDetalleImageModalName').textContent = t.getAttribute('data-nombre') || 'Imagen';
        window.bootstrap.Modal.getOrCreateInstance(modal).show();
    });

    document.addEventListener('hidden.bs.modal', function (e) {
        if (e.target && e.target.id === 'sisipediaDetalleImageModal') {
            document.getElementById('sisipediaDetalleImageModalImg').src = '';
        }
    });

    /* ── Arranque ──────────────────────────────────────────────────────── */

    function iniciar() {
        Array.prototype.forEach.call(document.querySelectorAll('[data-apf-form]'), iniciarFormulario);
        destacar();
    }

    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', iniciar);
    else iniciar();
    window.addEventListener('hashchange', destacar);
})();
