function SpawnParticle(_particle, _x, _y, _lifetime = 1)
{
    var part = part_system_create(_particle);
    part_system_position(part, _x, _y);

    time_source_create(
        time_source_global,
        _lifetime,
        1,
        function()
        {
            if (part_system_exists(part))
            {
                part_system_destroy(part);
            }
        }
    );

    return part;
}