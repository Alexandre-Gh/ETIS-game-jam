	PlaySound(snd_collect_trash)
	global.player.currentScore += 25
	var popup = instance_create_layer(x, y, "Instances", obj_floating_text);
	popup.text = "+1";
	instance_destroy(other)