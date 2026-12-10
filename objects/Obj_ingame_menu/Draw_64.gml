// ====================================
// CADRES DU MENU PRINCIPAL
// ====================================

draw_set_colour(c_white);

draw_rectangle(10, 12, 95, 86, false);
draw_rectangle(10, 98, 95, 176, false);

draw_set_colour(c_black);

draw_rectangle(13, 15, 92, 83, false);
draw_rectangle(13, 101, 92, 173, false);


// ====================================
// STATISTIQUES PRINCIPALES
// ====================================

draw_set_colour(c_white);
draw_set_font(global.font_main);

draw_text(20, 20, "Humain");
draw_text(20, 36, "LV " + string(global.lv));
draw_text(20, 52, "HP " + string(global.hp) + "/" + string(global.max_hp));
draw_text(20, 68, "Gold " + string(global.gold));


// ====================================
// OPTIONS DU MENU
// ====================================

draw_text(35, 110, menu_options[0]);
draw_text(35, 132, menu_options[1]);
draw_text(35, 154, menu_options[2]);


// ====================================
// AME VIOLETTE
// ====================================

var soul_y = 110 + (menu_pos * 22);

draw_sprite(Spr_Soul_purple, 0, 17, soul_y);


// ====================================
// SOUS-MENU STAT
// ====================================

if menu_level == 2
{
    // Cadre
    draw_set_colour(c_white);
    draw_rectangle(105, 12, 310, 220, false);

    draw_set_colour(c_black);
    draw_rectangle(108, 15, 307, 217, false);

    // Statistiques
    draw_set_colour(c_white);
    draw_set_font(global.font_main);

    draw_text(120, 25, "Humain");
    draw_text(120, 50, "LV " + string(global.lv));
    draw_text(120, 66, "HP " + string(global.hp) + "/" + string(global.max_hp));

    draw_text(120, 92, "ATK " + string(global.atk));
    draw_text(120, 108, "DEF " + string(global.def));

    draw_text(220, 92, "EXP " + string(global.exp));

    draw_text(120, 182, "GOLD " + string(global.gold));

    // Calcul de l'expérience restante
    var next_exp = 0;

    if global.lv < 20
    {
        next_exp = global.exp_thresholds[global.lv] - global.exp;
    }

    draw_text(220, 108, "NEXT " + string(next_exp));
}