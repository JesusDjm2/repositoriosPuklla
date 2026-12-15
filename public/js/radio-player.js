/**
 * Radio Pukllasunchis / Sisipedia
 * Reproductor persistente estilo SoundCloud + navegación SPA ligera (PJAX)
 * para que el audio no se corte al cambiar de vista.
 */
(function () {
    'use strict';

    var STORAGE_KEY = 'sisipedia_radio_state_v1';
    var VOLUME_KEY = 'sisipedia_audio_volume';

    var dock = document.getElementById('radio-dock');
    var audio = document.getElementById('radio-dock-audio');
    if (!dock || !audio) return;

    var elPlay = document.getElementById('radio-dock-play');
    var elPrev = document.getElementById('radio-dock-prev');
    var elNext = document.getElementById('radio-dock-next');
    var elShuffle = document.getElementById('radio-dock-shuffle');
    var elRepeat = document.getElementById('radio-dock-repeat');
    var elCurrent = document.getElementById('radio-dock-current');
    var elDuration = document.getElementById('radio-dock-duration');
    var elProgressWrap = document.getElementById('radio-dock-progress-wrap');
    var elProgressFill = document.getElementById('radio-dock-progress-fill');
    var elProgressThumb = document.getElementById('radio-dock-progress-thumb');
    var elTitle = document.getElementById('radio-dock-title');
    var elArtist = document.getElementById('radio-dock-artist');
    var elDownload = document.getElementById('radio-dock-download');
    var elClose = document.getElementById('radio-dock-close');
    var elMute = document.getElementById('radio-dock-mute');
    var elVolRange = document.getElementById('radio-dock-volume');
    var elVolWrap = elMute ? elMute.closest('.radio-dock__vol') : null;
    var elQueueBtn = document.getElementById('radio-dock-queue-btn');
    var elQueueBadge = document.getElementById('radio-dock-queue-badge');
    var elQueueDrawer = document.getElementById('radio-queue-drawer');
    var elQueueList = document.getElementById('radio-queue-list');
    var elQueueCount = document.getElementById('radio-queue-count');
    var elQueueClear = document.getElementById('radio-queue-clear');
    var elQueueClose = document.getElementById('radio-queue-close');
    var spaBar = document.getElementById('radio-spa-bar');

    var state = {
        queue: [],
        index: -1,
        shuffle: false,
        repeat: false,
        pendingSeekPct: null
    };

    function formatTime(sec) {
        if (!isFinite(sec) || sec < 0) return '0:00';
        var m = Math.floor(sec / 60);
        var s = Math.floor(sec % 60);
        return m + ':' + (s < 10 ? '0' : '') + s;
    }

    function hashString(str) {
        var h = 2166136261;
        for (var i = 0; i < str.length; i++) {
            h ^= str.charCodeAt(i);
            h = Math.imul(h, 16777619);
        }
        return h >>> 0;
    }

    function buildWaveBars(waveEl, src, count) {
        if (waveEl.dataset.waveReady === '1') return;
        waveEl.dataset.waveReady = '1';
        var total = count || (waveEl.classList.contains('sc-wave--compact') ? 36 : 56);
        var seed = hashString(src || 'puklla');
        var html = '';
        for (var i = 0; i < total; i++) {
            seed = (seed * 1664525 + 1013904223) >>> 0;
            var r = (seed & 0xffff) / 0xffff;
            // Curva orgánica suave para que parezca onda real
            var env = 0.55 + 0.45 * Math.sin((i / total) * Math.PI);
            var h = Math.round((22 + r * 74) * env);
            h = Math.max(18, Math.min(100, h));
            html += '<span class="sc-wave__bar" style="height:' + h + '%"></span>';
        }
        waveEl.innerHTML = html;
    }

    function getCurrentTrack() {
        return state.index >= 0 && state.index < state.queue.length
            ? state.queue[state.index]
            : null;
    }

    function saveState() {
        try {
            var cur = getCurrentTrack();
            if (!cur) {
                sessionStorage.removeItem(STORAGE_KEY);
                return;
            }
            sessionStorage.setItem(STORAGE_KEY, JSON.stringify({
                queue: state.queue.slice(0, 50),
                index: state.index,
                shuffle: state.shuffle,
                repeat: state.repeat,
                time: audio.currentTime || 0
            }));
        } catch (e) { /* ignore quota errors */ }
    }

    function getStoredVolume() {
        var raw = parseFloat(localStorage.getItem(VOLUME_KEY));
        return isFinite(raw) && raw >= 0 && raw <= 1 ? raw : 1;
    }

    function updateVolumeUI() {
        if (!elMute) return;
        var icon = 'fa-volume-up';
        if (audio.muted || audio.volume === 0) icon = 'fa-volume-mute';
        else if (audio.volume < 0.5) icon = 'fa-volume-down';
        elMute.innerHTML = '<i class="fa ' + icon + '" aria-hidden="true"></i>';
        if (elVolRange) elVolRange.value = audio.muted ? 0 : audio.volume;
    }

    function showDock() {
        dock.hidden = false;
        document.body.classList.add('has-radio-dock');
    }

    function hideDock() {
        audio.pause();
        audio.removeAttribute('src');
        audio.load();
        state.queue = [];
        state.index = -1;
        dock.hidden = true;
        if (elQueueDrawer) elQueueDrawer.hidden = true;
        document.body.classList.remove('has-radio-dock');
        saveState();
        syncAllCards();
    }

    function updateDockMeta(track) {
        if (!track) return;
        elTitle.textContent = track.title || 'Audio de Radio';
        if (track.category) {
            elArtist.textContent = track.category;
            elArtist.href = track.categoryUrl || '#';
            elArtist.hidden = false;
            if (!track.categoryUrl) elArtist.removeAttribute('href');
        } else {
            elArtist.hidden = true;
        }
        if (track.downloadUrl) {
            elDownload.href = track.downloadUrl;
            elDownload.hidden = false;
        } else {
            elDownload.hidden = true;
        }

        if ('mediaSession' in navigator) {
            try {
                navigator.mediaSession.metadata = new MediaMetadata({
                    title: track.title || 'Audio',
                    artist: track.category || 'Radio Pukllasunchis',
                    album: 'Sisipedia'
                });
            } catch (e) { /* ignore */ }
        }
    }

    function updatePlayButton(forcePlaying) {
        var playing = typeof forcePlaying === 'boolean' ? forcePlaying : (!audio.paused && !audio.ended);
        dock.classList.toggle('is-playing', playing);
        elPlay.innerHTML = playing
            ? '<i class="fa fa-pause" aria-hidden="true"></i>'
            : '<i class="fa fa-play" aria-hidden="true" style="margin-left:2px;"></i>';
    }

    function renderQueue() {
        if (!elQueueList) return;
        var n = state.queue.length;
        if (elQueueCount) elQueueCount.textContent = n + (n === 1 ? ' audio' : ' audios');
        if (elQueueBadge) {
            elQueueBadge.textContent = n;
            elQueueBadge.hidden = n <= 1;
        }
        elQueueList.innerHTML = '';
        state.queue.forEach(function (item, idx) {
            var li = document.createElement('li');
            li.className = 'radio-queue__item' + (idx === state.index ? ' is-current' : '');
            // Número del audio; al pasar el mouse se cambia por ▶ (radio-player.css).
            li.innerHTML =
                '<span class="radio-queue__num">' + (idx === state.index
                    ? '<i class="fa fa-volume-up"></i>'
                    : '<span class="radio-queue__idx">' + (idx + 1) + '</span><i class="fa fa-play radio-queue__play" aria-hidden="true"></i>') + '</span>' +
                '<div class="radio-queue__info">' +
                    '<div class="radio-queue__name"></div>' +
                    '<div class="radio-queue__cat"></div>' +
                '</div>' +
                '<button type="button" class="radio-queue__remove" title="Quitar de la cola" aria-label="Quitar"><i class="fa fa-times"></i></button>';
            li.querySelector('.radio-queue__name').textContent = item.title || 'Audio';
            li.querySelector('.radio-queue__cat').textContent = item.category || 'Radio Pukllasunchis';

            li.addEventListener('click', function (e) {
                if (e.target.closest('.radio-queue__remove')) return;
                playAtIndex(idx);
            });
            // Con teclado: Tab llega a cada audio de la cola y Enter/Espacio lo reproduce.
            li.tabIndex = 0;
            li.setAttribute('title', idx === state.index ? 'Sonando ahora' : 'Reproducir');
            li.addEventListener('keydown', function (e) {
                if ((e.key === 'Enter' || e.key === ' ') && !e.target.closest('.radio-queue__remove')) {
                    e.preventDefault();
                    e.stopPropagation(); // que Espacio no pause/reanude el reproductor
                    playAtIndex(idx);
                }
            });
            li.querySelector('.radio-queue__remove').addEventListener('click', function (e) {
                e.stopPropagation();
                removeFromQueue(idx);
            });
            elQueueList.appendChild(li);
        });
    }

    function removeFromQueue(idx) {
        if (idx < 0 || idx >= state.queue.length) return;
        var removingCurrent = idx === state.index;
        state.queue.splice(idx, 1);
        if (state.queue.length === 0) {
            hideDock();
            return;
        }
        if (idx < state.index) {
            state.index--;
        } else if (removingCurrent) {
            if (state.index >= state.queue.length) state.index = 0;
            playAtIndex(state.index);
            return;
        }
        renderQueue();
        syncAllCards();
        saveState();
    }

    function syncProgressUI() {
        var cur = audio.currentTime || 0;
        var dur = isFinite(audio.duration) && audio.duration > 0 ? audio.duration : 0;
        var pct = dur > 0 ? Math.min(100, (cur / dur) * 100) : 0;

        elCurrent.textContent = formatTime(cur);
        elDuration.textContent = dur > 0 ? formatTime(dur) : '--:--';
        elProgressFill.style.width = pct + '%';
        elProgressThumb.style.left = pct + '%';
        elProgressWrap.setAttribute('aria-valuenow', Math.round(pct));

        var track = getCurrentTrack();
        var activeSrc = track ? track.src : '';
        if (!activeSrc) return;

        // Sincronizar waveforms y tiempos en tarjetas/pistas de la página actual
        document.querySelectorAll('[data-radio-src]').forEach(function (card) {
            if (card.getAttribute('data-radio-src') !== activeSrc) return;
            var tEl = card.querySelector('[data-radio-time]');
            if (tEl) {
                tEl.textContent = formatTime(cur) + (dur > 0 ? ' / ' + formatTime(dur) : '');
            }
            var wave = card.querySelector('.sc-wave');
            if (wave) {
                var bars = wave.children;
                var filled = Math.round((pct / 100) * bars.length);
                for (var i = 0; i < bars.length; i++) {
                    bars[i].classList.toggle('is-played', i < filled);
                }
            }
            // Si es un .audio-player clásico integrado
            if (card.classList.contains('audio-player')) {
                var seek = card.querySelector('.audio-player-seek');
                var cSpan = card.querySelector('.audio-player-current');
                var dSpan = card.querySelector('.audio-player-duration');
                if (seek && dur > 0) {
                    seek.disabled = false;
                    seek.value = pct;
                }
                if (cSpan) cSpan.textContent = formatTime(cur);
                if (dSpan && dur > 0) dSpan.textContent = formatTime(dur);
            }
        });
    }

    function syncAllCards() {
        var track = getCurrentTrack();
        var activeSrc = track ? track.src : '';
        var isPlaying = !audio.paused && !audio.ended;

        document.querySelectorAll('[data-radio-src]').forEach(function (card) {
            var src = card.getAttribute('data-radio-src');
            var match = activeSrc && src === activeSrc;
            card.classList.toggle('is-active-track', !!match);
            card.classList.toggle('is-playing', !!(match && isPlaying));

            var inQueue = state.queue.some(function (t) { return t.src === src; });
            var qBtn = card.querySelector('[data-radio-queue-add]');
            if (qBtn) {
                qBtn.classList.toggle('is-added', inQueue);
                qBtn.setAttribute('title', inQueue ? 'Ya está en la cola' : 'Añadir a la cola');
                if (qBtn.classList.contains('sc-icon-btn')) {
                    qBtn.innerHTML = inQueue
                        ? '<i class="fa fa-check" aria-hidden="true"></i>'
                        : '<i class="fa fa-plus" aria-hidden="true"></i>';
                } else {
                    qBtn.innerHTML = inQueue
                        ? '<i class="fa fa-check" aria-hidden="true"></i> En cola'
                        : '<i class="fa fa-plus" aria-hidden="true"></i> Cola';
                }
            }

            if (!match) {
                var wave = card.querySelector('.sc-wave');
                if (wave) {
                    for (var i = 0; i < wave.children.length; i++) {
                        wave.children[i].classList.remove('is-played');
                    }
                }
                var tEl = card.querySelector('[data-radio-time]');
                if (tEl) tEl.textContent = tEl.getAttribute('data-default-time') || 'Audio';
            }

            if (card.classList.contains('audio-player')) {
                var toggle = card.querySelector('.audio-player-toggle');
                if (toggle) {
                    toggle.innerHTML = (match && isPlaying)
                        ? '<i class="fa fa-pause"></i>'
                        : '<i class="fa fa-play"></i>';
                }
            }
        });

        if (activeSrc) syncProgressUI();
    }

    function playAtIndex(idx, seekPct) {
        if (idx < 0 || idx >= state.queue.length) return;
        state.index = idx;
        state.pendingSeekPct = typeof seekPct === 'number' ? seekPct : null;
        var track = state.queue[idx];

        showDock();
        updateDockMeta(track);
        renderQueue();

        if (audio.getAttribute('src') !== track.src) {
            audio.src = track.src;
        }
        dock.classList.add('is-loading');
        updatePlayButton(true);
        audio.play().catch(function () {
            dock.classList.remove('is-loading');
            updatePlayButton(false);
        });
        syncAllCards();
        saveState();
    }

    function playTrack(track) {
        if (!track || !track.src) return;
        var cur = getCurrentTrack();

        // Si es el mismo track que ya está cargado, alternar play/pause (o hacer seek si se pidió)
        if (cur && cur.src === track.src && audio.getAttribute('src') === track.src) {
            if (typeof track.seekPct === 'number' && isFinite(audio.duration) && audio.duration > 0) {
                audio.currentTime = audio.duration * track.seekPct;
                if (audio.paused) audio.play().catch(function () {});
            } else {
                togglePlay();
            }
            return;
        }

        var existing = state.queue.findIndex(function (t) { return t.src === track.src; });
        if (existing !== -1) {
            playAtIndex(existing, track.seekPct);
        } else if (state.queue.length <= 1) {
            // Al dar clic en un solo audio, la cola tiene solo ese audio (el usuario usa "+ Cola" para armar lista)
            state.queue = [track];
            playAtIndex(0, track.seekPct);
        } else {
            state.queue.push(track);
            playAtIndex(state.queue.length - 1, track.seekPct);
        }
    }

    function togglePlay() {
        var cur = getCurrentTrack();
        if (!cur) return;
        if (audio.getAttribute('src') !== cur.src) {
            audio.src = cur.src;
            if (typeof state.restoredTime === 'number' && state.restoredTime > 0) {
                var t = state.restoredTime;
                state.restoredTime = 0;
                audio.addEventListener('loadedmetadata', function seekRestored() {
                    audio.removeEventListener('loadedmetadata', seekRestored);
                    if (isFinite(audio.duration) && t < audio.duration) {
                        audio.currentTime = t;
                    }
                });
            }
        }
        if (audio.paused) {
            dock.classList.add('is-loading');
            updatePlayButton(true);
            audio.play().catch(function () {
                dock.classList.remove('is-loading');
                updatePlayButton(false);
            });
        } else {
            audio.pause();
        }
    }

    function playNext(auto) {
        if (state.queue.length === 0) return;
        if (state.repeat && auto) {
            audio.currentTime = 0;
            audio.play().catch(function () {});
            return;
        }
        var nextIdx;
        if (state.shuffle && state.queue.length > 1) {
            do {
                nextIdx = Math.floor(Math.random() * state.queue.length);
            } while (nextIdx === state.index);
        } else {
            nextIdx = (state.index + 1) % state.queue.length;
        }
        playAtIndex(nextIdx);
    }

    function playPrev() {
        if (state.queue.length === 0) return;
        if (audio.currentTime > 3) {
            audio.currentTime = 0;
            return;
        }
        var prevIdx = (state.index - 1 + state.queue.length) % state.queue.length;
        playAtIndex(prevIdx);
    }

    var toastEl = null;
    var toastTimer = null;
    function showToast(msg) {
        if (!toastEl) {
            toastEl = document.createElement('div');
            toastEl.className = 'radio-toast';
            toastEl.setAttribute('role', 'status');
            toastEl.setAttribute('aria-live', 'polite');
            document.body.appendChild(toastEl);
        }
        toastEl.innerHTML = '<i class="fa fa-check-circle" aria-hidden="true"></i><span></span>';
        toastEl.querySelector('span').textContent = msg;
        toastEl.classList.add('is-visible');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () {
            toastEl.classList.remove('is-visible');
        }, 2200);
    }

    function addToQueue(track) {
        if (!track || !track.src) return false;
        var exists = state.queue.some(function (t) { return t.src === track.src; });
        if (exists) {
            showToast('Ya se añadió a la lista de reproducción');
            return false;
        }
        state.queue.push(track);
        if (state.index === -1) {
            playAtIndex(0);
        } else {
            showDock();
            renderQueue();
            syncAllCards();
            saveState();
        }
        showToast('Añadido a la cola de reproducción');
        return true;
    }

    function collectPagePlaylist(fromEl) {
        var scope = fromEl ? (fromEl.closest('.sisi-ult, #mediaGrid, .sisi-files, .sisi-sr-list') || document) : document;
        var list = [];
        var seen = {};
        scope.querySelectorAll('[data-radio-src]').forEach(function (el) {
            var t = extractTrackFromEl(el);
            if (t && t.src && !seen[t.src]) {
                seen[t.src] = true;
                list.push(t);
            }
        });
        return list;
    }

    function extractTrackFromEl(el) {
        return {
            src: el.getAttribute('data-radio-src') || el.getAttribute('data-src') || '',
            title: el.getAttribute('data-radio-title') || 'Audio de Radio',
            category: el.getAttribute('data-radio-category') || '',
            categoryUrl: el.getAttribute('data-radio-category-url') || '',
            downloadUrl: el.getAttribute('data-radio-download') || ''
        };
    }

    // Eventos del reproductor
    audio.volume = getStoredVolume();
    updateVolumeUI();

    elPlay.addEventListener('click', togglePlay);
    elPrev.addEventListener('click', playPrev);
    elNext.addEventListener('click', function () { playNext(false); });
    elClose.addEventListener('click', hideDock);

    if (elShuffle) {
        elShuffle.addEventListener('click', function () {
            state.shuffle = !state.shuffle;
            elShuffle.classList.toggle('is-active', state.shuffle);
            elShuffle.setAttribute('aria-pressed', state.shuffle ? 'true' : 'false');
            saveState();
        });
    }

    if (elRepeat) {
        elRepeat.addEventListener('click', function () {
            state.repeat = !state.repeat;
            elRepeat.classList.toggle('is-active', state.repeat);
            elRepeat.setAttribute('aria-pressed', state.repeat ? 'true' : 'false');
            saveState();
        });
    }

    if (elMute && elVolWrap) {
        elMute.addEventListener('click', function (e) {
            e.stopPropagation();
            if (window.innerWidth >= 576) {
                elVolWrap.classList.toggle('is-open');
            } else {
                audio.muted = !audio.muted;
                updateVolumeUI();
            }
        });
        document.addEventListener('click', function (e) {
            if (!elVolWrap.contains(e.target)) elVolWrap.classList.remove('is-open');
        });
    }

    if (elVolRange) {
        elVolRange.addEventListener('input', function () {
            var v = parseFloat(elVolRange.value);
            audio.volume = v;
            audio.muted = v === 0;
            localStorage.setItem(VOLUME_KEY, v);
            updateVolumeUI();
        });
    }

    if (elQueueBtn && elQueueDrawer) {
        elQueueBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            var open = elQueueDrawer.hidden;
            elQueueDrawer.hidden = !open;
            elQueueBtn.setAttribute('aria-expanded', open ? 'true' : 'false');
        });
        if (elQueueClose) {
            elQueueClose.addEventListener('click', function () {
                elQueueDrawer.hidden = true;
                elQueueBtn.setAttribute('aria-expanded', 'false');
            });
        }
        if (elQueueClear) {
            elQueueClear.addEventListener('click', function () {
                var cur = getCurrentTrack();
                if (cur) {
                    state.queue = [cur];
                    state.index = 0;
                    renderQueue();
                    saveState();
                } else {
                    hideDock();
                }
            });
        }
        document.addEventListener('click', function (e) {
            // Al tocar un audio de la cola, la lista se vuelve a dibujar y el elemento tocado
            // ya no está en la página: no es un clic "afuera", la cola debe quedar abierta.
            if (!e.target.isConnected) return;
            if (!elQueueDrawer.hidden && !elQueueDrawer.contains(e.target) && !elQueueBtn.contains(e.target)) {
                elQueueDrawer.hidden = true;
                elQueueBtn.setAttribute('aria-expanded', 'false');
            }
        });
    }

    // Barra de progreso interactiva (click + drag)
    var dragging = false;
    function seekFromClientX(clientX) {
        if (!isFinite(audio.duration) || audio.duration <= 0) return;
        var rect = elProgressWrap.getBoundingClientRect();
        var pct = Math.max(0, Math.min(1, (clientX - rect.left) / rect.width));
        audio.currentTime = pct * audio.duration;
        syncProgressUI();
    }
    elProgressWrap.addEventListener('mousedown', function (e) {
        dragging = true;
        seekFromClientX(e.clientX);
    });
    document.addEventListener('mousemove', function (e) {
        if (dragging) seekFromClientX(e.clientX);
    });
    document.addEventListener('mouseup', function () {
        dragging = false;
    });
    elProgressWrap.addEventListener('keydown', function (e) {
        if (!isFinite(audio.duration) || audio.duration <= 0) return;
        if (e.key === 'ArrowRight') { audio.currentTime = Math.min(audio.duration, audio.currentTime + 5); }
        else if (e.key === 'ArrowLeft') { audio.currentTime = Math.max(0, audio.currentTime - 5); }
    });

    // Eventos HTMLAudioElement
    audio.addEventListener('waiting', function () { dock.classList.add('is-loading'); });
    audio.addEventListener('canplay', function () { dock.classList.remove('is-loading'); });
    audio.addEventListener('loadedmetadata', function () {
        if (state.pendingSeekPct !== null && isFinite(audio.duration) && audio.duration > 0) {
            audio.currentTime = audio.duration * state.pendingSeekPct;
            state.pendingSeekPct = null;
        }
        syncProgressUI();
    });
    audio.addEventListener('playing', function () {
        dock.classList.remove('is-loading');
        updatePlayButton();
        syncAllCards();
    });
    audio.addEventListener('pause', function () {
        updatePlayButton();
        syncAllCards();
        saveState();
    });
    audio.addEventListener('timeupdate', function () {
        if (!dragging) syncProgressUI();
    });
    audio.addEventListener('ended', function () {
        playNext(true);
    });
    audio.addEventListener('error', function () {
        dock.classList.remove('is-loading');
        updatePlayButton(false);
        syncAllCards();
        if (elDuration) elDuration.textContent = 'Error';
    });

    // Exclusión mutua de audio/video: si suena un <video> u otro <audio>, pausar el dock;
    // y si suena el dock, pausar cualquier <video> o <audio> externo activo.
    document.addEventListener('play', function (e) {
        var target = e.target;
        if (!target || (target.tagName !== 'AUDIO' && target.tagName !== 'VIDEO')) return;
        if (target === audio) {
            document.querySelectorAll('video, audio').forEach(function (el) {
                if (el !== audio && !el.paused) {
                    el.pause();
                }
            });
        } else if (!audio.paused) {
            audio.pause();
        }
    }, true);

    // Atajo de teclado: Espacio para Play/Pause cuando el reproductor está activo y no hay modal de video abierto
    document.addEventListener('keydown', function (e) {
        if (e.code !== 'Space' || dock.hidden) return;
        if (document.querySelector('#libroPreviewModal.is-open, .modal.show')) return;
        var tag = (e.target && e.target.tagName) || '';
        if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT' || tag === 'BUTTON' || tag === 'A' || (e.target && e.target.isContentEditable)) {
            return;
        }
        e.preventDefault();
        togglePlay();
    });

    if ('mediaSession' in navigator) {
        try {
            navigator.mediaSession.setActionHandler('play', togglePlay);
            navigator.mediaSession.setActionHandler('pause', togglePlay);
            navigator.mediaSession.setActionHandler('previoustrack', playPrev);
            navigator.mediaSession.setActionHandler('nexttrack', function () { playNext(false); });
        } catch (e) { /* ignore */ }
    }

    // Delegación global para tarjetas, botones Play, "+ Cola" y waveforms
    document.addEventListener('click', function (e) {
        var playBtn = e.target.closest('[data-radio-play]');
        if (playBtn) {
            e.preventDefault();
            var card = playBtn.closest('[data-radio-src]');
            if (!card) return;
            playTrack(extractTrackFromEl(card));
            return;
        }

        var addBtn = e.target.closest('[data-radio-queue-add]');
        if (addBtn) {
            e.preventDefault();
            var qCard = addBtn.closest('[data-radio-src]');
            if (!qCard) return;
            addToQueue(extractTrackFromEl(qCard));
            return;
        }

        var wave = e.target.closest('.sc-wave');
        if (wave) {
            var wCard = wave.closest('[data-radio-src]');
            if (!wCard) return;
            var rect = wave.getBoundingClientRect();
            var pct = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
            var wTrack = extractTrackFromEl(wCard);
            wTrack.seekPct = pct;
            playTrack(wTrack);
            return;
        }

        var scRow = e.target.closest('.sc-row[data-radio-src]');
        if (scRow && !e.target.closest('a, button')) {
            playTrack(extractTrackFromEl(scRow));
        }
    });

    // Hover visual sobre waveform
    document.addEventListener('mousemove', function (e) {
        var wave = e.target.closest('.sc-wave');
        if (!wave) return;
        var rect = wave.getBoundingClientRect();
        var pct = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
        var hoverCount = Math.round(pct * wave.children.length);
        for (var i = 0; i < wave.children.length; i++) {
            wave.children[i].classList.toggle('is-hover', i < hoverCount);
        }
    });
    document.addEventListener('mouseleave', function (e) {
        if (e.target && e.target.classList && e.target.classList.contains('sc-wave')) {
            for (var i = 0; i < e.target.children.length; i++) {
                e.target.children[i].classList.remove('is-hover');
            }
        }
    }, true);

    function initWaveformsInPage() {
        document.querySelectorAll('.sc-wave').forEach(function (wave) {
            var card = wave.closest('[data-radio-src]');
            var src = card ? card.getAttribute('data-radio-src') : wave.getAttribute('data-src');
            buildWaveBars(wave, src);
        });
    }

    function syncPage() {
        initWaveformsInPage();
        syncAllCards();
    }

    // Restaurar estado si el usuario recargó la página
    try {
        var saved = JSON.parse(sessionStorage.getItem(STORAGE_KEY) || 'null');
        if (saved && Array.isArray(saved.queue) && saved.queue.length > 0 && saved.index >= 0) {
            state.queue = saved.queue;
            state.index = Math.min(saved.index, saved.queue.length - 1);
            state.shuffle = !!saved.shuffle;
            state.repeat = !!saved.repeat;
            if (elShuffle) elShuffle.classList.toggle('is-active', state.shuffle);
            if (elRepeat) elRepeat.classList.toggle('is-active', state.repeat);

            var curTrack = getCurrentTrack();
            if (curTrack && curTrack.src) {
                showDock();
                updateDockMeta(curTrack);
                renderQueue();
                // No asignar audio.src al cargar la página para no disparar peticiones de streaming en segundo plano;
                // se asigna cuando el usuario pulse Play.
                if (typeof saved.time === 'number' && saved.time > 0) {
                    state.restoredTime = saved.time;
                    if (elCurrent) elCurrent.textContent = formatTime(saved.time);
                }
            }
        }
    } catch (e) { /* ignore */ }

    syncPage();

    // =========================================================================
    // Navegación SPA ligera (PJAX) para que el audio no se corte al cambiar vista
    // =========================================================================
    var EXCLUDED_PREFIXES = ['/admin', '/login', '/logout', '/register', '/descargar', '/sisipedia/descargar', '/sisipedia/audio/', '/sisipedia/video/', '/livewire'];

    function shouldInterceptLink(a) {
        if (!a || !a.href) return false;
        if (a.target === '_blank' || a.hasAttribute('download') || a.hasAttribute('data-no-spa')) return false;
        var rawHref = a.getAttribute('href') || '';
        if (!rawHref || rawHref.charAt(0) === '#' || rawHref.indexOf('javascript:') === 0) return false;
        var url;
        try { url = new URL(a.href, window.location.origin); } catch (e) { return false; }
        if (url.origin !== window.location.origin) return false;
        for (var i = 0; i < EXCLUDED_PREFIXES.length; i++) {
            if (url.pathname.indexOf(EXCLUDED_PREFIXES[i]) === 0) return false;
        }
        return true;
    }

    function executeMainScripts(mainEl) {
        var origAddListener = document.addEventListener;
        var domCallbacks = [];
        document.addEventListener = function (type, fn, opts) {
            if (type === 'DOMContentLoaded' && typeof fn === 'function') {
                domCallbacks.push(fn);
                return;
            }
            return origAddListener.call(document, type, fn, opts);
        };

        try {
            var scripts = Array.prototype.slice.call(mainEl.querySelectorAll('script'));
            scripts.forEach(function (oldScript) {
                var newScript = document.createElement('script');
                Array.prototype.slice.call(oldScript.attributes).forEach(function (attr) {
                    newScript.setAttribute(attr.name, attr.value);
                });
                if (!oldScript.src) {
                    newScript.textContent = oldScript.textContent;
                }
                oldScript.parentNode.replaceChild(newScript, oldScript);
            });
            domCallbacks.forEach(function (fn) {
                try { fn(); } catch (err) { console.error(err); }
            });
        } finally {
            document.addEventListener = origAddListener;
        }
    }

    function updateActiveNav(urlObj) {
        var normPath = urlObj.pathname.replace(/\/+$/, '') || '/';
        document.querySelectorAll('.menuPuklla .menu-nav--primary a.menu-link[href]').forEach(function (link) {
            try {
                var lUrl = new URL(link.href, window.location.origin);
                var lPath = lUrl.pathname.replace(/\/+$/, '') || '/';
                var same = lPath === normPath && lUrl.search === urlObj.search;
                link.classList.remove('active');
                link.classList.toggle('is-active', same);
                if (same) {
                    link.setAttribute('aria-current', 'page');
                } else {
                    link.removeAttribute('aria-current');
                }
            } catch (e) { /* ignore */ }
        });
    }

    function closeMobileMenus() {
        var sidebar = document.getElementById('menuSidebar');
        if (sidebar && sidebar.classList.contains('active')) {
            var closeBtn = document.getElementById('menuClose');
            if (closeBtn) {
                closeBtn.click();
            } else {
                sidebar.classList.remove('active');
                var overlay = document.getElementById('menuOverlay');
                var toggle = document.getElementById('menuToggle');
                if (overlay) { overlay.classList.remove('active'); overlay.setAttribute('aria-hidden', 'true'); }
                if (toggle) { toggle.classList.remove('active'); toggle.setAttribute('aria-expanded', 'false'); }
                document.body.classList.remove('menu-drawer-open');
                document.body.style.overflow = '';
            }
        }
        var searchModal = document.getElementById('menuSearchModal');
        if (searchModal && searchModal.classList.contains('is-open')) {
            var searchClose = document.getElementById('menuSearchClose');
            if (searchClose) searchClose.click();
        }
        var navCollapse = document.querySelector('.navbar-collapse.show');
        if (navCollapse && window.bootstrap && window.bootstrap.Collapse) {
            var inst = window.bootstrap.Collapse.getInstance(navCollapse);
            if (inst) inst.hide();
        }
    }

    var navController = null;
    function navigateTo(url, pushState) {
        var main = document.querySelector('main.main-content');
        if (!main) {
            window.location.href = url;
            return;
        }
        closeMobileMenus();
        if (navController) navController.abort();
        navController = new AbortController();

        if (spaBar) {
            spaBar.classList.remove('is-done');
            spaBar.classList.add('is-loading');
        }

        fetch(url, {
            method: 'GET',
            credentials: 'same-origin',
            headers: { 'X-Requested-With': 'RadioSPA' },
            signal: navController.signal
        })
        .then(function (res) {
            var ct = res.headers.get('content-type') || '';
            if (!res.ok || ct.indexOf('text/html') === -1) {
                window.location.href = url;
                return null;
            }
            return res.text();
        })
        .then(function (html) {
            if (!html) return;
            var doc = new DOMParser().parseFromString(html, 'text/html');
            var newMain = doc.querySelector('main.main-content');
            if (!newMain) {
                window.location.href = url;
                return;
            }

            document.title = doc.title || document.title;
            main.innerHTML = newMain.innerHTML;

            var urlObj = new URL(url, window.location.origin);
            if (pushState) {
                history.pushState({ radioSpa: true, url: urlObj.href }, '', urlObj.href);
            }
            updateActiveNav(urlObj);
            if (document.activeElement && typeof document.activeElement.blur === 'function') {
                document.activeElement.blur();
            }

            executeMainScripts(main);
            syncPage();
            document.dispatchEvent(new CustomEvent('radio:navigated', { detail: { url: urlObj.href } }));

            if (urlObj.hash) {
                var target = document.getElementById(urlObj.hash.slice(1));
                if (target) target.scrollIntoView({ behavior: 'smooth' });
                else window.scrollTo(0, 0);
            } else {
                window.scrollTo({ top: 0, behavior: 'instant' });
            }
        })
        .catch(function (err) {
            if (err && err.name === 'AbortError') return;
            window.location.href = url;
        })
        .finally(function () {
            if (spaBar) {
                spaBar.classList.remove('is-loading');
                spaBar.classList.add('is-done');
                setTimeout(function () { spaBar.classList.remove('is-done'); }, 220);
            }
        });
    }

    document.addEventListener('click', function (e) {
        if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
        var a = e.target.closest('a[href]');
        if (!shouldInterceptLink(a)) return;
        e.preventDefault();
        navigateTo(a.href, true);
    });

    window.addEventListener('popstate', function () {
        navigateTo(window.location.href, false);
    });

    // API pública
    window.RadioPlayer = {
        play: playTrack,
        pause: function () { audio.pause(); },
        toggle: togglePlay,
        next: function () { playNext(false); },
        prev: playPrev,
        addToQueue: addToQueue,
        syncPage: syncPage,
        navigate: function (url) { navigateTo(url, true); },
        getCurrent: getCurrentTrack,
        isPlaying: function () { return !audio.paused && !audio.ended; }
    };
})();
