if (instance_exists(obj_dialogue) || !instance_exists(obj_player)) exit;

var _in_range = (point_distance(obj_player.x, obj_player.y, x, y) <= interact_range);

if (_in_range && keyboard_check_pressed(ord("E"))) {
    if (global.held_symbol != "") {
        var _deposited = global.held_symbol;

        if (_deposited == "King") {
            global.deposited_king = true;
            with (obj_castle_stone_1) { is_carried = false; instance_destroy(); }
        } else if (_deposited == "Knight") {
            global.deposited_knight = true;
            with (obj_castle_stone_2) { is_carried = false; instance_destroy(); }
        } else if (_deposited == "Kingdom") {
            global.deposited_kingdom = true;
            with (obj_castle_stone_3) { is_carried = false; instance_destroy(); }
        }

        global.held_symbol = "";

        // sound
        if (instance_exists(obj_audio)) {
            obj_audio.play_sfx("pickup", 0.96, 1.04, 0.75);
        }

        // Check if all three stone have been placed
        if (global.deposited_king && global.deposited_knight && global.deposited_kingdom) {
            global.throne_door_unlocked = true;

            var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
            _box.dialogue_lines = [
                "* You place the " + _deposited + " Runestone onto the altar.",
                "* King, Knight, and Kingdom all resonate the path to the Throne Room groans open."
            ];
        } else {
            var _missing = [];
            if (!global.deposited_king)    array_push(_missing, "King");
            if (!global.deposited_knight)  array_push(_missing, "Knight");
            if (!global.deposited_kingdom) array_push(_missing, "Kingdom");

            var _need_str = (array_length(_missing) == 2)
                ? (_missing[0] + " and " + _missing[1])
                : _missing[0];

            var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
            _box.dialogue_lines = [
                "* You deposited the " + _deposited + " Runestone onto the altar.",
                "* Still needed: " + _need_str + "."
            ];
        }
    }
    // player is empty handed and dialogue showing what was needed
    else {
        if (global.deposited_king && global.deposited_knight && global.deposited_kingdom) {
            global.throne_door_unlocked = true;

            var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
            _box.dialogue_lines = [
                "* All three runestones King, Knight, and Kingdom rest upon the altar.",
                "* The Throne Room passage is unsealed."
            ];
        } else {
            var _missing = [];
            if (!global.deposited_king)    array_push(_missing, "King");
            if (!global.deposited_knight)  array_push(_missing, "Knight");
            if (!global.deposited_kingdom) array_push(_missing, "Kingdom");

            var _need_str = "";
            if (array_length(_missing) == 3) _need_str = "King, Knight, and Kingdom";
            else if (array_length(_missing) == 2) _need_str = _missing[0] + " and " + _missing[1];
            else if (array_length(_missing) == 1) _need_str = _missing[0];

            var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
            _box.dialogue_lines = [
                "* The altar bears three runestone slots for the Throne Room.",
                "* Runestones needed: " + _need_str + "."
            ];
        }
    }
}