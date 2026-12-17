deltaAlarmSetup();

//Image
currentAnim = 0;
frame = 0;
animationEnd = false;

//Animation
animPos = 1;
animSpd = 0.05;

//Play
winner = false;
outcome = "";
played = false;

//Set Scale
image_xscale = handId == 0 ? 1 : -1;

//Slide In
var _startX = handId == 0 ? -sprite_width : room_width + sprite_get_width(sprite_index);
var _targetX = handId == 0 ? -80 : room_width + 80;
TweenEasyMove(_startX,y,_targetX,y,0,.33,EaseOutBack);

//Hand Animate
handDown = 0;
d_alarm[0] = 40;

//Sound
soundPlayed = false;

//Name Tag
nameTagAlpha = 1;
TweenFire(self,EaseLinear,0,true,120/60,40/60,"nameTagAlpha",1,0);