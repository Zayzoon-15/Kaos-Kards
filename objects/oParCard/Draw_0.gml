//Set Shake
drawShakeX = random_range(-1,1)*shake;
drawShakeY = random_range(-1,1)*shake;
shake = lerp_dt(shake,shakeTarget,shakeEase);

//Get XScale Based On 3d Flip
drawXScale = global.cardFlip ? cos(degtorad(card3dRot)) : 1;

//Draw Shadow
if drawShadow {
	draw_sprite_ext(sprite_index, image_index, x+cardOffsetX+shadowX+drawShakeX, y+cardOffsetY+shadowY+drawShakeY, (image_xscale*drawXScale)-shadowSize, image_yscale-shadowSize, image_angle, c_black, (SHADOW_ALPHA*image_alpha)*shadowAlpha);
}

//Draw Card
drawCard3d(x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, sprite_index, global.currentDeck.sprite, card3dRot, image_angle);

//Draw Disabled
if disabled {
    drawCard3d(x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, sprite_index, global.currentDeck.sprite, card3dRot, image_angle,CARD_THICKNESS,c_red,image_alpha*.2);
    draw_sprite_ext(sCardDisable, 0, x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, image_xscale, image_yscale, image_angle, c_white, image_alpha);
}

//Draw Flash
shader_set(shFlash);

if flashAlpha > 0
{
    drawCard3d(x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, sprite_index, global.currentDeck.sprite, card3dRot, image_angle, CARD_THICKNESS, flashColor, flashAlpha);
}

//Reset Shader
shader_reset();

/*
//DEBUG STUFF
var _state = "Placed";
if state == CARD_STATES.HAND then _state = "Hand"; else if state == CARD_STATES.GRABBED then _state = "Grabbed";
draw_text(x,bbox_bottom + 10,$"CardId: {cardId}\nState: {_state}")