///@desc Receive Message

//Damage
broadcastSprite("slashDamage", action);

//Animation
broadcastSprite("slashStartAnim", function(){
    card.followPlaced = false;
    card.goToTarget = false;
    card.easeAngle = false;
    card.playAnim([
        
        new cardAnim(0, "x", 1),
        new cardAnim(3, "x", -3),
        new cardAnim(3, "x", -4),
        new cardAnim(3, "x", 9),
        new cardAnim(3, "x", -5),
        new cardAnim(3, "x", 4),
        new cardAnim(3, "x", -1),
        new cardAnim(3, "followPlaced", true, false),
        new cardAnim(0, "goToTarget", true, false),
        new cardAnim(0, "easeAngle", true, false),
        
        
    ]);
})
