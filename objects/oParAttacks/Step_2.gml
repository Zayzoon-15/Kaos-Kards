//Inherit the parent event
event_inherited();

//Scale Image
if scaleImage {
    scaleX = lerp_dt(scaleX, targetScale, scaleEase);
    scaleY = lerp_dt(scaleY, targetScale, scaleEase);
} else {
    scaleX = image_xscale;
    scaleY = image_yscale;
}