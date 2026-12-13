BurstTrash(x, y, 5, 90, 120);
PlaySound(snd_trashcan_bump)
SpawnParticle(part_poof, x, y)
instance_destroy(self)