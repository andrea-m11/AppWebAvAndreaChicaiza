using System;
using System.Collections.Generic;
using System.Data;
using System.Web;

namespace WebAppPoliMusicV2.BLL
{
    public class Song
    {
        private string strConnectionString;

        public Song(string strConnString)
        {
            strConnectionString = strConnString;
        }

        public int Save(Entities.Song song)
        {
            return new DAL.Song(strConnectionString).Save(song);
        }

        /// <summary>
        /// Devuelve la lista de canciones ya convertida a entidades (List&lt;Entities.Song&gt;)
        /// </summary>
        public List<Entities.Song> Read()
        {
            return MapSongs(new DAL.Song(strConnectionString).Read());
        }

        public Entities.Song ReadById(int idSong)
        {
            DataTable dtSong = new DAL.Song(strConnectionString).ReadById(idSong);
            if (dtSong == null || dtSong.Rows.Count == 0)
            {
                return null;
            }
            return MapSong(dtSong.Rows[0]);
        }

        public int Update(Entities.Song song)
        {
            return new DAL.Song(strConnectionString).Update(song);
        }

        public int Delete(int idSong)
        {
            return new DAL.Song(strConnectionString).Delete(idSong);
        }

        public int IncrementPlays(int idSong)
        {
            return new DAL.Song(strConnectionString).IncrementPlays(idSong);
        }

        public int CheckExistSong(string songName)
        {
            return new DAL.Song(strConnectionString).CheckExistSong(songName);
        }

        /// <summary>
        /// Validaciones de negocio antes de guardar/actualizar una canción
        /// </summary>
        public string Validations(Entities.Song song)
        {
            if (song == null)
            {
                return "The song is required!";
            }
            if (string.IsNullOrEmpty(song.Name) || song.Name.Trim() == string.Empty)
            {
                return "Song name is required!";
            }
            if (song.Name.Length > 50)
            {
                return "Song name can not be longer than 50 characters!";
            }
            if (string.IsNullOrEmpty(song.Path) || song.Path.Trim() == string.Empty)
            {
                return "Song path is required!";
            }
            if (song.Path.Length > 255)
            {
                return "Song path can not be longer than 255 characters!";
            }
            if (song.Plays < 0)
            {
                return "Plays can not be a negative number!";
            }
            return string.Empty;
        }

        /// <summary>
        /// Valida que no exista otra canción con el mismo nombre (ignora la propia canción al actualizar)
        /// </summary>
        public string ValidationsDuplicated(Entities.Song song)
        {
            int idSong = CheckExistSong(song.Name.Trim());
            if (idSong != 0 && idSong != song.ID)
            {
                return "There is already a song with that name!";
            }
            return string.Empty;
        }

        #region Mapeo DataTable -> Entidades
        private List<Entities.Song> MapSongs(DataTable dtSong)
        {
            List<Entities.Song> songs = new List<Entities.Song>();
            if (dtSong == null)
            {
                return songs;
            }
            foreach (DataRow row in dtSong.Rows)
            {
                songs.Add(MapSong(row));
            }
            return songs;
        }

        private Entities.Song MapSong(DataRow row)
        {
            Entities.Song song = new Entities.Song();
            song.ID = Convert.ToInt32(row["ID_SONG"]);
            song.Name = row["SONG_NAME"].ToString();
            song.Path = row["SONG_PATH"].ToString();
            song.Plays = row.IsNull("PLAYS") ? 0 : Convert.ToInt32(row["PLAYS"]);
            return song;
        }
        #endregion
    }
}
