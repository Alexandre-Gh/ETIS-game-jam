draw_set_font(font_determination_small)

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_text(x, y - knob_radius - 4, label + ": " + string(round(value * 100)) + "%");
draw_set_valign(fa_top);

draw_set_color(c_dkgray);
draw_rectangle(x, y - 4, x + width, y + 4, false);

draw_set_color(c_white);
draw_rectangle(x, y - 4, x + width * value, y + 4, false);

draw_set_color((hovered || dragging) ? c_white : c_ltgray);
draw_circle(x + width * value, y, knob_radius, false);

draw_set_font(font_determination)