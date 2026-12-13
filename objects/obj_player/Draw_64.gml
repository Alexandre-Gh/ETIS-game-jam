draw_set_font(font_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

var tx = global.screen.top_left.x;
var ty = global.screen.top_left.y + 150;

// Small label
draw_set_color(c_yellow);
draw_text_transformed(tx, ty - 22, "SCORE", 0.65, 0.65, 0);

var score_text = string(global.player.currentScore);

// Timer shadow
draw_set_color(c_black);
draw_text(tx + 2, ty + 22, score_text);

// Main timer
draw_set_color(c_white);
draw_text(tx, ty + 20, score_text);

// Reset
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_color(c_white);