dir = 1;
speed_x = 3;
speed_y = 1;
_gravity = 0.3;
max_fall = 6;
crazy = false

spawn_trash = function() {
	PlaySound(snd_throw)
	if (crazy) {
		BurstTrash(x, y, 4, 90, 60, 7);
	} else {
		BurstTrash(x, y, 1, 90, 60, 5);
	}
}

event_timer = time_source_create(
    time_source_game,
    4,
    time_source_units_seconds,
    spawn_trash,
    [],
    -1
);

time_source_start(event_timer);
