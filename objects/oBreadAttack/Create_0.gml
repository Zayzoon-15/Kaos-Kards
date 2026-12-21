//Inherit the parent event
event_inherited();

//Visual
flipSprite = true; //If The Sprite Should Flip Based on The Target
flipBackwards = false; //If it should flip the sprite backwards so targeting enemy is -1 and not 1 (MUST HAVE FLIP SPRITE ENABLED)
posBasedOnCard = true; //If The Attack Offset is Diffrent Based on The Target
newYPos = [card.bbox_top,card.bbox_bottom]; //[targetEnemy,targetPlayer];

//Stats
hitOthers = true; //If It Should Damage Cards Directly
currentlyDamaging = true; //If Currrently Damaging
isCombo = false; //If the attack is a combo
ignoreShield = false; //If the attack should ignore the targets shield

//Move
moveToDir(13);

//Juice
card.juice(true);

//Reduce Value
value *= .8;
value = clamp(value,1,99);

//Create More Bread
if breadId < 3
{
    d_alarm[1] = 15;
}

//Action
action = function()
{
    //Hurt Card
    damageTarget();
    hurtEffect();
    
    //Bread Hit Effect
    instance_create_layer(x,y,"Effects",oBreadHitEffect,{
       image_angle : image_angle 
    });
    
    //Destroy
    instance_destroy();
}