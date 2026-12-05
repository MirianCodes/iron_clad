var _labels = (panel == "main") ? menu_main : menu_credits;
var _y0 = (panel == "main") ? btn_y0 : 900;

for (var i = 0; i < array_length(_labels); i++) {
    var _by  = _y0 + i * btn_gap;
    var _hov = (i == hover);

    draw_set_alpha(0.8);
    draw_set_color(_hov ? c_dkgray : c_black);
    draw_rectangle(btn_x - btn_w/2, _by - btn_h/2, btn_x + btn_w/2, _by + btn_h/2, false);

    draw_set_alpha(1);
    draw_set_color(_hov ? c_yellow : c_white);
    draw_rectangle(btn_x - btn_w/2, _by - btn_h/2, btn_x + btn_w/2, _by + btn_h/2, true);
    draw_text(btn_x, _by, _labels[i]);
}

if(panel == "credits"){
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text_ext_transformed(display_get_width()/3-200, 300, "These are credits.", 50, 1400,2,2,0);
}
if(panel == "controls"){
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_text_ext_transformed(display_get_width()/3-200, 300, "These are controls.", 50, 1400, 2,2,0);
}

