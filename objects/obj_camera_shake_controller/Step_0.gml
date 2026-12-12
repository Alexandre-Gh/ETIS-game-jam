var cam_x = base_x;
var cam_y = base_y;

if (shake_time > 0)
{
    var strength = shake_magnitude * (shake_time / shake_duration);

	if (doesXShake) {
		cam_x += random_range(-strength, strength);
	} else {
		cam_x = 0
	}
	
	if (doesYShake) {
		cam_y += random_range(-strength, strength);
	} else {
		cam_y = 0
	}

    shake_time--;
}

camera_set_view_pos(cam, base_x + cam_x, base_y + cam_y);

if (keyboard_check(ord("T")))
{
	CameraShake(100, 100, false)
	show_debug_message("aaaaa")
}