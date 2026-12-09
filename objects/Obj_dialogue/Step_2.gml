if instance_exists(Obj_dialogue) && keyboard_check_released(vk_enter)
{
can_advance = true
}

if can_advance && keyboard_check_pressed(vk_enter)
{
    // Si le texte est encore en cours d'écriture
    if text_progress < string_length(dialogue)
    {
        text_progress = string_length(dialogue);
		  previous_progress = floor(text_progress);
    }
    else
    {
       
        instance_destroy();
    }
}
