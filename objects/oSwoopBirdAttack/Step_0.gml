if state == states.attackEnemy
{
	//Slow Down
    if place_meeting(x,y,oEnemyPhoto)
    {
        d_speed = lerp_dt(d_speed,10,.3);
    } else d_speed = lerp_dt(d_speed,startSpeed,.2);
}