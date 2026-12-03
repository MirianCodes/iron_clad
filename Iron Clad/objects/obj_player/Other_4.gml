if (global.next_spawn_x != undefined && global.next_spawn_y != undefined) {
    x = global.next_spawn_x;
    y = global.next_spawn_y;
    xprevious = x;
    yprevious = y;
    global.next_spawn_x = undefined;
    global.next_spawn_y = undefined;
}

// Recreate carried stone when switching rooms
if (variable_global_exists("held_symbol") && global.held_symbol != "") {
    var _stone_obj = noone;
    if (global.held_symbol == "King")    _stone_obj = obj_castle_stone_1;
    if (global.held_symbol == "Knight")  _stone_obj = obj_castle_stone_2;
    if (global.held_symbol == "Kingdom") _stone_obj = obj_castle_stone_3;

    if (_stone_obj != noone && !instance_exists(_stone_obj)) {
        var _sx = variable_global_exists("held_scale_x") ? global.held_scale_x : 1;
        var _sy = variable_global_exists("held_scale_y") ? global.held_scale_y : 1;

        instance_create_layer(x + 28, y, "Instances", _stone_obj, {
            is_carried: true,
            drop_cooldown: 12,
            image_xscale: _sx,
            image_yscale: _sy
        });
    }
}