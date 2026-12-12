vx *= friction;
vy *= friction;

vy += grav;
image_angle += vx * roll_factor;
spin *= spin_friction;
image_angle += spin;

move_and_collide(0, vy, obj_wall)
move_and_collide(vx, 0, obj_wall)
