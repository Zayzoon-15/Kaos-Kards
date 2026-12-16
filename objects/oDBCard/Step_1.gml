//Check Favorite
favorite = array_contains(global.favCards,info);

//Check New Card
newCard = !array_contains(global.playerSeenCards,info);
if (favorite or grabbed) and newCard
{
    array_push(global.playerSeenCards,info);
}

//Set Visible
cardVisible = false;
if instance_exists(oDBContainer)
{
    cardVisible = collision_rectangle(oDBContainer.bbox_left,oDBContainer.bbox_top+100,oDBContainer.bbox_right,oDBContainer.bbox_bottom-60,self,false,false);
} else cardVisible = collision_rectangle(oDBDeck.bbox_left,oDBDeck.bbox_top+100,oDBDeck.bbox_right,oDBDeck.bbox_bottom-60,self,false,false);

//Set Can Grab
hoverable = !instance_exists(oDBSort) and cardVisible and !oDeckBuilder.transition;

//Mark As Favorite
if (grabbed or (hoverable and !global.holdingCard)) and touchingMouse() and keyCheckPressed(global.keyFav)
{
    //Juice
    image_xscale += .2;
    image_yscale += .2;
    effectStar(x,y,5);
    
    //Set Favorite
    favorite = !favorite;
    
    //Add To Favorite
    if favorite
    {
        array_push(global.favCards,info);
    } else { //Remove From Favorite
        
        var _index = array_get_index(global.favCards,info);
        array_delete(global.favCards,_index,1);
        
    } 
}

//Insert Hole
if grabbed and place_meeting(x,y,oDBInsertHole) {
    shake = 1;
    targetAngle = room == rDeckBuilder1 ? 90 : -90;
} else {
    shake = 0;
    targetAngle = 0;
}

//Order In Deck
if room == rDeckBuilder1
{
    var _leftEdge = (maxRow - 1)*(gap.x/2);
    placedX = startPos.x - _leftEdge + (rowId * gap.x);
    ystart = startPos.y + (row * gap.y);
}

//Scroll
placedY = ystart + scrollOffset;