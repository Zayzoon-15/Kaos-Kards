//Inherit the parent event
event_inherited();

//Visual
flipSprite = true;
//card.rotAngle = false;

//Stats
currentlyDamaging = true;

//Functions
action = function()
{
    //Set Right Effect Position
    var _y = targetEnemy ? bbox_top+50 : bbox_bottom-50;
    
    //Effects
    effectNumber(x,_y,-value, "damage");
    effectStar(x, _y, 5, false, 0, 0, 25, 40);
    damageTarget();
    
    //Play Enemy Card Animation
    var _card = instance_place(x, y, oParCard);
    if _card {
        _card.followPlaced = false;
        _card.goToTarget = false;
        _card.easeAngle = false;
        _card.playAnim([
            new cardAnim(0, "flashAlpha", 1, false),
            new cardAnim(0, "flashSpd", 1, false),
            new cardAnim(3, "x", -14),
            new cardAnim(3, "x", 25),
            new cardAnim(3, "x", -7),
            new cardAnim(3, "x", -2),
            new cardAnim(3, "x", -1),
            new cardAnim(3, "followPlaced", true, false),
            new cardAnim(0, "goToTarget", true, false),
            new cardAnim(0, "easeAngle", true, false),
        ]);
        
        //Extra Flash PAZAZZ
        flashBg(.1);
    }
    
}