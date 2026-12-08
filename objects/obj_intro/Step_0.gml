// Faire avancer le temps
intro_timer += delta_time / 1000000;

// Apparition progressive
if intro_timer < fade_in
{
    image_alpha = intro_timer / fade_in;
}

// Maintien du logo
else if intro_timer < fade_in + hold_time
{
    image_alpha = 1;
}

// Disparition progressive
else if intro_timer < fade_in + hold_time + fade_out
{
    image_alpha = 1 -
        (intro_timer - fade_in - hold_time) / fade_out;
}

// Accéder au menu principal
else
{
    room_goto_next();
}

// Permettre de passer l'introduction
if keyboard_check_pressed(vk_enter)
|| keyboard_check_pressed(ord("Z"))
{
    room_goto_next();
}