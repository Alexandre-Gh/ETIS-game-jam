/// @function Loop(interval, repeats, callback)
/// @param interval
/// @param repeats (-1 = infinite)
/// @param callback
function Loop(interval, repeats, callback, start = false)
{
    var loop_id = string(global.tm_next_id++);

    var ts = time_source_create(
        time_source_game,
        interval,
        time_source_units_seconds,
        callback,
        [],
        repeats
    );
	
	if (start) {
		callback()
	}

    time_source_start(ts);

    global.tm_sources[$ loop_id] = ts;

    return loop_id;
}

function LoopStop(id)
{
    if (global.tm_sources == undefined) return;
    if (!variable_struct_exists(global.tm_sources, string(id))) return;

    var key = string(id);
    var ts = global.tm_sources[$ key];

    if (time_source_exists(ts))
    {
        time_source_destroy(ts);
    }

    variable_struct_remove(global.tm_sources, key);
}

function LoopStopAll()
{
    if (global.tm_sources == undefined) return;

    var keys = variable_struct_get_names(global.tm_sources);

    for (var i = 0; i < array_length(keys); i++)
    {
        var loop_id = keys[i];
        var ts = global.tm_sources[$ loop_id];

        if (time_source_exists(ts))
        {
            time_source_destroy(ts);
        }
    }

    global.tm_sources = {};
}