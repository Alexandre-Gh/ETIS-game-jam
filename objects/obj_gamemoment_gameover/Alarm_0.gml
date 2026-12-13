show_debug_message("Alarm triggered!");

PlaySound(snd_explosion_delta);
CameraShake(80, 20);

BurstTrash(x, y + 400, 20, 90, 100);
BurstTrash(x, y + 340, 25, 90, 120);
BurstTrash(x, y + 280, 30, 90, 145);
BurstTrash(x, y + 220, 35, 90, 165);
BurstTrash(x, y + 160, 40, 90, 190);