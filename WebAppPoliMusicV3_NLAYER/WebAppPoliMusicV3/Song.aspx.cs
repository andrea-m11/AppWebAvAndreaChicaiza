using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV3
{
    public partial class Song : System.Web.UI.Page
    {
        string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        private EntityLayer.PoliMusicV3.User currentUser;
        private List<EntityLayer.PoliMusicV3.Song> songs;

        protected void Page_Load(object sender, EventArgs e)
        {
            currentUser = Session[EntityLayer.PoliMusicV3.Util.Constants.USER] as EntityLayer.PoliMusicV3.User;

            /* El reproductor avisa aquí (sin recargar la página) que una canción empezó a sonar. */
            if (Request.QueryString["play"] != null)
            {
                RegisterPlay(Request.QueryString["play"]);
                Response.StatusCode = 204;
                Response.SuppressContent = true;
                return;
            }

            if (currentUser == null)
            {
                Response.Redirect("~/Login", true);
                return;
            }

            if (!IsPostBack)
            {
                LoadSongs();
            }
        }

        /// <summary>
        /// Nombre del usuario autenticado que se muestra en el encabezado.
        /// </summary>
        protected string UserDisplayName
        {
            get { return currentUser == null ? "Invitado" : currentUser.UserName; }
        }

        /// <summary>
        /// Inicial que se dibuja dentro del avatar del encabezado.
        /// </summary>
        protected string UserInitial
        {
            get
            {
                if (currentUser == null || string.IsNullOrEmpty(currentUser.UserName))
                {
                    return "?";
                }
                return currentUser.UserName.Substring(0, 1);
            }
        }

        protected int SongCount
        {
            get { return songs == null ? 0 : songs.Count; }
        }

        protected int TotalPlays
        {
            get
            {
                int total = 0;
                if (songs != null)
                {
                    foreach (EntityLayer.PoliMusicV3.Song song in songs)
                    {
                        total += song.Plays;
                    }
                }
                return total;
            }
        }

        /// <summary>
        /// Trae las canciones desde la BLL y arma la lista de entidades que consume el Repeater.
        /// </summary>
        private void LoadSongs()
        {
            DataTable dtSongs = new BLL.PoliMusicV3.Song(strConnString).Read();
            songs = new List<EntityLayer.PoliMusicV3.Song>();

            if (dtSongs != null)
            {
                foreach (DataRow row in dtSongs.Rows)
                {
                    songs.Add(new EntityLayer.PoliMusicV3.Song(
                        Convert.ToInt32(row["ID_SONG"]),
                        row["SONG_NAME"].ToString(),
                        row["SONG_PATH"].ToString(),
                        row["PLAYS"] == DBNull.Value ? 0 : Convert.ToInt32(row["PLAYS"])));
                }
            }

            rptSongs.DataSource = songs;
            rptSongs.DataBind();
            phEmpty.Visible = songs.Count == 0;
        }

        /// <summary>
        /// Suma una reproducción a la canción indicada.
        /// </summary>
        private void RegisterPlay(string idSong)
        {
            int id;
            if (currentUser == null || !int.TryParse(idSong, out id))
            {
                return;
            }
            new BLL.PoliMusicV3.Song(strConnString).IncrementPlays(id);
        }

        /// <summary>
        /// Convierte la ruta guardada en la base de datos ("~/songFiles/...") en una URL válida.
        /// </summary>
        protected string ResolveSongUrl(object songPath)
        {
            string path = Convert.ToString(songPath);
            if (string.IsNullOrEmpty(path))
            {
                return string.Empty;
            }
            if (path.StartsWith("../"))
            {
                path = "~/" + path.Substring(3);
            }
            return ResolveUrl(path);
        }
    }

}
