switch (state)
{
    // Move to first point
    case 0:
        x = Approach(x, point1, speed_move);

        if (x <= point1)
        {
			sprite_index = spr_boat_throw
			shoot_ring = Loop(0.25, 16, function()
			{
			    BurstTrash(x - 180, y - 25, 2, 160, 120);
				PlaySound(snd_trashcan_bump)
			}, true);
            state = 1;
            alarm[0] = room_speed * 5;
        }
    break;

    // Waiting for 5 seconds
    case 1:
        // Do nothing
    break;

    // Move to second point
    case 2:
        x = Approach(x, point2, speed_move);

        if (x >= point2)
        {
            instance_destroy();
        }
    break;
}