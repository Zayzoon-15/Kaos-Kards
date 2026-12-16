//Dont Draw
if !cardVisible and oDeckBuilder.transition then exit;

//Set Scissor
var _scissor = gpu_get_scissor();
if !grabbed and !oDeckBuilder.transition and instance_exists(oDBContainer) then gpu_set_scissor(oDBContainer.scissorStuct);
if !grabbed and !oDeckBuilder.transition and instance_exists(oDBDeck) then gpu_set_scissor(oDBDeck.scissorStuct);


//Draw Card
event_inherited();

//Draw Favorite Sticker
if drawXScale > 0 and favorite
{
    draw_sprite_ext(sFavSticker, 0, x + cardOffsetX + drawShakeX, y + cardOffsetY + drawShakeY, image_xscale*drawXScale, image_yscale, image_angle, image_blend, image_alpha);
}

//Draw New Icon
if newCard
{
    newTextSine += .04;
    newTextScale = sineBetween(newTextSine,8,.8,1.1);
    draw_sprite_ext(sDBNew,0,(x + cardOffsetX+sprite_width/2)-10,(y + cardOffsetY-sprite_height/2)+10,newTextScale,newTextScale,0,c_white,image_alpha);
}

//Draw Card Amount
if room == rDeckBuilder2 and !grabbed
{
    //Values
    var _amountString = $"{maxCardAmount-cardAmount}x";
    var _amountPos = new Vector2((x + cardOffsetX+sprite_width/2)-10,(y + cardOffsetY+sprite_height/2)-10);
    var _amountWidth = 13;
    var _amountHeight = 12;
    
    //Draw Bg
    drawRectOutlined(_amountPos.x-_amountWidth,_amountPos.y-_amountHeight,_amountPos.x+_amountWidth,_amountPos.y+_amountHeight);
    
    //Draw Text
    textSetup(fnMain,fa_center,fa_middle);
    draw_text(_amountPos.x+1,_amountPos.y,_amountString);
}

//Reset Scissor
gpu_set_scissor(_scissor);