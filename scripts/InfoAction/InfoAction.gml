 function CardsAction() {
    
	//Meme Cards
    static Gato = new createCardAction("Gato", "It's a cat", sGato, [10000000000,10000000001],-20,650,CARDACT_GENRES.ATTACK);
    static Perro = new createCardAction("Perro", "It's a dog", sPerro, [9360,9360],-20,650,CARDACT_GENRES.ATTACK);
	
	
	
	static Heal = new createCardAction("Health Pack", "[g]Heals[/g] you depending on cards value", sCardHeal, [1,12], 30, -10, CARDACT_GENRES.HEAL);
	Heal.use = function(_card = oCardTest, _targetEnemy = true) {
        
		//Buff Heal Value
        var _value = _card.value * 1.2;
        
        //Give Health
        if _targetEnemy
        {
            healPlayer(_value);
        } else healEnemy(_value);
        
        //Play Voice
        audioPlayVoice([voiceInfo.healAnymore,voiceInfo.healMid],false,3);
        
        //Effects
        effectHealth(_card.x,_card.y,10,true,0,0,sprite_get_width(sCardBlank) + 40,sprite_get_height(sCardBlank));
        _card.juice(false);
        effectNumber(_card.x, _card.y, _value, "heal");
	}
	
	static Shield = new createCardAction("Shield", "Grants you [b]temporary health[/] that reduces after every round", sCardShield, [1,12], 30, 0, CARDACT_GENRES.DEFEND);
	Shield.use = function(_card = oCardTest, _targetEnemy = true) {
		
        //Buff Shield Value
        var _value = _card.value * 1.2;
        
        //Give Temp Health
        attackEffectAdd(effectInfo.shield,_value,!_targetEnemy);
        
        //Play Voice
        audioPlayVoice(voiceInfo.shield,false,3);
        
        //Effect
        instance_create_layer(_card.x, _card.y, "Attacks", oShield,{
            value : _value,
            card : _card
        });
        _card.setAnimCurve("x");
        _card.animCurveMult = 1.5;
	}
	
	static Slash = new createCardAction("Mighty Sword", "Slashes your enemy with a mighty sword", sCardSlash, [1,6], 0, 0, CARDACT_GENRES.ATTACK);
	Slash.use = function(_card = oCardTest, _targetEnemy = true) {
		
        //Create Sword you know to slash em
        instance_create_layer(_card.x, _card.y, "Attacks", oSlashAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card
        });
        
	}
	
	static Bread = new createCardAction("Bread", "Shoots a 3 slices of bread at the enemy", sCardBread, [1,6], -20, 10, CARDACT_GENRES.ATTACK);
	Bread.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oBreadAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            breadId : 1,
            card : _card
        });
	}
	
	static Laser = new createCardAction("Giant F**King Laser", "Shoots a giant f**king laser at the enemy", sCardLaser, [1,6], 20, 20, CARDACT_GENRES.ATTACK);
	Laser.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oLaserAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card,
        });
	}
	
	static Punch = new createCardAction("Punch", "Punches your enemy in the flipping face", sCardPunch, [1,6], -20, -10, CARDACT_GENRES.ATTACK);
	Punch.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oFistAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card,
        });
	}
	
	static FlaminAce = new createCardAction("Flamin' Ace", "Burns your enemy alive", sCardFlaminAce, [1,4], 20, 0, CARDACT_GENRES.ATTACK);
	FlaminAce.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oFlameAceAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card
        });
	}
	
	static Poison = new createCardAction("Poison", "Poisons your enemy for a random period of time", sCardPoison, [1,4], 0, 10, CARDACT_GENRES.ATTACK);
	Poison.use = function(_card = oAttackCard, _targetEnemy = true) {
        //Juice
        _card.juice(false);
        
        //Apply Poison
        attackEffectAdd(effectInfo.poison,_card.value*.7,_targetEnemy);
        
        //Get Current Temp Health
        var _tempHp = _targetEnemy ? global.enemyTempHp : global.playerTempHp
        
        //Play Voice If Not Blocked
        if _tempHp <= 0
        {
            audioPlayVoice([voiceInfo.poisonInfect,voiceInfo.poisonShip,voiceInfo.poisonSizz],false,3);
        }
	}
	
	static Mirror = new createCardAction("Mirror", "Reflects any [aq]physical[/] attacks attacking the card but you take some damage as well[s][lg](The range changes how much more damage the attack does)", sCardMirror, [0,2], 30, -20, CARDACT_GENRES.DEFEND);
	Mirror.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks" ,oMirror,{
            value : _card.value,
            card : _card,
            targetEnemy : _targetEnemy
        });
	}
	
	static Ghost = new createCardAction("Ghost", "Shoots a [aq]non physical[/] ghost that ignores [b]shields", sCardGhost, [1,5], 0, -10, CARDACT_GENRES.ATTACK);
	Ghost.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oGhostAttack,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card
        });
	}
	
	static Taunt = new createCardAction("Taunt", "Taunt your enemy to gain a random amount of [o]combo[/] charge and steal a random amount from them", sCardTaunt, [1,4], 20, -10, CARDACT_GENRES.ATTACK);
	Taunt.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x, _card.y, "Attacks", oTaunt,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card
        });
	}
	
	static Steak = new createCardAction("Juicy Steak", "Increase [g]max health[/] by cards value", sCardSteak, [0,7], 30, -10, CARDACT_GENRES.HEAL);
	Steak.use = function(_card = oAttackCard, _targetEnemy = true) {
        
        //Juice
        effectHealth(_card.x,_card.y,10,true,0,0,sprite_get_width(sCardBlank) + 40,sprite_get_height(sCardBlank));
        _card.juice(false);
        effectNumber(_card.x, _card.y, _card.value, "heal");
        
        //Increase Max Health
        if _targetEnemy
        {
            global.playerMaxHp += _card.value;
        } else global.enemyMaxHp += _card.value;
	}
	
	static Silence = new createCardAction("Silence", "A chance to silence the the card in front of it[s][lg](The higher the value the higher the chance of silencing the card)", sCardSilence, [0,10], 30, 0, CARDACT_GENRES.DEFEND);
	Silence.use = function(_card = oAttackCard, _targetEnemy = true) {
        //No Hit
        if irandom_range(2,20) < min(_card.value,20)
        {
            effectTextSprite(_card.x,_targetEnemy ? _card.bbox_top : _card.bbox_bottom, sNope);
            _card.setAnimCurve();
            exit;
        }
        
        //Juice
        _card.juice(true,false,true);
        _card.flashAlpha = .5;
        
        //Neglect Target Card
        with oParCard
        {
            if cardPlacement == _card.cardPlacement and targetEnemy != _targetEnemy
            {
                shake = 1;
                scaleTargetX = .9;
                scaleTargetY = .9;
                disabled = true;
            }
        }
        
        //Destroy Attacks
        var _list = ds_list_create();
        if collision_rectangle_list(x-10,0,x+10,room_height,oParAttacks,false,true,_list,true)
        {
            //Star
            effectStar(ds_list_find_value(_list,0).x,ds_list_find_value(_list,0).y,5,false);
            
            //Destroy
            instance_destroy(ds_list_find_value(_list,0));
        }
        ds_list_destroy(_list);
	}
	
	static JerryCan = new createCardAction("Jerry Can", "All [o]fire effects[/] currently active create an [r]explosion[/] and get removed", sCardBlank, [4,9], 60, 0, CARDACT_GENRES.ATTACK);
	JerryCan.use = function(_card = oAttackCard, _targetEnemy = true) {
        //Get Effects
        var _didDamage = false;
        with oAttackEffect
        {
            if info == effectInfo.fire
            {
                //Set Did Damage
                _didDamage = true;
                
                //Get Value
                var _value = value * (_card.value*2);
                
                //Hurt Target
                if _targetEnemy
                {
                    hurtEnemy(_value);
                } else hurtPlayer(_value);
                
                //Remove Effect
                alarm[0] = -1;
                alarm[1] = 1;
            }
        }
        
        //Did Damage
        if _didDamage
        {
            //Explode Health Bar
            with oHealthBar
            {
                for (var i = 0; i < 5; i++) {
                    var _x = 0;
                    var _y = 0;
                    
                    if target == "Player" and !_targetEnemy
                    {
                        _x = (_card.bbox_right-75) - 60*i;
                        _y = _card.y + irandom_range(-15,15);
                        effectExplosion(_x,_y,false);
                    }
                    
                    if target == "Enemy" and _targetEnemy
                    {
                        _x = (_card.bbox_left+75) + 60*i;
                        _y = _card.y + irandom_range(-15,15);
                        effectExplosion(_x,_y,false);
                    }
                    
                }
            }
            
            //Juice
            _card.juice(true);
            
        } else {
        	effectTextSprite(x,_targetEnemy ? _card.bbox_top : _card.bbox_bottom,sNope);
            _card.setAnimCurve();
        }
	}
	
	static Bodyslam = new createCardAction("Body Slam", "Turn a percentage of your [b]shield[/] into [r]damage[/]", sCardShield, [35,65], 60, 20, CARDACT_GENRES.ATTACK);
	Bodyslam.use = function(_card = oAttackCard, _targetEnemy = true) {
        
        //Get Value
        var _percentage = _card.value/100;
        var _value = _targetEnemy ? global.playerTempHp*_percentage : global.enemyTempHp*_percentage;
        _value = floor(_value);
        
        //Remove Temp Hp
        attackEffectReduce(NaN,_value,!_targetEnemy);
        
        //Hurt Target
        if _targetEnemy
        {
            hurtEnemy(_value);
        } else hurtPlayer(_value);
        
        //Juice
        _card.shake = 5;
	}
	
	static Fiary = new createCardAction("Fairy Bottle", "bottle", sCardBlank, [1,7], 0, 60, CARDACT_GENRES.DEFEND);
	Fiary.use = function(_card = oAttackCard, _targetEnemy = true) {
		
	}
	
	static Burger = new createCardAction("Burger", "[g]Heals[/] you a great amount but the amount it [g]heals[/] [o]decreases[/] every use[s][lg](The healing can go negative, damaging you)", sCardBurger, [10,20], 30, -10, CARDACT_GENRES.HEAL);
	Burger.use = function(_card = oAttackCard, _targetEnemy = true) {
        //Buff Value
    	var _value = _card.value*1.2;
    
        //Change Value Based On Uses
        var _targetArray = _targetEnemy ? "Player ": "Enemy";
        _value -= _card.value*.3 * checkCardUses(_card.info.name, _targetArray);
    	
        
        //Juice
        _card.juice(false);
        effectHealth(_card.x,_card.y,10,true,10,25,sprite_get_width(sCardBlank),sprite_get_height(sCardBlank));
        effectNumber(_card.x, _card.y, _value, "heal");
        
        //Give Health
        if _value >= 0
        {
            if _targetEnemy
            {
                healPlayer(_value);
            } else healEnemy(_value);
        } else {
            if _targetEnemy
            {
                hurtPlayer(abs(_value));
            } else hurtEnemy(abs(_value));
        }
    
        
        //Play Voice
        audioPlayVoice([voiceInfo.healAnymore,voiceInfo.healMid],false,3);
	}
	
	static Reckless = new createCardAction("Reckless Attack", "Deal high damage to the enemy, but take a small amount of recoil damage", sCardPunch, [5,9], 50, 50, CARDACT_GENRES.ATTACK);
	Reckless.use = function(_card = oAttackCard, _targetEnemy = true) {
        instance_create_layer(_card.x,_card.y,"Attacks",oReckless,{
            targetEnemy : _targetEnemy,
            value : _card.value,
            card : _card,
        });
	}
	
}