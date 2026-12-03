if (variable_global_exists("throne_door_unlocked") && global.throne_door_unlocked) {
    instance_destroy();
    exit;
}

symbol_name = "Kingdom";
interact_range = 75;
if (!variable_instance_exists(id, "is_carried")) is_carried = false;
if (!variable_instance_exists(id, "drop_cooldown")) drop_cooldown = 0;

if (global.deposited_kingdom) {
    instance_destroy();
    exit;
}

if (global.held_symbol == symbol_name && !is_carried) {
    instance_destroy();
    exit;
}