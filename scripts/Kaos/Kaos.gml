/////////////////////////
///// KAOS ACTIONS /////
///////////////////////

//This is where all koas card attacks go

/* HOW TO
 * All functions should look like this
 * function kaosActionTemp(_targetEnemy)
 * All actions have to call eventKaosCardDone to show that they are done
 * MAKE SURE ALL KAOS ACTIONS HAVE A WAY TO CALL eventKaosCardDone TO FINISH THE ACTION
*/



///@self oAttackCard
function kaosActionSwoop(_targetEnemy)
{
	//Create Bread Attack
	instance_create_layer(_card.x,_card.y-150,"Attacks",oSwoopChoose);
	
	//Juice
	_card.juice(true);
    
    //Finish
    timeSourceCreate(4,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionDiscard(_targetEnemy)
{
	//Show Message
	createAlertMessage("Discard Bin Cleaned Up");
	
	//Juice
	cardJuice(true,true);
	
	//Double Values
	global.discards = 0;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionHandy(_targetEnemy)
{
	//Show Message
	createAlertMessage("Hand Size Increased");
	
	//Juice
	cardJuice(true,true);
	
	//Double Values
	global.handsize += 1;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionSwap(_targetEnemy)
{
	//Show Message
	createAlertMessage("All Cards Swapped");
	
	//Juice
    angle += 360 * choose(-1,1);
    cardJuice(true,false,false);
	
	#region Swap Cards
	
	//Get Actions
	var _playersActs = playerActions;
	var _enemyActs = enemyActions;
	
	//Change Actions
	playerActions = _enemyActs;
	enemyActions = _playersActs;
	
	#endregion
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionHigh(_targetEnemy)
{
	//Get Value
	var _value = 1.1;
    repeat checkCardUses(kaosCards.high.name,"All") {
    	_value += .1;
    }
	
	//Show Message
	createAlertMessage($"All Values Multiplied By {string_format(_value,0,1)}");
	
	//Juice
	cardJuice(true,true);
	
	//Increase Value
	global.valueMult = _value;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionDestroy(_targetEnemy)
{
	//Move Card    
    targetX += _targetEnemy ? -200 : 200;
	
	//Create Card
    instance_create_depth(ROOM_CENTER.x,-200,depth,oDeckWreckerCard,{
		targetEnemy : _targetEnemy
	});

    //Finish
    timeSourceCreate(3,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionFreeze(_targetEnemy)
{	
    //Show Message
	createAlertMessage("Slots Frozen For Next Round");
	
	//Sound
	audioPlaySfx(snFreeze);
    
    //Juice
    cardJuice();
    
    //Get Array
    var _array = _targetEnemy ? global.disabledSlots.enemy : global.disabledSlots.player;
    
    //Get Target Slot
    var _slot = irandom_range(1,3); //1-3 for only action slots
    //Make Sure Same Numbers Dont Repeat
    while _array[_slot]
    {
        _slot = irandom_range(1,3);
    }
    
    //Disable Slot
    _array[_slot] = true; 
    
    //Finish
    timeSourceCreate(2,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionRps(_targetEnemy)
{
    //Change Song
    audioPlaySong(global.currentEnemy.customSong.minigame);
    
	//Create Text
	instance_create_layer(0,0,"Attacks",oRpsText);
	
	//Create Choices
	var _offset = sprite_get_width(sRpsChoice) * 2;
	for (var i = 0; i < 3; ++i) {	
	    instance_create_layer(ROOM_CENTER.x + (_offset*(i-1)),ROOM_CENTER.y,"Attacks",oRpsChoice,{
			choiceId : i
		});
	}
	
	//Star Sound
	audioPlaySfx([snStars1,snStars2]);
	
	//Destroy Card
	instance_destroy();
}


///@self oAttackCard
function kaosActionBrawl(_targetEnemy)
{
	//Create Map
	instance_create_layer(x,bbox_top+45,"Effects",oBrawlSetup);
	
	//Change Pos
	targetY += 50;
}


///@self oAttackCard
function kaosActionSticky(_targetEnemy)
{
    //Remove Card
    var _lostCard = noone;
    if _targetEnemy
    {
        _lostCard = enemyDeck[irandom_range(0,array_length(enemyDeck)-1)];
        array_push(global.enemyRemovedCards,_lostCard);
        
        array_push(global.playerAddCards,_lostCard);
    } else {
        _lostCard = playerDeck[irandom_range(0,array_length(playerDeck)-1)];
        array_push(global.playerRemovedCards,_lostCard);
        
        array_push(global.enemyAddCards,_lostCard);
    }
    
    //Print
    if _targetEnemy
    {
        print("Enemy Lost", _lostCard);
    } else print("Player Lost", _lostCard);
    
    //For Now
    createAlertMessage("Imagine A Sticky Hand Grabbing A Card");
    
    //Finish
    timeSourceCreate(2,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionHotdog(_targetEnemy)
{
	//Create Map
    instance_create_depth(0,0,depth + 1,oHotdog_old);
	
	//Change Pos
	targetY = room_height - (sprite_get_height(sCardBlank)/2 + 30);
}


///@self oAttackCard
function kaosActionBrokenDefense(_targetEnemy)
{
	//Juice
	cardJuice(true,true);
    
    //Remove Health
    var _value = irandom_range(10,20);
    if _targetEnemy
    {
        if global.playerMaxHp > 25 then global.playerMaxHp -= _value;
        global.playerMaxHp = max(global.playerMaxHp,25);
        
    } else {
        if global.enemyMaxHp > 25 then global.enemyMaxHp -= _value;
        global.enemyMaxHp = max(global.enemyMaxHp,25);
    }
    
	
	//Give Shield
    var _maxHp = _targetEnemy ? global.playerMaxHp : global.enemyMaxHp;
    attackEffectAdd(effectInfo.shield,_maxHp,!_targetEnemy);
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionRerun(_targetEnemy)
{
	//Show Message
	createAlertMessage("Retrigger All Cards");
	
	//Juice
	cardJuice(true,true);
    
    //Increase Repeat
    global.repeatTimes += 1;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionVampire(_targetEnemy)
{
	//Show Message
    var _string = _targetEnemy ? "Player" : "Enemy";
	createAlertMessage($"All {_string} Card Values Halfed");
    
    //Get Values
    var _values = [0,0,0];
    for (var i = 1; i < ds_list_size(playerActions); i++) {
        if ds_list_find_value(playerActions,i) != undefined
        {
        	var _card = ds_list_find_value(playerActions,i);
            
            _values[i-1] = floor(_card.value/2);
            
            var _newCard = _card;
            _card.value -= _values[i-1];
            ds_list_set(playerActions,i,_newCard);
        }
    }
    
    //Create Vampire Card
    instance_create_depth(room_width/2,490,300,oVampire,{
        values : _values,
        targetEnemy : _targetEnemy
    });
	
	//Juice
	cardJuice(true,true);
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionFast(_targetEnemy)
{
    //Speed Change
    var _mult = random_range(1.8,2.5);
    
    //Show Message
    createAlertMessage($"Cards speed increased by {string_currency_prettify(_mult,"x",1,false)}");
    
    //Juice
    cardJuice(true,true);
    
    //Add Speed
    if _targetEnemy
    {
        global.cardsSpeed.player *= _mult;
    } else global.cardsSpeed.enemy *= _mult;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionSlow(_targetEnemy)
{
    //Speed Change
    var _mult = random_range(.1,.7);
    
    //Show Message
    createAlertMessage($"Cards speed decreased by {string_currency_prettify(_mult,"x",1,false)}");
    
    //Juice
    cardJuice(true,true);
    
    //Add Speed
    if _targetEnemy
    {
        global.cardsSpeed.enemy *= _mult;
    } else global.cardsSpeed.player *= _mult;
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionHpShare(_targetEnemy)
{
	////Show Message
	//createAlertMessage("Health bars connected");
    //
    ////Juice
    //cardJuice(false,false);
    //effectHearts(x,y,3,false,0,0,5,5);
    
    //Create Hug
    instance_create_depth(x,y,depth,oHug);
    targetY += 80;
}


///@self oAttackCard
function kaosActionSpeedrun(_targetEnemy)
{
	//Show Message
	createAlertMessage("Speed");

    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}


///@self oAttackCard
function kaosActionHotsauce(_targetEnemy)
{
	//Show Message
	createAlertMessage("Hotsauce Applied");
	
	//Juice
	cardJuice(true,true);
    
    //Set Effects For All
    var _func = function(_value,_targetEnemy)
    {
        attackEffectAdd(effectInfo.fire,ceil(_value*.2),_targetEnemy);
    }
    array_push(global.healEffects.player,_func);
    array_push(global.healEffects.enemy,_func);
    
    //Finish
    timeSourceCreate(1.5,eventKaosCardDone);
}