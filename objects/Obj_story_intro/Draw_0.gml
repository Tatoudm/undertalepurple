// Illustration avec travelling
if story_pan_duration > 0
{
    draw_sprite_part_ext(
        story_sprite,
        floor(story_frame),
        0,
        round(story_pan_y),
        240,
        120,
        40,
        16,
        1,
        1,
        c_white,
        story_alpha
    );
}

// Illustration classique
else
{
    draw_sprite_ext(
        story_sprite,
        floor(story_frame),
        40,
        16,
        1,
        1,
        0,
        c_white,
        story_alpha
    );
}
;

// Paramètres du texte
draw_set_font(global.font_main);
draw_set_color(c_white);
draw_set_alpha(story_alpha);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Récupérer les caractères révélés
var _visible_text = string_copy(
    story_text,
    1,
    floor(text_progress)
);

// Afficher le texte
draw_text_ext(59, 150, _visible_text, 20, -1);

// Réinitialiser l'opacité
draw_set_alpha(1);