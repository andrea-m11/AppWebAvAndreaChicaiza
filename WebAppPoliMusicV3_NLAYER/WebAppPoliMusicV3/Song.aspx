<%@ Page Title="Canciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV3.Song" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <%-- Hoja de estilos exclusiva de esta pantalla --%>
    <link rel="stylesheet" href='<%: ResolveUrl("~/Content/Song.css") %>' />

    <div class="pm-page">

        <%-- Encabezado con el usuario autenticado --%>
        <section class="pm-hero">
            <div class="pm-hero-main">
                <div class="pm-avatar"><%: UserInitial %></div>
                <div class="pm-hero-text">
                    <span class="pm-eyebrow">Bienvenido de nuevo</span>
                    <h1 class="pm-title"><%: UserDisplayName %></h1>
                    <p class="pm-sub">Tu biblioteca personal. Elige una canción y pulsa reproducir.</p>
                </div>
            </div>
            <a class="pm-logout" runat="server" href="~/Logout">
                <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                    <path d="M10 17l5-5-5-5v3H3v4h7v3z" />
                    <path d="M13 3h6a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-6v-2h6V5h-6V3z" />
                </svg>
                Cerrar Sesión
            </a>
        </section>

        <%-- Resumen rápido de la biblioteca --%>
        <section class="pm-stats">
            <div class="pm-stat">
                <span class="pm-stat-value"><%: SongCount %></span>
                <span class="pm-stat-label">Canciones</span>
            </div>
            <div class="pm-stat">
                <span class="pm-stat-value"><%: TotalPlays %></span>
                <span class="pm-stat-label">Reproducciones</span>
            </div>
            <div class="pm-stat pm-stat-live">
                <span class="pm-stat-value" id="pmNowPlaying">&mdash;</span>
                <span class="pm-stat-label">Ahora suena</span>
            </div>
        </section>

        <%-- Listado de canciones --%>
        <section class="pm-panel">
            <header class="pm-panel-head">
                <h2>Lista de canciones</h2>
                <span class="pm-hint">Pulsa el botón azul para escuchar la canción</span>
            </header>

            <div class="pm-row pm-row-head">
                <span class="pm-h-index">#</span>
                <span class="pm-h-song">Nombre</span>
                <span class="pm-h-path">Ruta</span>
                <span class="pm-h-plays">Reproducciones</span>
                <span class="pm-h-player">Reproducir</span>
            </div>

            <asp:Repeater ID="rptSongs" runat="server">
                <ItemTemplate>
                    <div class="pm-row" data-id='<%#: Eval("ID") %>' data-name='<%#: Eval("SongName") %>'>
                        <span class="pm-index"><%# Container.ItemIndex + 1 %></span>
                        <div class="pm-song">
                            <span class="pm-song-name"><%#: Eval("SongName") %></span>
                            <span class="pm-song-path"><%#: Eval("SongPath") %></span>
                        </div>
                        <span class="pm-path"><%#: Eval("SongPath") %></span>
                        <span class="pm-plays">
                            <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                <path d="M12 3a9 9 0 0 0-9 9v5a3 3 0 0 0 3 3h1v-6H6v-2a6 6 0 0 1 12 0v2h-1v6h1a3 3 0 0 0 3-3v-5a9 9 0 0 0-9-9z" />
                            </svg>
                            <b class="pm-plays-value"><%#: Eval("Plays") %></b>
                        </span>
                        <div class="pm-player">
                            <audio preload="metadata" src='<%#: ResolveSongUrl(Eval("SongPath")) %>'></audio>
                            <button type="button" class="pm-toggle" aria-label="Reproducir">
                                <svg class="pm-ico-play" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M8 5v14l11-7z" />
                                </svg>
                                <svg class="pm-ico-pause" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M6 5h4v14H6zM14 5h4v14h-4z" />
                                </svg>
                            </button>
                            <div class="pm-bar" role="slider" aria-label="Progreso de la canción" tabindex="0">
                                <span class="pm-fill"></span>
                            </div>
                            <span class="pm-time"><b class="pm-current">0:00</b> / <span class="pm-duration">0:00</span></span>
                            <button type="button" class="pm-mute" aria-label="Silenciar">
                                <svg class="pm-ico-sound" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                    <path d="M3 9v6h4l5 4V5L7 9H3zm12.5 3a4.5 4.5 0 0 0-2.5-4v8a4.5 4.5 0 0 0 2.5-4z" />
                                </svg>
                                <svg class="pm-ico-muted" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
                                    <path d="M3 9v6h4l5 4V5L7 9H3z" fill="currentColor" stroke="none" />
                                    <path d="M16 9l5 6M21 9l-5 6" />
                                </svg>
                            </button>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                <div class="pm-empty">
                    <strong>Todavía no hay canciones</strong>
                    Cuando se registren canciones en la base de datos aparecerán en esta lista.
                </div>
            </asp:PlaceHolder>
        </section>
    </div>

    <script type="text/javascript">
        (function () {
            var players = Array.prototype.slice.call(document.querySelectorAll(".pm-player"));
            if (!players.length) {
                return;
            }

            var nowPlaying = document.getElementById("pmNowPlaying");

            function formatTime(seconds) {
                if (!isFinite(seconds) || seconds < 0) {
                    seconds = 0;
                }
                var minutes = Math.floor(seconds / 60);
                var rest = Math.floor(seconds % 60);
                return minutes + ":" + (rest < 10 ? "0" : "") + rest;
            }

            /* Registra la reproducción en la base de datos sin recargar la página. */
            function registerPlay(row) {
                if (!row || row.getAttribute("data-counted") === "1") {
                    return;
                }
                row.setAttribute("data-counted", "1");

                var counter = row.querySelector(".pm-plays-value");
                if (counter) {
                    counter.textContent = (parseInt(counter.textContent, 10) || 0) + 1;
                }

                var id = row.getAttribute("data-id");
                if (window.fetch && id) {
                    fetch(window.location.pathname + "?play=" + encodeURIComponent(id), {
                        credentials: "same-origin",
                        cache: "no-store"
                    });
                }
            }

            function pauseOthers(current) {
                players.forEach(function (player) {
                    if (player === current) {
                        return;
                    }
                    var other = player.querySelector("audio");
                    if (other && !other.paused) {
                        other.pause();
                    }
                });
            }

            players.forEach(function (player) {
                var row = player.closest(".pm-row");
                var audio = player.querySelector("audio");
                var toggle = player.querySelector(".pm-toggle");
                var bar = player.querySelector(".pm-bar");
                var fill = player.querySelector(".pm-fill");
                var current = player.querySelector(".pm-current");
                var duration = player.querySelector(".pm-duration");
                var mute = player.querySelector(".pm-mute");

                if (!audio || !toggle || !bar) {
                    return;
                }

                function paint() {
                    var percent = audio.duration ? (audio.currentTime / audio.duration) * 100 : 0;
                    fill.style.width = percent + "%";
                    current.textContent = formatTime(audio.currentTime);
                }

                function start() {
                    pauseOthers(player);
                    var promise = audio.play();
                    if (promise && promise.catch) {
                        promise.catch(function () { });
                    }
                }

                toggle.addEventListener("click", function () {
                    if (audio.paused) {
                        start();
                    } else {
                        audio.pause();
                    }
                });

                audio.addEventListener("play", function () {
                    player.classList.add("is-playing");
                    if (row) {
                        row.classList.add("is-active");
                        registerPlay(row);
                        if (nowPlaying) {
                            nowPlaying.textContent = row.getAttribute("data-name") || "\u2014";
                        }
                    }
                });

                audio.addEventListener("pause", function () {
                    player.classList.remove("is-playing");
                    if (row) {
                        row.classList.remove("is-active");
                    }
                });

                audio.addEventListener("timeupdate", paint);

                audio.addEventListener("loadedmetadata", function () {
                    duration.textContent = formatTime(audio.duration);
                });

                audio.addEventListener("ended", function () {
                    audio.currentTime = 0;
                    paint();
                    player.classList.remove("is-playing");
                    if (row) {
                        row.classList.remove("is-active");
                    }
                });

                audio.addEventListener("error", function () {
                    player.classList.add("is-unavailable");
                    duration.textContent = "--:--";
                    toggle.disabled = true;
                    toggle.title = "El archivo de esta canción no está disponible";
                });

                bar.addEventListener("click", function (ev) {
                    if (!audio.duration) {
                        return;
                    }
                    var rect = bar.getBoundingClientRect();
                    var ratio = (ev.clientX - rect.left) / rect.width;
                    ratio = Math.max(0, Math.min(1, ratio));
                    audio.currentTime = ratio * audio.duration;
                    paint();
                });

                mute.addEventListener("click", function () {
                    audio.muted = !audio.muted;
                    player.classList.toggle("is-muted", audio.muted);
                });
            });
        })();
    </script>

</asp:Content>
