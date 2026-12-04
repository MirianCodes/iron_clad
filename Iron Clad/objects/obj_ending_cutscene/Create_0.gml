slides = [
    {
        spr: noone,
        lines: [
            "You stand before the Wheel at last...",
            "To shatter it, you accept the ultimate sacrifice: to be bound to this armor forever. To become Iron Clad."
        ]
    },
    {
        spr: spr_ending_cutscene1,
        lines: [
            "With blade in hand, you strike at the core of the ancient Wheel.",
            "Its dark pulse surges against your steel as the curse begins to seal your fate."
        ]
    },
    {
        spr: spr_ending_cutscene2,
        lines: [
            "The Wheel shatters in a storm of light and broken stone.",
            "Every fracture echoes with the weight of your eternal vow."
        ]
    },
    {
        spr: spr_ending_cutscene3,
        lines: [
            "In silence and radiant light, the steel fuses to your soul forever.",
            "You are bound to the armor for eternity now Iron Clad, so the realm may be free."
        ]
    },
    {
        spr: spr_ending_cutscene4,
        lines: [
            "Beyond the ruins, peace and color return to the realm once more.",
            "The cycle is broken, and the kingdom stands restored."
        ]
    }
];

slide_index = 0;
phase = "fade_in";
alpha = 0;
fade_speed = 0.025;
room_fade_alpha = 0;

base_x = room_width * 0.5;
base_y = room_height * 0.44;
glide_offset_y = 18;
glide_lerp = 0.08;

spawn_current_slide_dialogue();

function spawn_current_slide_dialogue() {
    if (instance_exists(obj_dialogue)) {
        instance_destroy(obj_dialogue);
    }

    var _slide = slides[slide_index];
    var _inst = instance_create_layer(0, 0, "Instances", obj_dialogue);

    _inst.dialogue_lines = _slide.lines;
    _inst.current_line = 0;
    _inst.char_index = 0;
    _inst.active = true;
}