function scr_clearing_puzzle(_tile_num) {
    var _ctrl = instance_find(obj_clearing_puzzle_controller, 0);
    if (!instance_exists(_ctrl)) exit;
    if (_ctrl.state != "INPUT") exit; // Can't click while flashing sequence

    _ctrl.active_tile = _tile_num;
    _ctrl.alarm[0] = 12;

    if (_tile_num == _ctrl.sequence[_ctrl.input_index]) {
        _ctrl.input_index++;

        // Check if all 6 steps are right
        if (_ctrl.input_index >= _ctrl.seq_length) {
            _ctrl.state = "SOLVED";
            global.clearing_puzzle_solved = true;
            scr_show_dialogue(["* The ancient seal breaks... the clearing gate opens."]);

            with (obj_dialogue_zone) {
                instance_destroy();
            }

            with (obj_clearing_gate) {
                opening = true;
            }
        }
    } else {
        // Wrong tile reset 
        _ctrl.state = "IDLE";
        _ctrl.input_index = 0;
        scr_show_dialogue(["* Wrong sequence! Pull the lever to try again."]);

        with (obj_clearing_lever) {
            pulled = false;
            image_xscale = abs(image_xscale); // Flip lever 
        }
    }
}