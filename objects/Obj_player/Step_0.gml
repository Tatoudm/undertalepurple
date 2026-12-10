if instance_exists(Obj_warp) || instance_exists(Obj_dialogue) || instance_exists(Obj_ingame_menu)
{
    xspd = 0;
    yspd = 0;
	image_speed = 0;
	sprite_index = sprite[face];
    exit;
}

if keyboard_check_pressed(ord("C"))
&& !instance_exists(Obj_ingame_menu)
&& !instance_exists(Obj_dialogue)
{
    instance_create_depth(x, y, -9999, Obj_ingame_menu);

    xspd = 0;
    yspd = 0;
    image_speed = 0;

    exit;
}

// Récupération des touches
right_key = keyboard_check(vk_right);
up_key = keyboard_check(vk_up);
left_key = keyboard_check(vk_left);
down_key = keyboard_check(vk_down);
run_key = keyboard_check(vk_shift);


// Gestion du sprint
if run_key
{
    move_spd = run_spd;
}
else
{
    move_spd = walk_spd;
}


// Calcul des vitesses
xspd = (right_key - left_key) * move_spd;
yspd = (down_key - up_key) * move_spd;

// Normalisation du déplacement en diagonale
if xspd != 0 && yspd != 0
{
    xspd *= sqrt(0.5);
    yspd *= sqrt(0.5);
}


// Direction du personnage
if yspd == 0
{
    if xspd > 0 { face = RIGHT; }
    if xspd < 0 { face = LEFT; }
}

if xspd == 0
{
    if yspd > 0 { face = DOWN; }
    if yspd < 0 { face = UP; }
}


// Collisions horizontales
if place_meeting(x + xspd, y, Obj_solid)
{
    xspd = 0;
}

x += xspd;


// Collisions verticales
if place_meeting(x, y + yspd, Obj_solid)
{
    yspd = 0;
}

y += yspd;


// Gestion des animations
image_xscale = 1;

if xspd == 0 && yspd == 0
{
    // Personnage immobile
    sprite_index = sprite[face];
    image_speed = 0;
    image_index = 0;
}
else
{
    image_speed = 1;

    if run_key
    {
        // Animation de course
        sprite_index = sprite_run[face];
    }
    else
    {
        // Animation de marche
        sprite_index = sprite[face];
    }
}



interact_key = keyboard_check_pressed(vk_enter);

if interact_key && !instance_exists(Obj_dialogue)
{
    // Interaction vers le haut
    var npc = instance_place(x, y - 8, Obj_npc);

    if npc != noone && face == UP
    {
        var inst = instance_create_depth(x, y, -9999, Obj_dialogue);
        inst.dialogue = npc.dialogue;
        inst.dialogue_sound = npc.dialogue_sound;
        inst.portrait = npc.portrait;
        inst.choices = npc.choices;
        inst.choices_dialogue = npc.choices_dialogue;
        inst.choices_portrait = npc.choices_portrait;
    }

    // Interaction vers le bas
    npc = instance_place(x, y + 8, Obj_npc);

    if npc != noone && face == DOWN
    {
        var inst = instance_create_depth(x, y, -9999, Obj_dialogue);
        inst.dialogue = npc.dialogue;
        inst.dialogue_sound = npc.dialogue_sound;
        inst.portrait = npc.portrait;
        inst.choices = npc.choices;
        inst.choices_dialogue = npc.choices_dialogue;
        inst.choices_portrait = npc.choices_portrait;
    }

    // Interaction vers la droite
    npc = instance_place(x + 8, y, Obj_npc);

    if npc != noone && face == RIGHT
    {
        var inst = instance_create_depth(x, y, -9999, Obj_dialogue);
        inst.dialogue = npc.dialogue;
        inst.dialogue_sound = npc.dialogue_sound;
        inst.portrait = npc.portrait;
        inst.choices = npc.choices;
        inst.choices_dialogue = npc.choices_dialogue;
        inst.choices_portrait = npc.choices_portrait;
    }

    // Interaction vers la gauche
    npc = instance_place(x - 8, y, Obj_npc);

    if npc != noone && face == LEFT
    {
        var inst = instance_create_depth(x, y, -9999, Obj_dialogue);
        inst.dialogue = npc.dialogue;
        inst.dialogue_sound = npc.dialogue_sound;
        inst.portrait = npc.portrait;
        inst.choices = npc.choices;
        inst.choices_dialogue = npc.choices_dialogue;
        inst.choices_portrait = npc.choices_portrait;
    }
}



