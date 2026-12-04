if (instance_exists(obj_player)) {
    x = obj_player.x + 100;
    y = obj_player.y - 10;
    
    if (keyboard_check_pressed(vk_space) && !is_attacking) {
        is_attacking = true;
        attack_timer = 12;

        // Play sword swing sound once when the attack starts
        if (instance_exists(obj_audio)) {
            obj_audio.play_sfx("sword", 0.93, 1.07, 0.75);
        }
    }
    
    if (is_attacking) {
        attack_timer--;
        image_angle = -20;
        
        if (attack_timer <= 0) {
            is_attacking = false;
            image_angle = 0;
        }
    } else {
        image_angle = 0;
    }
} else {
    instance_destroy();
}