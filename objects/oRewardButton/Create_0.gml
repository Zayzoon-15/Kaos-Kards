//Inherit
event_inherited();

//Button
canHover = true;
isMenuButton = true;

//Info
drawInfo = false;
text = "This One!";

//Text
textXScale = 0;
TweenEasyFade(0,1,0,10/60,EaseOutCubic);


//Action
action = function()
{
    //Fade Menu
    with oCardReward {TweenEasyFade(1,0,0,15/60,EaseLinear);}
    with oReward {
        TweenEasyFade(1,0,0,15/60,EaseLinear);
        for (var i = 0; i < array_length(extra); i++) {
        	with extra[i]
            {
                TweenEasyFade(1,0,0,15/60,EaseLinear);
            }
        }
    }
    TweenEasyFade(1,0,0,15/60,EaseLinear);
    
    //Destroy Menu
    timeSourceCreate(15,instance_destroy,[oReward],time_source_units_frames);
}