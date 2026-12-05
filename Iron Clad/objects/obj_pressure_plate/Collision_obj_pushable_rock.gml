is_pressed = place_meeting(x, y, obj_pushable_rock);

// Trigger gate state change only when pressure changes
if (is_pressed != was_pressed) {
    if (instance_exists(target_gate)) {
        target_gate.is_open = is_pressed;
    }
    was_pressed = is_pressed;
}