// Liste des scènes
story_scenes = [
    {
        sprite: spr_story_01,
        text: "Jadis, les HUMAINS et les\nMonstres régnaient sur le\nmonde. ",
        speed: 20,
        wait: 2,
        fade_in: 0.75,
        fade_out: 0.75,
        anim_speed: 0,
        anim_loop: false
    },
    {
        sprite: spr_story_02,
        text: "Un jour, une guerre éclata\nentre les deux races.",
        speed: 20,
        wait: 2,
        fade_in: 0.75,
        fade_out: 0.75,
        anim_speed: 6,
        anim_loop: false
    },
	
	{
    sprite: spr_story_03,
    text: "Après une longue bataille,\nles humains fûrent victorieux.",
    speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_04,
    text: "Avec un sortilège, ils\nscellèrent les monstres sous\nterre.",
    speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_05,
    text: "Maintes années passèrent...",
    speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_06,
    text: "Mt. Ebott...",
    speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	
{
    sprite: spr_story_07,
    text: "On raconte que ceux qui\nescaladent cette montagne ne\nreviennent jamais.",
    speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_08,
    text:"",
	speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_09,
    text:"",
	speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },

{
    sprite: spr_story_10,
    text:"",
	speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false
    },
	
	{
    sprite: spr_story_end,
    text:"",
	speed: 20,
    wait: 2,
    fade_in: 0.75,
    fade_out: 0.75,
    anim_speed: 0,
    anim_loop: false,
    pan_delay: 8,
pan_duration: 5
    },


];

// Fonction permettant de charger une scène
load_scene = function(_index)
{
    var _scene = story_scenes[_index];

    story_sprite = _scene.sprite;
    story_text = _scene.text;
	// Gestion des points de suspension
dots_start = string_pos("...", story_text);

dots_pause_timer = 0;
dots_pause_duration = 1.5;
dots_speed = 2;
    text_speed = _scene.speed;
    wait_duration = _scene.wait;
    fade_in_duration = _scene.fade_in;
    fade_out_duration = _scene.fade_out;

    // Paramètres de l'animation
    story_anim_speed = _scene.anim_speed;
    story_anim_loop = _scene.anim_loop;
    story_frame = 0;

    // Gestion du travelling
story_pan_duration = 0;
story_pan_timer = 0;
story_pan_delay = 0;
story_pan_y = 0;

// Vérifier si la scène possède un travelling
if struct_exists(_scene, "pan_duration")
{
    story_pan_duration = _scene.pan_duration;
    story_pan_y = sprite_get_height(story_sprite) - 120;
}

if struct_exists(_scene, "pan_delay")
{
    story_pan_delay = _scene.pan_delay;
}
    // Réinitialisation
    text_progress = 0;
    previous_char = 0;
    wait_timer = 0;
    story_alpha = 0;
    story_state = "fade_in";
};

// Charger la première scène
story_index = 0;
load_scene(story_index);