//Inherit
event_inherited();

//Set Visuals
flipSprite = false;
posBasedOnCard = true;

//Stats
hitOthers = true;
currentlyDamaging = false;
ignoreShield = true;
value *= 1.3;

//Juice
card.juice(false);


scaleImage = true;
scaleX = 0;
scaleY = 0;

//Move
moveToDir(5);

//Action
action = function()
{
    //Damage
    damageTarget();
    hurtEffect();
    
    //Destroy
    instance_destroy();
}