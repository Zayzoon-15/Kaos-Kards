//Draw Bg
draw_set_colour(c_black);
draw_set_alpha(.9 * image_alpha);
draw_rectangle(SCREEN_EDGE.left,0,SCREEN_EDGE.right,SCREEN_HEIGHT,false);

//Rotate
if canInteract then targetAngle -= angleSpd;
image_angle = lerp_dt(image_angle,targetAngle,.1);

//Draw Flash
drawReset();
draw_self();

#region Draw Text

//Setup
textSetup(fnMain,fa_center,fa_top,c_white,image_alpha);
var _scale = 3 * image_yscale;

//Text
var _text = "Take A Card From Your Enemy";
if special {
    _text = "You Got [wave]Uhhh...[/wave]";
}

draw_text_scribble(x, y - 300, $"[scale,{_scale}]{_text}");

//Reset Draw
drawReset();

#endregion