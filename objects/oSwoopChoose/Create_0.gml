//Delta
deltaAlarmSetup();

//Effect
effectStar(x,y,8,true,10,15);

//Get Target
targetEnemy = choose(0,1);

//Get Angle
var _angle = -90;
if targetEnemy then _angle = 90;

//Tween
var _time = 70;
TweenEasyRotate(500,_angle,0,_time/60,EaseInOutBack);

//Attack
d_alarm[0] = _time + 30;