//@desc Exit

var _time = 50;

TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"enemyX",enemyX,SCREEN_EDGE.right + 200);
TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"enemyY",enemyY,ROOM_CENTER.y);
TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"enemyXScale",enemyXScale,1);
TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"enemyYScale",enemyYScale,1);
TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"easeTime",1,0);
TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,true,0,(_time-5)/60,"cardAlpha",1,0);
TweenEasyFade(1,0,0,(_time+10)/60,EaseInCubic);


with (oBattleIntroBtn) {
	TweenFire(self,EaseInBack,TWEEN_MODE_ONCE,true,0,_time/60,"y",y,SCREEN_HEIGHT + 50);
}

timeSourceCreate(_time+10,instance_destroy,[self],time_source_units_frames);

//Sound
audioPlaySfx(snBattleIntroClose);