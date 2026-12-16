//Inherit the card parent
event_inherited();

//Info
info ??= CardsAction.Bread; //To use in code
favorite = false;
newCard = false;

//New Card
newTextScale = 1;
newTextSine = 0;

//Og Depth
depthBasedOnId = false;
depthChange = 10;
depthHoverChange = 15;

//Visible
cardVisible = false;

//Fade
TweenEasyFade(0,1,0,.3,EaseLinear);