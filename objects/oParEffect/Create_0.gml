//Get Delta
event_inherited();

//Fade
fade = true;
fadeSpd = .05;
fadeInSpd = .1;
fadeOutSpd = .05;

//Life Span
lifespan = random_range(10,30);
life = 0;

//Scale
scaleEaseMethod = EASE_METHOD.LERP;
scaleTargetX = image_xscale;
scaleTargetY = image_yscale;
scaleVelX = 0;
scaleVelY = 0;

//Shake
shake = 0;
targetShake = 0;
shakeEase = .1;

//Shadow
drawShadow = true;

//Movement
spinSpd = 0;