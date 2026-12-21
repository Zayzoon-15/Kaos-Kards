///@desc Do Action

if disabled then exit;

usedAct = true;


//Combo
if combo and info.combo != EMPTY_COMBO
{
    //Reduce Combo Meter
    if targetEnemy
    {
        global.playerComboMeter = 0;
    } else global.enemyComboMeter = 0;
    
    //Set Shake
    shakeTarget = 6;
    shakeEase = .02;
    
    //Sound
    audio_stop_sound(snComboTick);
    if !audio_is_playing(snComboUsed) then audioPlaySfx(snComboUsed);
    
    //Preform Combo
    if cardId == 1
    {
        //Do Action
        d_alarm[1] = 140;
    }
    
    //Exit Code
    exit;
}

//Do Action
info.use(self.id, targetEnemy);

//Reduce Uses
if info.uses != NaN
{
    if targetEnemy
    {
        array_push(global.cardUses.player,info.name);
    } else array_push(global.cardUses.enemy,info.name);
}

//Add To Log
ds_list_add(global.gamelog,info.name);

//Increase Repeated
repeatedTimes ++;

//Repeat
if global.repeatTimes >= repeatedTimes and info.type == CARDTYPES.ACTION
{
    d_alarm[0] = 100;
}

print("Card Action Fired", $"{info.name} | {cardId} | {value}");