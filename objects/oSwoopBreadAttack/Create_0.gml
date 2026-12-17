event_inherited();

//Set State
states = {attackPlayer:0,attackEnemy:1};
state = targetEnemy;

//Change Value
value *= global.valueMult;

//Attack Player
event_user(targetEnemy);