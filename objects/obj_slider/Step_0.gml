switch (setting) {
    case "master_volume":
        value = global.master_volume;
        break;
    case "music_volume":
        value = global.music_volume;
        break;
    case "sfx_volume":
        value = global.sfx_volume;
        break;
}

hovered = point_in_rectangle(mouse_x, mouse_y,
    x - knob_radius, y - knob_radius,
    x + width + knob_radius, y + knob_radius);

if (hovered && mouse_check_button_pressed(mb_left)) {
    dragging = true;
}
if (!mouse_check_button(mb_left)) {
    dragging = false;
}

if (dragging) {
    value = clamp((mouse_x - x) / width, 0, 1);

    switch (setting) {
        case "master_volume":
            global.master_volume = value;
            break;
        case "music_volume":
            global.music_volume = value;
            break;
        case "sfx_volume":
            global.sfx_volume = value;
            break;
    }
}
