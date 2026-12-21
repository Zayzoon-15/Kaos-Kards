if positionEaseMethod == EASE_METHOD.LERP {
    x = lerp_dt(x, targetX, .3);
    y = lerp_dt(y, targetY, .3);
} else {
    xspd = spring(x, xspd, targetX, .5, .3); //.5, .3
    yspd = spring(y, yspd, targetY, .5, .3);
    x += xspd;
    y += yspd;
}

//Get Values
var _hp = target == "Player" ? global.playerHp : global.enemyHp;
var _tempHp = target == "Player" ? global.playerTempHp : global.enemyTempHp;
targetMap = target == "Player" ? playerEffects : enemyEffects;
maxHp = target == "Player" ? global.playerMaxHp : global.enemyMaxHp;

//Set Values
hp = lerp_dt(hp,_hp,.2);
tempHp = lerp_dt(tempHp,_tempHp,.2);

//Lerp Angle
angle = lerp_dt(angle,0,.2);

#region Info Box

//Set On Top Or Bottom
tipOnTop = y > ROOM_CENTER.y;

//Local Vars
var _string = target == "Player" ? "Your Health Bar" : "Enemies Health Bar";
var _dist = tipOnTop ? 5 : 9;

//String
if global.showPercentage
{
    tipBoxString = $"{_string}\nHealth: {floor((_hp/maxHp)*100)}%";
    
    var _array = ds_map_keys_to_array(targetMap);
    for (var i = 0; i < array_length(_array); i++) {
        var _effect = targetMap[? _array[i]];
    	var _value = struct_exists(_effect,"showValue") ? (_effect.showValue/maxHp)*100 : 0;
        if _value > 0
        {
            tipBoxString += $"\n{_effect.name}: {ceil(_value)}%";
        }
    }
    
} else { //Non Percentage
    
    tipBoxString = $"{_string}\nHealth: {floor(_hp)}/{maxHp}";
    
    var _array = ds_map_keys_to_array(targetMap);
    for (var i = 0; i < array_length(_array); i++) {
        var _effect = targetMap[? _array[i]];
    	var _value = struct_exists(_effect,"showValue") ? _effect.showValue : 0;
        if _value > 0
        {
            tipBoxString += $"\n{_effect.name}: {ceil(_value)}";
        }
    }
}

//Draw Info
drawTipBox(tipBoxString,tipOnTop,true,_dist);

#endregion


//Move To Correct Position
if flipped
{
	x = global.stickUiToScreen ? getPosToWindow(true) : xstart;
} else x = global.stickUiToScreen ? getPosToWindow(false) : xstart;


//Clamp Stuff
global.playerHp = floor(global.playerHp);
global.playerTempHp = floor(global.playerTempHp);
global.enemyHp = floor(global.enemyHp);
global.enemyTempHp = floor(global.enemyTempHp);
global.playerHp = clamp(global.playerHp,0,global.playerMaxHp);
global.playerTempHp = clamp(global.playerTempHp,0,global.playerMaxHp);
global.enemyHp = clamp(global.enemyHp,0,global.enemyMaxHp);
global.enemyTempHp = clamp(global.enemyTempHp,0,global.enemyMaxHp);
