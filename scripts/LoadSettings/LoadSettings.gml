function LoadSettings()
{
    if (!file_exists("settings.sav"))
        return;

    var buffer = buffer_load("settings.sav");

    var json = buffer_read(buffer, buffer_text);
    buffer_delete(buffer);

    var data = json_parse(json);

    global.master_volume = data.master_volume;
    global.music_volume = data.music_volume;
    global.sfx_volume = data.sfx_volume;

    global.enable_screenshake = data.enable_screenshake;
    global.enable_flashing = data.enable_flashing;
}