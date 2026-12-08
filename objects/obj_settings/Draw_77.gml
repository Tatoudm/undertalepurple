if surface_exists(application_surface)
{
    var sw = surface_get_width(application_surface);
    var sh = surface_get_height(application_surface);

    var ww = window_get_width();
    var wh = window_get_height();

    var zoom = max(1, floor(min(ww / sw, wh / sh)));

    var dw = sw * zoom;
    var dh = sh * zoom;

    var dx = floor((ww - dw) / 2);
    var dy = floor((wh - dh) / 2);

    draw_clear(c_black);
    gpu_set_texfilter(false);

    gpu_set_blendenable(false);

    draw_surface_ext(
        application_surface,
        dx, dy,
        zoom, zoom,
        0, c_white, 1
    );

    gpu_set_blendenable(true);
	
	draw_set_color(c_white);
}