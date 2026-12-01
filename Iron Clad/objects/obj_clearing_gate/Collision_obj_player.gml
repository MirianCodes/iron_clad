if (!opening) {
    // Keep player from walking past the gate until puzzle is complete
    if (instance_exists(other)) {
        other.x = other.xprevious;
        other.y = other.yprevious;
    }

    // Show locked dialogue once per approach
    if (!talked_locked && !instance_exists(obj_dialogue)) {
        talked_locked = true;
        scr_show_dialogue([
            "The clearing gate is sealed shut.",
            "Something on the altar in the clearing must answer first."
        ]);
    }
}