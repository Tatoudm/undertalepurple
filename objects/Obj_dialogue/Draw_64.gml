draw_set_color(c_white);
draw_rectangle(10, 155, 310, 230, false);

draw_set_color(c_black);
draw_rectangle(13, 158, 307, 227, false);

var visible_text = string_copy(dialogue, 1, floor(text_progress));

draw_set_colour(c_white);
draw_set_font(global.font_main);
draw_text(23, 170, visible_text);

