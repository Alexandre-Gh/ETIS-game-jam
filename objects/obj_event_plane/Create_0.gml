plane_speed = 3;

var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cy = camera_get_view_y(_cam);
var _cw = camera_get_view_width(_cam);
var _ch = camera_get_view_height(_cam);

dir = choose(1, -1);

var _margin_y = sprite_height;
y = _cy + _margin_y;

if (dir == 1) {
    x = _cx - sprite_width;
} else {
    x = _cx + _cw + sprite_width;
}

image_xscale = dir;
