//Inherit the parent event
event_inherited();

//Scale
if scaleImage {
    if scaleEaseMethod == EASE_METHOD.LERP {
        scaleX = lerp_dt(scaleX, scaleTargetX, scaleEase);
        scaleY = lerp_dt(scaleY, scaleTargetY, scaleEase);
    } else {
        scaleVelX = spring(scaleX, scaleVelX, scaleTargetX, scaleEase, scaleSpring.x);
        scaleVelY = spring(scaleY, scaleVelY, scaleTargetY, scaleEase, scaleSpring.y);
        scaleX += scaleVelX;
        scaleY += scaleVelY;
    }
} else {
    scaleX = image_xscale;
    scaleY = image_yscale;
}
