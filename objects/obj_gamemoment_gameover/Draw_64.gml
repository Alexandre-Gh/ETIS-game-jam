if (!display) {
    return;
}

draw_set_font(font_determination);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Room center
var cx = room_width;
var cy = room_height;

// GAME OVER shadow
draw_set_color(c_black);
draw_text_transformed(cx + 4, cy - 31, "GAME OVER", 2, 2, 0);

// GAME OVER
draw_set_color(c_white);
draw_text_transformed(cx, cy - 35, "GAME OVER", 2, 2, 0);

// Restart shadow
draw_set_color(c_black);
draw_text_transformed(cx + 2, cy + 64, "Press \"R\" to restart", 0.8, 0.8, 0);

// Restart text
draw_set_color(c_yellow);
draw_text_transformed(cx, cy + 62, "Press \"R\" to restart", 0.8, 0.8, 0);

// Reset drawing settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);