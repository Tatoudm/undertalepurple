// Écriture progressive du texte
text_progress += text_speed * (delta_time / 1000000);
text_progress = min(text_progress, string_length(dialogue));

// Son de dialogue
if floor(text_progress) > previous_progress
{
    if dialogue_sound != noone
    {
        audio_play_sound(dialogue_sound, 1, false);
    }

    previous_progress = floor(text_progress);
}