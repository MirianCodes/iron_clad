if (cooldown > 0 || instance_exists(obj_dialogue)) exit;

var _unlocked = (variable_global_exists("throne_door_unlocked") && global.throne_door_unlocked) ||
                (global.deposited_king && global.deposited_knight && global.deposited_kingdom);

if (_unlocked) {
    if (room_exists(target_room)) {
        global.next_spawn_x = spawn_x;
        global.next_spawn_y = spawn_y;
        room_goto(target_room);
    }
} else if (msg_cooldown <= 0) {
    msg_cooldown = 45; // Prevents dialogue from spamming while trigger

    var _box = instance_create_layer(0, 0, "Instances", obj_dialogue);
    _box.dialogue_lines = [
        "* The massive Throne Room doors are sealed shut.",
        "* Place all three runestones on the altar to unlock them."
    ];
}