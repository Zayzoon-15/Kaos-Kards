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