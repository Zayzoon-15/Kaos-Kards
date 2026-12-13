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
}