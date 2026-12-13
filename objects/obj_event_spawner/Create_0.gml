event_list = [obj_event_plane];

spawn_event = method(self, function() {
    if (!instance_exists(obj_event)) {
        var _event = event_list[irandom(array_length(event_list) - 1)];
        instance_create_layer(0, 0, "Events", _event);
    }
});

event_timer = time_source_create(
    time_source_game,
    5,
    time_source_units_seconds,
    spawn_event,
    [],
    -1
);

time_source_start(event_timer);
