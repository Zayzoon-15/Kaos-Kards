//Set Hand Size
if instance_exists(oDeckShowMenu)
{
    switch (info.type) {
    	case CARDTYPES.ACTION: handSize = oDeckShowMenu.actionIds; break;
    	case CARDTYPES.DICE: handSize = oDeckShowMenu.diceIds; break;
    	case CARDTYPES.KAOS: handSize = oDeckShowMenu.kaosIds; break;
    }
    
    //Set Start Depth
    //startDepth = -(array_length(playerDeck)+oDeckShowMenu.depth+1);
    
    //Set Show Placed
    showPlaced = oDeckShowMenu.showPlaced;
    
    //Reset Text
    textInfo = struct_copy(info);
    if showPlaced
    { 
        setText();
    }
}

//Set Position
if handSize >= 6
{
    placedX = cardHandMush(handSize,cardId,xstart,boxWidth-30);
} else placedX = cardHandSep(handSize,cardId,xstart);