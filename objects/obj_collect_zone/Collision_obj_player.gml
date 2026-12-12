if (global.player.collectedGarbage > 5)
{
	_inside = true
	global.player.currentScore += global.player.collectedGarbage * 100;
	global.currentTimer += global.player.collectedGarbage

	var garbage = clamp(global.player.collectedGarbage / 100, 0, 1);
	global.currentTimer += power(garbage, 4) * 30;
	
	global.player.collectedGarbage = 0;
}