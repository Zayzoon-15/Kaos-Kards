///@desc Kaos Done

//Hurt Loser
var _amount = irandom_range(25,35)*global.valueMult;
if loser == 1
{
	hurtEnemy(_amount);
} else hurtPlayer(_amount);

//Destroy
instance_destroy();
instance_destroy(oBrawlMobile);

//Finish
eventKaosCardDone();