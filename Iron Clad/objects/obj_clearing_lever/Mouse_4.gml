var _ctrl = instance_find(obj_clearing_puzzle_controller, 0);
if (instance_exists(_ctrl) && _ctrl.state == "IDLE" && !pulled) {
    pulled = true;
    image_xscale = -abs(image_xscale); //flip

    _ctrl.state = "SHOWING";
    _ctrl.show_index = 0;
    _ctrl.input_index = 0;
    _ctrl.active_tile = 0;
    _ctrl.timer = 20; 

    scr_show_dialogue(["Watch the tiles carefully..."]);
}