var cam = view_camera[0];

var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);

// Position d'affichage du personnage
var player_x = round(x);
var player_y = round(y);

// Prendre en compte l'origine du sprite
player_x += sprite_get_width(sprite_index) / 2
          - sprite_get_xoffset(sprite_index);

player_y += sprite_get_height(sprite_index) / 2
          - sprite_get_yoffset(sprite_index);

// Centrer la caméra
var cam_x = player_x - cam_w / 2;
var cam_y = player_y - cam_h / 2;

// Limiter la caméra aux bords de la room
cam_x = clamp(cam_x, 0, max(0, room_width - cam_w));
cam_y = clamp(cam_y, 0, max(0, room_height - cam_h));

// Arrondir après avoir appliqué les limites
camera_set_view_pos(cam, round(cam_x), round(cam_y));


if keyboard_check_pressed(vk_f8)
{
    show_debug_message("Room : " + string(room_width) 
        + " x " + string(room_height));

    show_debug_message("Camera : " + string(cam_w) 
        + " x " + string(cam_h));

    show_debug_message("Camera X : " + string(cam_x));
    show_debug_message("Camera Y : " + string(cam_y));

    show_debug_message("Surface : " 
        + string(surface_get_width(application_surface))
        + " x " 
        + string(surface_get_height(application_surface)));
}

// ça permet de faire passer le personnage en dessous de la couche d'un obj
depth = -bbox_bottom