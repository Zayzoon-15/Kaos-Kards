///@desc Create Kaos Card

//Create Card Function
var _createCard = function(_info, _targetEnemy) {
    
    instance_create_layer(ROOM_CENTER.x, ROOM_CENTER.y, "Cards", oCardAttack, {
        info : _info.info,
    });
    
    
}

//Play Combo Or Actions
if enemyKaos == undefined and playerKaos == undefined
{
    playerFirst = choose(true,false);
    d_alarm[1] = 5; //10 
}


//Play Players Card
if (playerFirst or enemyKaos == undefined) and playerKaos != undefined
{
    //Create Card
    _createCard(playerKaos,true);
    
    //Reset Kaos
    playerKaos = undefined;
	
	//Stop Other Code
	exit;
}

//Play Enemies
if (!playerFirst or playerKaos == undefined) and enemyKaos != undefined
{
    //Create Card
    _createCard(enemyKaos,false);
    
    //Reset Kaos
    enemyKaos = undefined;
}

