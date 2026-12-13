event_timer -= delta_time / 1000000;

if (event_timer <= 0) {

    if (!instance_exists(obj_event) &&
        !instance_exists(obj_event_announcement)) {

        var choice = irandom(array_length(event_list) - 1);
        var _event = event_list[choice];

        var obj = instance_create_layer(
            0, 0,
            "EventSpawns",
            obj_event_announcement
        );

        obj.event_to_spawn = event_name[choice];
        obj.event_t = _event;

        event_interval = max(
            event_min_interval,
            event_interval - event_decrease
        );
    }

    event_timer = event_interval;
}