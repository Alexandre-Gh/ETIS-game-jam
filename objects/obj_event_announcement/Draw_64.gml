if (announcement_state == 1) {

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);

    draw_text(
        global.screen.center.x + shake_offset_x,
        global.screen.center.y - 200 + shake_offset_y,
        announcement_text
    );

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}