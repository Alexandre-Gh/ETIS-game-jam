function CameraShake(_time,  _magnitude){
	if (!global.enable_screenshake) {
		show_debug_message("bbbbbb")
		return	
	}
	// Find controller
	with (obj_camera_shake_controller) {
	    shake_time = max(shake_time, _time);
	    shake_magnitude = max(shake_magnitude, _magnitude);
		shake_duration = shake_time
	}
}