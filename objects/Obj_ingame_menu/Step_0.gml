// Navigation vers le haut
if keyboard_check_pressed(vk_up) && menu_level == 0
{
    menu_pos = max(menu_pos - 1, 0);
}

// Navigation vers le bas
if keyboard_check_pressed(vk_down) && menu_level == 0
{
    menu_pos = min(menu_pos + 1, array_length(menu_options) - 1);
}

// Ouvrir un sous-menu
if keyboard_check_pressed(vk_enter) && menu_level == 0
{
    menu_level = menu_pos + 1;
}

// Revenir au menu principal
if keyboard_check_pressed(ord("X")) && menu_level > 0
{
    menu_level = 0;
}