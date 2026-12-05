if (mouse_check_button_pressed(mb_left)) {
    var click_x = mouse_x;
    var click_y = mouse_y;
    if(point_in_rectangle(click_x,click_y,0,762,200,600)){
		game_restart();
	}
	}