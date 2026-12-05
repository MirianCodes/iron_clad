if (instance_exists(obj_dialogue)) exit;

if (instance_exists(obj_player)) {
	
	if(is_attacking){
		if(y<obj_player.y - 100){
				y = obj_player.y - 100;
				x = obj_player.x;
		}
				if(y>obj_player.y + 100){
				y = obj_player.y + 100;
				x = obj_player.x;
		}
				if(x<obj_player.x - 100){
				y = obj_player.y;
				x = obj_player.x-100;
		}
				if(x>obj_player.x + 100){
				y = obj_player.y;
				x = obj_player.x+100;
		}
	}

	if keyboard_check(ord("W")) or keyboard_check(vk_up){
		state = "Up";
	}
		else if keyboard_check(ord("D")) or keyboard_check(vk_right){
		state = "Right";
	}
		else if keyboard_check(ord("S")) or keyboard_check(vk_down){
		state = "Down";
	}
		else if keyboard_check(ord("A")) or keyboard_check(vk_left){
		state = "Left";
	}
		else{}
    
    if (keyboard_check_pressed(vk_space)) {
		is_attacking=true;
		
	
		alarm[0] = game_get_speed(gamespeed_fps)/2;

        // Play sword swing sound once when the attack starts
        if (instance_exists(obj_audio)) {
            obj_audio.play_sfx("sword", 0.93, 1.07, 0.75);
        }
		 switch(state){
				case("Up"):
				image_angle = 90;
				y = obj_player.y - 100;
				x = obj_player.x;
				break;
								case("Down"):
								image_angle = 270;
				y = obj_player.y +100;
				x = obj_player.x;
				break;
								case("Left"):
								image_angle = 180;
				y = obj_player.y;
				x = obj_player.x - 100;
				break;
								case("Right"):
								image_angle = 0;
				y = obj_player.y;
				x = obj_player.x + 100;
				break;
        }
    }
    
    
        

} else {
    instance_destroy();
}



