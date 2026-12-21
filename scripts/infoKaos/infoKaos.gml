function CardsKaos() {
	
	static Swoop = new createCardKaos("Swoop", "Targets either the enemy or the player and causes a swarm of birds to attack", sCardSwoop);
	Swoop.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Create Bread Attack
    	instance_create_layer(_card.x,_card.y-150,"Attacks",oSwoopChoose,{
            card : _card,
        });
    	
    	//Juice
    	_card.juice(true);
        
        //Finish
        timeSourceCreate(4,eventKaosCardDone);
	}
	
	static Discard = new createCardKaos("Clean Up", "Cleans the discard bin for all players", sCardDiscard);
	Discard.use = function(_card = oAttackCard, _targetEnemy = false) {
        
        //Show Message
    	createAlertMessage("Discard Bin Cleaned Up");
    	
    	//Juice
    	_card.juice(true,true);
    	
    	//Double Values
    	global.discards = 0;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static Handy = new createCardKaos("Handy", "Increases everyones hand size by 1", sCardHandy, 4);
	Handy.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Show Message
    	createAlertMessage("Hand Size Increased");
    	
    	//Juice
    	_card.juice(true,true);
    	
    	//Double Values
    	global.handsize += 1;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static High = new createCardKaos("Inflation","",sCardHigh);
	High.desc = function() {
        //Get Value
    	var _value = 1.1;
        repeat checkCardUses("Inflation","All") {
        	_value += .1;
        }
        
		//Return Full Description (MIGHT MAKE IT SO UPDATING VALUES CAN BE USED IN STRINGS)
        return $"All values are multiplied by [s][m]x {string_format(_value,0,1)}[/] for the current round[s][lg](The value increases by .1 after every use)"
	}
	High.use = function(_card = oAttackCard, _targetEnemy = false) {
		
        //Get Value
    	var _value = 1.1;
        repeat checkCardUses("Inflation","All") {
        	_value += .1;
        }
    	
    	//Show Message
    	createAlertMessage($"All Values Multiplied By {string_format(_value,0,1)}");
    	
    	//Juice
    	_card.juice(true,true);
    	
    	//Increase Value
    	global.valueMult = _value;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
        
	}
	
	static Swap = new createCardKaos("Swap", "Swaps both the players hands", sCardSwap);
	Swap.use = function(_card = oAttackCard, _targetEnemy = false) {
        
        //Show Message
    	createAlertMessage("All Cards Swapped");
    	
    	//Juice
        _card.image_angle += 360 * choose(-1,1);
        _card.image_xscale = 1.4;
        _card.image_yscale = 1.4;
        effectStar(_card.x,_card.y,8,true,10,15);
    	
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
	
	static Destroy = new createCardKaos("Deck Wrecker", "Destroys one random card from enemies hand", sCardDestroy);
	Destroy.use = function(_card = oAttackCard, _targetEnemy = false) {
        instance_create_depth(ROOM_CENTER.x,-200,depth,oDeckWreckerCard,{
    		targetEnemy : _targetEnemy,
            card : _card
    	});
	}
	
	static Freeze = new createCardKaos("Freezing Ace", "[aq]Freezes[/] a random slot from the enemies side making it unusable", sCardFreeze);
	Freeze.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Show Message
    	createAlertMessage("Slots Frozen For Next Round");
    	
    	//Sound
    	audioPlaySfx(snFreeze);
        
        //Juice
        _card.juice();
        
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
	
	static Rps = new createCardKaos("Rock Paper Scissors", "Play rock paper scissors against the enemy", sCardRps);
	Rps.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Change Song
        audioPlaySong(global.currentEnemy.customSong.minigame);
        
    	//Create Text
    	instance_create_layer(0,0,"Attacks",oRpsText);
    	
    	//Create Choices
    	var _offset = sprite_get_width(sRpsChoice) * 2;
    	for (var i = 0; i < 3; ++i) {	
    	    instance_create_layer(ROOM_CENTER.x + (_offset*(i-1)),ROOM_CENTER.y,"Attacks",oRpsChoice,{
    			choiceId : i,
                card : _card
    		});
    	}
    	
    	//Star Sound
    	audioPlaySfx([snStars1,snStars2]);
    	
    	//Move Card
        _card.placedY += 200;
	}
	
	static Brawl = new createCardKaos("Retro Brawler Card", "Play smash bros bro lets smash rn bro >:D", sCardBrawl);
	Brawl.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Create Map
    	instance_create_layer(_card.x,_card.bbox_top+45,"Effects",oBrawlSetup, {
            card : _card
        });
    	
    	//Change Pos
    	_card.placedY += 50;
	}
	
	static Sticky = new createCardKaos("Sticky Hand", "Use a sticky hand to steal a card from the enemy", sCardSticky, 4);
	Sticky.use = function(_card = oAttackCard, _targetEnemy = false) {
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
	
	static Hotdog = new createCardKaos("Hotdog!", "Compete in a hotdog eating contest with the enemy to gain [g]health", sCardHotdog);
	Hotdog.use = function(_card = oAttackCard, _targetEnemy = false) {
        
        //Create Map
        instance_create_depth(0,0,depth + 1,oHotdog,{
            card : _card
        });
    	
        //Change Pos
    	_card.placedY = room_height - (sprite_get_height(sCardBlank)/2 + 30);
	}
	
	static BrokenDefense = new createCardKaos("Broken Defense", "Gain  [m]100%[/]  of [g]max health[/] as [b]shield[/] but reduce [g]max health[/] by a random amount", sCardBrokenDefense);
	BrokenDefense.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Juice
    	_card.juice(true,true);
        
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
	
	static Rerun = new createCardKaos("Rerun", "Retrigger all cards played this round again", sCardRerun);
	Rerun.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Show Message
    	createAlertMessage("Retrigger All Cards");
    	
    	//Juice
    	_card.juice(true,true);
        
        //Increase Repeat
        global.repeatTimes += 1;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static Vampire = new createCardKaos("Vampire", "Halfs all card values and applies them to the next round", sCardVampire);
	Vampire.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Show Message
        var _string = _targetEnemy ? "Player" : "Enemy";
    	createAlertMessage($"All {_string} Card Values Halfed");
        
        //Get Values
        var _values = [0,0,0];
        for (var i = 1; i < ds_list_size(playerActions); i++) {
            if ds_list_find_value(playerActions,i) != undefined
            {
            	var _foundCard = ds_list_find_value(playerActions,i);
                
                _values[i-1] = floor(_foundCard.value/2);
                
                var _newCard = _foundCard;
                _foundCard.value -= _values[i-1];
                ds_list_set(playerActions,i,_newCard);
            }
        }
        
        //Create Vampire Card
        instance_create_depth(room_width/2,490,300,oVampire,{
            card : _card,
            values : _values,
            targetEnemy : _targetEnemy
        });
    	
    	//Juice
    	_card.juice(true,true);
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static Sugar = new createCardKaos("Sugar Rush", "Makes all your cards [o]faster[/] by a random amount for the current round[s][lg](cards will be weaker after speeds are changed)", sCardSugar);
	Sugar.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Speed Change
        var _mult = random_range(1.8,2.5);
        
        //Show Message
        createAlertMessage($"Cards speed increased by {string_currency_prettify(_mult,"x",1,false)}");
        
        //Juice
        _card.juice(true,true);
        
        //Add Speed
        if _targetEnemy
        {
            global.cardsSpeed.player *= _mult;
        } else global.cardsSpeed.enemy *= _mult;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static Drunk = new createCardKaos("Drunken Sailor", "Makes all your enemies cards [b]slower[/] by a random amount for the current round[s][lg](cards will be weaker after speeds are changed)", sCardDrunk);
	Drunk.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Speed Change
        var _mult = random_range(.1,.7);
        
        //Show Message
        createAlertMessage($"Cards speed decreased by {string_currency_prettify(_mult,"x",1,false)}");
        
        //Juice
        _card.juice(true,true);
        
        //Add Speed
        if _targetEnemy
        {
            global.cardsSpeed.enemy *= _mult;
        } else global.cardsSpeed.player *= _mult;
        
        //Finish
        timeSourceCreate(1.5,eventKaosCardDone);
	}
	
	static HpShare = new createCardKaos("Sharing Is Caring", "Both players share a health bar", sCardShare);
	HpShare.use = function(_card = oAttackCard, _targetEnemy = false) {
		
	}
	
	static Speedrun = new createCardKaos("Speedrun", "Halfs the timer the enemy has to play cards", sCardRerun);
	Speedrun.use = function(_card = oAttackCard, _targetEnemy = false) {
		
	}
	
	static Hotsauce = new createCardKaos("Hot Sauce", "All [g]healing[/] cards apply slight [o]fire damage[/] for the round", sCardHotsauce);
	Hotsauce.use = function(_card = oAttackCard, _targetEnemy = false) {
        //Show Message
    	createAlertMessage("Hotsauce Applied");
    	
    	//Juice
    	_card.juice(true,true);
        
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
	
	static Herobrine = new createCardKaos("Herobrine", "[lg]???", sCardBlank);
	Herobrine.use = function(_card = oAttackCard, _targetEnemy = false) {
		
        //Crashes the game cause why not
        repeat (99999) {
        	effectCreate(oEffectExplosion, _card.x, _card.y, 1, 0, 0, room_width, room_height);
        }
        
        timeSourceCreate(.6, game_end);
	}
	
	
}