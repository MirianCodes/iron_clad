if (instance_exists(obj_dialogue)) exit;
draw_text_transformed(100,1000,"P to show controls",1.6,1.6,0);

if(overlay ==true){
	 draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);
    draw_set_color(c_white);
	draw_text_transformed(100,100,"WASD or Arrow Keys to move \n E to interact or pickup \nSPACE to atttack \n F to open checkpoint wheel or push box \n V to spin wheel, K to skip \n ESC to leave this menu.",1.6,1.6,0);
}

