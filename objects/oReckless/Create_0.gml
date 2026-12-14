//Inherit the parent event
event_inherited();

//Damage
value *= 1.4;

//Visual
posBasedOnCard = true;

//Stats
currentlyDamaging = false;

//Directiond
dir = 1;
if !targetEnemy then dir = -1;

//Show Up
TweenEasyFade(0,1,0,.3,EaseOutCubic);
TweenEasyScale(1,0,1,1.5*dir,0,.5,EaseOutBack);
d_alarm[1] = 50;

//Action
action = function()
{
    //Damage Target
    var _y = bbox_top;
    if !targetEnemy then _y = bbox_bottom;
    hurtEffect(x,_y);
    damageTarget();
    
    //Damage Self Slightly
    var _value = floor(value*.7);
    if targetEnemy
    {
        hurtPlayer(_value);
    } else hurtEnemy(_value);
    
    card.hurt(_value);
    
}