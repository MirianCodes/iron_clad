if (variable_global_exists("castle_gate_unlocked") && global.castle_gate_unlocked) {
    instance_destroy();
    exit;
}


lever_id = 0;        
is_pulled = false;
lever_state = 0;     
interact_range = 500; 

// Scale tracking
base_xscale = image_xscale;
base_yscale = image_yscale;