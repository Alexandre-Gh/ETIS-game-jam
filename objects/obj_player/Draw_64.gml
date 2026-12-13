draw_set_font(font_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

var tx = global.screen.top_left.x;
var ty = global.screen.top_left.y + 150;

draw_set_color(c_yellow);
draw_text_transformed(tx, ty - 22, "SCORE", 0.65, 0.65, 0);

var score_text = string(global.player.currentScore);

draw_set_color(c_black);
draw_text(tx + 2, ty + 22, score_text);

draw_set_color(c_white);
draw_text(tx, ty + 20, score_text);

draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_color(c_white);




var garbage = clamp(global.player.collectedGarbage, 0, 80);

var garbage_text = "EMPTY";

if (garbage > 79) garbage_text = "Uh Oh...";
else if (garbage >= 60) garbage_text = "ALARMING";
else if (garbage >= 40) garbage_text = "FILTHY";
else if (garbage >= 20) garbage_text = "DIRTY";

var gx = global.screen.top_right.x;
var gy = global.screen.top_right.y + 40;

var tremble = clamp((garbage - 15) / 55, 0, 1);

var tremble_speed = lerp(4, 30, tremble);

var shake_x = sin(current_time / 1000 * tremble_speed * 2.3) 
    * tremble * 4;

var shake_y = cos(current_time / 1000 * tremble_speed * 1.7) 
    * tremble * 3;

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

draw_set_color(c_yellow);
draw_text_transformed(gx, gy - 22, "GARBAGE BAG", 0.65, 0.65, 0);

draw_set_color(c_black);
draw_text(gx + 2 + shake_x, gy + 12 + shake_y, garbage_text);

draw_set_color(c_white);
draw_text(gx + shake_x, gy + 10 + shake_y, garbage_text);

draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_color(c_white);