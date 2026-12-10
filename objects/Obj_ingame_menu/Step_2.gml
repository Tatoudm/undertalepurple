// Autoriser la fermeture du menu
if !keyboard_check(ord("C"))
{
    can_close = true;
}

// Fermer le menu
if can_close && keyboard_check_pressed(ord("C"))
{
    instance_destroy();
}