function BurstTrash(_x, _y, _amount, _dir, _spread, _speed = 15)
{
    for (var i = 0; i < _amount; i++)
    {
        var offset = random_range(-_spread * 0.5, _spread * 0.5);
        CreateTrashAndLaunch(_x, _y, _dir + offset, _speed);
    }
}