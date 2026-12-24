//Draw Outline
//drawCard3d(x + cardOffsetX + drawShakeX + sineBetween(sineTimes.x,4,-2,2), y + cardOffsetY + drawShakeY + sineBetween(sineTimes.x,6,-2,2), sprite_index, global.currentDeck.sprite, card3dRot, image_angle,CARD_THICKNESS,c_black,outlineAlpha,image_xscale+outlineWidth+.05,image_yscale+outlineWidth+.05);
gpu_set_fog(true, outlineColor, 0, 1);
drawCard3d(x + cardOffsetX + drawShakeX + sineBetween(sineTimes.x,4,-2,2), y + cardOffsetY + drawShakeY + sineBetween(sineTimes.x,6,-2,2), sprite_index, global.currentDeck.sprite, card3dRot, image_angle,CARD_THICKNESS,image_blend,outlineAlpha,image_xscale+outlineWidth,image_yscale+outlineWidth);
gpu_set_fog(false, c_white, 0, 0);

//Draw Normal
event_inherited();