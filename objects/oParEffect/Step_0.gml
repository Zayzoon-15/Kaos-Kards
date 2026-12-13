//Spin
image_angle += delta(spinSpd);

//Fade
if fade
{
	//Check Life Span
	if life > lifespan
	{
	    image_alpha -= delta(fadeOutSpd);
        
        //Destroy
	    if image_alpha < 0 then instance_destroy();
        
	} else {
        life += delta();
        if image_alpha < 1 then image_alpha += delta(fadeInSpd);
    }
	
}

//Shake
shake = lerp_dt(shake, targetShake, shakeEase);

//Scale
if scaleEaseMethod == EASE_METHOD.LERP {
    image_xscale = lerp_dt(image_xscale, scaleTargetX, .3);
    image_yscale = lerp_dt(image_yscale, scaleTargetY, .3);
} else {
    scaleVelX = spring(image_xscale, scaleVelX, scaleTargetX, .3, .2);
    scaleVelY = spring(image_yscale, scaleVelY, scaleTargetY, .3, .7);
    image_xscale += scaleVelX;
    image_yscale += scaleVelY;
}
