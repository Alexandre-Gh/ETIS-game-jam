dir = 1;
speed_x = 5;
speed_y = 1;
_gravity = 0.3;
max_fall = 6;

spawn_trash = function() {
	BurstTrash(x, y, 1, 90, 60);
}

event_timer = time_source_create(
    time_source_game,
    10,
    time_source_units_seconds,
    spawn_trash,
    [],
    -1
);

time_source_start(event_timer);
