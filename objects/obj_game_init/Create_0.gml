StartGameSession()


global.flash_instance = noone

var sx = 1280;
var sy = 960;
global.screen = {
    size_x : sx,
    size_y : sy,
    center      : { x : sx * 0.5, y : sy * 0.5 },
    top         : { x : sx * 0.5, y : 0 },
    bottom      : { x : sx * 0.5, y : sy },
    left        : { x : 0, y : sy * 0.5 },
    right       : { x : sx, y : sy * 0.5 },
    top_left    : { x : 0, y : 0 },
    top_right   : { x : sx, y : 0 },
    bottom_left : { x : 0, y : sy },
    bottom_right: { x : sx, y : sy }
};

global.level_score = 0;      // points earned during current level
global.enemies_killed = 0;   // enemies destroyed this level
global.currentTimer = 0

global.tm_sources = {};
global.tm_next_id = 0;

//seq = layer_sequence_create(
//    "Instances",
//    global.battle.top.x,
//    global.battle.top.y,
//    Sequence1


global.input = {
	JUMP : vk_space,
	UP : vk_up,
	DOWN : vk_down,
	LEFT :  vk_left,
	RIGHT : vk_right,
};


global.master_volume = 1;
global.music_volume = 1;
global.sfx_volume = 1;

global.enable_screenshake = true;
global.enable_flashing = true;

global.tm_sources = {};
global.tm_next_id = 0;

LoadSettings()

global.music_current = noone;
global.music_channel = -1;


MusicPlay(mus_title)
room_goto(room_main_menu)


