if mouse_check_button_pressed(mb_left) then pressed = true;

if mouse_check_button_released(mb_left) and pressed and !close
{
    if textShow > string_length(text)
    {
        //Close Bubble
        TweenEasyFade(1,0,0,20/60,EaseInCubic);
        TweenEasyScale(1,1,.5,.5,0,30/60,EaseInBack);
        timeSourceCreate(35,instance_destroy,[self],time_source_units_frames);
        close = true;
    } else {
        //Force Show Text
        textShow = string_length(text) + 1;
        forceShow = true;
        
        //Sound
        audioPlaySfx(snComboTick,1.7,1.8,.8);
    }
    
    pressed = false;
}