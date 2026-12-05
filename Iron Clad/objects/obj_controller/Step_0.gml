// cheat codes for testing
if (keyboard_check(vk_control)) {
    // Ctrl + C -> Jump to clearing
    if (keyboard_check_pressed(ord("C"))) {
        if (room_exists(rm_cursed_clearing)) {
            room_goto(rm_cursed_clearing);
        }
    }
	 if (keyboard_check_pressed(ord("R"))) {
		game_restart();
    }

    // Ctrl + V -> Jump to Village 
    if (keyboard_check_pressed(ord("V"))) {
        if (room_exists(Village)) {
            room_goto(Village);
        }
    }

    // Ctrl + O -> Jump to Castle
    if (keyboard_check_pressed(ord("O"))) {
        if (room_exists(Castle)) {
            room_goto(Castle);
        }
    }

    // Ctrl + T -> Jump to Throne Room
    if (keyboard_check_pressed(ord("T"))) {
        if (room_exists(Throne_room)) {
            room_goto(Throne_room);
        }
    }
}

if (!variable_instance_exists(id, "prev_player_hp")) {
    prev_player_hp = global.player_hp;
}

// sound
if (global.player_hp < prev_player_hp) {
    if (instance_exists(obj_audio)) {
        obj_audio.play_sfx("injury", 0.95, 1.05, 0.80);
    }
}

prev_player_hp = global.player_hp;

// death
if (global.player_hp <= 0 && room != DeathScreen) {
    global.player_hp = 0;
    room_goto(DeathScreen);
}