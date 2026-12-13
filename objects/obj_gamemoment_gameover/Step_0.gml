if (display) {
	if (keyboard_check_pressed(ord("R"))) {
		MusicPlay(mus_title)
		room_goto(room_main_menu)	
	}
}