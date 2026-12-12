switch (setting) {
    case "screen_shake":
        checked = global.enable_screenshake;
        break;
    case "flash":
        checked = global.enable_flashing;
        break;
}

var subWidth = size + 10 + string_width(label);
hovered = point_in_rectangle(mouse_x, mouse_y, x, y, x + subWidth, y + size);

if (hovered && mouse_check_button_pressed(mb_left)) {
    switch (setting) {
        case "screen_shake":
            global.enable_screenshake = !global.enable_screenshake;
            checked = global.enable_screenshake;
            break;
        case "flash":
            global.enable_flashing = !global.enable_flashing;
            checked = global.enable_flashing;
            break;
    }
}
