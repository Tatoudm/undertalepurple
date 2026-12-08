function set_song_ingame(_song, _fadeoutCurrentsong = 0, _fadeIn= 0)
{
     with (Obj_music_manager )
     {
            targetSongAsset = _song; 
			endFadeOutTime = _fadeoutCurrentsong;
            startFadeInTime = _fadeIn;
     }
}