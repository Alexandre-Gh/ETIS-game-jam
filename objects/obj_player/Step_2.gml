if (_playerState != PLAYER_STATE.HITSTUN) {
	CameraPlace(x, y)
}

//sprites
if (!_isGrounded) {
	sprite_index = (_moveY <= 0) ? spr_player_jump : spr_player_fall
} else {
	if (abs(_moveX) > 0) {
		sprite_index = (global.player.collectedGarbage < 40) ? spr_player_run : spr_player_walk_struggle
	} else {
		sprite_index = 	spr_player_idle
	}

}
