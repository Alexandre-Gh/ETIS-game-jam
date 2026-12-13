var currentTime = get_timer();
var delta = (currentTime - last_time) / 1000;

last_time = currentTime;

// Add bonus time gradually
if (global.pendingTimeBonus > 0)
{
    var amountToAdd = min(
        global.pendingTimeBonus,
        bonusSpeed * delta
    );

    global.currentTimer += amountToAdd;
    global.pendingTimeBonus -= amountToAdd;
}
else
{
    // Normal countdown
    global.currentTimer = max(0, global.currentTimer - delta);
}

// Update display
var total_ms = floor(global.currentTimer);

minutes = floor(total_ms / 60000);
seconds = floor((total_ms div 1000) mod 60);
milliseconds = total_ms mod 1000;