// Passer l'introduction
if keyboard_check_pressed(ord("Z")) 
|| keyboard_check_pressed(vk_enter)
{
    room_goto(Rm_start_menu);
    exit;
}

// Temps écoulé depuis la dernière frame
var _dt = delta_time / 1000000;

// Animation de l'illustration
story_frame += story_anim_speed * _dt;

// Nombre de frames du sprite
var _frame_count = sprite_get_number(story_sprite);

// Animation en boucle
if story_anim_loop
{
    story_frame = story_frame mod _frame_count;
}
else
{
    story_frame = min(story_frame, _frame_count - 1);
}

switch (story_state)
{
    // PHASE 1 : Apparition de l'illustration
    case "fade_in":

        story_alpha += _dt / fade_in_duration;

        if story_alpha >= 1
        {
            story_alpha = 1;
            if story_pan_duration > 0
{
    story_state = "pan";
}
else
{
    story_state = "writing";
}
        }

        break;

// Travelling vertical
case "pan":

    story_pan_timer += _dt;

    // Attendre avant de commencer le travelling
    if story_pan_timer < story_pan_delay
    {
        break;
    }

    // Progression du travelling
    var _progress = clamp(
        (story_pan_timer - story_pan_delay) / story_pan_duration,
        0,
        1
    );

    story_pan_y = lerp(
        sprite_get_height(story_sprite) - 120,
        0,
        _progress
    );

    if _progress >= 1
    {
        story_state = "writing";
    }

    break;
	
    // PHASE 2 : Écriture progressive du texte
    case "writing":

        // Gestion des points de suspension
if dots_start > 0 && text_progress < dots_start + 2
{
    // Écriture normale avant les points
    if text_progress < dots_start - 1
    {
        text_progress += text_speed * _dt;
        text_progress = min(text_progress, dots_start - 1);
    }

    // Pause avant les points
    else if dots_pause_timer < dots_pause_duration
    {
        dots_pause_timer += _dt;
    }

    // Apparition lente des points
    else
    {
        text_progress += dots_speed * _dt;
        text_progress = min(text_progress, dots_start + 2);
    }
}
else
{
    // Écriture normale
    text_progress += text_speed * _dt;
}

        text_progress = min(
            text_progress,
            string_length(story_text)
        );

        var _current_char = floor(text_progress);

        if _current_char > previous_char
        {
            var _letter = string_char_at(
                story_text,
                _current_char
            );

            if _letter != " " && _letter != "\n"
            {
                var _sound = audio_play_sound(
                    snd_text_intro, 1, false
                );

                audio_sound_pitch(
                    _sound,
                    random_range(0.95, 1.05)
                );
            }

            previous_char = _current_char;
        }

        // Vérifier si le texte est terminé
        if text_progress >= string_length(story_text)
        {
            story_state = "waiting";
        }

        break;


    // PHASE 3 : Attente
    case "waiting":

        wait_timer += _dt;

        if wait_timer >= wait_duration
        {
            story_state = "fade_out";
        }

        break;


    // PHASE 4 : Disparition de la scène
    case "fade_out":

        story_alpha -= _dt / fade_out_duration;

        if story_alpha <= 0
        {
            story_alpha = 0;

            // Passer à la scène suivante
            story_index++;

            if story_index < array_length(story_scenes)
{
    load_scene(story_index);
}
            else
            {
                // Introduction terminée
                room_goto_next();
            }
        }

        break;
}