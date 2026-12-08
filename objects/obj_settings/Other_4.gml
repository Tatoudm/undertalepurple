// Conserver la taille de la fenêtre entre les rooms
if !window_get_fullscreen()
{
    window_set_size(window_width, window_height);
    window_center();
}