if (global.deposited_knight) {
    instance_destroy();
    exit;
}

if (drop_cooldown > 0) {
    drop_cooldown--;
}

// --- CARRYING STATE ---
if (is_carried) {
    if (global.held_symbol != symbol_name) {
        is_carried = false;
        exit;
    }

    if (instance_exists(obj_player)) {
        var _side = (obj_player.image_xscale < 0) ? -1 : 1;
        x = obj_player.x + (28 * _side);
        y = obj_player.y + sin(current_time * 0.006) * 3;
        depth = obj_player.depth - 1;

        if (!instance_exists(obj_dialogue) && drop_cooldown <= 0 && keyboard_check_pressed(ord("E"))) {
            is_carried = false;
            global.held_symbol = "";
            drop_cooldown = 12;

            x = obj_player.x + (36 * _side);
            y = obj_player.y;
            depth = obj_player.depth;
        }
    }
    exit;
}
if (instance_exists(obj_dialogue) || !instance_exists(obj_player)) exit;

var _in_range = (point_distance(obj_player.x, obj_player.y, x, y) <= interact_range);

if (_in_range && drop_cooldown <= 0 && keyboard_check_pressed(ord("E"))) {
    if (global.held_symbol == "") {
        global.held_symbol = symbol_name;
        global.held_scale_x = image_xscale;
        global.held_scale_y = image_yscale;
        is_carried = true;
        drop_cooldown = 12;
		
        if (instance_exists(obj_audio)) {
            obj_audio.play_sfx("pickup", 0.96, 1.04, 0.70);
        }

        var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
        _box.dialogue_lines = [
            "* You picked up the " + symbol_name + " Runestone. (Press E again to drop it)"
        ];
    } else {
        var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
        _box.dialogue_lines = [
            "* You are already carrying the " + global.held_symbol + " Runestone.",
            "* Press E while holding it to set it down first."
        ];
    }
}