plane_speed = 5;

var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cy = camera_get_view_y(_cam) - 300;
var _cw = camera_get_view_width(_cam);

PlaySound(snd_plane);

dir = choose(1, -1);

y = _cy + sprite_height;

if (dir == 1) {
    x = _cx - sprite_width;
} else {
    x = _cx + _cw + sprite_width;
}

image_xscale = dir;

// Spawn interval
spawn_interval = 0.8;
spawn_timer = 0;

flight_timer = 0;
flight_delay = 7; // Seconds before ascending

up_speed = 0;
up_acceleration = 0.08;
up_growth = 1.025;
