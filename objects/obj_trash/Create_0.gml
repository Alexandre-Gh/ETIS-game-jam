vx = lengthdir_x(speed, direction);
vy = -lengthdir_y(speed, direction);

friction = 0.98;
grav = 0.5;
bounce = 0.4;

spin = 0;
spin_friction = 0.98;
roll_factor = 5;

spawn_time = current_time;
alive_time = 0

sprite_index = choose(spr_trash_can, spr_trash_apple, spr_trash_paper, spr_trash_conserve, spr_trash_bottle);