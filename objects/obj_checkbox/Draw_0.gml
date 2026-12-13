draw_set_font(font_determination_small)

draw_set_color(hovered ? c_gray : c_dkgray);
draw_rectangle(x, y, x + size, y + size, false);

draw_set_color(c_white);
draw_rectangle(x, y, x + size, y + size, true);

if (checked) {
    var _m = 7;
    draw_line_width(x + _m, y + size/2, x + size/2 - 2, y + size - _m, 3);
    draw_line_width(x + size/2 - 2, y + size - _m, x + size - _m, y + _m, 3);
}

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_text(x + size + 10, y + size/2, label);
draw_set_valign(fa_top);

draw_set_font(font_determination)