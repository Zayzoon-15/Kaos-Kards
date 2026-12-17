//Inherit
event_inherited();

//Visual
posBasedOnCard = true; //If The Attack Offset is Diffrent Based on The Target
newYPos = [card.bbox_top - 50,card.bbox_bottom + 50]; //[targetEnemy,targetPlayer];
if targetEnemy then y = newYPos[0] else y = newYPos[1]; //Update Position NOW

//Info
flipSprite = false;
hitOthers = false;

//Set Size
setSize(2,2);

//Fade
TweenEasyFade(1,0,.8,1,EaseLinear);
timeSourceCreate(110,function(){instance_destroy();},[],time_source_units_frames);

//Give Stuff
var _value = ceil(value);
var _stealValue = ceil(value*.7);
if targetEnemy
{
    global.playerComboMeter += _value;
    global.enemyComboMeter -= _stealValue;
    
    //Enemy Get Mad
    if instance_exists(oEnemyPhoto) then oEnemyPhoto.anim.play("hurt", "idle", 140);
} else {
    global.playerComboMeter -= _stealValue;
    global.enemyComboMeter += _value;
    
    //Enemy Get Happy
    if instance_exists(oEnemyPhoto) then oEnemyPhoto.anim.play("win", "idle", 140);
}

//Sound
audioPlaySfx(snTaunt);