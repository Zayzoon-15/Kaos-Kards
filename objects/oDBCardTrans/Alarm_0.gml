///@desc Leave Animation

//Move
var _offset = 50;
var _x = room == rDeckBuilder2 ? oDBInsertHole.x - _offset : oDBInsertHole.x + _offset;
TweenEasyMove(x,y,_x,oDBInsertHole.y,0,.3,EaseInBack);

//Fade
TweenEasyFade(1,0,.25,.16,EaseLinear);

//Destroy
timeSourceCreate(25,function(){instance_destroy();},[],time_source_units_frames)