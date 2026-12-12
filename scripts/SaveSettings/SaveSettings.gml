function SaveSettings(){
    var data = {};

    data.master_volume = global.master_volume;
    data.music_volume = global.music_volume;
    data.sfx_volume = global.sfx_volume;

    data.enable_screenshake = global.enable_screenshake;
    data.enable_flashing = global.enable_flashing;

    var json = json_stringify(data);

    var buffer = buffer_create(string_byte_length(json) + 1, buffer_fixed, 1);
    buffer_write(buffer, buffer_text, json);

    buffer_save(buffer, "settings.sav");
    buffer_delete(buffer);
}