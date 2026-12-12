event_list = [obj_event_plane, obj_event_boat];

spawn_event = method(self, function() {
    if (!instance_exists(obj_event)) {
        var _event = event_list[irandom(array_length(event_list) - 1)];
        instance_create_layer(0, 0, "Instances", _event);
    }
});

event_timer = time_source_create(
    time_source_game,
    10,
    time_source_units_seconds,
    spawn_event,
    [],
    -1
);

time_source_start(event_timer);
