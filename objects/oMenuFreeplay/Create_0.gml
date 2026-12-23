// Inherit the parent event
event_inherited();

//What the button does when pressed
action = function() {
    //Go To Room
    transStart(rTournies);
    eventGameReset();
    
    //Don't Hover
    canHover = false;
}
