// Rotation
image_angle += vx * roll_factor;
spin *= spin_friction;
image_angle += spin;


// Gravity
vy += grav;


// Horizontal movement
if (vx != 0) {
    var dir = sign(vx);
    var remaining = abs(vx);

    while (remaining > 0) {
        var step = min(1, remaining);

        if (!place_meeting(x + dir * step, y, obj_wall)) {
            x += dir * step;
        } else {
            vx = 0;
            break;
        }

        remaining -= step;
    }
}


// Vertical movement
if (vy != 0) {
    var dir = sign(vy);
    var remaining = abs(vy);

    while (remaining > 0) {
        var step = min(1, remaining);

        if (!place_meeting(x, y + dir * step, obj_wall)) {
            y += dir * step;
        } else {
            vy = 0;
            break;
        }

        remaining -= step;
    }
}


// Collision with trash (horizontal and vertical)
move_and_collide(vx, 0, obj_trash);
move_and_collide(0, vy, obj_trash);


// Ground friction
if (place_meeting(x, y + 1, obj_wall)) {
    vx *= friction;
}


// Lifetime
alive_time = (current_time - spawn_time) / 1000;


// Collision with other trash
var other_trash = instance_place(x, y, obj_trash);

if (other_trash != noone && other_trash != id) {

    // Calculate separation
    var dx = x - other_trash.x;
    var dy = y - other_trash.y;

    var dist = point_distance(x, y, other_trash.x, other_trash.y);

    var min_dist = (sprite_width + other_trash.sprite_width) * 0.25;

    if (dist < 0.001) {
        dx = 1;
        dy = 0;
        dist = 1;
    }

    var overlap = min_dist - dist;

    if (overlap > 0) {

        var nx = dx / dist;
        var ny = dy / dist;

        var push = overlap * 0.5;

        var px = nx * push;
        var py = ny * push;


        // Push this object horizontally
        if (!place_meeting(x + px, y, obj_wall)) {
            x += px;
        }


        // Push this object vertically
        if (!place_meeting(x, y + py, obj_wall)) {
            y += py;
        }


        // Push the other object, respecting walls
        if (instance_exists(other_trash)) {

            // Horizontal push
            if (!collision_rectangle(
                other_trash.bbox_left - px,
                other_trash.bbox_top,
                other_trash.bbox_right - px,
                other_trash.bbox_bottom,
                obj_wall,
                true,
                true
            )) {
                other_trash.x -= px;
            }


            // Vertical push
            if (!collision_rectangle(
                other_trash.bbox_left,
                other_trash.bbox_top - py,
                other_trash.bbox_right,
                other_trash.bbox_bottom - py,
                obj_wall,
                true,
                true
            )) {
                other_trash.y -= py;
            }
        }
    }
}