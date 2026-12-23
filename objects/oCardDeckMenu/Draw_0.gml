//Inherit the parent event
event_inherited();

//Draw Placed
if cardPlaced and showPlaced
{
    drawCard3d(x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, sprite_index, global.currentDeck.sprite, card3dRot, image_angle,CARD_THICKNESS,c_black,image_alpha*.5);
}