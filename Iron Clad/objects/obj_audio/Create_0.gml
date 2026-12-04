cutscene_room = rm_opening_cutscene;
bgm_instance = noone;
walk_instance = noone;
dialogue_instance = noone;

if (audio_exists(snd_background)) {
    bgm_instance = audio_play_sound(snd_background, 1, true);
    var _start_gain = (room == cutscene_room) ? 0.12 : 0.35;
    audio_sound_gain(bgm_instance, _start_gain, 0);
}
//helper
play_sfx = function(_key, _pmin = 0.94, _pmax = 1.06, _gain = 0.75) {
    var _snd = noone;

    switch (_key) {
        case "sword":
            _snd = snd_sword;
            break;

        case "pickup":
            _snd = snd_pickup;
            break;

        case "deposit":
            _snd = snd_pickup;
            _pmin = 0.80;
            _pmax = 0.80;
            _gain = 0.80;
            break;

        case "injury":
            _snd = snd_injury;
            break;
    }

    if (_snd != noone && audio_exists(_snd)) {
        var _inst = audio_play_sound(_snd, 8, false);
        audio_sound_pitch(_inst, random_range(_pmin, _pmax));
        audio_sound_gain(_inst, _gain, 0);
        return _inst;
    }

    return noone;
};