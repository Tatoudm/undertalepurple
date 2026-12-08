xspd = 0;
yspd = 0;

// Vitesses
walk_spd = 1.5;
run_spd = 2.5;
move_spd = walk_spd;

// Sprites de marche
sprite[RIGHT] = spr_player_right;
sprite[UP] = spr_player_up;
sprite[LEFT] = spr_player_left;
sprite[DOWN] = spr_player_down;

// Sprites de course
sprite_run[RIGHT] = spr_player_run_right;
sprite_run[UP] = spr_player_run_up;
sprite_run[LEFT] = spr_player_run_L;
sprite_run[DOWN] = spr_player_run_down;

// Direction de départ
face = DOWN;
sprite_index = sprite[face];

// Animation de départ
image_speed = 0;
image_index = 0;

// Masque de collision
mask_index = sprite[DOWN];

// Désactivation du lissage des textures
gpu_set_texfilter(false);

image_xscale = 1;
