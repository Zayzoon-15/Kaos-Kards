gameStarted = false;

//Save Health Bar Pos
ogBarPosEnemy = new Vector2();
ogBarPosPlayer = new Vector2();
with oHealthBar {
    if target == "Player" {
        other.ogBarPosPlayer.x = x;
        other.ogBarPosPlayer.y = y;
    } else {
        other.ogBarPosEnemy.x = x;
        other.ogBarPosEnemy.y = y;
    }
}

//Move Health Bars
with oHealthBar {
    targetY = 656;
}

//Enemy Animation
oEnemyPhoto.anim.play("kaosHotDogStart");

//Create Layer
layer = layer_create(depth, "hotdog");
layerTop = layer_create(depth-5,"HotdogTop");
layerBottom = layer_create(depth-2,"HotdogBottom");

//Pixelate Layer
fxLayer = fx_create("_filter_pixelate"); 
fx_set_single_layer(fxLayer,true);
pixelAmount = 100;
layer_set_fx(layer, fxLayer);
layer_set_fx(layerTop, fxLayer);
layer_set_fx(layerBottom, fxLayer);

//Change Song
audioPlaySong(global.currentEnemy.customSong.minigame);

//Create Food
var _foodY = 435;
var _foodX = [246,400,880,1034];
instance_create_layer(_foodX[0],_foodY,layerTop,oHotdogFood);
instance_create_layer(_foodX[1],_foodY,layerTop,oHotdogFood);
instance_create_layer(_foodX[2],_foodY,layerTop,oHotdogFood);
instance_create_layer(_foodX[3],_foodY,layerTop,oHotdogFood);

//Create Guys
instance_create_layer(_foodX[1],_foodY,layerBottom,oHotdogGuy,{
    playerId : 0,
});
instance_create_layer(_foodX[2],_foodY,layerBottom,oHotdogGuy,{
    playerId : 1,
});

//Timer
timerMax =  60*10;
timer = timerMax;
alarm[0] = 80;

startTimer = 0;