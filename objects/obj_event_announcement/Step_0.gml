var _cam = view_camera[0];

var _cam_x = camera_get_view_x(_cam);
var _cam_y = camera_get_view_y(_cam);

// Always follow camera
x = _cam_x + offset_x;
y = _cam_y + offset_y + anim_offset_y;


switch (announcement_state) {

    // ENTER
    case 0:

    anim_offset_y = lerp(anim_offset_y, 0, move_speed);

    if (abs(anim_offset_y) < 1) {
        anim_offset_y = 0;

        if (image_index >= image_number - 1) {

            announcement_state = 1;
            announcement_timer = 0;

            if (event_to_spawn == "plane") {
                sprite_index = spr_tv_plane;
                announcement_text = "Aerial landing from above!";
            }
            else if (event_to_spawn == "boat") {
                sprite_index = spr_tv_boat;
                announcement_text = "S.S. Trashboat is coming east!";
            }
			else if (event_to_spawn == "crazy") {
                sprite_index = spr_tv_crazy;
                announcement_text = "Throwing garbage is trending!";
            }

            image_index = 0;
            image_speed = 1;

            PlaySound(snd_car_horn);
        }
    }

break;


    // DISPLAY
    case 1:

        announcement_timer++;

        shake_offset_x = random_range(-shake_intensity, shake_intensity);
        shake_offset_y = random_range(-shake_intensity, shake_intensity);

        if (announcement_timer >= room_speed * 4) {

            announcement_state = 2;

            sprite_index = spr_tv_static;
            image_index = 0;
            image_speed = 1;
        }

    break;


    // LEAVE
    case 2:

    var _exit = -camera_get_view_height(view_camera[0])
                - sprite_get_height(sprite_index) * image_yscale;

    anim_offset_y = lerp(anim_offset_y, _exit, move_speed);

    if (anim_offset_y <= _exit + 1) {

        instance_create_layer(0, 0, "Events", event_t);
        instance_destroy();
    }

break;
}