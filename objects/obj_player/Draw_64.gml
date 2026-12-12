draw_set_font(font_determination)
var time_text =
	" SCORE: " + string(global.player.currentScore);

draw_set_color(c_white);
draw_set_halign(fa_left);

draw_text(
    global.screen.top_left.x,
    global.screen.top_left.y + 100,
    time_text
);