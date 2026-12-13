speed_y = min(speed_y + _gravity, max_fall);

if (crazy) {
	sprite_index = spr_person_crazy
} else {
	sprite_index = spr_person_walk
}

if (place_meeting(x, y + speed_y, obj_wall)) {
    while (!place_meeting(x, y + sign(speed_y), obj_wall)) {
        y += sign(speed_y);
    }
    speed_y = 0;
}
y += speed_y;

var ground = place_meeting(x, y + 1, obj_wall);

if (ground) {
    var next_to_wall = place_meeting(x + dir * speed_x, y, obj_wall);

    var edge_x     = (dir > 0) ? bbox_right + 1 : bbox_left - 1;
    var next_to_ground = position_meeting(edge_x, bbox_bottom + 1, obj_wall);

    if (next_to_wall || !next_to_ground) {
        dir = -dir;
    }
}

if (!place_meeting(x + dir * speed_x, y, obj_wall)) {
    x += dir * speed_x;
}

image_xscale = dir;
