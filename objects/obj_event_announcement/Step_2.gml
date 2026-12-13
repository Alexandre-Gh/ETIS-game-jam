var _cam = view_camera[0];

var _cam_x = camera_get_view_x(_cam);
var _cam_y = camera_get_view_y(_cam);

var _cam_w = camera_get_view_width(_cam);

// Position relative to camera
x = _cam_x + _cam_w - 450;
y = _cam_y + anim_offset_y;