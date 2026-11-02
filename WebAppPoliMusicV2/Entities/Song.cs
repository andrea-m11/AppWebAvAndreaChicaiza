using System;
using System.Collections.Generic;
using System.Web;

namespace WebAppPoliMusicV2.Entities
{
    // Clase poco -> .net - solo getters y setters
    // Mapea la tabla [TBL_SONG]: ID_SONG, SONG_NAME, SONG_PATH, PLAYS
    public class Song
    {
        // Constructores
        public Song()
        {
        }

        public Song(int id, string name, string path, int plays)
        {
            ID = id;
            Name = name;
            Path = path;
            Plays = plays;
        }

        //Propiedades en .net
        public int ID { get; set; }          // ID_SONG
        public string Name { get; set; }     // SONG_NAME
        public string Path { get; set; }     // SONG_PATH
        public int Plays { get; set; }       // PLAYS
    }
}
