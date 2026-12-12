draw_set_font(font_determination)
var time_text =
    string_format(minutes, 2, 0) + ":" +
    string_format(seconds, 2, 0) + ":" +
    string_format(milliseconds, 2, 0);

draw_set_color(c_white);
draw_set_halign(fa_left);


draw_text(
    global.screen.top_left.x,
    global.screen.top_left.y + 50,
    time_text
);