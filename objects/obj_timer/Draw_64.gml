draw_set_font(font_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

var tx = global.screen.top_left.x;
var ty = global.screen.top_left.y + 50;

// Small label
draw_set_color(c_yellow);
draw_text_transformed(tx, ty - 22, "TIME REMAINING", 0.65, 0.65, 0);

// Timer formatting
var min_text = (minutes < 10 ? "0" : "") + string(minutes);
var sec_text = (seconds < 10 ? "0" : "") + string(seconds);
var cs = floor(milliseconds / 10);
var ms_text = (cs < 10 ? "0" : "") + string(cs);

var time_text = min_text + ":" + sec_text + ":" + ms_text;

// Determine timer color
var timerColor = c_white;

if (global.pendingTimeBonus > 0)
{
    timerColor = c_lime; // Increasing
}
else if (global.currentTimer < 30000)
{
    timerColor = c_red; // Below 30 seconds
}

// Timer shadow
draw_set_color(c_black);
draw_text(tx + 2, ty + 22, time_text);

// Main timer
draw_set_color(timerColor);
draw_text(tx, ty + 20, time_text);

// Reset
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_color(c_white);