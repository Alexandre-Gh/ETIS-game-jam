function FadeOut(_callback = noone){
    var fade = instance_find(obj_fade, 0);

    if(fade == noone)
        fade = instance_create_layer(0, 0, "Instances", obj_fade);

    fade.callback = _callback;
    fade.state = FADE_STATE.FADE_OUT;
}