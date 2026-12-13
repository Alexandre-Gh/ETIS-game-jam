MusicPlay(mus_game)
enum PLAYER_STATE 
{
	NORMAL,
	HITSTUN,
	FILL_TANK,
	
}

_playerState = PLAYER_STATE.NORMAL;



_grav = 0.6;

_hit = 0;


//movement
_moveSpeed = 200;
_maxSpeed = 12
_moveX = 0
_moveY = 0

_acc = 1.5
_dec = 1.2

_jumpHeight = 13
_isGrounded = false
_canJump = false
_coyoteTime = 0.3;

_jumpBufferTime = 0.15;
_jumpBufferTimer = 0;

_coyoteTimeTimer = time_source_create(
    time_source_game,
    _coyoteTime,
    time_source_units_seconds,
    function() {
        _canJump = false;
    }
);

FadeIn()
