// Sélectionner la musique selon la Room

if room == rm_intro
{
    set_song_ingame(noone, 0, 0);
}

if room == Rm_story_intro
{
    set_song_ingame(Sng_Once_Upon_A_Curious_Time, 0, 0);
}

if room == Rm_start_menu
{
    set_song_ingame(Sng_Start_Menu, 5, 0);
}

<<<<<<< HEAD
if room == Rm_starting_fall
{
    set_song_ingame(noone, 0, 0);
}


=======
>>>>>>> b6465c0ea058f6d4324d5aec2b64293b8e5b92fd
if room == Rm_test
{
    set_song_ingame(Sng_Game_Over, 0, 0);
}
