function cardAnim(_frameDelay, _var, _value, _change = true) constructor  {
    
    frameDelay = _frameDelay;
    targetVar = _var;
    value = _value;
    changeValue = _change;
    
    
    
    
}



function cardsGetNames(_cards = CardsAction) {
    
    //Get All Card Types
    if _cards == "all" {
        
        return array_concat(cardsGetNames(CardsAction),cardsGetNames(CardsDice),cardsGetNames(CardsKaos));
    }
    
    //Return Names
    var _struct = static_get(_cards);
    return struct_get_names(_struct);
}