x = oBRSpeaker.x + 11;
y = oBRSpeaker.y;

//Typing (only for words marked as typed)
if (typing && textChars < targetChars) {
    textChars = min(textChars + typeSpeed, targetChars);
}

if (element != undefined) element.reveal(floor(textChars));

//Box Animation
image_index += 0.2;
if (image_index >= image_number) image_index = 0;

//Finish Talking
if (!keepOpen && string_length(text) > 0 && floor(textChars) >= string_length(text)) {
    finishFrames++;
    if (finishFrames >= 60 && !goAway) {
        goAway = true;
        TweenEasyFade(1,0,0,20,EaseLinear);
        timeSourceCreate(20,instance_destroy,[self.id],time_source_units_frames);
    }
}