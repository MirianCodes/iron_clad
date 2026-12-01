//idle, showing, input, solved states
state = "IDLE";
sequence = [1, 3, 2, 4, 1, 3];
seq_length = array_length(sequence);

show_index = 0;
input_index = 0;
active_tile = 0;

flash_on_time = 25;
flash_off_time = 15;
timer = 0;

if (global.clearing_puzzle_solved) {
    state = "SOLVED";
    instance_destroy(obj_clearing_gate);
    with (obj_clearing_lever) {
        pulled = true;
        image_xscale = -abs(image_xscale);
    }
}