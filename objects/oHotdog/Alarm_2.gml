///@desc End Hotdog Action

//Destroy Guys
with oHotdogGuy
{
    effectStar(x,y,5,false);
    instance_destroy();
}

with oHotdogFood
{
    effectStar(x,y,5,false);
    instance_destroy();
}

//Move Health Bars
with oHealthBar {
    if target == "Player" {
        targetY = other.ogBarPosPlayer.y;
    } else targetY = other.ogBarPosEnemy.y;
    
}


//Change Song
audioPlaySong(global.currentEnemy.customSong.kaos);

//End Action
eventKaosCardDone();

//Destroy Self
instance_destroy();