function PlaySound(_sound)
{
    audio_stop_sound(_sound);

    var snd = audio_play_sound(_sound, 0, false);
    audio_sound_gain(snd, global.master_volume * global.sfx_volume, 0);

    return snd;
}