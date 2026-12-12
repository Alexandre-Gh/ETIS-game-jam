y -= float_speed;

life--;

alpha = life / max_life;

if (life <= 0) {
    instance_destroy();
}