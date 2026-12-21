//Can't Combo
if global.playerComboMeter < 100 then exit;

//Check All Action Slots
cards = [];
with oSlot { 
    if filled then array_push(other.cards,card);
}

//Check If Same Cards
cardHasNoCombo = false;
if array_length(cards) >= 3
{
    //Function To Check
    var _checkSame = function(_value,_index)
    {
        if !instance_exists(_value)
        {
            return false;
        } else return _value.info == cards[0].info;
    }
    
    //All Same
    if array_all(cards, _checkSame) {
        if cards[0].info.combo == EMPTY_COMBO {
            cardHasNoCombo = true;
            canCombo = false;
        } else canCombo = true;
    }
    
} else canCombo = false;


//Create Combo Button
if canCombo and !instance_exists(oComboBtn)
{
    instance_create_layer(640,480,"Buttons",oComboBtn);
}

//Fade Text In
if cardHasNoCombo {
    textAlpha = lerp_dt(textAlpha, 1, .3);
} else textAlpha = lerp_dt(textAlpha, 0, .1);