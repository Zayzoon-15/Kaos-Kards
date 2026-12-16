//Text Area
maxWidth = 160;
maxHieght = 60;

//Text State
text = "";
textChars = 0;      // characters currently visible
targetChars = 0;    // characters that should be visible by now
typing = false;
typeSpeed = 0.4;    // characters per frame for typed words
textScale = 1;
textOffset = new Vector2();
wordEnds = [];

element = undefined;

image_speed = 0;

//Finish Talking
finishFrames = 0;
goAway = false;
keepOpen = false;

//Dialogue lines
//_words = [time, "word", typing (optional, default=false)]
setLine = function(_words) {
    var s = "";
    wordEnds = [];
    for (var i = 0; i < array_length(_words); i++) {
        if (i > 0) s += " ";
        s += _words[i][1];
        array_push(wordEnds, string_length(s));
    }
    text = string_upper(s);
    textChars = 0;
    targetChars = 0;
    typing = false;

    // fit the whole box
	textSetup(fonts.BRSpeaker, fa_left, fa_top, c_white, 1);
	var _font = font_get_name(draw_get_font());    // get font name
	drawReset();
	
	scribble_glyph_set(_font, all, SCRIBBLE_GLYPH.SEPARATION, 15, false)

	element = scribble(text)
		.starting_format(_font, c_black)
		.align(fa_center, fa_center)
		.fit_to_box(maxWidth - 40, maxHieght - 12)
		.reveal(0);
}

//Reveal word
revealWord = function(_i, _typed) {
    targetChars = wordEnds[_i];
    typing = _typed;
    if (!_typed) textChars = targetChars;
    element.reveal(floor(textChars));
}