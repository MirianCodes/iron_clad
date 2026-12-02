if (variable_global_exists("castle_gate_unlocked") && global.castle_gate_unlocked) {
    instance_destroy();
    exit;
}

is_open = false;
fading_out = false;
fade_speed = 0.04;
image_alpha = 1;