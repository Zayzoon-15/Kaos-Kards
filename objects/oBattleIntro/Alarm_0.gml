//@desc Enemy Begin Show

var _time = 50;

TweenFire(self,EaseOutCubic,TWEEN_MODE_ONCE,true,0,_time/60,"enemyShake",0,8);
TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,true,0,_time/60,"enemyXScale",enemyXScale,2);
TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,true,0,_time/60,"enemyYScale",enemyYScale,2);
TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,true,0,_time/60,"flashAlpha",0,.5);

d_alarm[1] = _time;