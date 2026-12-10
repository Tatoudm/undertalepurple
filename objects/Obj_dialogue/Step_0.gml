// Écriture progressive du texte
text_progress += text_speed * (delta_time / 1000000);
text_progress = min(text_progress, string_length(dialogue[page]));

// Son de dialogue
if floor(text_progress) > previous_progress
{
    var character = string_char_at(dialogue[page], floor(text_progress));
	
	if page < array_length(dialogue_sound)
	{
	if dialogue_sound[page] != noone && character != " " && character != "\n"
	
{
    audio_play_sound(dialogue_sound[page], 1, false);
}
	}	
    previous_progress = floor(text_progress);
}

page_count = array_length(dialogue);

if page == page_count - 1
&& text_progress >= string_length(dialogue[page])
&& array_length(choices) > 0
{
    choice_active = true;
}

