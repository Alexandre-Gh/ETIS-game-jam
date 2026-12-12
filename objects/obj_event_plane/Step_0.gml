x += plane_speed * dir;

var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cw = camera_get_view_width(_cam);
var _w = abs(sprite_width);

if (dir == 1 && x > _cx + _cw + _w) {
    instance_destroy();
}
if (dir == -1 && x < _cx - _w) {
    instance_destroy();
}
