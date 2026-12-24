//Increase Sine Times
if instance_exists(oReward) and oReward.canInteract
{
    sineTimes.x += .01;
    sineTimes.y += .01;
    sineTimes.angle += .02;
}

//Move Position
cardOffsetX = sineBetween(sineTimes.x,5,-5,5);
cardOffsetY = sineBetween(sineTimes.y,5,-5,5);
targetAngle = sineWave(sineTimes.angle,5,3,0);

//Selected Juice
if rewardSelected {
    
    //Set Scale
    scaleNormalX = .9;
    scaleNormalY = .9;
    
    //Show Outline
    outlineAlpha = lerp_dt(outlineAlpha, 1, .3);
    
} else {
    
    //Set Scale
    scaleNormalX = .7;
    scaleNormalY = .7;
    
    //Hide Outline
    outlineAlpha = lerp_dt(outlineAlpha, 0, .3);
    
}