///@desc Hit Enemy
if state == states.attackEnemy
{
	//Hurt Enemy
	hurtEnemy(value);
	
	//Hit Effect
	effectNumber(x,y,value,"damage");
	
	//Bread Effect
	var _bread = instance_create_layer(x,y,"Effects",oBreadHitEffect,{
		image_xscale : image_xscale,
		image_yscale : image_yscale
	});
    _bread.d_hspeed = -4;
	
	//Destroy
	instance_destroy();
}