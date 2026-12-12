if (alive_time > 0.5) {
	PlaySound(snd_collect_trash)
	global.player.collectedGarbage += 1
	instance_destroy(self)
}

