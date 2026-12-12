x += vx;
y += vy;

vx *= friction;
vy *= friction;

vy += gravity;
image_angle += vx * roll_factor;
spin *= spin_friction;
image_angle += spin;