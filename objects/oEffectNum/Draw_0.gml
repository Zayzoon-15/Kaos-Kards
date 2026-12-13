//Get Shake
var _shakeX = random_range(-1, 1) * shake;
var _shakeY = random_range(-1, 1) * shake;

//Setup
textSetup(fonts.numberOutline,fa_center,fa_middle,baseColor,image_alpha);

//Get String
var _string;
if value >= 0
{
    _string = $"+{value}";
} else _string = value;

//Draw Text
draw_text_transformed(x + _shakeX,y + _shakeY,_string,image_xscale,image_yscale,image_angle);

//Reset
drawReset();
