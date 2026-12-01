if (variable_global_exists("clearing_puzzle_solved") && global.clearing_puzzle_solved && room == rm_cursed_clearing) {
    instance_destroy();
}