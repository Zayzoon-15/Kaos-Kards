// Inherit the parent event
event_inherited();

//Button
canHover = true;
isMenuButton = true;

//Info
drawInfo = false;
text = "Remaining";
textXScale = 0;

//Distance
distX = x - oDeckShowMenu.x;
distY = y - oDeckShowMenu.bbox_bottom;

TweenEasyFade(0,1,0,10/60,EaseOutCubic);

//Action
action = function()
{
    oDeckShowMenu.showPlaced = true;
    
    //Juice
    oCardDeckMenu.image_xscale += .1;
    oCardDeckMenu.image_yscale += .1;
}