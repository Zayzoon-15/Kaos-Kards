//Inherit the card parent
event_inherited();

//Info
info ??= CardsAction.Bread; //To use in code
favorite = false;
newCard = false;

//Get Max Amount
maxCardAmount = 0;
switch (info.type) {
	case CARDTYPES.ACTION: maxCardAmount = global.currentDeck.maxActionCards; break;
    case CARDTYPES.DICE: maxCardAmount = global.currentDeck.maxDiceCards; break;
	case CARDTYPES.KAOS: maxCardAmount = global.currentDeck.maxKaosCards; break;
}


//Get Card Amount
cardAmount = 0;
for (var i = 0; i < array_length(playerDeck); i++) {
	if playerDeck[i] == info
    {
        cardAmount++;
    }
}

//New Card
newTextScale = 1;
newTextSine = 0;

//Depth
depthBasedOnId = false;
depthChange = 10;
depthHoverChange = 15;

//Visible
cardVisible = false;

//Position
followPlaced = true;
scrollOffset = 0;

//Fade
TweenEasyFade(0,1,0,.3,EaseLinear);

//Let Go
onLetgo = function() {
    
    //Put Card In Slot
    if place_meeting(x, y, oDBInsertHole) {
        removeCard();
        exit;
    }
    
    //Get Touching Cards
    var _list = ds_list_create();
    collision_circle_list(x, y, 10, oDBCard, false, true, _list, true);
    
    //Swap Position
    if !ds_list_is_empty(_list) {
        var _card = ds_list_find_value(_list, 0);
        
        //Swap Index
        if room == rDeckBuilder1 then arraySwapIndex(playerDeck,cardId,_card.cardId);
        
        //Og Info
        var _ogStartY = ystart;
        var _ogX = placedX;
        var _ogY = placedY;
        var _ogId = cardId;
        var _ogStartPos = startPos;
        var _ogRow = row;
        var _ogRowId = rowId;
        var _ogRowMax = maxRow;
        
        //Update Current Info
        ystart = _card.ystart;
        placedX = _card.placedX;
        placedY = _card.placedY;
        cardId = _card.cardId;
        startPos = _card.startPos;
        row = _card.row;
        rowId = _card.rowId;
        maxRow = _card.maxRow;
        
        //Update Touching Cards Info
        _card.placedX = _ogX;
        _card.placedY = _ogY;
        _card.cardId = _ogId;
        _card.ystart = _ogStartY;
        _card.startPos = _ogStartPos;
        _card.row = _ogRow;
        _card.rowId = _ogRowId;
        _card.maxRow = _ogRowMax;
        
        
    }
    
    
}

//Remove From Deck
removeCard = function()
{
    if room == rDeckBuilder2
    {
        //Max Cards Reached
        if global.deckCardAmount >= global.currentDeck.maxCards
        {
            createAlertMessage("MAX CARDS IN DECK",50,ROOM_CENTER.x,150,fonts.DBLetter,1,4,.4);
            exit;
        }
        
        //Max Card Amount Reached
        if maxCardAmount-cardAmount <= 0
        {
            createAlertMessage("MAX CARD AMOUNT",50,ROOM_CENTER.x,150,fonts.DBLetter,1,4,.4);
            exit;
        }
        
        //Put In Deck
        array_push(playerDeck,info);
        global.deckCardAmount ++;
        
        //Create Card Again
        var _inst = instance_create_layer(placedX,placedY,"Cards",oDBCard,{
            info : info,
            scrollOffset : scrollOffset,
            cardId : cardId,
        });
        _inst.xstart = xstart;
        _inst.ystart = ystart;
        
        //Destroy
        instance_destroy();
    } else {
        
        //Remove From Deck
        var _index = array_get_index(playerDeck,info);
        array_delete(playerDeck,_index,1);
        global.deckCardAmount --;
        
        //Reorder Cards
        oDBDeck.lastCardId --;
        with oDBCard
        {
            if other.cardId < cardId
            {
                rowId --;
                if rowId <= 0
                {
                    row --;
                    rowId = maxRow;
                }
            
                cardId --;
            }
        }
        
        //Destroy
        instance_destroy();
    }
    
    //Exit Animation
    instance_create_layer(x,y,"Effects",oDBCardTrans,{
        sprite_index : sprite_index,
        image_angle : image_angle,
        favorite : favorite
    });
    
    //Set As Seen
    if newCard then array_push(global.playerSeenCards,info);
}