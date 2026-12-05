var _labels = (panel == "main") ? menu_main : menu_credits;
var _y0 = (panel == "main") ? btn_y0 : 900;
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

hover = -1;
for (var i = 0; i < array_length(_labels); i++) {
    var _by = _y0 + i * btn_gap;
    if (point_in_rectangle(_mx, _my, btn_x - btn_w/2, _by - btn_h/2, btn_x + btn_w/2, _by + btn_h/2)) {
        hover = i;
}
}

if (mouse_check_button_pressed(mb_left) && hover != -1) {
    switch (_labels[hover]) {
        case "START GAME": 
		room_goto(rm_opening_cutscene); 
		break;
        case "CREDITS":   
		panel = "credits"; 
		break;
        case "BACK":
		panel = "main"; 
		break;
		case "CONTROLS":
		panel = "controls";
		break;
}
}

if (panel == "main" && keyboard_check_pressed(vk_enter)) room_goto(rm_opening_cutscene);
if (panel == "credits" && keyboard_check_pressed(vk_escape)) panel = "main";
if (panel == "controls" && keyboard_check_pressed(vk_escape)) panel = "main";