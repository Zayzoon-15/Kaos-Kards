//Inherit the parent event
event_inherited();

//Value Round
value = round(value);

//Get Target Size
var _scale = clamp(.6 + abs(value) / 40, .6, 1.5);
if crit then _scale += .2;
scaleTargetX = _scale;
scaleTargetY = _scale;

//Scale
scaleEaseMethod = EASE_METHOD.SPRING;
setSize(0);

//Fade
image_alpha = 0;
lifespan = 40;

//Move
d_vspeed = -clamp(6 + (abs(value) / 40)*1.5, 5, 20);
d_hspeed = crit ? random_range(-1,1) : random_range(-1.5, 1.5);
spinSpd = -d_hspeed * .1;
d_gravity = .2;

//Set Type Style
switch (type) {
	case "heal":
        baseColor = #5de37c;
        value = abs(value);
    break;

	case "damage":
        baseColor = #f77777;
        shake = 10;
        value = -abs(value);
    break;

	case "shield":
        baseColor = #47a0ff;
    break;
}

//Crit Effect
if crit {
    shake = 20;
    baseColor = #ffc34a;
    spinSpd = -sign(d_hspeed) * .2;
}