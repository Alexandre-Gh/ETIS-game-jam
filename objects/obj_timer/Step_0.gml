var currentTime = get_timer();
var delta = (currentTime - last_time) / 1000;

last_time = currentTime;

// Countdown
global.currentTimer = max(0, global.currentTimer - delta);

// Convert to minutes, seconds and milliseconds
var total_ms = floor(global.currentTimer);

minutes = floor(total_ms / 60000);
seconds = floor((total_ms div 1000) mod 60);
milliseconds = total_ms mod 1000;