// Inherit the parent event
event_inherited();

//What the button does when pressed
action = function() {
    instance_deactivate_object(oMenuSettings);
    
    
    instance_create_depth(0,0,depth-2,oSettings);
    oSettings.createSettings();
}
