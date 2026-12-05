

if (distance_to_object(obj_player) < 20) {
	if(keyboard_check_pressed(ord("F"))){
var dx = ((obj_player.bbox_left + obj_player.bbox_right) / 2) - ((bbox_left + bbox_right) / 2);
var dy = ((obj_player.bbox_top + obj_player.bbox_bottom) / 2) - ((bbox_top + bbox_bottom) / 2);
var hw = ((bbox_right - bbox_left) + (obj_player.bbox_right - obj_player.bbox_left)) / 2;
var hh = ((bbox_bottom - bbox_top) + (obj_player.bbox_bottom - obj_player.bbox_top)) / 2;

if (abs(dx / hw) > abs(dy / hh)) {
    if (dx < 0) {
		push(4); // right
	}
    else  {
		push(3);
	} // left
} else {
    if (dy < 0) push(2); // down
    else        push(1); // up
}
}
}

function push(dir){
	with(underneath){
		
	switch(dir){
		case 1: //push up
		 if(nb_up != noone){
			 other.x = nb_up.x;
			 other.y = nb_up.y;
		 }
		 break;
		 		case 2: //push down
		 if(nb_down != noone){
			 other.x = nb_down.x;
			 other.y = nb_down.y;
		 }
		 break;
		 		case 3: //push left
		 if(nb_left != noone){
			 other.x = nb_left.x;
			 other.y = nb_left.y;
		 }
		 break;
		 case 4: //push right
		 if(nb_right != noone){
			 other.x = nb_right.x;
			 other.y = nb_right.y;
		 }
		 break;
	}
	}
	underneath = instance_position(x, y, obj_boxgrid); 
}

if(x=1664 && y=608){
	open = true;
}
if(x=1696 && y=1184){
	open = true;
}


			
