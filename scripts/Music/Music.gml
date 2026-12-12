function MusicPlay(_sound, _songName = "", _loop = true, _fade = 1000)
{
    if (global.music_current == _sound)
        return;

    var old = global.music_channel;

    // Fade out old music
    if (old != -1)
    {
        audio_sound_gain(old, 0, _fade);

        time_source_create(
            time_source_global,
            _fade,
            1,
            function()
            {
                audio_stop_sound(old);
            }
        );
    }

    // Play new music
    //global.music_current = _sound;
	//    audio_sound_gain(
    //    global.music_channel,
    //    global.master_volume * global.music_volume,
    //    _fade
    //);
    global.music_channel = audio_play_sound(_sound, 0, _loop);

    // Fade in to the desired volume
    audio_sound_gain(global.music_channel, global.master_volume * global.music_volume, 0)
	
	if (_songName != "")
    {
        with (obj_music_popup)
            instance_destroy();

        var popup = Create(obj_music_popup, 0, 0);
        popup.text = _songName;
    }

}

function MusicStop(_fade = 1000)
{
    if (global.music_channel != -1)
    {
        var old = global.music_channel;

        audio_sound_gain(old, 0, _fade);

        time_source_create(
            time_source_global,
            _fade,
            1,
            function()
            {
                audio_stop_sound(old);
            }
        );

        global.music_channel = -1;
        global.music_current = noone;
    }
}