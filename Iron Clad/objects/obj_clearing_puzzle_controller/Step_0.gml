if (instance_exists(obj_dialogue)) exit;

if (state == "SHOWING") {
    timer--;
    if (timer <= 0) {
        if (active_tile != 0) {
            active_tile = 0;
            show_index++;
            timer = flash_off_time;
        } else {
            if (show_index < seq_length) {
                active_tile = sequence[show_index];
                timer = flash_on_time;
            } else {
                state = "INPUT";
                input_index = 0;
                scr_show_dialogue(["Repeat the 6-step sequence."]);
            }
        }
    }
}