draw_set_font(font_determination_small)

draw_set_color(hovered ? c_gray : c_dkgray);
draw_rectangle(x - width/2, y - height/2, x + width/2, y + height/2, false);

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, y, label);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(hovered ? c_gray : c_dkgray);
draw_rectangle(x - width/2, y - height/2, x + width/2, y + height/2, false);

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, y, label);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(font_determination)