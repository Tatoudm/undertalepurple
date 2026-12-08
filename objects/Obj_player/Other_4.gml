gpu_set_texfilter(false);

// Activer la caméra
view_enabled = true;
view_visible[0] = true;

// Configurer la caméra
camera_set_view_size(view_camera[0], 320, 240);

// Configurer le viewport
view_xport[0] = 0;
view_yport[0] = 0;
view_wport[0] = 320;
view_hport[0] = 240;




if global.warp_active
{
    x = global.warp_x;
    y = global.warp_y;
    face = global.warp_face;
	sprite_index = sprite[face]; 

    global.warp_active = false;
}