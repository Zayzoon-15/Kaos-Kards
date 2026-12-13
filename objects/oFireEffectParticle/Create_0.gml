event_inherited();

//Fall
d_gravity = .2 * (targetEnemy ? 1 : -1);

//Choose A Direction
dir = choose(1,-1);

//Move
d_vspeed = irandom_range(3,5) * (targetEnemy ? -1 : 1);
d_hspeed = irandom_range(2,7) * dir;

//Rotate
rotateSpd = .01;

//Value
value = irandom_range(2,8);