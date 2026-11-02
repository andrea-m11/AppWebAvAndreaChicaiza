<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV2.Song" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>PoliMusic · Lista de canciones</title>
    <style type="text/css">
        :root {
            --bg: #0b0910;
            --surface: rgba(255, 255, 255, .035);
            --surface-2: rgba(255, 255, 255, .06);
            --border: rgba(255, 255, 255, .08);
            --text: #f4f1fb;
            --muted: #a79fb8;
            --purple: #8b5cf6;
            --purple-2: #a855f7;
            --purple-3: #c084fc;
            --purple-soft: rgba(139, 92, 246, .16);
            --purple-glow: rgba(139, 92, 246, .45);
            --radius: 18px;
        }

        * { box-sizing: border-box; }

        html, body { margin: 0; padding: 0; }

        body {
            min-height: 100vh;
            background:
                radial-gradient(1100px 520px at 12% -12%, rgba(124, 58, 237, .34), transparent 62%),
                radial-gradient(900px 480px at 96% -4%, rgba(168, 85, 247, .18), transparent 58%),
                linear-gradient(180deg, #0d0a14 0%, #0a0810 58%, #08070c 100%);
            color: var(--text);
            font-family: "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            -webkit-font-smoothing: antialiased;
            font-size: 14px;
        }

        /* ---------- Top bar ---------- */
        .topbar {
            position: sticky;
            top: 0;
            z-index: 20;
            background: rgba(10, 8, 16, .74);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border-bottom: 1px solid var(--border);
        }

        .topbar-inner {
            max-width: 1180px;
            margin: 0 auto;
            padding: 14px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .brand {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: var(--text);
        }

        .brand-mark {
            width: 40px;
            height: 40px;
            border-radius: 13px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #6d28d9 0%, #a855f7 55%, #d8b4fe 100%);
            box-shadow: 0 10px 26px -10px var(--purple-glow);
        }

        .brand-mark svg { width: 18px; height: 18px; fill: #fff; }

        .brand-text { display: flex; flex-direction: column; line-height: 1.15; }
        .brand-text strong { font-size: 15.5px; letter-spacing: -.01em; }
        .brand-text small { font-size: 10.5px; letter-spacing: .16em; text-transform: uppercase; color: var(--muted); }

        .userbox {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 6px 8px 6px 8px;
            border: 1px solid var(--border);
            border-radius: 999px;
            background: var(--surface);
        }

        .avatar-wrap {
            position: relative;
            display: inline-flex;
            width: 34px;
            height: 34px;
            flex: 0 0 auto;
        }

        .avatar {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            border: 1px solid rgba(255, 255, 255, .18);
        }

        .avatar-initials {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #7c3aed, #c084fc);
            color: #fff;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: .04em;
            text-transform: uppercase;
        }

        /* Si la foto existe se dibuja encima de las iniciales; si el archivo falta,
           la capa queda transparente y se siguen viendo las iniciales. */
        .avatar-photo {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-size: cover;
            background-position: center;
        }

        .welcome { font-size: 13px; color: var(--muted); }
        .welcome .user-name { color: var(--text); font-weight: 600; }

        .btn-logout {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 8px 15px;
            border-radius: 999px;
            background: var(--purple-soft);
            border: 1px solid rgba(167, 139, 250, .35);
            color: #ddd2ff;
            font-size: 12.5px;
            font-weight: 600;
            text-decoration: none;
            transition: background .18s ease, color .18s ease, transform .18s ease, box-shadow .18s ease;
        }

        .btn-logout svg { width: 14px; height: 14px; fill: currentColor; }

        .btn-logout:hover {
            background: rgba(139, 92, 246, .3);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 10px 22px -12px var(--purple-glow);
        }

        /* ---------- Layout ---------- */
        .content {
            max-width: 1180px;
            margin: 0 auto;
            padding: 0 24px 64px;
        }

        .hero {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 24px;
            padding: 42px 0 26px;
        }

        .eyebrow {
            margin: 0 0 10px;
            font-size: 11px;
            letter-spacing: .18em;
            text-transform: uppercase;
            color: #b79cff;
            font-weight: 600;
        }

        .hero h1 {
            margin: 0;
            font-size: clamp(30px, 4vw, 42px);
            letter-spacing: -.03em;
            line-height: 1.05;
        }

        .hero-sub { margin: 10px 0 0; color: var(--muted); font-size: 14px; max-width: 520px; }

        .hero-stats { display: flex; gap: 12px; flex: 0 0 auto; }

        .stat {
            min-width: 108px;
            padding: 12px 16px;
            border-radius: 14px;
            background: var(--surface);
            border: 1px solid var(--border);
            text-align: center;
        }

        .stat-value {
            display: block;
            font-size: 20px;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
            color: #fff;
        }

        .stat-label {
            display: block;
            margin-top: 2px;
            font-size: 10.5px;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: var(--muted);
        }

        /* ---------- Table panel ---------- */
        .panel {
            background: linear-gradient(180deg, rgba(255, 255, 255, .05), rgba(255, 255, 255, .018));
            border: 1px solid var(--border);
            border-radius: var(--radius);
            overflow: hidden;
            box-shadow: 0 40px 80px -50px rgba(0, 0, 0, .95);
        }

        table.songs { width: 100%; border-collapse: collapse; }

        table.songs thead th {
            text-align: left;
            padding: 14px 18px;
            font-size: 10.5px;
            letter-spacing: .16em;
            text-transform: uppercase;
            font-weight: 600;
            color: #b6adc8;
            background: rgba(255, 255, 255, .03);
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        table.songs tbody td {
            padding: 10px 18px;
            border-bottom: 1px solid rgba(255, 255, 255, .055);
            vertical-align: middle;
        }

        table.songs tbody tr:last-child td { border-bottom: 0; }
        table.songs tbody tr { transition: background .18s ease; }
        table.songs tbody tr:hover { background: rgba(139, 92, 246, .07); }
        table.songs tbody tr.is-playing { background: rgba(139, 92, 246, .13); }
        table.songs tbody tr.is-playing td:first-child { box-shadow: inset 3px 0 0 var(--purple-2); }

        .col-id { width: 112px; }
        .col-plays { width: 152px; }
        .col-player { width: 372px; }

        .id-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 34px;
            height: 26px;
            padding: 0 9px;
            border-radius: 8px;
            background: var(--purple-soft);
            color: #cfc0ff;
            font-size: 12.5px;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
        }

        .song-name { font-size: 14.5px; font-weight: 600; letter-spacing: -.01em; }

        .path {
            display: inline-block;
            max-width: 320px;
            padding: 4px 9px;
            border-radius: 7px;
            background: rgba(255, 255, 255, .045);
            border: 1px solid rgba(255, 255, 255, .06);
            font-family: "Cascadia Code", Consolas, "Courier New", monospace;
            font-size: 11.5px;
            color: #a29ab4;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            vertical-align: middle;
        }

        .plays {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-size: 13.5px;
            color: #e2dcf0;
            font-variant-numeric: tabular-nums;
        }

        .plays::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: var(--purple-2);
            opacity: .75;
            flex: 0 0 auto;
        }

        .plays.bump { animation: bump .45s ease; }

        @keyframes bump {
            0% { transform: scale(1); color: #e2dcf0; }
            45% { transform: scale(1.18); color: #d8b4fe; }
            100% { transform: scale(1); color: #e2dcf0; }
        }

        /* ---------- Player ---------- */
        .player {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 8px 15px 8px 8px;
            border-radius: 999px;
            background: rgba(255, 255, 255, .05);
            border: 1px solid rgba(255, 255, 255, .07);
        }

        .btn-play {
            flex: 0 0 auto;
            width: 34px;
            height: 34px;
            padding: 0;
            border: 0;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #7c3aed, #a855f7);
            color: #fff;
            cursor: pointer;
            box-shadow: 0 8px 18px -8px var(--purple-glow);
            transition: transform .15s ease, box-shadow .15s ease;
        }

        .btn-play:hover { transform: scale(1.07); box-shadow: 0 10px 22px -8px var(--purple-glow); }
        .btn-play svg { width: 13px; height: 13px; fill: currentColor; }
        .btn-play .icon-pause { display: none; }
        tr.is-playing .btn-play .icon-play { display: none; }
        tr.is-playing .btn-play .icon-pause { display: block; }

        .player-track { flex: 1 1 auto; min-width: 0; display: flex; flex-direction: column; gap: 7px; }

        .player-meta {
            font-size: 11.5px;
            color: var(--muted);
            font-variant-numeric: tabular-nums;
            letter-spacing: .03em;
            line-height: 1;
        }

        .player-meta .time-current { color: #ebe5f8; }

        .progress {
            position: relative;
            height: 4px;
            border-radius: 999px;
            background: rgba(255, 255, 255, .14);
            cursor: pointer;
        }

        .progress-fill {
            width: 0;
            height: 100%;
            border-radius: 999px;
            background: linear-gradient(90deg, #7c3aed, var(--purple-3));
            transition: width .12s linear;
        }

        .volume { display: flex; align-items: center; gap: 6px; flex: 0 0 auto; }

        .btn-volume {
            padding: 2px;
            border: 0;
            background: none;
            color: #c9c1da;
            cursor: pointer;
            display: inline-flex;
            transition: color .15s ease;
        }

        .btn-volume:hover { color: #fff; }
        .btn-volume.is-muted { color: #6f6782; }
        .btn-volume svg { width: 15px; height: 15px; fill: currentColor; }
        .btn-volume .icon-mute { display: none; }
        .btn-volume.is-muted .icon-vol { display: none; }
        .btn-volume.is-muted .icon-mute { display: block; }

        .volume-range {
            -webkit-appearance: none;
            appearance: none;
            width: 64px;
            height: 3px;
            border-radius: 999px;
            background: rgba(255, 255, 255, .2);
            outline: none;
            cursor: pointer;
        }

        .volume-range::-webkit-slider-thumb {
            -webkit-appearance: none;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #c4b5fd;
            box-shadow: 0 0 0 3px rgba(139, 92, 246, .22);
        }

        .volume-range::-moz-range-thumb {
            width: 10px;
            height: 10px;
            border: 0;
            border-radius: 50%;
            background: #c4b5fd;
        }

        tr.has-error .progress-fill { background: #f87171; }
        tr.has-error .player-meta { color: #fca5a5; }

        /* ---------- States ---------- */
        .empty {
            padding: 56px 24px;
            text-align: center;
            color: var(--muted);
            font-size: 14px;
        }

        .empty strong { display: block; margin-bottom: 6px; color: var(--text); font-size: 16px; }

        .message {
            display: block;
            margin-top: 18px;
            padding: 12px 16px;
            border-radius: 12px;
            background: rgba(248, 113, 113, .1);
            border: 1px solid rgba(248, 113, 113, .3);
            color: #fca5a5;
            font-size: 13px;
        }

        .page-foot {
            margin-top: 22px;
            display: flex;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            color: #6f6782;
            font-size: 11.5px;
            letter-spacing: .04em;
        }

        @media (max-width: 980px) {
            .col-path { display: none; }
            .hero { flex-direction: column; align-items: flex-start; }
        }

        @media (max-width: 720px) {
            .content, .topbar-inner { padding-left: 16px; padding-right: 16px; }
            .col-plays { width: 96px; }
            .col-player { width: auto; }
            .volume-range { display: none; }
            .welcome { display: none; }
        }
    </style>
</head>
<body>
    <form id="formSong" runat="server">
        <header class="topbar">
            <div class="topbar-inner">
                <a class="brand" href="Song.aspx">
                    <span class="brand-mark" aria-hidden="true">
                        <svg viewBox="0 0 24 24"><path d="M8 5.14v13.72L19 12z" /></svg>
                    </span>
                    <span class="brand-text">
                        <strong>PoliMusic</strong>
                        <small>Reproductor web</small>
                    </span>
                </a>

                <div class="userbox">
                    <span class="avatar-wrap" title="Usuario autenticado">
                        <asp:Label ID="lblInitials" runat="server" CssClass="avatar avatar-initials" />
                        <span id="spnUserPhoto" runat="server" class="avatar avatar-photo"></span>
                    </span>
                    <span class="welcome">Bienvenido/a <asp:Label ID="lblUserName" runat="server" CssClass="user-name" /></span>
                    <asp:HyperLink ID="lnkLogout" runat="server" CssClass="btn-logout" NavigateUrl="~/Logout.aspx" ToolTip="Cerrar sesión">
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 17l1.41-1.41L8.83 13H21v-2H8.83l2.58-2.59L10 7l-5 5 5 5zM3 5h8V3H3a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h8v-2H3V5z" /></svg>
                        Cerrar sesión
                    </asp:HyperLink>
                </div>
            </div>
        </header>

        <main class="content">
            <section class="hero">
                <div>
                    <p class="eyebrow">Catálogo</p>
                    <h1>Lista de canciones</h1>
                    <p class="hero-sub">Todas las pistas almacenadas en PoliMusic.</p>
                </div>
                <div class="hero-stats">
                    <div class="stat">
                        <span class="stat-value"><asp:Label ID="lblSongCount" runat="server" Text="0" /></span>
                        <span class="stat-label">Canciones</span>
                    </div>
                    <div class="stat">
                        <span class="stat-value"><asp:Label ID="lblTotalPlays" runat="server" Text="0" /></span>
                        <span class="stat-label">Reproducciones</span>
                    </div>
                </div>
            </section>

            <div class="panel">
                <asp:Panel ID="pnlSongs" runat="server" Visible="false">
                    <table class="songs">
                        <thead>
                            <tr>
                                <th class="col-id">ID Canción</th>
                                <th class="col-name">Nombre</th>
                                <th class="col-path">Ruta</th>
                                <th class="col-plays">Reproducciones</th>
                                <th class="col-player">Reproducir</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptSongs" runat="server">
                                <ItemTemplate>
                                    <tr class="song-row" data-song-id="<%# Eval("ID") %>">
                                        <td class="col-id"><span class="id-pill"><%# Eval("ID") %></span></td>
                                        <td class="col-name"><div class="song-name"><%# Encode(Eval("Name")) %></div></td>
                                        <td class="col-path"><code class="path" title="<%# Encode(Eval("Path")) %>"><%# Encode(Eval("Path")) %></code></td>
                                        <td class="col-plays"><span class="plays"><%# Eval("Plays") %></span></td>
                                        <td class="col-player">
                                            <div class="player">
                                                <button type="button" class="btn-play" aria-label="Reproducir canción" title="Reproducir / pausar">
                                                    <svg class="icon-play" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.14v13.72L19 12z" /></svg>
                                                    <svg class="icon-pause" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 5h4v14H6zM14 5h4v14h-4z" /></svg>
                                                </button>
                                                <div class="player-track">
                                                    <div class="player-meta"><span class="time-current">0:00</span> / <span class="time-total">0:00</span></div>
                                                    <div class="progress" role="slider" aria-label="Avance"><div class="progress-fill"></div></div>
                                                </div>
                                                <div class="volume">
                                                    <button type="button" class="btn-volume" aria-label="Silenciar" title="Silenciar / activar sonido">
                                                        <svg class="icon-vol" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 9v6h4l5 5V4L7 9H3zm13.5 3a4.5 4.5 0 0 0-2.5-4.03v8.05A4.47 4.47 0 0 0 16.5 12z" /></svg>
                                                        <svg class="icon-mute" viewBox="0 0 24 24" aria-hidden="true"><path d="M4.27 3 3 4.27 7.73 9H3v6h4l5 5v-6.73l4.25 4.25A8.9 8.9 0 0 1 14 19.06v2.06a8.99 8.99 0 0 0 3.69-1.81L19.73 21 21 19.73l-9-9L4.27 3zM12 4 9.91 6.09 12 8.18V4z" /></svg>
                                                    </button>
                                                    <input type="range" class="volume-range" min="0" max="1" step="0.01" value="1" aria-label="Volumen" />
                                                </div>
                                            </div>
                                            <audio preload="none" src="<%# GetSongUrl(Eval("Path")) %>"></audio>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </asp:Panel>

                <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty" Visible="false">
                    <strong>Aún no hay canciones</strong>
                    La tabla TBL_SONG no tiene ninguna canción registrada.
                </asp:Panel>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false" />

            <div class="page-foot">
                <span>PoliMusic · Programación Web</span>
                <span>Autenticado con Forms Authentication</span>
            </div>
        </main>
    </form>

<script type="text/javascript">
        // @ts-nocheck
        (function () {
            /** @type {string} */
            var playEndpoint = '<%= ResolveUrl("~/Song.aspx") %>';
            var rows = document.querySelectorAll('.song-row');
            /** @type {HTMLAudioElement | null} */
            var currentAudio = null;
            var statTotalPlays = document.getElementById('lblTotalPlays');

            /**
             * @param {number} seconds
             */
            function formatTime(seconds) {
                if (!isFinite(seconds) || seconds < 0) { seconds = 0; }
                var minutes = Math.floor(seconds / 60);
                var secs = Math.floor(seconds % 60);
                return minutes + ':' + (secs < 10 ? '0' : '') + secs;
            }

            /**
             * @param {string} songId
             * @param {HTMLElement | null} playsElement
             */
            function registerPlay(songId, playsElement) {
                var xhr = new XMLHttpRequest();
                xhr.open('GET', playEndpoint + '?play=' + encodeURIComponent(songId), true);
                xhr.onreadystatechange = function () {
                    if (xhr.readyState !== 4 || xhr.status !== 200) { return; }
                    var total = parseInt(xhr.responseText, 10);
                    if (isNaN(total) || !playsElement) { return; }
                    playsElement.textContent = total;
                    playsElement.classList.remove('bump');
                    void playsElement.offsetWidth;
                    playsElement.classList.add('bump');

                    // Mantiene el total de reproducciones del encabezado al dia
                    if (statTotalPlays) {
                        var current = parseInt(statTotalPlays.textContent, 10);
                        statTotalPlays.textContent = (isNaN(current) ? 0 : current) + 1;
                    }
                };
                xhr.send();
            }

            Array.prototype.forEach.call(rows, function (row) {
                var audio = row.querySelector('audio');
                var btnPlay = row.querySelector('.btn-play');
                var progress = row.querySelector('.progress');
                var fill = row.querySelector('.progress-fill');
                var timeCurrent = row.querySelector('.time-current');
                var timeTotal = row.querySelector('.time-total');
                var btnVolume = row.querySelector('.btn-volume');
                var rangeVolume = row.querySelector('.volume-range');
                var plays = row.querySelector('.plays');
                var songId = row.getAttribute('data-song-id');

                if (!audio || !btnPlay) { return; }

                btnPlay.addEventListener('click', function () {
                    if (audio.paused) {
                        if (currentAudio && currentAudio !== audio) { currentAudio.pause(); }
                        currentAudio = audio;
                        audio.play();
                    } else {
                        audio.pause();
                    }
                });

                audio.addEventListener('play', function () {
                    row.classList.add('is-playing');
                    if (!audio.getAttribute('data-counted')) {
                        audio.setAttribute('data-counted', '1');
                        registerPlay(songId, plays);
                    }
                });

                audio.addEventListener('pause', function () {
                    row.classList.remove('is-playing');
                });

                audio.addEventListener('ended', function () {
                    row.classList.remove('is-playing');
                    audio.removeAttribute('data-counted');
                    fill.style.width = '0%';
                    timeCurrent.textContent = '0:00';
                });

                audio.addEventListener('loadedmetadata', function () {
                    timeTotal.textContent = formatTime(audio.duration);
                });

                audio.addEventListener('timeupdate', function () {
                    var percent = audio.duration ? (audio.currentTime / audio.duration) * 100 : 0;
                    fill.style.width = percent + '%';
                    timeCurrent.textContent = formatTime(audio.currentTime);
                });

                audio.addEventListener('error', function () {
                    row.classList.add('has-error');
                    timeTotal.textContent = '--:--';
                    row.classList.remove('is-playing');
                });

                progress.addEventListener('click', function (event) {
                    if (!audio.duration) { return; }
                    var rect = progress.getBoundingClientRect();
                    var ratio = (event.clientX - rect.left) / rect.width;
                    if (ratio < 0) { ratio = 0; }
                    if (ratio > 1) { ratio = 1; }
                    audio.currentTime = ratio * audio.duration;
                });

                if (btnVolume && rangeVolume) {
                    btnVolume.addEventListener('click', function () {
                        audio.muted = !audio.muted;
                        btnVolume.classList.toggle('is-muted', audio.muted);
                    });
                    rangeVolume.addEventListener('input', function () {
                        audio.volume = parseFloat(rangeVolume.value);
                        audio.muted = audio.volume === 0;
                        btnVolume.classList.toggle('is-muted', audio.muted);
                    });
                }
            });
        })();
</script>
</body>
</html>
