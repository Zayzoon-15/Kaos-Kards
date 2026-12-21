deltaAlarmSetup();

//Set Menu
global.menuOpen = true;
audioPlaySong(noone);

//Delay
var _delay = 30;

//Ease In
easeTime = 0;
TweenFire(self,EaseOutBack,TWEEN_MODE_ONCE,true,_delay/60,1,"easeTime",0,1);

//Bg
bgAlpha = 0;
cardAlpha = 0;
cardsX = 0;
cardsY = 0;
TweenFire(self,EaseOutCubic,TWEEN_MODE_ONCE,true,_delay/60,1,"bgAlpha",0,1);
TweenFire(self,EaseLinear,TWEEN_MODE_ONCE,true,_delay/60,1,"cardAlpha",0,1);

//Flash
flashAlpha = 0;

//Text
textScale = 0;

//Enemy 
info = global.currentEnemy == undefined ? enemyInfo.dog : global.currentEnemy;
enemyX = SCREEN_EDGE.right + sprite_get_width(sprite_index);
enemyY = ROOM_CENTER.y;
enemyXScale = 1;
enemyYScale = 1;
enemyShake = 0;

//Enemy Animation Setup
anims = new animManager(info);
anims.play("idle");

//Intro Animation
var _time = 60;
TweenFire(self,EaseOutCubic,TWEEN_MODE_ONCE,true,_delay/60,_time/60,"enemyX",enemyX,ROOM_CENTER.x - 100);
TweenFire(self,EaseOutBack,TWEEN_MODE_ONCE,true,_delay/60,_time/60,"enemyY",enemyY,ROOM_CENTER.y);
TweenFire(self,EaseOutBack,TWEEN_MODE_ONCE,true,_delay/60,_time/60,"enemyXScale",enemyXScale,1.5);
TweenFire(self,EaseOutBack,TWEEN_MODE_ONCE,true,_delay/60,_time/60,"enemyYScale",enemyYScale,1.5);
d_alarm[0] = _time+_delay+20;

//Sound
timeSourceCreate(_delay+10,function(){
    audio_play_sound(info.introSong,10,false);
},[],time_source_units_frames);

//Chance To Fight John Rod
if global.johnRodChance > 0 and irandom_range(1,100) <= global.johnRodChance
{
    global.currentEnemy = enemyInfo.rod;
    info = enemyInfo.rod;
}