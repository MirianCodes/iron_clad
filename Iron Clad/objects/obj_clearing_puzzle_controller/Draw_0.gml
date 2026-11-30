if (active_tile != 0) {
    var _target = noone;
    switch (active_tile) {
        case 1: _target = instance_find(obj_clearing_puzzle_tile1, 0); break;
        case 2: _target = instance_find(obj_clearing_puzzle_tile2, 0); break;
        case 3: _target = instance_find(obj_clearing_puzzle_tile3, 0); break;
        case 4: _target = instance_find(obj_clearing_puzzle_tile4, 0); break;
    }

    if (instance_exists(_target)) {
        draw_set_alpha(0.65);
        draw_rectangle_color(
            _target.bbox_left, _target.bbox_top,
            _target.bbox_right, _target.bbox_bottom,
            c_yellow, c_yellow, c_yellow, c_yellow, false
        );
        draw_set_alpha(1);
    }
}