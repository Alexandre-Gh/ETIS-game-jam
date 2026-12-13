var manager = instance_find(obj_trashcan_manager, 0);

if (manager != noone)
{
    var data = {
        x: x,
        y: y,
        layer: layer,
        timer: room_speed * random_range(60, 110)
    };

    array_push(manager.trashcan_respawns, data);
}