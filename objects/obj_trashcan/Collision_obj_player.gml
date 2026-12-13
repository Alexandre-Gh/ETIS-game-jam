BurstTrash(x, y, 3, 90, 120, 11);
PlaySound(snd_trashcan_bump)
SpawnParticle(part_poof, x, y)
instance_destroy(self)