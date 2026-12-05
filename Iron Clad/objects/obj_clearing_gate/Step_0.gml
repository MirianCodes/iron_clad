if (!opening && talked_locked && instance_exists(obj_player)) {
    if (point_distance(x, y, obj_player.x, obj_player.y) > 120) {
        talked_locked = false;
    }
}

if (opening && obj_pushbox.open) {
    image_alpha -= 0.02;
    if (image_alpha <= 0) {
        instance_destroy();
    }
}