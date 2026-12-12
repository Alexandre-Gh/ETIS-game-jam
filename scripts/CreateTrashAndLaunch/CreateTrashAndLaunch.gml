function CreateTrashAndLaunch(_x, _y, _dir)
{
    if (!layer_exists("Trash")) return;

    var bullet = instance_create_layer(_x, _y, "Trash", obj_trash);

    bullet.direction = _dir;
    bullet.speed = 15;

    bullet.vx = lengthdir_x(bullet.speed, _dir);
    bullet.vy = lengthdir_y(bullet.speed, _dir);

    return bullet;
}