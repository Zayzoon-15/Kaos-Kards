///@desc Place Cards

var _createCombo = function(_card,_targetEnemy)
{
    //Create Cards
    for (var i = 0; i < 3; i++) {
        var _inst = instance_create_layer(getXPos(i),_targetEnemy ? room_height - yOffset : yOffset,"Cards",oCardAttack,{
            info : _card.info,
            value : _card.value,
            cardPlacement : _card.index,
            targetEnemy : _targetEnemy,
            combo : true,
            cardId : i
        });
    }

}

var _createCards = function(_targetEnemy = true)
{
    //Setup
    var _list = _targetEnemy ? playerActions : enemyActions;
    var _totalTime = 0;
    
    for (var i = 1; i < 4; i++) {
        
        //Get Card
        var _card = ds_list_find_value(_list,i);
        
        //Create Card
        if _card != undefined and _card != 0
        {
            //Get Speed
            var _speed = _card.info.showSpd * (_targetEnemy ? global.cardsSpeed.player : global.cardsSpeed.enemy);
            var _showTime = _speed + (40 * (i-1));
            _totalTime += _showTime;
            
            //PRINT FOR DEBUG
            print($"CARDPLAYED: {_card.info.name}",$"TARGET ENEMY: {_targetEnemy}",$"SPEED: {_speed}",$"SHOW TIME: {_showTime}",$"VALUE: {_card.value}");
            
            //Create Cards Later Based On Speed
            timeSourceCreate(_showTime,function(_x,_y,_targetEnemy,_card,_index){
                
                instance_create_layer(_x,_y,"Cards",oCardAttack,{
                    targetEnemy : _targetEnemy,
                    info : _card.info,
                    value : _card.value,
                    cardPlacement : _card.index,
                    cardId : _index
                });
                
            },[getXPos(i-1),_targetEnemy ? room_height - yOffset : yOffset,_targetEnemy,_card,i-1],time_source_units_frames);
        }
        
    }
    
    //End Kaos
    d_alarm[2] = _totalTime*.7 + 30;
}


//Play Normal Cards
if !ds_list_find_value(playerActions,0) and !ds_list_find_value(enemyActions,0)
{
    _createCards(true);
    _createCards(false);
}


//Play Player Combo
if (playerFirst or !ds_list_find_value(enemyActions,0)) and ds_list_find_value(playerActions,0)
{
	//Set Combo Value
	var _ogInfo = ds_list_find_value(playerActions,1);
	for (var i = 2; i < ds_list_size(playerActions); ++i) {
		_ogInfo.value += ds_list_find_value(playerActions,i).value;
	    ds_list_set(playerActions,2,_ogInfo);
	}
	
    //Create Combos
    _createCombo(ds_list_find_value(playerActions,1),true);
    
    //Set Values
    ds_list_set(playerActions,0,false);
    
	//Remove Other Actions
	ds_list_clear(playerActions);
	
    //Stop Other Code
	exit;
} 

//Play Enemy Combo
if (!playerFirst or !ds_list_find_value(playerActions,0)) and ds_list_find_value(enemyActions,0)
{
	//Set Combo Value
	var _ogInfo = ds_list_find_value(enemyActions,1);
	for (var i = 2; i < ds_list_size(enemyActions); ++i) {
		_ogInfo.value += ds_list_find_value(enemyActions,i).value;
	    ds_list_set(enemyActions,2,_ogInfo);
	}
	
    //Create Combos
    _createCombo(ds_list_find_value(enemyActions,1),false);
    
    //Set Values
    ds_list_set(enemyActions,0,false);
    
	//Remove Other Actions
	ds_list_clear(enemyActions);
}