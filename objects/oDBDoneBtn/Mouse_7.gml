//Start Transition
if canPress and pressed
{
    var _room = variable_global_get("DBSavedRoom");
    
    if _room == rBreakRoom
    {
        transStart(rBreakRoom);
    } else if variable_global_exists("DBSavedRoom") {
    	transStart(_room,oTransSticker);
    } else transStart(rTourneySelector,oTransSticker);
}