if (!triggered && instance_exists(obj_player)) {
    var _near_wheel = place_meeting(x, y, obj_player) || (point_distance(x, y, obj_player.x, obj_player.y) <= 700);
    var _interact = keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space);

    if (_near_wheel && _interact) {
        triggered = true;
        global.ending_sequence_active = true;

        if (instance_exists(obj_audio)) {
            obj_audio.play_sfx("sword", 0.95, 1.05, 0.85);
        }

        if (room_exists(rm_ending_cutscene)) {
            room_goto(rm_ending_cutscene);
        }
    }
}