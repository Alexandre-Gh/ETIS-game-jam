// Rotation
image_angle += vx * roll_factor;
spin *= spin_friction;
image_angle += spin;


var arrayX = move_and_collide(vx, 0, obj_wall)
// Horizontal movement
if (array_length(arrayX) != 0) {
    vx = 0;
}

// Vertical gravity
vy += grav;

var arrayY = move_and_collide(0, vy, obj_wall)
// Vertical movement
if (array_length(arrayY) != 0) {
    vy = 0;
}

// Ground friction
if (place_meeting(x, y + 1, obj_wall)) {
    vx *= friction;
}

// Lifetime
alive_time = (current_time - spawn_time) / 1000;