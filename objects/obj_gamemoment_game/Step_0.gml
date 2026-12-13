if (!game_over)
{
    if (global.currentTimer <= 0 || global.player.collectedGarbage > 80)
    {
        game_over = true;
        game_over_time = 0;
		
		if (global.currentTimer <= 0) {
			time_over = true	
		}

        alarm[0] = room_speed * 2;
        PlaySound(snd_timebomb_beep);

        with (obj_player)
        {
            _playerState = PLAYER_STATE.HITSTUN;
        }

        // Shake obj_bag
        with (obj_bag)
        {
            shake_duration = room_speed;
            shake_intensity = 8;
            shake_origin_x = x;
            shake_origin_y = y;
        }
    }
}

if (game_over)
{
    game_over_time += delta_time;

    if (game_over_time >= 1000000)
    {
        audio_stop_all();
        room_goto(room_game_over);
    }
}