if (global.player.collectedGarbage >= 1)
{
    _inside = true;

    var garbageCount = global.player.collectedGarbage;

    global.player.currentScore += garbageCount * 100;

    // Time bonus: 1 to 30 seconds
    var garbage = clamp((garbageCount - 2) / (80 - 2), 0, 1);

    var timeBonus = lerp(1000, 30000, garbage);

    // Queue bonus time globally
    global.pendingTimeBonus += timeBonus;

    // Time popup
    var popup = instance_create_layer(
        x + 30, y - 50, "Instances", obj_floating_text
    );

    popup.text = "+" + string(ceil(timeBonus / 1000)) + "s";
    popup.color = c_yellow;

    // Score popup
    popup = instance_create_layer(
        x - 80, y - 100, "Instances", obj_floating_text
    );

    popup.text = "+" + string(garbageCount * 100);
    popup.color = c_white;

    global.player.collectedGarbage = 0;
	PlaySound(snd_cash)
	PlaySound(snd_timer_up)
}