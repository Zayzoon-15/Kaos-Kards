//Inherit
event_inherited();

//Value
value *= .8;

//Stats
currentlyDamaging = false;
hitOthers = false;
reflected = false;

//Destroy
d_alarm[1] = 120;

//Scale Image
scaleImage = true;
scaleX = 0;
scaleY = 0;
scaleEaseMethod = EASE_METHOD.SPRING;
scaleSpring = new Vector2(.4, .7);

//Card Juice
with card {
    setSize(.5, 1.5)
}