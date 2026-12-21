///@desc Setup Card

//Set Info
info = CardsAction.Bread;
info = card.info;

//Set Sprite
sprite_index = info.sprite;

//Card Setup
cardComp = new Card();

//Image
rotAngle = true;
targetScale = 1;
shakeTarget = 0;
shakeEase = .1;
shake = 0;
flashAlpha = 0;
flashColor = c_white;
flashSpd = 0.03;

//Animation
animCurve = acCard;
angle = 0;
curvePos = 0;

//Shadow
shadowX = 0;
shadowY = 8;
shadowSize = 0.05;

//Value
value = card.value != undefined ? ceil(card.value*global.valueMult) : undefined;

//Reduce Attack Values
if struct_exists(info,"genre") and info.genre == CARDACT_GENRES.ATTACK and value != undefined
{
	value = ceil(value*VALUE_MULT);
}

//Action
var _actTime = info.attackSpd * (targetEnemy ? global.cardsSpeed.player : global.cardsSpeed.enemy);
if info.type == CARDTYPES.KAOS then _actTime = 60;
if combo then _actTime = 80;
    print(info.name, "Act speed", _actTime);
alarm[0] = _actTime;

//Repeat
repeatedTimes = 0;

//Set Uses
uses = info.uses;
var _usesArray = targetEnemy ? global.cardUses.player : global.cardUses.enemy;
if array_contains(_usesArray,info.name)
{
    for (var i = 0; i < array_length(_usesArray); i++) {
    	if _usesArray[i] == info.name then uses --;
    }
}

//Hover
canGrab = true;
hover = false;

//Disable
disabled = false;

//Add To Log
if targetEnemy
{
    global.lastCardsPlayed.player[cardId] = {
        info : info,
        value : card.value,
        index : card.index
    };
} else {
    global.lastCardsPlayed.enemy[cardId] = {
        info : info,
        value : card.value,
        index : card.index
    };
}

#region Functions

/// @desc Make the card have juice
/// @param {bool} [_stars] [True] If it should have stars
/// @param {bool} [_starSound] [False] If it should have the stars sound effect
/// @param {bool} [_angle] [True] If it should rotate
/// @param {array<real>} [_angleAmount] [8,14] The amount it rotates [Lowest, Highest]
cardJuice = function(_stars = true,_starSound = false,_angle = true,_angleAmount = [8,14])
{
    //Scale
    setSize(1.5,1.5);
    
    //Stars
    if _stars
    {
        effectStar(x,y,8,_starSound,10,15);
    }
    
    //Angle
	if _angle
	{
		angle += random_range(_angleAmount[0],_angleAmount[1])*choose(-1,1);
	}
}

/// @desc Makes the card shake from left to right
cardShake = function()
{
    TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,false,0,10,"curvePos",0,1);
}

/// @desc The card hurt effect
/// @param {real} _value The damage amount
/// @param {bool} [_stars] [True] If it should have stars
cardHurt = function(_value,_stars = true)
{
    //Shake
    shake += 25;
    
    //Scale
    setSize(1.2,1.2);
    
    //Number Effect
    effectNumber(x,y,-_value);
    
    //Stars
    if _stars
    {
        effectStar(x,y,5,false,20,25);
    }
}

/// @desc Makes the card flash
/// @param {real} [_flashAmount] [1] The amount it should flash
/// @param {Constant.Color} [_flashColor] [c_white] The flash color
/// @param {real} [_flashSpd] [0.03] The speed that the flash goes away
cardFlash = function(_flashAmount = 1,_flashColor = c_white,_flashSpd = 0.03)
{
    flashAlpha = _flashAmount;
    flashColor = _flashColor;
    flashSpd = _flashSpd;
}

/// @desc Makes the card shake in all directions
/// @param {real} [_shakeAmount] [1] The amount it should shake
/// @param {float} [_easeAmount] [.1] The ease amount
cardSetShake = function(_shakeAmount,_easeAmount = .1)
{
	shakeTarget = _shakeAmount;
	shakeEase = _easeAmount;
}


#endregion