CameraPlace(x, y)

//sprites
if (!_isGrounded) {
	sprite_index = (_moveY <= 0) ? spr_player_jump : spr_player_fall
} else {
	sprite_index = (abs(_moveX) > 0) ? spr_player_run : spr_player_idle
}
