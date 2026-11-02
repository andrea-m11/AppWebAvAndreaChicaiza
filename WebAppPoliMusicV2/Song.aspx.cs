using System;
using System.Collections.Generic;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAppPoliMusicV2
{
    public partial class Song : System.Web.UI.Page
    {
        string strConnString = ConfigurationManager.ConnectionStrings["BDD_PoliMusicConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Encoding UTF-8 explicito en la respuesta HTTP: evita que los acentos
            // (ó, á, í) y el separador "·" se vean como "Ã³" o "Ã‚·" en el navegador.
            Response.ContentType = "text/html";
            Response.Charset = "utf-8";
            Response.ContentEncoding = System.Text.Encoding.UTF8;

            // La propia pagina tambien funciona como endpoint para contar reproducciones:
            // Song.aspx?play=<idSong> -> responde solo el numero de reproducciones (texto plano).
            if (HandlePlayCounterRequest())
            {
                return;
            }

            if (!Page.IsPostBack)
            {
                if (!LoadLoggedUser())
                {
                    return;
                }
                LoadSongs();
            }
        }

        /// <summary>
        /// Endpoint lightweight dentro de la misma pagina (sustituye al archivo .ashx).
        /// Si la peticion trae el parametro "play" incrementa las reproducciones de la cancion
        /// indicada usando la capa BLL y devuelve unicamente el nuevo total, sin recargar la pagina.
        /// </summary>
        private bool HandlePlayCounterRequest()
        {
            string strIdSong = Request.QueryString["play"];
            if (string.IsNullOrEmpty(strIdSong))
            {
                return false;
            }

            Response.Clear();
            Response.ContentType = "text/plain; charset=utf-8";
            Response.ContentEncoding = System.Text.Encoding.UTF8;
            Response.Cache.SetCacheability(HttpCacheability.NoCache);

            int idSong = 0;
            int intPlays = 0;
            bool blOk = int.TryParse(strIdSong, out idSong) && idSong > 0;

            if (blOk)
            {
                // Solo se cuenta la reproduccion si hay un usuario autenticado en la sesion
                if (Session[Util.Constants.USER] == null)
                {
                    blOk = false;
                }
                else
                {
                    try
                    {
                        intPlays = new BLL.Song(strConnString).IncrementPlays(idSong);
                    }
                    catch (Exception)
                    {
                        blOk = false;
                    }
                }
            }

            if (blOk)
            {
                Response.Write(intPlays.ToString());
            }
            else
            {
                Response.StatusCode = 500;
                Response.Write("0");
            }

            // Response.End() corta el pipeline y evita que se renderice el HTML de la pagina.
            // Se ejecuta fuera del try/catch para no capturar su ThreadAbortException.
            Response.End();
            return true;
        }

        /// <summary>
        /// Muestra en pantalla el nombre del usuario autenticado que está en sesión
        /// </summary>
        private bool LoadLoggedUser()
        {
            Entities.User user = Session[Util.Constants.USER] as Entities.User;

            if (user == null)
            {
                // La sesión expiró: se envía al login para autenticarse otra vez
                FormsAuthentication.SignOut();
                Response.Redirect("~/Login.aspx", true);
                return false;
            }

            lblUserName.Text = Server.HtmlEncode(user.UserName);
            lnkLogout.ToolTip = "Cerrar sesión de " + user.UserName;

            // Avatar: las iniciales siempre se dibujan y la foto se pone encima si existe
            lblInitials.Text = GetInitials(user.UserName);

            string photo = user.Photo;
            if (!string.IsNullOrEmpty(photo))
            {
                spnUserPhoto.Style["background-image"] = "url('" + ResolveUrl(photo) + "')";
            }
            else
            {
                spnUserPhoto.Visible = false;
            }
            return true;
        }

        /// <summary>
        /// Carga la lista de canciones desde la capa BLL (BLL -> DAL -> TBL_SONG)
        /// </summary>
        private void LoadSongs()
        {
            try
            {
                List<Entities.Song> songs = new BLL.Song(strConnString).Read();

                rptSongs.DataSource = songs;
                rptSongs.DataBind();
                pnlSongs.Visible = songs.Count > 0;
                pnlEmpty.Visible = songs.Count == 0;

                int totalPlays = 0;
                foreach (Entities.Song song in songs)
                {
                    totalPlays += song.Plays;
                }
                lblSongCount.Text = songs.Count.ToString();
                lblTotalPlays.Text = totalPlays.ToString();
            }
            catch (Exception ex)
            {
                pnlSongs.Visible = false;
                pnlEmpty.Visible = false;
                lblMessage.Visible = true;
                lblMessage.Text = "No se pudo cargar la lista de canciones: " + Server.HtmlEncode(ex.Message);
            }
        }

        /// <summary>
        /// Convierte la ruta guardada en la base de datos (~/songFiles/x.mp3) en una URL válida para el navegador
        /// </summary>
        protected string GetSongUrl(object path)
        {
            if (path == null || path == DBNull.Value)
            {
                return string.Empty;
            }
            string strPath = path.ToString().Trim().Replace("\\", "/");
            if (strPath.StartsWith("~/"))
            {
                return ResolveUrl(strPath);
            }
            if (strPath.StartsWith("/"))
            {
                return ResolveUrl("~" + strPath);
            }
            return strPath;
        }

        /// <summary>
        /// Codifica el texto que viene de la base de datos antes de pintarlo en el HTML
        /// </summary>
        protected string Encode(object value)
        {
            if (value == null || value == DBNull.Value)
            {
                return string.Empty;
            }
            return Server.HtmlEncode(value.ToString());
        }

        /// <summary>
        /// Iniciales del usuario para el avatar cuando no tiene foto
        /// </summary>
        private string GetInitials(string userName)
        {
            if (string.IsNullOrEmpty(userName))
            {
                return "?";
            }
            string[] parts = userName.Replace(".", " ").Replace("_", " ")
                                        .Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string initials = string.Empty;
            for (int i = 0; i < parts.Length && i < 2; i++)
            {
                initials += parts[i].Substring(0, 1).ToUpper();
            }
            return initials == string.Empty ? "?" : initials;
        }
    }
}
