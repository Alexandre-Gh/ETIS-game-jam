
if (_playerState != PLAYER_STATE.NORMAL) {
	return;	
}

var keyLeft = keyboard_check(global.input.LEFT)
var keyRight = keyboard_check(global.input.RIGHT)
var keyUp = keyboard_check(global.input.UP)
var keyDown = keyboard_check(global.input.DOWN)
var keyJump = keyboard_check_pressed(global.input.JUMP)

//jump buffer
if (keyJump) {
    _jumpBufferTimer = _jumpBufferTime;
} else {
    _jumpBufferTimer = max(0, _jumpBufferTimer - delta_time / 1000000);
}

h = keyRight - keyLeft;

_jumpHeight = clamp(18 - (global.player.collectedGarbage * 13 / 100), 13, 18)
_maxSpeed = clamp(12 - (global.player.collectedGarbage * 8 / 45), 6, 12)


if (h != 0) {
	image_xscale = h > 0 ? 1 : -1; 
}

inputDirection = point_direction(0, 0, h, 0)
inputMagnitude = (h != 0)

var _targetX = h * _maxSpeed;
var _accel = (h != 0) ? _acc : _dec;
_moveX = Approach(_moveX, _targetX, _accel);

_moveX = clamp(_moveX, -_maxSpeed, _maxSpeed)

_moveY += _grav
if (_jumpBufferTimer > 0 && _canJump) {
	PlaySound(snd_jump)
    _moveY = -_jumpHeight;
    _canJump = false;
    _jumpBufferTimer = 0;
}

var collisionArrayX = move_and_collide(_moveX, 0, obj_wall);
var collisionArrayY = move_and_collide(0, _moveY, obj_wall);
//ground check
if array_length(collisionArrayY) != 0 and place_meeting(x, y + _moveY, obj_wall) {
	_moveY = 0;
}
if (array_length(collisionArrayX)) {
	_moveX = 0;
}

//allow jump
if (place_meeting(x, y + 1, obj_wall)) {
	_canJump = true
	_isGrounded = true
} else if (_isGrounded) {
	_isGrounded = false
	time_source_start(_coyoteTimeTimer);
}