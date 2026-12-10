// INITIALISATION DE LA POLICE

// Caractères français supplémentaires
var _accents = "àâäéèêëîïôöùûüçÿœæ";

// Nombre de caractères originaux
var _count = sprite_get_number(spr_main_font)
             - string_length(_accents);

// Construire la liste des caractères
var _characters = "";

for (var i = 0; i < _count; i++)
{
    _characters += chr(32 + i);
}

// Ajouter les caractères français
_characters += _accents;

// Créer la police
global.font_main = font_add_sprite_ext(
    spr_main_font,
    _characters,
    true,
    1
);


// PARAMÈTRES D'AFFICHAGE

// Désactiver l'affichage automatique
// de la surface du jeu
application_surface_draw_enable(false);

// Désactiver le lissage
gpu_set_texfilter(false);

// Dimensions de la fenêtre
window_width = 640;
window_height = 480;

// Appliquer les dimensions
if !window_get_fullscreen()
{
    window_set_size(window_width, window_height);
    window_center();
}


// FERMETURE DU JEU

quit_timer = 0;
quit_duration = 0.5;

// Désactiver l'affichage automatique
// de la surface du jeu
application_surface_draw_enable(false);

// Désactiver le lissage
gpu_set_texfilter(false);

// Dimensions de la fenêtre
window_width = 640;
window_height = 480;

// Appliquer les dimensions
if !window_get_fullscreen()
{
    window_set_size(window_width, window_height);
    window_center();
}





global.warp_active = false;
global.warp_x = 0;
global.warp_y = 0;



global.warp_face = 0; 





// variable pour les statistiques du joueur
global.hp = 20
global.max_hp = 20
global.lv = 1
global.exp = 0
global.atk = 10
global.def = 10
global.gold = 0
global.exp_thresholds = [
0,
10,
30,
70,
120,
200,
300,
500,
800,
1200,
1700,
2500,
3500,
5000,
7000,
10000,
15000,
25000,
50000,
99999

];