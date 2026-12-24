//Inherit the parent event
event_inherited();

if global.playerHp <= 0 or global.enemyHp <= 0 {
    instance_destroy();
    exit;
}

//Set Info To See It I Code
info ??= CardsAction.Bread;

//Value
value ??= 0;
value = ceil(value*global.valueMult);

//Add To Log
if targetEnemy
{
    global.lastCardsPlayed.player[cardId] = {
        info : info,
        value : value,
        index : cardPlacement
    };
} else {
    global.lastCardsPlayed.enemy[cardId] = {
        info : info,
        value : value,
        index : cardPlacement
    };
}

//Toggles
grabbable = false;

//Ease
scaleEaseMethod = EASE_METHOD.SPRING;
positionEaseMethod = EASE_METHOD.SPRING;

//Move Card
x = ROOM_CENTER.x;
y = targetEnemy ? room_height + sprite_height : -sprite_height;

//Animations
animCurve = acCard;
animCurveTarget = "x";
animCurveMult = 1;
curvePos = 0;



//Reduce Attack Values
if struct_exists(info,"genre") and info.genre == CARDACT_GENRES.ATTACK and value != undefined
{
	value = ceil(value*VALUE_MULT);
}

//Action
repeatedTimes = 0;
usedAct = false;
var _actTime = info.attackSpd * (targetEnemy ? global.cardsSpeed.player : global.cardsSpeed.enemy);
_actTime = clamp(_actTime, 5, 9999999);
if info.type == CARDTYPES.KAOS then _actTime = 60;
if combo then _actTime = 80;
    print(info.name, "Act speed", _actTime, "attackSpd", info.attackSpd, "Mult",  global.cardsSpeed.player );
d_alarm[0] = _actTime;


#region --- Custom Functions ---

/// @desc Make the card have juice
/// @param {bool} [_stars] [True] If it should have stars
/// @param {bool} [_starSound] [False] If it should have the stars sound effect
/// @param {bool} [_angle] [True] If it should rotate
/// @param {array<real>} [_angleAmount] [8,14] The amount it rotates [Lowest, Highest]
juice = function(_stars = true,_starSound = false,_angle = true,_angleAmount = [8,14])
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
		image_angle += random_range(_angleAmount[0],_angleAmount[1])*choose(-1,1);
	}
}

/// @desc The card hurt effect
/// @param {real} _value The damage amount
/// @param {real} [_starAmount] The star amount
hurt = function(_value, _starAmount = 5)
{
    //Shake
    shake += 25;
    
    //Scale
    setSize(1.2,1.2);
    
    //Number Effect
    effectNumber(x,y,-_value,"damage");
    
    //Stars
    if _starAmount > 0
    {
        effectStar(x,y,_starAmount,false,20,25);
    }
}

/// @desc Sets up the cards animation curve and plays it
/// @param {string} [_targetVar] ["x"] The varibale to be effected by the animation curve
/// @param {real} [_time] [.2] The time the animation lasts in seconds
/// @param {real} [_delay] [0] The animation delay
/// @param {function} [_easeMetod] [EaseLinear] The easing method (mainly leave untouched cause its an animation curve like use the curve bro)
/// @param {real} [_start] [0] The start curve position (again don't really touch)
/// @param {real} [_end] [1] The end curve position (no touchy)
setAnimCurve = function(_targetVar = "x", _time = .2, _delay = 0, _easeMetod = EaseLinear, _start = 0, _end = 1) {
    TweenFire(self,_easeMetod,TWEEN_MODE_ONCE,true,_delay,_time,"curvePos",_start,_end);
    animCurveTarget = _targetVar;
}

#endregion
