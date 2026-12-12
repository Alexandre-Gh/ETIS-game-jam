function Flash(_intensity = 0.5, _color = c_white, _time = 0.032){
	if (!global.enable_flashing) {
		return;	
	}
	
	if (!instance_exists(global.flash_instance))
	    global.flash_instance = instance_create_layer(0,0,"Instances",obj_fade);

	with (global.flash_instance)
	{
	    flash_speed = _time;
	    image_alpha = _intensity;
	    flash_color = _color;
	    alarm[0] = 1; // restart effect if needed
	}
}