if (alive_time > 0.5) {
	PlaySound(snd_collect_trash)
	global.player.collectedGarbage += 1
	var popup = instance_create_layer(x, y, "Instances", obj_floating_text);
	popup.text = "+1";
	instance_destroy(self)
}

