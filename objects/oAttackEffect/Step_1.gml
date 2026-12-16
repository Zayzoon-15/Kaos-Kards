//Destroy
if !array_contains([rPrepare,rKaos,rEnemy,rTesting,rTestingCard,rTestingCardKaos],room)
{
	instance_destroy();
	print("WRONG ROOM FOR EFFECTS");
}

//Get Target Health Bar
targetHealthBar = noone;
with (oHealthBar) {
	if (target == "Enemy" and other.targetEnemy) or (target == "Player" and !other.targetEnemy)
    {
        other.targetHealthBar = self.id;
    }
}

//Change Id Placement
with (oAttackEffect) {
	if self.id != other.id and targetEnemy == other.targetEnemy
    {
        if iconId <= 0
        {
            while (iconId == other.iconId) {
            	iconId ++;
            }
        } else if iconId >= ds_map_size(mapId)
        {
            while (iconId == other.iconId) {
            	iconId --;
            }
        }
    }
}

//Move Position
if targetHealthBar != noone
{
    visible = true;
    var _xOffset = 10;
    x = targetHealthBar.flipped ? targetHealthBar.bbox_left - _xOffset : targetHealthBar.bbox_right + _xOffset;
    y = cardHandMush(ds_map_size(mapId),iconId,targetHealthBar.y+5,55);
} else visible = false;

//Reduce HitStun
if hitStun > 0 then hitStun --;

//Decrease Attack Value
if hitStun <= 0 and info.type == EFFECT_TYPE.HARM then effectValue = lerp(effectValue,-1,.02);

//Clamp Value
effectValue = clamp(effectValue,0,targetEnemy ? global.enemyMaxHp : global.playerMaxHp);

//Show Value
showValue = lerp(showValue,effectValue,.2);

//Update Info
mapId[? info.name] = structMerge(info,{
    value : effectValue,
    effectDone : effectDone,
    timesUsed : timesUsed,
    hitStun : hitStun,
    showValue : showValue
},false);

//Debug
//ds_debug_print(mapId,ds_type_map);

//Destroy
if effectDone and effectValue <= 0
{
    instance_destroy();
	print("EFFECT DONE");
}