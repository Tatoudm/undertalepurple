// Gestion du plein écran
if keyboard_check_pressed(vk_f4)
{
    window_set_fullscreen(!window_get_fullscreen());
}

// Forcer la résolution native du jeu
if surface_exists(application_surface)
{
    var sw = room_width;
    var sh = room_height;

    if view_enabled && view_visible[0]
    {
        sw = camera_get_view_width(view_camera[0]);
        sh = camera_get_view_height(view_camera[0]);
    }

    if surface_get_width(application_surface) != sw
    || surface_get_height(application_surface) != sh
    {
        surface_resize(application_surface, sw, sh);
    }
}




// Quitter le jeu en maintenant Escape

if keyboard_check(vk_escape)
{
    quit_timer += delta_time / 1000000;

    if quit_timer >= quit_duration
    {
        game_end();
    }
}
else
{
    quit_timer = 0;
}