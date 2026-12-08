// Pour controler le Volume global de la musique
global.musicVolume = 0.80;
global.masterVolume = 0.80;



// Information et paramètre pour la musique qui est en train d'être jouer
songInstance = noone;
songAsset = noone;
targetSongAsset = noone;
endFadeOutTime = 0; // le nombre de frame pour faire baission le son jusqu'à 0
startFadeInTime = 0; // l'inverse mais pour le son d'après
fadeInINstVol = 1; // le volume de l'instance


//Pour fade out la musique et stopper
fadeOutInstances = array_create(0); // La musique qu'on veut fade_out
fadeOutInstVol = array_create(0); // Le volume de chaque instance
fadeOutInstTime = array_create(0); // A quel vitesse le fade out va se faire

