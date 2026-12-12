function CameraShake(_time,  _magnitude, xShake = true, yShake = true){
	if (!global.enable_screenshake) {
		show_debug_message("bbbbbb")
		return	
	}
	// Find controller
	with (obj_camera_shake_controller) {
		doesXShake = xShake;
		doesYShake = yShake;
	    shake_time = max(shake_time, _time);
	    shake_magnitude = max(shake_magnitude, _magnitude);
		shake_duration = shake_time
	}
}