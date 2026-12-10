draw_set_color(c_white);
draw_rectangle(10, 155, 310, 230, false);

draw_set_color(c_black);
draw_rectangle(13, 158, 307, 227, false);

var visible_text = string_copy(dialogue[page], 1, floor(text_progress));

draw_set_colour(c_white);
draw_set_font(global.font_main);


var text_x = 23;
var text_width = 274;


if page < array_length(portrait)

{
    if portrait[page] != noone
    {
        var portrait_frame = 0;

        if text_progress < string_length(dialogue[page])
        {
            portrait_frame = floor(text_progress / 4)
                mod sprite_get_number(portrait[page]);
        }

        draw_sprite_ext(portrait[page], portrait_frame, 23, 170, 0.5, 0.5, 0, c_white, 1);
        text_x = 23 + (sprite_get_width(portrait[page]) * 0.5) + 10;
        text_width = 297 - text_x;
    }
}
show_debug_message(text_x);
draw_text_ext(text_x, 170, visible_text, 16, text_width);


if choice_active

{
draw_text(90, 205, choices[0])
draw_text(210, 205, choices[1])
}

if choice_active
{
    if keyboard_check_pressed(vk_left)
    {
        choice_pos = 0;
    }

    if keyboard_check_pressed(vk_right)
    {
        choice_pos = 1;
    }
}

if choice_active
{
    draw_text(90, 205, choices[0]);
    draw_text(210, 205, choices[1]);

    if choice_pos == 0
    {
        draw_sprite_ext(Spr_Soul_purple, 0, 77, 208, 0.5, 0.5, 0, c_white, 1);
    }

    if choice_pos == 1
    {
        
		draw_sprite_ext(Spr_Soul_purple, 0, 197, 208, 0.5, 0.5, 0, c_white, 1);
    }
}