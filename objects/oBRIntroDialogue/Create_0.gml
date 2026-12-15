//Dialogue lines
//[time, "word", typing (optional, default=false)]
introLines = [
    [ [0.75,"HEEYYYYY,",true], [1.7,"newbie!",true] ],
    [ [2.5,"Welcome"],[2.75,"aboard"],[3.3,"to"],[3.4,"the"] ],
	[ [3.53,"Kaos"],[3.9,"Kard"],[4.25,"Kompetition"],[5.4,"numbero"],[6.0,"uno!"] ],
	[ [6.96, " "] ],
    [ [7.4,"You're"],[7.55,"probably"],[7.9,"wondering"],[8.3,"where"] ],
	[ [8.55,"you've"],[8.7,"woken"],[9.0,"up"],[9.15,"at..."] ],
	[ [9.65, " "] ],
    [ [10.0,"Weeeellll",true],[11.32,"this"],[11.5,"is"],[11.7,"your"] ],
	[ [12.1,"Kaos"],[12.54,"Kard"],[12.96,"break"],[13.25,"room!.."] ],
    [ [14.08,"where"],[14.18,"you"],[14.34,"take"],[14.54,"your"] ],
	[ [14.73,"Kaos"],[15.08,"Kard"],[15.3,"scheduled"],[15.75,"breaks"] ],
    [ [16.35,"and"],[16.52,"rest"],[16.95,"before"],[17.2,"and"],[17.3,"after"],[17.82,"each"] ],
	[ [18.12,"Kaos"],[18.5,"Kard"],[18.8,"Kompetition."] ],
    [ [20.25,"I'll"],[20.35,"explain"],[20.75,"more"],[20.95,"in"],[21.15,"due"],[21.32,"time,"] ],
    [ [22.0,"once"],[22.2,"we"],[22.32,"go"],[22.46,"to"],[22.52,"the"],[22.63,"next"],[22.86,"room,"] ],
    [ [23.5,"where"],[23.57,"I'll"],[23.83,"give"],[23.94,"you"] ],
	[ [24.08,"a"],[24.23,"quick"],[24.46,"rundown"],[25.27,"of"],[25.4,"what"] ],
    [ [25.6,"you're"],[25.82,"supposed"],[26.17,"to"],[26.29,"do,"] ],
    [ [26.69,"in"],[26.83,"case"],[27.06,"you"],[27.24,"weren't"],[27.58,"in"] ],
	[ [27.88,"which"],[28.18,"previously"],[28.67,"aware!"] ],
    [ [29.78,"Take"],[29.96,"your"],[30.1,"time"],[30.34,"in"],[30.45,"here"] ],
	[ [30.73,"since"],[30.78,"it's"],[30.96,"your"],[31.15,"first"],[31.39,"break..."] ],
    [ [32.5,"but"],[32.7,"don't"],[32.9,"take"],[33.2,"too"],[33.45,"long,"] ],
	[ [34.2,"'cause"],[34.38,"I"],[34.63,"get"],[34.76,"impatient,"] ],
	[ [35.5, " "] ],
    [ [36.20,"and"],[36.28,"I"],[36.42,"don't"],[36.64,"got"],[36.78,"all"],[37.07,"day."] ],
    [ [38.39,"ok"],[38.6,"see"],[38.7,"you"],[38.76,"in"],[38.82,"a"],[38.93,"bit"] ],
	[ [39.36,"[wave]byeeeeee",true] ]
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
            [ [0.0,"ok"],[0.21,"see"],[0.28,"you"],[0.35,"in"],[0.42,"a"],[0.53,"bit"] ],
			[ [0.96,"[wave]byeeeeee",true] ]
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