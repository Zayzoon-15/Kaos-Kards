//Inherit
event_inherited();

//Button
canHover = true;
drawInfo = false;

//Scale
image_xscale += .5;

//Text
text = "Skip Dialogue";

//Action
action = function()
{
	//Skip
    with (oBRIntroDialogue) skipDialogue();
}