///@desc Round Over

//Attacks Exists
var _attcksExists = instance_exists(oParAttacks);
with oAttackEffect
{
	if info.type == EFFECT_TYPE.HARM and !effectDone then _attcksExists = true;
}

//Cards Still Not Used
with oCardAttack {
    if !disabled and !usedAct {
        _attcksExists = true;
    }
}

//Loop Again If There Are Attacks Left
if _attcksExists
{
	d_alarm[2] = 30;
	exit;
}

//Round Over Message
createAlertMessage("Round Over",30,room_width/2,(room_height/2)-60);
audioPlaySfx(snRoundEnd);

//Set Kaos Over
kaosOver = true;

//Create Button
d_alarm[3] = 30;