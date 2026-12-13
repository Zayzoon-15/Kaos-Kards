//Get Shake
var _shakeX = random_range(-1, 1) * shake;
var _shakeY = random_range(-1, 1) * shake;

//Draw Shadow
if drawShadow
{
    var _shadowX = (x - (room_width/2))*.03;
    _shadowX = clamp(_shadowX,-5,5);
    draw_sprite_ext(sprite_index,image_index,x+_shadowX+_shakeX,y+2+_shakeY,image_xscale-.1,image_yscale-.1,image_angle,c_black,SHADOW_ALPHA*image_alpha);
}

//Draw Sprite
draw_sprite_ext(sprite_index,image_index,x + _shakeX,y + _shakeY,image_xscale,image_yscale,image_angle,image_blend,image_alpha);