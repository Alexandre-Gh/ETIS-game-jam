if (instance_exists(obj_player)) {
	var dir = sign(obj_player.image_xscale) * -1;

	var garbage = global.player.collectedGarbage;
	var base_rotation = lerp(0, 75, clamp(garbage / 50, 0, 1));

	x = obj_player.x;
	y = obj_player.y;

	// stretch
	var target = 1;
	if (obj_player._moveY < 0) {
		target = 1.25;
	}

	stretch_speed += (target - stretch);
	stretch_speed *= 0.75;
	stretch += stretch_speed;

	// swing
	var target_rotation = -obj_player._moveX * 2;
	if (obj_player._moveX != 0 && obj_player._moveY == 0) {
		walk_timer += 0.3;
		target_rotation += sin(walk_timer) * 6;
	} else {
		walk_timer = 0;
	}

	if (obj_player._moveY < 0 && prev_moveY >= 0) {
		rotation_speed += 2 * sign(obj_player.image_xscale);
	}

	prev_moveY = obj_player._moveY;

	rotation_speed += (target_rotation - rotation) * 0.15;
	rotation_speed *= 0.8;
	rotation += rotation_speed;

	rotation = clamp(rotation, -15, 15);

	var garbageScale = (global.player.collectedGarbage * 0.05);

	// smooth flip using image_xscale
	image_xscale = lerp(image_xscale, (base_scale_x + garbageScale) * dir, 0.15);
	image_yscale = base_scale_y * stretch + garbageScale;
	image_angle = (dir * base_rotation) + rotation;

	// red pulse when garbage is between 50 and 100
	if (garbage >= 20) {
	    var intensity = clamp((garbage - 20) / 20, 0, 1);

	    var pulse = (sin(current_time * 0.01) + 1) * 0.5;
	    var red_amount = pulse * intensity;

	    image_blend = merge_color(c_white, c_red, red_amount);
	} else {
	    image_blend = c_white;
	}
	
	
	if (obj_player._playerState == PLAYER_STATE.HITSTUN) {
		if (shake_duration > 0)
		{
		    shake_duration--;

		    x = shake_origin_x + random_range(-shake_intensity, shake_intensity);
		    y = shake_origin_y + random_range(-shake_intensity, shake_intensity);
		}
		else
		{
		    x = shake_origin_x;
		    y = shake_origin_y;
		}
	}
} else {
	instance_destroy();
}