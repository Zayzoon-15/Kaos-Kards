setSize(.7);

//Inherit the parent event
event_inherited();

//Info
isUi = true;
layerEffectDepth = false;

//Image
TweenEasyScale(0,0,.7,.7,0,30/60,EaseOutBack);
sineTimes = {
    x : random(20),
    y : random(20),
    angle : random(20),
}
sineX = 0;
sineY = 0;

//Let Go
onLetgo = function() {

    //Get Touching Cards
    var _list = ds_list_create();
    collision_circle_list(x, y, 10, oCardReward, false, true, _list, true);
    
    //Swap Position
    if !ds_list_is_empty(_list) {
        var _card = ds_list_find_value(_list, 0);
        
        //Og Info
        var _ogX = placedX;
        var _ogY = placedY;
        var _ogId = cardId;
        
        //Update Current Info
        placedX = _card.placedX;
        placedY = _card.placedY;
        cardId = _card.cardId;
        
        //Update Touching Cards Info
        _card.placedX = _ogX;
        _card.placedY = _ogY;
        _card.cardId = _ogId;
    }
    
    
}