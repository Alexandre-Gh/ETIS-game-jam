// Move plane horizontally
x += plane_speed * dir;


// Spawn trash every 0.8 seconds
spawn_timer += delta_time / 1000000;

if (spawn_timer >= spawn_interval) {
    spawn_timer -= spawn_interval;

    instance_create_layer(x, y, "EventSpawns", obj_plane_trashdrop);
}


// Flight timer
flight_timer += delta_time / 1000000;


// Start ascending after delay
if (flight_timer >= flight_delay) {

    // Exponential acceleration
    up_speed += up_acceleration;
    up_speed *= up_growth;

    // Move upwards
    y -= up_speed;
}


// Camera boundaries
var _cam = view_camera[0];
var _cx = camera_get_view_x(_cam);
var _cy = camera_get_view_y(_cam);
var _cw = camera_get_view_width(_cam);
var _ch = camera_get_view_height(_cam);

var _w = abs(sprite_width);


// Destroy when outside camera
//if (dir == 1 && x > _cx + _cw + _w) {
//    instance_destroy();
//}

//if (dir == -1 && x < _cx - _w) {
//    instance_destroy();
//}

// Destroy after flying above camera
if (y + sprite_height < _cy) {
    instance_destroy();
}