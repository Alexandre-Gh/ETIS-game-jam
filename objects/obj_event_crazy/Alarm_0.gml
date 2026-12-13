// Restore all Goombas
var count = instance_number(obj_goomba);

for (var i = 0; i < count; i++)
{
    var goomba = instance_find(obj_goomba, i);

    // Restore original values
    goomba.speed_x = 3;
    goomba.crazy = false;
}

// Destroy this controller
instance_destroy();