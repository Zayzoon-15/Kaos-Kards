
broadcastSprite("laserStartShake",function() {
    
    card.followPlaced = false;
    card.goToTarget = false;
    card.easeAngle = false;
    
    var _anim = [
        new cardAnim(0, "x", -1),
        new cardAnim(3, "x", 2),
        new cardAnim(3, "x", -3),
        new cardAnim(3, "x", 4),
        new cardAnim(0, "y", 4),
        new cardAnim(6, "y", -4),
        new cardAnim(0, "x", -2)
    ];
    
    //Add Repeating Animation
    var _x = card.x;
    var _y = card.y;
    repeat (16) {
        array_push(_anim,
            new cardAnim(3, "x", _x-1, false),
            new cardAnim(0, "y", _y-1, false),
            new cardAnim(3, "x", _x+1, false),
            new cardAnim(0, "y", _y+1, false),
            new cardAnim(3, "x", _x-3, false),
            new cardAnim(0, "y", _y-3, false)
        );
    }
    
    //Reset Card
    array_push(_anim,
        new cardAnim(3, "followPlaced", true, false),
        new cardAnim(0, "goToTarget", true, false),
        new cardAnim(0, "easeAngle", true, false)
    );
    
    //Play Animation
    card.playAnim(_anim);
    
});

broadcastSprite("laserStartSound",function() {
    
    //Get Laser Insts
    var _insts = 0;
    with (oLaserAttack) {
    	if self.id != other.id
        {
            _insts ++;
        }
    }
    
    //Set Gain
    var _gain = 1 - (_insts*.05);
    
    //Play Sound
    laserSound = audioPlaySfx(snLaser,1,1,1,1,.1);
    
    //Clash
    beamSprite = sLaserClashStart;
	
});

broadcastSprite("laserStartAttack",function(){
	currentlyDamaging = true;
    
    flashBg(.3);
});