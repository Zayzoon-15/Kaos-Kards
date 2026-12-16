//Sync with voice over
var t = audio_sound_get_track_position(voice);

//Show the dialogue
while (lineIndex < array_length(lines) && t >= lines[lineIndex][wordIndex][0]) {
    var line = lines[lineIndex];
    var word = line[wordIndex];

    if (wordIndex == 0) {
        if (!instance_exists(bubble)) {
            bubble = instance_create_layer(oBRSpeaker.x + 11, oBRSpeaker.y, "Speaker", oBRBubble);
            bubble.keepOpen = true;
        }
        bubble.setLine(line);
    }

    bubble.revealWord(wordIndex, array_length(word) > 2 && word[2]);

    wordIndex++;
    if (wordIndex >= array_length(line)) {
        wordIndex = 0;
        lineIndex++;
    }
}

//Finish the dialogue
if (lineIndex >= array_length(lines)) {
    with (oBRBubble) {
        keepOpen = false;
        if (text == "") instance_destroy();
    }
    instance_destroy();
}