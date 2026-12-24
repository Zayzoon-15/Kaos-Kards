//Destroy
if global.currentTourney != tourneyInfo.debut or !global.firstGame {
    instance_destroy();
    instance_destroy(oBRSkipDialogueBtn);
    exit;
}

global.tutorial = true;

//Dialogue lines
//[time, "word", typing (optional, default=false)]
introLines = [
    [ [0.75,"HEEYYYYY,",true], [1.7,"newbie!",true] ],
    [ [2.5,"Welcome"],[2.75,"aboard"],[3.3,"to"],[3.4,"the"] ],
	[ [3.53,"Kaos"],[3.9,"Kard"],[4.25,"Kompetition"] ],
	[ [5.4,"numbero"],[6.0,"uno!"] ],
	[ [6.96, " "] ],
    [ [7.4,"Youre"],[7.55,"probably"],[7.9,"wondering"] ], 
	[ [8.3,"where"], [8.55,"youve"],[8.7,"woken"],[9.0,"up"],[9.15,"at"] ],
	[ [9.65, " "] ],
    [ [10.0,"Weeeellll",true] ], // <--- TODO: make this tall
	[ [11.32,"this"],[11.5,"is"],[11.7,"your"] ],
	[ [12.1,"Kaos"],[12.54,"Kard"],[12.96,"break"],[13.25,"room!"] ],
    [ [14.08,"where"],[14.18,"you"],[14.34,"take"],[14.54,"your"] ],
	[ [14.73,"Kaos"],[15.08,"Kard"],[15.3,"scheduled"],[15.75,"breaks"] ],
    [ [16.35,"and"],[16.52,"rest"],[16.95,"before"] ],
	[ [17.2,"and"],[17.3,"after"],[17.82,"each"] ],
	[ [18.12,"Kaos"],[18.5,"Kard"],[18.8,"Kompetition."] ],
    [ [20.25,"Ill"],[20.35,"explain"],[20.75,"more"] ], 
	[ [20.95,"in"],[21.15,"due"],[21.32,"time,"] ],
    [ [22.0,"once"],[22.2,"we"],[22.32,"go"],[22.46,"to"] ], 
	[ [22.52,"the"],[22.63,"next"],[22.86,"room,"] ],
    [ [23.5,"where"],[23.57,"Ill"],[23.83,"give"],[23.94,"you"] ],
	[ [24.08,"a"],[24.23,"quick"],[24.46,"rundown"] ], 
	[ [25.27,"of"],[25.4,"what"],[25.6,"youre"] ],
	[ [25.82,"supposed"],[26.17,"to"],[26.29,"do,"] ],
    [ [26.69,"in"],[26.83,"case"],[27.06,"you"] ], 
	[ [27.24,"werent"],[27.58,"in"],[27.88,"which"] ],
	[ [28.18,"previously"],[28.67,"aware!"] ],
    [ [29.78,"Take"],[29.96,"your"],[30.1,"time"] ],
	[ [30.34,"in"],[30.45,"here"],[30.73,"since"] ],
	[ [30.78,"its"],[30.96,"your"],[31.15,"first"],[31.39,"break"] ],
    [ [32.5,"but"],[32.7,"dont"],[32.9,"take"] ],
	[ [33.2,"too"],[33.45,"long"] ],
	[ [34.2,"cause"],[34.38,"I"],[34.63,"get"],[34.76,"impatient"] ],
	[ [35.5, " "] ],
    [ [36.20,"and"],[36.28,"I"],[36.42,"dont"] ],
	[ [36.64,"got"],[36.78,"all"],[37.07,"day."] ],
    [ [38.39,"ok"],[38.6,"see"],[38.7,"you"],[38.76,"in"],[38.82,"a"],[38.93,"bit"] ],
	[ [39.36,"[wave]byeeeeee[/wave]",true] ] // <--- TODO: make this tall
];

bubble = noone;
voice = noone;
voiceSound = noone;
skipped = false;

