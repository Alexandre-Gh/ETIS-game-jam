for (var i = array_length(trashcan_respawns) - 1; i >= 0; i--)
{
    trashcan_respawns[i].timer -= 1;

    if (trashcan_respawns[i].timer <= 0)
    {
        instance_create_layer(
            trashcan_respawns[i].x,
            trashcan_respawns[i].y,
            trashcan_respawns[i].layer,
            obj_trashcan
        );

        array_delete(trashcan_respawns, i, 1);
    }
}