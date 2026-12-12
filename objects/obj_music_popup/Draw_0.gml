var appear = clamp((room_speed * 4 - life) / slide_time, 0, 1);
var disappear = clamp(life / slide_time, 0, 1);

var t = min(appear, disappear);
t = t * t * (3 - 2 * t);

draw_set_font(font_kirby_ssu);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

var icon = spr_note;

var icon_scale = 0.5;
var icon_w = sprite_get_width(icon) * icon_scale;
var icon_h = sprite_get_height(icon) * icon_scale;

var pad = 4;
var gap = 5;

var text_w = string_width(text);
var text_h = string_height(text);

var bar_h = max(icon_h, text_h) + pad * 2;
var bar_w = icon_w + gap + text_w + pad * 2;

var cam_x = camera_get_view_x(view_camera[0]);
var cam_y = camera_get_view_y(view_camera[0]);

var shown_x = cam_x + 6;
var shown_y = cam_y + camera_get_view_height(view_camera[0]) - bar_h - 6;

var hidden_y = shown_y + bar_h + 12;

x = shown_x;
y = lerp(hidden_y, shown_y, t);

//background
draw_set_alpha(0.55 * t);
draw_set_color(c_black);

draw_rectangle(
    x,
    y,
    x + bar_w,
    y + bar_h,
    false
);

draw_set_alpha(t);
draw_sprite_ext(
    icon,
    0,
    x + pad + icon_w * 0.5,
    y + bar_h * 0.5,
    icon_scale,
    icon_scale,
    0,
    c_white,
    1
);

// Text
draw_set_color(c_white);

draw_text(
    x + pad + icon_w + gap,
    y + bar_h * 0.5,
    text
);

draw_set_alpha(1);