var cam_x = base_x;
var cam_y = base_y;

if (shake_time > 0)
{
    var strength = shake_magnitude * (shake_time / shake_duration);

    cam_x += random_range(-strength, strength);
    cam_y += random_range(-strength, strength);

    shake_time--;
}

camera_set_view_pos(cam, base_x + cam_x, base_y + cam_y);

if (keyboard_check(ord("T")))
{
	CameraShake(100, 100)
	show_debug_message("aaaaa")
}