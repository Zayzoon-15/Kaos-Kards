//Inherit the parent event
event_inherited();

//Movement
d_gravity = .5;
d_vspeed = -random_range(2,12);
d_hspeed = random_range(3,6)*dir;
spinSpd = random_range(.5,2)*dir;

//Image
fadeOutSpd = .02;
chooseRandomImage();

//Scale
var _scale = random_range(.4,1.1);
setSize(_scale,_scale);