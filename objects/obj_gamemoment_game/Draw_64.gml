if (game_over)
{
    draw_set_color(c_red);
    draw_set_alpha(0.20);

    draw_rectangle(
        0, 0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );
	

    draw_set_alpha(1);
    draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	
	if (time_over) {
		draw_set_color(c_black);
		draw_text_transformed(global.screen.center.x, global.screen.center.y, "TIME'S UP !", 2, 2, 0);

		draw_set_color(c_white);
		draw_text_transformed(global.screen.center.x + 2, global.screen.center.y + 2 - 35, "TIME'S UP !", 2, 2, 0);
	}
	
	draw_set_alpha(1);
    draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}