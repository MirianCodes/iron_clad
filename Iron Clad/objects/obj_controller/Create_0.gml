global.player_hp = 5;
global.max_hp = 5;
global.player_speed = 3;
global.sword_damage = 1;
global.guilt = 0; // 0 = Normal, 1-4 = Medium, 5+ = High, might change depending on gameplay.
global.wheel_used = false;
global.double_damage_timer = 0; // for powerups
global.speed_boost_timer = 0;
global.forced_guilt_timer = 0;
global.village_intro_seen = false;
prev_player_hp = global.player_hp;

global.next_spawn_x = undefined;
global.next_spawn_y = undefined;
global.clearing_puzzle_solved = false;
global.castle_gate_unlocked = false;

// throne door deposit system variables
global.held_symbol = "";             // king knight or kingdom
global.deposited_king = false;
global.deposited_knight = false;
global.deposited_kingdom = false;
global.throne_door_unlocked = false;
global.held_scale_x = 1;
global.held_scale_y = 1;