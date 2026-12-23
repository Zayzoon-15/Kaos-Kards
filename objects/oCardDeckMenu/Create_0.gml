//Inherit the parent event
event_inherited();

//Set Info
info = struct_copy(info);
oldInfo = struct_copy(info);
isUi = true;
targetLayer = layer;
layerEffectDepth = false;
showPlaced = false;

//Set Id
handSize = 0;

//Set Position
switch (info.type) {
	case CARDTYPES.ACTION: placedY = oDeckShowMenu.bbox_top + sprite_get_height(sCardBlank) - 30; break;
    case CARDTYPES.DICE: placedY -= 50; break; 
    case CARDTYPES.KAOS: placedY = oDeckShowMenu.bbox_bottom - 60 - sprite_get_height(sCardBlank); break;
}


//Get Max Amount
maxCardAmount = 0;
switch (info.type) {
	case CARDTYPES.ACTION: maxCardAmount = global.currentDeck.maxActionCards; break;
    case CARDTYPES.DICE: maxCardAmount = global.currentDeck.maxDiceCards; break;
	case CARDTYPES.KAOS: maxCardAmount = global.currentDeck.maxKaosCards; break;
}

//Fade
TweenEasyFade(0,1,0,10/60,EaseOutCubic);

//Set Text
textInfo = "";
setText = function()
{
	//Get Text
    textInfo = struct_copy(oldInfo);
	if is_method(oldInfo.desc) then textInfo.desc = oldInfo.desc();

	//Add Info To Text
    if cardDiscarded
    {
        textInfo.desc += "[s][lg](Card was discarded)";
    } else if cardPlaced {
        textInfo.desc += "[s][lg](Card is in use)";
    }
    
    info.desc = textInfo.desc;
}
setText();