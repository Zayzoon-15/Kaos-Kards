///@desc Attack

//Create Bread
instance_create_layer(0,0,"Effects",oSwoopBreadAttack,{
	targetEnemy : targetEnemy,
	value : irandom_range(7,15),
    card: card
});

//Destroy
d_alarm[1] = 60;