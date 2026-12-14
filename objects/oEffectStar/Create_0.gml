//Inherit the parent event
event_inherited();

//Movement
d_gravity = .5;
d_vspeed = -random_range(5,8);
d_hspeed = random_range(1,5)*dir;
spinSpd = random_range(1,5)*dir;

//Image
chooseRandomImage();

//Scale
var _scale = random_range(.7,1.3);
setSize(_scale,_scale);