//Skip dialogue variants
skipVariants = [
    {
        sound: voBRSkip1,
        lines: [
            [ [0.0,"okay"],[1.05,"bye"] ]
        ]
    },
    {
        sound: voBRSkip2,
        lines: [
            [ [0.07,"okay"] ],
			[ [0.85,"just"],[1.07,"move"],[1.37,"to"],[1.47,"the"] ],
			[ [1.57,"next"],[1.81,"room"],[2.08,"when"] ],
			[ [2.21,"youre"],[2.41,"ready"] ], 
			[ [3.02,"whatever"] ],
			[ [3.85," "] ],
			[ [4.43,"didnt"],[4.68,"care"],[4.82,"anyway"] ],
        ]
    },
    {
        sound: voBRSkip3,
        lines: [
            [ [0.11,"okay"] ],
			[ [0.85,"seems"],[1.10,"like"],[1.3,"youve"],[1.46,"got"] ],
			[ [1.57,"it"],[1.71,"all"],[1.90,"situated"] ],
			[ [2.60,"ill"],[2.81,"leave"],[3.0,"you"],[3.17,"to"],[3.3,"it"] ]
        ]
    },
    {
        sound: voBRSkip4,
        lines: [
            [ [0.01,"okay"] ],
			[ [0.56,"seems"],[0.81,"like"],[1.02,"youve"],[1.13,"got"] ],
			[ [1.28,"it"],[1.38,"all"],[1.65,"situated"] ],
			[ [2.42,"ill"],[2.68,"leave"],[2.86,"you"],[3.11,"to"],[3.3,"it"] ]
        ]
    },
    {
        sound: voBRSkip5,
        lines: [
            [ [0.05,"okay"] ],
			[ [0.68,"seems"],[0.86,"like"],[1.03,"youve"],[1.15,"got"] ],
			[ [1.28,"it"],[1.34,"all"],[1.60,"situated"] ],
			[ [2.40,"ill"],[2.58,"leave"],[2.73,"you"],[2.90,"to"],[2.98,"it"] ]
        ]
    },
    {
        sound: voBRSkip6,
        lines: [
            [ [0.08,"no"],[0.34,"you"],[0.55,"[shake]shut[/]"],[0.72,"[shake]up[/]"] ],
        ]
    },
    {
        sound: voBRSkip7,
        lines: [
            [ [0.10,"okay"] ],
			[ [0.52,"move"],[0.67,"to"],[0.75,"the"] ],
			[ [0.85,"next"],[1.06,"room"],[1.18,"when"] ],
			[ [1.28,"youre"],[1.38,"ready"] ], 
			[ [1.69,"whatever"] ]
        ]
    },
    {
        sound: voBRSkip8,
        lines: [
            [ [0.01,"ok"],[1.15,"[wave]byeeee[/wave]",true] ]
        ]
    },
    {
        sound: voBRSkip9,
        lines: [
            [ [0.07,"oh"],[0.16,"what"],[0.25,"if"] ],
			[ [0.36,"i"],[0.50,"just"],[0.72,"skipped"],[0.94,"you"] ],
			[ [1.13,"howd"],[1.35,"you"],[1.54,"feel"] ], 
			[ [1.74,"about"],[1.96,"that"],[2.17,"huh?"] ]
        ]
    },
    {
        sound: voBRSkip10,
        lines: [
            [ [0.1,"you"],[0.21,"dont"],[0.44,"tell"],[0.64,"me"] ], 
			[ [0.75,"when"],[0.87,"im"],[1.11,"done"],[1.35,"talking"] ]
        ]
    }
];

//Starts (or restarts) a piece of dialogue
startDialogue = function(_lines, _sound) {
    if (voice != noone && audio_is_playing(voice)) audio_stop_sound(voice);

    lines = _lines;
    lineIndex = 0;
    wordIndex = 0;
    voiceSound = _sound;
    voice = audio_play_sound(_sound, 1, false);

    if (instance_exists(bubble)) {
        if (bubble.goAway) { instance_destroy(bubble); bubble = noone; }
        else bubble.keepOpen = true;
    }
}

//Skip the talking
skipDialogue = function() {
    if (skipped) exit;
    skipped = true;
    var _v = skipVariants[irandom(array_length(skipVariants) - 1)];
    startDialogue(_v.lines, _v.sound);
}

//Play tutorial audio
startDialogue(introLines, voBRRadio);