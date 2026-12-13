event_list = [obj_event_plane_new, obj_event_boat, obj_event_crazy];
event_name = ["plane", "boat", "crazy"];

spawn_event = method(self, function() {
    if (!instance_exists(obj_event) &&
        !instance_exists(obj_event_announcement)) {

		var choice = irandom(array_length(event_list) - 1)
        var _event = event_list[choice];

        var obj = instance_create_layer(
            0, 0,
            "EventSpawns",
            obj_event_announcement
        );
		obj.event_to_spawn = event_name[choice];
		obj.event_t = _event
    }
});

event_timer = time_source_create(
    time_source_game,
    50,
    time_source_units_seconds,
    spawn_event,
    [],
    -1
);

time_source_start(event_timer);