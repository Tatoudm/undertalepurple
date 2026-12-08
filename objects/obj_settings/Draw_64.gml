if quit_timer > 0
{
    draw_set_font(global.font_main);
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    var _text = "Quitter.";

    if quit_timer >= quit_duration / 3
    {
        _text = "Quitter..";
    }

    if quit_timer >= quit_duration * 2 / 3
    {
        _text = "Quitter...";
    }

    draw_text(8, 8, _text);
}