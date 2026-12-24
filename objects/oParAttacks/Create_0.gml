//Get Delta Time
event_inherited();

//Visual
flipSprite = false; //If The Sprite Should Flip Based on The Target
flipBackwards = false; //If it should flip the sprite backwards so targeting enemy is -1 and not 1 (MUST HAVE FLIP SPRITE ENABLED)
posBasedOnCard = false; //If The Attack Offset is Diffrent Based on The Target
newYPos = instance_exists(card) ? [card.bbox_top,card.bbox_bottom] : [y, y]; //[targetEnemy,targetPlayer];

//Image
scaleImage = false;
scaleEase = .3;
scaleSpring = new Vector2(.5, .5);
scaleEaseMethod = EASE_METHOD.LERP;
scaleTargetX = image_xscale;
scaleTargetY = image_yscale;
scaleVelX = 0;
scaleVelY = 0;

//Stats
hitOthers = false; //If It Should Damage Cards Directly
currentlyDamaging = false; //If Currrently Damaging
isCombo = false; //If the attack is a combo
ignoreShield = false; //If the attack should ignore the targets shield

#region Functions DONT CHANGE

hurtEffect = function(_x = x,_y = y,_starAmount = 5)
{
    //Get Card
    var _card = instance_place(x, y, oParCard);
    
    if !_card
    {
        //Number Effect
        effectNumber(_x,_y,-value, "damage");
        
        //Stars
        if _starAmount > 0 then effectStar(_x,_y,_starAmount,false,20,25);
    } else if _card.id != card.id {
        _card.hurt(value, _starAmount);
    }
}

damageTarget = function(_value = value)
{
	//Status
	currentlyDamaging = true;
	
	//Damage
    if targetEnemy
    {
        hurtEnemy(_value,ignoreShield,!isCombo);
    } else hurtPlayer(_value,ignoreShield,!isCombo);
}

moveToDir = function(_speed = 13,_setAngle = true,_dir = undefined)
{	
	//Get Direction
	if _dir == undefined
	{
		if targetEnemy then _dir = 90; else _dir = -90;
	}
	
	//Set Direction
	direction = _dir;
	
	//Set Angle
	if _setAngle
	{
		image_angle = direction;
	}

	//Move Towards Direction
	d_speed = _speed;
}


#endregion


//Change This One
action = function()
{
    damageTarget();
    hurtEffect();
}

//Happens When The Attack Is Reflected
reflected = function()
{
	
}


//Apply Options
alarm[0] = 1;