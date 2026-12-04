// Background
draw_set_color(c_black);
draw_set_alpha(1);
draw_rectangle(0, 0, room_width, room_height, false);

if (slide_index < array_length(slides) && alpha > 0) {
    var _slide = slides[slide_index];
    if (_slide.spr != noone && sprite_exists(_slide.spr)) {
        var _spr = _slide.spr;
        var _ox = sprite_get_xoffset(_spr);
        var _oy = sprite_get_yoffset(_spr);
        var _sw = sprite_get_width(_spr);
        var _sh = sprite_get_height(_spr);
        var _target_w = room_width * 0.92;
        var _scale = _target_w / max(1, _sw);
        var _draw_x = base_x + (_ox - _sw * 0.5) * _scale;
        var _draw_y = (base_y + glide_offset_y) + (_oy - _sh * 0.5) * _scale;

        draw_sprite_ext(
            _spr,
            0,
            _draw_x,
            _draw_y,
            _scale,
            _scale,
            0,
            c_white,
            alpha
        );
    }
}
if (room_fade_alpha > 0) {
    draw_set_color(c_black);
    draw_set_alpha(room_fade_alpha);
    draw_rectangle(0, 0, room_width, room_height, false);
}

draw_set_alpha(1);
draw_set_color(c_white);