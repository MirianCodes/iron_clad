//music quiet during cutscene
if (bgm_instance != noone && audio_exists(snd_background)) {
    var _target_gain = (room == cutscene_room) ? 0.12 : 0.35;
    audio_sound_gain(bgm_instance, _target_gain, 500);
}
if (instance_exists(obj_dialogue)) {
    if (walk_instance != noone && audio_is_playing(walk_instance)) {
        audio_pause_sound(walk_instance);
    }

    if (audio_exists(snd_dialogue)) {
        if (dialogue_instance == noone || !audio_is_playing(dialogue_instance)) {
            dialogue_instance = audio_play_sound(snd_dialogue, 5, true);
            audio_sound_gain(dialogue_instance, 0.45, 0);
        }
    }
} else {
    if (dialogue_instance != noone) {
        audio_stop_sound(dialogue_instance);
        dialogue_instance = noone;
    }

    // walking
    var _is_moving = false;
    if (room != cutscene_room && instance_exists(obj_player)) {
        var _key_move = keyboard_check(ord("W")) || keyboard_check(ord("A")) ||
                        keyboard_check(ord("S")) || keyboard_check(ord("D")) ||
                        keyboard_check(vk_up) || keyboard_check(vk_left) ||
                        keyboard_check(vk_down) || keyboard_check(vk_right);
        var _pos_move = (obj_player.x != obj_player.xprevious) || (obj_player.y != obj_player.yprevious);
        _is_moving = _key_move || _pos_move;
    }

	if (_is_moving && audio_exists(snd_walking)) {
        if (walk_instance == noone) {
            walk_instance = audio_play_sound(snd_walking, 6, true);
            audio_sound_gain(walk_instance, 0.35, 0);
        } else if (audio_is_paused(walk_instance)) {
            audio_resume_sound(walk_instance);
            audio_sound_gain(walk_instance, 0.35, 0);
        } else if (!audio_is_playing(walk_instance)) {
            walk_instance = audio_play_sound(snd_walking, 6, true);
            audio_sound_gain(walk_instance, 0.35, 0);
        }
    } else if (walk_instance != noone && audio_is_playing(walk_instance)) {
        audio_pause_sound(walk_instance);
    }
}