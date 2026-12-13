if (has_burst) exit;

// Gravity
vy += grav;
image_angle += spin_speed * spin_dir;

// Check ground collision
if (place_meeting(x, y + vy, obj_wall)) {

    // Find exact landing position
    while (!place_meeting(x, y + sign(vy), obj_wall)) {
        y += sign(vy);
    }


	PlaySound(snd_trashcan_bump)
	CameraShake(30, 2)
    BurstTrash(x, y, 5, 90, 120);

    has_burst = true;
	SpawnParticle(part_poof, x, y)
    instance_destroy();

} else {
    y += vy;
}