hovered = point_in_rectangle(mouse_x, mouse_y,
    x - width/2, y - height/2,
    x + width/2, y + height/2);

if (hovered && mouse_check_button_pressed(mb_left)) {
    switch (action) {
        case "play":
			StartGameSession()
			FadeOut(function()
            {
                room_goto(room_game);
            });
            
            break;
        case "quit":
            game_end();
            break;
		case "setting":
			room_goto(room_settings_menu);
			break;
		case "back":
			room_goto(room_main_menu);
    }
}
