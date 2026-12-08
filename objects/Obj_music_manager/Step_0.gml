var _finalVol = global.musicVolume*global.masterVolume;

// Jouer le song d'après
if songAsset != targetSongAsset
{
	//dire au son d'avant de fade out
	if audio_is_playing( songInstance )
	{
	
	
	array_push(fadeOutInstances, songInstance);
	//ajoute le volume de départ du songInstance
	array_push (fadeOutInstVol, fadeInINstVol );
	
	array_push(fadeOutInstTime, endFadeOutTime );
	
	
	// reset le songINstance et la variable songasset
	songInstance = noone;
	songAsset = noone;
	}

//joue la musique
if array_length( fadeOutInstances) == 0
{
if audio_exists( targetSongAsset )
{
songInstance = audio_play_sound( targetSongAsset, 4, true );

// Lancer la musique a un volume de 0
audio_sound_gain( songInstance, 0, 0 ); 
fadeInINstVol = 0;
}

//définir le Song_asset pour qu'il corresponde au targetSongAsset
songAsset = targetSongAsset;

}
}

//Control du volume
//Main song volume
if audio_is_playing (songInstance)
{

//faire un fade in
if startFadeInTime > 0
{
if fadeInINstVol < 1 { fadeInINstVol += 1/startFadeInTime; } else fadeInINstVol = 1;

}
// Ca démarre immédiatement la musique si le temps de fade in est à 0

else
{
fadeInINstVol = 1;
}



// Actually set the gain
audio_sound_gain(songInstance, fadeInINstVol*_finalVol, 0 );


}

//fading out la musique

for (var i = 0; i < array_length(fadeOutInstances); i++ )
{
     //fade le volume
     if fadeOutInstTime[i] > 0
	 {
	  if fadeOutInstVol[i]> 0 {fadeOutInstVol[i] -= 1/fadeOutInstTime[i]; };
	 }
     //met immédiatement le volume a 0
     else
	 {
	 fadeOutInstVol[i] = 0;
	
	 }

     //Actually set the gain
	 audio_sound_gain(fadeOutInstances[i], fadeOutInstVol[i]*_finalVol, 0)


     //stop la musique quand son volume est a 0
	 if fadeOutInstVol[i] <= 0
	 {
	 //stop la musique
	 if audio_is_playing(fadeOutInstances[i] )   { audio_stop_sound(fadeOutInstances[i] ); }; 
	//remove it from the array
	array_delete(fadeOutInstances, i, 1 );
	array_delete(fadeOutInstVol, i, 1 );
	array_delete(fadeOutInstTime, i, 1);
	i--;
	
	
	}
	
}
