//Inherit the parent event
event_inherited();

//Set Info To See It I Code
info ??= CardsAction.Bread;

//Toggles
grabbable = false;

//Ease
scaleEaseMethod = EASE_METHOD.SPRING;
positionEaseMethod = EASE_METHOD.SPRING;

//Move Card
x = ROOM_CENTER.x;
y = targetEnemy ? room_height + sprite_height : -sprite_height;

//Fire Action
if autoFire {
    d_alarm[0] = 40;
}


//Animations
animCurve = acCard;
animCurveTarget = "x";
animCurveMult = 1;
curvePos = 0;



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


setAnimation = function() {
    
}

playAnimation = function() {
    
}