event_to_spawn = "";
event_t = noone;

announcement_state = 0;
announcement_timer = 0;

image_xscale = 2;
image_yscale = 2;

// Camera-relative position
offset_x = camera_get_view_width(view_camera[0]) - 450;
offset_y = 0;

// Animation offset
anim_offset_y = -camera_get_view_height(view_camera[0]);

move_speed = 0.18;

// Text shake
shake_intensity = 2;
shake_offset_x = 0;
shake_offset_y = 0;

announcement_text = "";

depth = -100;

PlaySound(snd_static)