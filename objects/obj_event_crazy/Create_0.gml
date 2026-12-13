// How long the effect lasts (15 seconds)
alarm[0] = room_speed * 15;

// Find all Goombas
var count = instance_number(obj_goomba);

for (var i = 0; i < count; i++)
{
    var goomba = instance_find(obj_goomba, i);

    // Apply modifications
    goomba.speed_x = 7;
    goomba.crazy = true;
}